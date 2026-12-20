import 'dart:convert';
import 'package:serverpod/serverpod.dart';
import 'api.dart';
import 'market.dart';
import 'quality.dart';
import 'civic.dart';

int payable(int grams, int rate) => (grams * rate + 500) ~/ 1000;
String gps(int seconds) => seconds > 300
    ? 'Stale'
    : seconds > 90
    ? 'Delayed'
    : 'Current';

Future<Response> deliveries(Session s, Json who) async {
  final rows = await s.db.unsafeQuery(
    '''SELECT t.plan,t.revision,t.state,t.evidence,t.challenge,p.terms
 FROM t2t_trip t JOIN t2t_plan p ON p.code=t.plan
 WHERE t.buyer=@org OR t.driver=@org OR t.receiver=@org OR @finance::boolean
 ORDER BY t.id DESC LIMIT 40''',
    parameters: QueryParameters.named({
      'org': who['organisation'],
      'finance': who['role'] == 'finance',
    }),
  );
  final items = <Json>[];
  for (final r in rows) {
    final Json data = jsonDecode(r[3]);
    final Json terms = jsonDecode(r[5]);
    items.add({
      'plan': r[0],
      'revision': r[1],
      'state': r[2],
      'lines': terms['lines'],
      'form': terms['form'],
      'grams': terms['grams'],
      if (who['role'] == 'driver' && r[2] == 'In transit') 'challenge': r[4],
      ...data,
    });
  }
  return reply(200, {'trips': items});
}

Future<Json> deliver(Query q, Json b, Json who) async {
  final code = b['code'],
      action = b['action'],
      actor = who['person'],
      org = who['organisation'];
  if (code is! String || b['revision'] is! int) throw Refusal(422, 'input');
  final plans = await q(
    'SELECT state,owner,terms,demand,revision,expires<=now() FROM t2t_plan WHERE code=@p FOR UPDATE',
    {'p': code},
  );
  if (plans.isEmpty) throw Refusal(404, 'unavailable');
  final p = plans.single;
  final Json terms = jsonDecode(p[2]);
  final int grams = terms['grams'];
  final lines = List<Json>.from(terms['lines'])
    ..sort((a, b) => a['code'].compareTo(b['code']));
  final revision = b['revision'] as int;
  final now = DateTime.timestamp().toIso8601String();
  Future<void> ledger(
    String lot,
    String account,
    int amount, [
    String unit = 'g',
  ]) async {
    await q(
      '''INSERT INTO t2t_ledger(plan,lot,account,unit,amount,source,actor,"createdAt") VALUES(@p,@lot,@account,@unit,@amount,@src,@actor,now())''',
      {
        'p': code,
        'lot': lot,
        'account': account,
        'unit': unit,
        'amount': amount,
        'src': '$code:$action:$revision',
        'actor': actor,
      },
    );
  }

  if (action == 'dispatch') {
    if (org != p[1]) throw Refusal(404, 'unavailable');
    if (p[0] != 'Held' || p[4] != revision || p[5]) throw Refusal(409, 'stale');
    final challenge = uuid.v4().replaceAll('-', '').substring(0, 16);
    final evidence = {
      'source': actor,
      'dispatchedAt': now,
      'custodian': 'Suppliers',
      'gps': 'Unavailable',
    };
    await q(
      """INSERT INTO t2t_trip(plan,revision,state,buyer,driver,receiver,challenge,expires,evidence)
 VALUES(@p,1,'Assigned',@org,'org-driver','org-inspector',@challenge,now()+interval '2 hours',@data)""",
      {
        'p': code,
        'org': org,
        'challenge': challenge,
        'data': jsonEncode(evidence),
      },
    );
    await q(
      "UPDATE t2t_plan SET state='Dispatched',revision=revision+1 WHERE code=@p",
      {'p': code},
    );
    return {
      'resource_id': code,
      'status': 'Assigned',
      'revision': 1,
      'next_action': 'driver',
    };
  }
  final trips = await q(
    'SELECT state,evidence,revision,challenge,expires<=now(),buyer,driver,receiver FROM t2t_trip WHERE plan=@p FOR UPDATE',
    {'p': code},
  );
  if (trips.isEmpty) throw Refusal(404, 'unavailable');
  final t = trips.single;
  if (org !=
      switch (action) {
        'pickup' || 'gps' => t[6],
        'handover' || 'receive' || 'proof' => t[7],
        'reopen' => t[5],
        _ => null,
      })
    throw Refusal(404, 'unavailable');
  if (t[2] != revision) throw Refusal(409, 'stale');
  final Json data = jsonDecode(t[1]);
  String state = t[0];
  void require(String expected) {
    if (state != expected) throw Refusal(409, 'invalid_transition');
  }

  if (action == 'gps') {
    require('In transit');
    final age = b['age'];
    if (age is! int || age < 0) throw Refusal(422, 'age');
    data['gps'] = gps(age);
    data['age'] = age;
    if (age > 300) {
      data.remove('eta');
    } else {
      data['eta'] = '25 min · simulated';
    }
  } else if (action == 'pickup') {
    require('Assigned');
    if (b['grams'] != grams || b['attest'] != true)
      throw Refusal(422, 'ticket_required');
    data.addAll({
      'driver': actor,
      'pickupAt': now,
      'custodian': 'Pilot driver',
      'ticket': grams,
    });
    state = 'In transit';
    for (final line in lines) {
      await ledger(line['code'], 'in_transit', line['grams']);
    }
  } else if (action == 'handover') {
    require('In transit');
    if (b['challenge'] != t[3] ||
        t[4] ||
        b['attest'] != true ||
        b['grams'] != grams)
      throw Refusal(422, 'invalid_challenge');
    data.addAll({
      'receiver': actor,
      'handoverAt': now,
      'custodian': 'Receiving desk',
    });
    state = 'Inspection';
    for (final line in lines) {
      await ledger(line['code'], 'in_transit', -line['grams']);
      await ledger(line['code'], 'inspection', line['grams']);
    }
  } else if (action == 'receive') {
    require('Inspection');
    final readings = b['readings'];
    if (readings is! List ||
        readings.length != lines.length ||
        b['scaleValid'] != true)
      throw Refusal(422, 'ticket_required');
    int accepted = 0, total = 0;
    final details = <Json>[];
    await q('SELECT id FROM t2t_listing WHERE code=@d FOR UPDATE', {
      'd': p[3],
    });
    for (final line in lines) {
      final lot = line['code'];
      final measured = readings
          .whereType<Json>()
          .where((r) => r['lot'] == lot)
          .singleOrNull;
      final good = measured?['accepted'];
      final weight = measured?['weight'];
      if (measured == null ||
          weight != line['grams'] ||
          weight is! int ||
          good is! int ||
          good < 0 ||
          good > weight ||
          measured['grade'] != terms['grade'])
        throw Refusal(422, 'manual_review_required');
      final rate =
          terms['rateByGrade']?[measured['grade']] ?? terms['paisePerKg'];
      final money = payable(good, rate);
      final rejected = weight - good;
      final lotRow = (await q(
        '''SELECT owner,grade,revision,held FROM t2t_listing WHERE code=@lot FOR UPDATE''',
        {'lot': lot},
      )).single;
      if (lotRow[3] < weight) throw Refusal(409, 'invalid_hold');
      accepted += good;
      total += money;
      details.add({
        'lot': lot,
        'accepted': good,
        'rejected': rejected,
        'payable': money,
        'grade': measured['grade'],
      });
      await ledger(lot, 'inspection', -weight);
      await ledger(lot, 'accepted', good);
      await ledger(lot, 'awaiting_decision', rejected);
      await ledger(lot, rate == 0 ? 'transfer' : 'payable', money, 'paise');
      await ledger(lot, 'rejected_at_receiver', rejected);
      await q(
        '''UPDATE t2t_listing SET committed=committed+@g,held=held-@g,revision=revision+1 WHERE code=@lot''',
        {'lot': lot, 'g': weight},
      );
      await q(
        """INSERT INTO t2t_assessment(lot,supplier,form,spec,revision,declared,assessed,receiver,outcome,rejected,grams,inspector,procedure,readings,recorded)
 VALUES(@lot,@org,@form,@spec,@rev,COALESCE((SELECT declared FROM t2t_assessment WHERE lot=@lot ORDER BY revision LIMIT 1),@grade),@grade,@receiver,'Verified',@rejected,@grams,@inspector,'Receiver reweigh v1',@reading,now())""",
        {
          'lot': lot,
          'org': lotRow[0],
          'form': terms['form'],
          'spec': spec,
          'rev': lotRow[2] + 1,
          'grade': lotRow[1],
          'receiver': measured['grade'],
          'rejected': rejected,
          'grams': weight,
          'inspector': actor,
          'reading': jsonEncode(measured),
        },
      );
    }
    await q(
      'UPDATE t2t_listing SET committed=committed+@g,held=held-@g,revision=revision+1 WHERE code=@d',
      {'g': grams, 'd': p[3]},
    );
    await q(
      "UPDATE t2t_capacity SET available=available+@g,revision=revision+1 WHERE route='pilot'",
      {'g': grams},
    );
    await q(
      "UPDATE t2t_plan SET state='Received',revision=revision+1 WHERE code=@code",
      {'code': code},
    );
    data.addAll({
      'receivedAt': now,
      'details': details,
      'accepted': accepted,
      'pending': grams - accepted,
      'payable': total,
      'unproven': accepted,
      'fill': accepted * 10000 ~/ grams,
      'rejectedCustodian': 'Receiving desk',
      'destination': 'Quarantine for regrade',
    });
    state = 'Received';
    for (final item in details) {
      if (item['rejected'] != 0) continue;
      final owner = await q(
        """SELECT m.person,a.cell,l.owner FROM t2t_listing l JOIN t2t_member m ON l.owner=m.organisation JOIN t2t_area a ON a.label=l.area WHERE l.code=@lot AND m.role IN ('producer','seller1','seller2','seller3') ORDER BY m.id LIMIT 1""",
        {'lot': item['lot']},
      );
      if (owner.isNotEmpty && owner.single[2] != p[1]) {
        final o = owner.single;
        await grant(q, o[0], item['lot'], o[1], 'accepted-lot-v1');
        final score = await supplierProfile(q, o[2], terms['form']);
        if (score['count'] >= 5 && score['declaredBp'] == 10000)
          await grant(q, o[0], item['lot'], o[1], 'declaration-v1');
      }
    }
    if (accepted == grams &&
        data['ticket'] == grams &&
        data['driver'] != actor) {
      final region = await q(
        'SELECT a.cell FROM t2t_area a JOIN t2t_listing l ON l.area=a.label WHERE l.code=@d',
        {'d': p[3]},
      );
      await grant(
        q,
        data['driver'],
        code,
        region.single[0],
        'dual-handover-v1',
      );
    }
  } else if (action == 'proof') {
    require('Received');
    final output = b['output'],
        residue = b['residue'],
        reference = b['evidence'];
    final int accepted = data['accepted'];
    if (output is! int ||
        residue is! int ||
        output < 0 ||
        residue < 0 ||
        output + residue <= 0 ||
        output + residue > accepted ||
        reference is! String ||
        reference.trim().length < 4 ||
        data['evidence'] != null)
      throw Refusal(422, 'invalid_balance');
    final covered = output + residue;
    data.addAll({
      'evidence': reference,
      'output': output,
      'residue': residue,
      'unproven': accepted - covered,
      'coverage': covered * 10000 ~/ accepted,
      'yield': output * 10000 ~/ covered,
    });
    await ledger('*', 'verified_output', output);
    await ledger('*', 'residue', residue);
    await ledger('*', 'awaiting_proof', accepted - covered);
  } else if (action == 'reopen') {
    require('Received');
    final int pending = data['pending'];
    if (pending <= 0) throw Refusal(409, 'already_reopened');
    final link = uuid.v4();
    await q(
      """INSERT INTO t2t_listing(code,owner,direction,form,grams,grade,area,state,reason,policy,"validUntil",revision)
 SELECT @link,owner,direction,form,@pending,grade,area,'Eligible',@reason,policy,"validUntil",1 FROM t2t_listing WHERE code=@d""",
      {
        'link': link,
        'pending': pending,
        'reason': 'Replacement for $code',
        'd': p[3],
      },
    );
    for (final detail in data['details']) {
      if (detail['rejected'] > 0) {
        await ledger(detail['lot'], 'awaiting_decision', -detail['rejected']);
        await ledger(detail['lot'], 'replacement_open', detail['rejected']);
      }
    }
    data.addAll({'pending': 0, 'replacement': link});
  }
  await q(
    """UPDATE t2t_trip SET revision=revision+1,state=@state,evidence=@data,challenge=CASE WHEN @consume THEN '' ELSE challenge END WHERE plan=@p""",
    {
      'p': code,
      'state': state,
      'consume': action == 'handover',
      'data': jsonEncode(data),
    },
  );
  if (['pickup', 'handover', 'receive'].contains(action))
    await q(
      'UPDATE t2t_allocation SET state=@state,revision=revision+1 WHERE plan=@p',
      {'p': code, 'state': state},
    );
  return {
    'resource_id': code,
    'revision': revision + 1,
    'status': state,
    'next_action': 'trips',
  };
}

import 'dart:convert';
import 'package:serverpod/serverpod.dart';
import 'policy.dart';
import 'api.dart';
import 'plans.dart';
import 'trade.dart';
import 'quality.dart';
import 'delivery.dart';
import 'civic.dart';
import 'ops.dart';

const areas = ['Madhapur', 'Gachibowli', 'Kondapur', 'Kukatpally'];
const roadMetres = [0, 4200, 8700, 11400];
const version = 'pilot-1';
String gate(String form) => switch (form) {
  'Wood boards' || 'HDPE' => 'Eligible',
  'Biomedical' ||
  'Hazardous' ||
  'Battery' ||
  'E-waste' => 'Route to specialist',
  'Dump' => 'Report only',
  'Unknown' => 'Hold',
  _ => 'Block',
};

Future<void> seed(Session session) async {
  await session.db.transaction((tx) async {
    await session.db.unsafeQuery(
      "INSERT INTO t2t_capacity(route,available,revision) VALUES('pilot',1000000,1) ON CONFLICT(route) DO NOTHING",
      transaction: tx,
    );
    await session.db.unsafeQuery(
      '''INSERT INTO t2t_area(label,cell,"latitudeE6","longitudeE6") VALUES
 ('Madhapur','8760a259bffffff',17448600,78390800),
 ('Gachibowli','8760a24a6ffffff',17439900,78368200),
 ('Kondapur','8760a24a2ffffff',17456100,78337500),
 ('Kukatpally','8760b196cffffff',17482000,78457000)
 ON CONFLICT(label) DO NOTHING''',
      transaction: tx,
    );
    await session.db.unsafeQuery(
      '''INSERT INTO t2t_listing(code,owner,direction,form,grams,grade,area,state,reason,policy,"validUntil",revision)
 SELECT code,owner,direction,form,grams,'A',area,'Eligible','REVIEWED','pilot-1',timestamp '2026-12-26 04:30:00',1
 FROM (VALUES
 ('W1','supplier-1','offer','Wood boards',120000,'Gachibowli'),
 ('W2','supplier-2','offer','Wood boards',80000,'Kondapur'),
 ('W3','supplier-3','offer','Wood boards',220000,'Kukatpally'),
 ('R1','org-buyer','request','Wood boards',200000,'Madhapur'),
 ('A','supplier-1','offer','HDPE',100000,'Gachibowli'),
 ('B','supplier-2','offer','HDPE',150000,'Kondapur'),
 ('C','supplier-3','offer','HDPE',250000,'Gachibowli'),
 ('P01','org-buyer','request','HDPE',500000,'Madhapur')
 ) AS fixture(code,owner,direction,form,grams,area) ON CONFLICT(code) DO NOTHING''',
      transaction: tx,
    );
  });
}

Future<Response> browse(Session session, Request req, Json who) async {
  final p = req.url.queryParameters;
  final role = who['role'];
  final mine = p['view'] == 'mine';
  final review = p['view'] == 'review';
  if (review && role != 'inspector') return error(404, 'unavailable');
  final direction = p['direction'] ?? 'offer';
  final radius = int.tryParse(p['radius'] ?? '10000');
  final minimum = int.tryParse(p['grams'] ?? '0');
  final days = int.tryParse(p['days'] ?? '0');
  if (radius == null ||
      radius < 0 ||
      radius > 50000 ||
      minimum == null ||
      minimum < 0 ||
      days == null ||
      days < 0 ||
      days > 30)
    return error(422, 'filters');
  final clause = mine
      ? 'l.owner=@owner'
      : review
      ? "l.state='Hold' AND l.reason='REVIEW_REQUIRED' AND l.owner<>@owner"
      : "l.state='Eligible' AND l.direction=@direction";
  final result = await session.db.unsafeQuery(
    '''
 SELECT l.code,l.direction,l.form,l.grams-l.held-l.committed,l.grade,l.area,l.state,l.reason,l.revision,
 ST_DWithin(ST_SetSRID(ST_MakePoint(a."longitudeE6"/1e6,a."latitudeE6"/1e6),4326)::geography,
 ST_SetSRID(ST_MakePoint(78.3908,17.4486),4326)::geography,@radius::float8),
 l."validUntil" >= @time::timestamp,a.cell,l.owner
 FROM t2t_listing l JOIN t2t_area a ON a.label=l.area WHERE $clause ORDER BY l.code''',
    parameters: QueryParameters.named({
      if (mine || review)
        'owner': who['organisation']
      else
        'direction': direction,
      'radius': radius,
      'time': DateTime.parse(seedClock).add(Duration(days: days)),
    }),
  );
  final items = <Json>[];
  final cells = <String, Set<String>>{};
  for (final row in result) {
    if (!mine &&
        !review &&
        ((p['form'] != null && row[2] != p['form']) ||
            (p['area'] != null && row[5] != p['area'])))
      continue;
    final metres = roadMetres[areas.indexOf(row[5])];
    final reason = mine || review
        ? row[7]
        : row[9] != true || metres > radius
        ? 'RADIUS_EXCEEDED'
        : row[10] != true
        ? 'WINDOW_MISSED'
        : row[3] <= 0 || row[3] < minimum
        ? 'NO_STOCK'
        : p['grade'] != null && row[4] != p['grade']
        ? 'GRADE_MISMATCH'
        : 'MATCH';
    items.add({
      'code': row[0],
      'direction': row[1],
      'form': row[2],
      'grams': row[3],
      'grade': row[4],
      'area': row[5],
      'state': row[6],
      'reason': reason,
      'revision': row[8],
      'metres': metres,
    });
    if (reason == 'MATCH') cells.putIfAbsent(row[11], () => {}).add(row[12]);
  }
  return reply(200, {
    'items': items,
    'cells': {
      for (final e in cells.entries)
        if (e.value.length >= 3) e.key: e.value.length,
    },
  });
}

typedef Query = Future<DatabaseResult> Function(String, Json);

class Refusal implements Exception {
  final int status;
  final String reason;
  Refusal(this.status, this.reason);
}

Future<Json> intake(Query q, Json body, Json who) async {
  final role = who['role'], org = who['organisation'];
  final action = body['action'];
  if (action == 'review') {
    if (role != 'inspector') throw Refusal(404, 'unavailable');
    final code = body['code'];
    if (code is! String || body['revision'] is! int || body['approve'] is! bool)
      throw Refusal(422, 'input');
    final rows = await q(
      '''SELECT revision,state,reason FROM t2t_listing WHERE code=@code AND owner<>@org FOR UPDATE''',
      {'code': code, 'org': org},
    );
    if (rows.isEmpty) throw Refusal(404, 'unavailable');
    final r = rows.single;
    if (r[0] != body['revision'] || r[1] != 'Hold' || r[2] != 'REVIEW_REQUIRED')
      throw Refusal(409, 'stale');
    if (body['approve'] == true) throw Refusal(422, 'ticket_required');
    const state = 'Block';
    await q(
      '''UPDATE t2t_listing SET state=@state, reason='REVIEWED', revision=revision+1 WHERE code=@code''',
      {'state': state, 'code': code},
    );
    return {
      'resource_id': code,
      'revision': r[0] + 1,
      'status': state,
      'next_action': 'activity',
    };
  }
  if (action != 'offer' && action != 'request') throw Refusal(422, 'action');
  if ((role == 'buyer2' ? 'buyer' : role) !=
      (action == 'offer' ? 'producer' : 'buyer'))
    throw Refusal(404, 'unavailable');
  final form = body['form'],
      grams = body['grams'],
      grade = body['grade'],
      area = body['area'];
  if (form is! String ||
      grams is! int ||
      grams <= 0 ||
      grams > 1000000000 ||
      !['A', 'B', 'C'].contains(grade) ||
      !areas.contains(area))
    throw Refusal(422, 'input');
  final decision = gate(form);
  if (decision != 'Eligible') throw Refusal(422, decision);
  final code = uuid.v4();
  final state = action == 'offer' ? 'Hold' : 'Eligible';
  await q(
    '''INSERT INTO t2t_listing(code,owner,direction,form,grams,grade,area,state,reason,policy,"validUntil",revision)
 VALUES(@code,@org,@dir,@form,@grams,@grade,@area,@state,@reason,@policy,@expiry,1)''',
    {
      'code': code,
      'org': org,
      'dir': action,
      'form': form,
      'grams': grams,
      'grade': grade,
      'area': area,
      'state': state,
      'reason': action == 'offer' ? 'REVIEW_REQUIRED' : 'REQUESTED',
      'policy': version,
      'expiry': DateTime.parse(seedClock).add(const Duration(days: 7)),
    },
  );
  return {
    'resource_id': code,
    'revision': 1,
    'status': state,
    'next_action': 'activity',
  };
}

Future<Response> command(Session s, Request req, Json who) async {
  final key = header(req, 'idempotency-key') ?? '';
  if (!RegExp(r'^[a-zA-Z0-9_-]{16,96}$').hasMatch(key))
    return error(422, 'invalid_key');
  final raw = utf8.decode(await req.body.readAll(maxLength: 8192));
  final data = jsonDecode(raw);
  if (data is! Json) return error(422, 'input');
  final scope = 'market:${who['organisation']}:${who['person']}';
  final fp = digest(raw);
  try {
    return await s.db.transaction((tx) async {
      Future<DatabaseResult> q(String sql, Json params) => s.db.unsafeQuery(
        sql,
        parameters: QueryParameters.named(params),
        transaction: tx,
      );
      await q('SELECT pg_advisory_xact_lock(hashtextextended(@key,0))', {
        'key': '$scope:$key',
      });
      final args = {'scope': scope, 'key': key};
      final prev = await q(
        '''SELECT fingerprint,response FROM t2t_receipt WHERE scope=@scope AND "requestKey"=@key''',
        args,
      );
      if (prev.isNotEmpty)
        return prev.single[0] == fp
            ? reply(200, jsonDecode(prev.single[1]))
            : error(409, 'idempotency_conflict');
      final outcome = switch (data['action']) {
        'open' || 'bid' || 'award' => await commercial(q, data, who),
        'counter' || 'approve' => await negotiate(q, data, who),
        'dispatch' ||
        'pickup' ||
        'gps' ||
        'handover' ||
        'receive' ||
        'proof' ||
        'reopen' => await deliver(q, data, who),
        'report' => await report(q, data, who),
        'verify' ||
        'send' ||
        'follow' ||
        'ack' ||
        'close' ||
        'confirmClosure' ||
        'reopenCase' ||
        'overturn' => await changeCase(q, data, who),
        'assess' => await assess(q, data, who),
        'retryOutbox' => await retryOutbox(q, data, who),
        'propose' => await propose(q, data, who),
        'reserve' || 'cancel' => await reserve(q, data, who),
        _ => await intake(q, data, who),
      };
      final event = uuid.v4();
      final receipt = {
        ...outcome,
        'event_id': event,
        'correlation_id': uuid.v4(),
      };
      await q(
        '''INSERT INTO t2t_event("eventKey","memberId",action,"createdAt",data)
 SELECT @event,id,@action,now(),@data FROM t2t_member WHERE person=@p AND organisation=@org''',
        {
          'p': who['person'],
          'org': who['organisation'],
          'event': event,
          'action': data['action'],
          'data': jsonEncode({...outcome, 'policy': version}),
        },
      );
      await q(
        'INSERT INTO t2t_outbox("eventKey",revision) VALUES(@event,1)',
        {'event': event},
      );
      await q(
        '''INSERT INTO t2t_receipt(scope,"requestKey",fingerprint,response,"createdAt")
 VALUES(@scope,@key,@fp,@response,now())''',
        {...args, 'fp': fp, 'response': jsonEncode(receipt)},
      );
      return reply(200, receipt);
    });
  } on Refusal catch (e) {
    return error(e.status, e.reason);
  }
}

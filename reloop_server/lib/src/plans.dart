import 'dart:convert';
import 'dart:io';
import 'package:serverpod/serverpod.dart';
import 'market.dart';
import 'api.dart';
import 'policy.dart';
import 'trade.dart';

typedef Share = ({String code, int metres, int grams, int revision});
typedef Solution = ({int stops, int distance, String order, List<Json> lines});
List<Solution> allocate(List<Share> candidates, int grams) {
  if (candidates.length > 14) throw Refusal(503, 'LARGE_SOLVER_UNAVAILABLE');
  candidates.sort(
    (a, b) => a.metres == b.metres
        ? a.code.compareTo(b.code)
        : a.metres.compareTo(b.metres),
  );
  final options = <Solution>[];
  for (int mask = 1; mask < (1 << candidates.length); mask++) {
    int left = grams, cost = 0;
    final lines = <Json>[];
    for (int i = 0; i < candidates.length; i++) {
      if (mask & (1 << i) == 0) continue;
      final item = candidates[i];
      final amount = left < item.grams ? left : item.grams;
      if (amount == 0) {
        left = -1;
        break;
      }
      lines.add({
        'code': item.code,
        'revision': item.revision,
        'grams': amount,
        'metres': item.metres,
      });
      left -= amount;
      cost += item.metres;
    }
    if (left == 0)
      options.add((
        stops: lines.length,
        distance: cost,
        order: lines.map((e) => e['code']).join(','),
        lines: lines,
      ));
  }
  options.sort(
    (a, b) => a.stops != b.stops
        ? a.stops.compareTo(b.stops)
        : a.distance != b.distance
        ? a.distance.compareTo(b.distance)
        : a.order.compareTo(b.order),
  );
  return options;
}

Future<List<Solution>> solveLarge(List<Share> lots, int target) async {
  if (lots.length > 1000) throw Refusal(503, 'SOLVER_LIMIT');
  lots.sort((a, b) => a.code.compareTo(b.code));
  final proc = await Process.start(
    Platform.isWindows
        ? '../.tools/solver/Scripts/python.exe'
        : '../.tools/solver/bin/python',
    ['../tools/solver.py'],
  );
  final result = proc.stdout.transform(utf8.decoder).join();
  final err = proc.stderr.drain<void>();
  proc.stdin.write(
    jsonEncode({
      'lots': lots.map((l) => [l.grams, l.metres]).toList(),
      'target': target,
    }),
  );
  await proc.stdin.close();
  final exit = await proc.exitCode.timeout(
    const Duration(seconds: 15),
    onTimeout: () {
      proc.kill();
      return -1;
    },
  );
  await err;
  if (exit != 0) throw Refusal(503, 'SOLVER_UNAVAILABLE');
  final choices = jsonDecode(await result) as List;
  return choices.map((choice) {
    final selection = (choice as List)
        .cast<int>()
        .toSet()
        .map((i) => lots[i])
        .toList();
    final lines = <Json>[];
    int left = target, distance = 0;
    for (final item in selection) {
      final amount = left < item.grams ? left : item.grams;
      if (amount <= 0) throw Refusal(503, 'INVALID_SOLUTION');
      left -= amount;
      distance += item.metres;
      lines.add({
        'code': item.code,
        'revision': item.revision,
        'grams': amount,
        'metres': item.metres,
      });
    }
    if (left != 0) throw Refusal(503, 'INVALID_SOLUTION');
    return (
      stops: lines.length,
      distance: distance,
      order: selection.map((s) => s.code).join(','),
      lines: lines,
    );
  }).toList();
}

Future<Json> propose(Query q, Json body, Json who, {Json? bid}) async {
  final org = who['organisation'];
  final demand = body['code'];
  if (demand is! String || body['revision'] is! int)
    throw Refusal(422, 'input');
  final r = await q(
    """SELECT form,grams-held-committed,grade,revision,area FROM t2t_listing WHERE owner=@org AND code=@code AND direction='request' AND state='Eligible' AND "validUntil">@clock""",
    {'org': org, 'code': demand, 'clock': DateTime.parse(seedClock)},
  );
  if (r.isEmpty) throw Refusal(404, 'unavailable');
  final d = r.single;
  if (d[3] != body['revision'] || d[1] <= 0) throw Refusal(409, 'stale');
  if (d[4] != 'Madhapur') throw Refusal(503, 'ROUTE_MATRIX_UNAVAILABLE');
  final available = await q(
    """SELECT code,area,grams-held-committed,revision,grade,"validUntil",owner FROM t2t_listing WHERE form=@form AND direction='offer' AND state='Eligible' AND owner<>@org ORDER BY code""",
    {'form': d[0], 'org': org},
  );
  final candidates = <Share>[];
  final exclusions = <String, String>{};
  for (final a in available) {
    if (bid != null &&
        (bid['lot'] != a[0] || bid['revision'] != a[3] || bid['grams'] != d[1]))
      continue;
    final m = roadMetres[areas.indexOf(a[1])];
    final reason = m > 10000
        ? 'RADIUS_EXCEEDED'
        : a[2] <= 0
        ? 'NO_STOCK'
        : a[4] != d[2]
        ? 'GRADE_MISMATCH'
        : (a[5] as DateTime).isBefore(DateTime.parse(seedClock))
        ? 'WINDOW_MISSED'
        : null;
    if (reason != null) {
      exclusions[a[0]] = reason;
      continue;
    }
    candidates.add((code: a[0], metres: m, grams: a[2], revision: a[3]));
  }
  final solutions = candidates.length <= 14
      ? allocate(candidates, d[1])
      : await solveLarge(candidates, d[1]);
  if (solutions.isEmpty) throw Refusal(409, 'INSUFFICIENT_STOCK');
  final route = (await q(
    "SELECT available,revision FROM t2t_capacity WHERE route=@route",
    {'route': 'pilot'},
  )).single;
  if (route[0] < d[1]) throw Refusal(409, 'NO_CAPACITY');
  final lines = solutions.first.lines;
  for (final c in candidates) {
    if (!lines.any((l) => l['code'] == c.code))
      exclusions[c.code] = 'MORE_STOPS_OR_DISTANCE';
  }
  final terms = {
    'form': d[0],
    'grade': d[2],
    'demandRevision': d[3],
    'capacityRevision': route[1],
    'grams': d[1],
    'lines': lines,
    'excluded': exclusions,
    'alternative': solutions.length > 1 ? solutions[1].order : null,
    'paisePerKg': bid?['price'] ?? 600,
    'parties': {
      org,
      ...lines.map((l) => available.firstWhere((a) => a[0] == l['code'])[6]),
    }.toList(),
    'approvals': [],
    'approvalRequired': bid != null,
    if (bid != null) 'window': bid['window'],
    'freight': 'Buyer',
    'inspection': 'Receiver reweigh',
    'fallback': 'Hold for decision',
    'rejectionCost': 'Seller',
    'slot': 'Pilot morning',
    'gradeVersion': 1,
    'rateByGrade': {d[2]: bid?['price'] ?? 600},
  };
  final code = uuid.v4();
  await record(q, 'quote', code, org, 1, terms);
  await q(
    """INSERT INTO t2t_plan(code,owner,demand,terms,state,expires,revision) VALUES(@code,@org,@d,@terms,'Draft',now()+interval '30 minutes',1)""",
    {'code': code, 'org': org, 'd': demand, 'terms': jsonEncode(terms)},
  );
  return {
    'resource_id': code,
    'revision': 1,
    'status': 'Draft',
    'next_action': 'review_plan',
  };
}

Future<Response> viewPlan(Session session, Request req, Json who) async {
  final rows = await session.db.unsafeQuery(
    'SELECT code,demand,terms,state,expires,revision,owner FROM t2t_plan WHERE code=@code AND (owner=@org OR (terms::jsonb -> \'parties\') @> jsonb_build_array(@org::text))',
    parameters: QueryParameters.named({
      'code': req.url.queryParameters['code'] ?? '',
      'org': who['organisation'],
    }),
  );
  if (rows.isEmpty) return error(404, 'unavailable');
  final r = rows.single;
  final changed = await session.db.unsafeQuery(
    """SELECT l.code FROM t2t_listing l JOIN
 jsonb_to_recordset(@terms::jsonb -> 'lines') AS share(code text,revision bigint)
 ON l.code=share.code WHERE l.revision<>share.revision""",
    parameters: QueryParameters.named({'terms': r[2]}),
  );
  return reply(200, {
    'code': r[0],
    'demand': r[1],
    'isBuyer': r[6] == who['organisation'],
    'terms': jsonDecode(r[2]),
    'state': r[3] == 'Draft' && changed.isNotEmpty ? 'Replan required' : r[3],
    'changed': changed.map((l) => l[0]).toList(),
    'expires': (r[4] as DateTime).toUtc().toIso8601String(),
    'revision': r[5],
  });
}

Future<Json> reserve(Query q, Json body, Json who) async {
  final code = body['code'], org = who['organisation'];
  if (code is! String || body['revision'] is! int) throw Refusal(422, 'input');
  final r = await q(
    'SELECT demand,terms,state,revision,expires<=clock_timestamp() FROM t2t_plan WHERE owner=@org AND code=@code FOR UPDATE',
    {'org': org, 'code': code},
  );
  if (r.isEmpty) throw Refusal(404, 'unavailable');
  final p = r.single;
  final hold = body['action'] == 'reserve';
  if (p[3] != body['revision'] ||
      p[2] != (hold ? 'Draft' : 'Held') ||
      (hold && p[4] == true))
    throw Refusal(409, 'stale');
  final terms = jsonDecode(p[1]);
  if (hold &&
      terms['approvalRequired'] == true &&
      !(terms['parties'] as List).every(
        (o) => (terms['approvals'] as List).contains(o),
      ))
    throw Refusal(409, 'approvals_required');
  final lines = List<Json>.from(terms['lines'])
    ..sort((a, b) => a['code'].compareTo(b['code']));
  final int grams = terms['grams'];
  final participants = [
    {'code': p[0], 'grams': grams, 'revision': terms['demandRevision']},
    ...lines,
  ];
  for (final part in participants) {
    final rows = await q(
      '''SELECT grams-held-committed,revision,state,grade,form,"validUntil",held FROM t2t_listing WHERE code=@code FOR UPDATE''',
      {'code': part['code']},
    );
    if (rows.isEmpty) throw Refusal(409, 'stale');
    final a = rows.single;
    if (hold &&
        (a[0] < part['grams'] ||
            a[1] != part['revision'] ||
            a[2] != 'Eligible' ||
            a[3] != terms['grade'] ||
            a[4] != terms['form'] ||
            (a[5] as DateTime).isBefore(DateTime.parse(seedClock))))
      throw Refusal(409, 'stale_participant');
    if (!hold && a[6] < part['grams']) throw Refusal(409, 'invalid_hold');
  }
  final cap = (await q(
    'SELECT available,revision FROM t2t_capacity WHERE route=@route FOR UPDATE',
    {'route': 'pilot'},
  )).single;
  if (hold && (cap[0] < grams || cap[1] != terms['capacityRevision']))
    throw Refusal(409, 'stale_capacity');
  final sign = hold ? 1 : -1;
  for (final part in participants) {
    await q(
      'UPDATE t2t_listing SET held=held+@delta,revision=revision+1 WHERE code=@code',
      {'delta': sign * (part['grams'] as int), 'code': part['code']},
    );
  }
  await q(
    "UPDATE t2t_capacity SET available=available-@delta,revision=revision+1 WHERE route='pilot'",
    {'delta': sign * grams},
  );
  final state = hold
      ? 'Held'
      : p[4] == true
      ? 'Expired'
      : 'Cancelled';
  if (hold) {
    for (final l in lines) {
      await q(
        """INSERT INTO t2t_allocation(plan,lot,grams,state,revision) VALUES(@p,@lot,@g,'Held',1)""",
        {'p': code, 'lot': l['code'], 'g': l['grams']},
      );
    }
  } else {
    await q(
      "UPDATE t2t_allocation SET state=@state,revision=revision+1 WHERE plan=@code",
      {'state': state, 'code': code},
    );
  }
  final change = await q(
    """UPDATE t2t_plan SET state=@state,revision=revision+1 WHERE code=@code AND (state='Held' OR expires>clock_timestamp()) RETURNING revision""",
    {'state': state, 'code': code},
  );
  if (change.isEmpty) throw Refusal(409, 'expired');
  return {
    'resource_id': code,
    'revision': change.single[0],
    'status': state,
    'next_action': hold ? 'dispatch' : 'replan',
  };
}

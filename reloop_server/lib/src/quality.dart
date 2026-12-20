import 'dart:convert';
import 'dart:math';
import 'package:serverpod/serverpod.dart';
import 'market.dart';
import 'api.dart';

const spec = 'pilot-impurity-v1';
const limits = {'A': 500, 'B': 1000, 'C': 2000};
String classify(int? estimate, int? uncertainty, int limit) {
  if (estimate == null || uncertainty == null) return 'Review';
  if (estimate + uncertainty <= limit) return 'Pass';
  if (estimate - uncertainty > limit) return 'Fail';
  return 'Review';
}

Json profile(List<bool> history) {
  final n = history.length;
  final good = history.where((v) => v).length;
  const z = 1.96;
  final p = n == 0 ? 0.0 : good / n;
  final center = p + z * z / (2 * max(1, n));
  final radius = z * sqrt((p * (1 - p) + z * z / (4 * max(1, n))) / max(1, n));
  final denominator = 1 + z * z / max(1, n);
  final recent = history.take(5).where((v) => v).length;
  final drift =
      n >= 10 &&
      ((good - recent) * 5 - recent * (n - 5)) * 10000 > 2000 * 5 * (n - 5);
  return {
    'count': n,
    'success': good,
    'lower': n == 0
        ? 0
        : ((center - radius) * 10000 / denominator).round().clamp(0, 10000),
    'upper': n == 0
        ? 10000
        : ((center + radius) * 10000 / denominator).round().clamp(0, 10000),
    'drift': drift,
    'status': n < 10
        ? 'Insufficient history'
        : drift
        ? 'Drift detected'
        : 'Recorded history',
    'sampling': n < 10 || drift
        ? 10000
        : good * 100 >= 95 * n
        ? 2500
        : 5000,
  };
}

Future<Json> supplierProfile(Query q, String org, String form) async {
  final rows = await q(
    """SELECT declared,assessed,receiver,rejected,grams FROM t2t_assessment
 WHERE supplier=@org AND form=@form AND spec=@spec AND receiver IS NOT NULL AND outcome='Verified' ORDER BY recorded DESC,id DESC""",
    {'org': org, 'form': form, 'spec': spec},
  );
  final history = rows.map((r) => r[3] == 0 && r[2] == r[1]).toList();
  int total = 0, rejected = 0;
  for (final r in rows) {
    total += r[4] as int;
    rejected += r[3] as int;
  }
  return {
    ...profile(history),
    'rejectionBp': total == 0 ? 0 : rejected * 10000 ~/ total,
    'declaredBp': rows.isEmpty
        ? 0
        : rows.take(20).where((r) => r[0] == r[2] && r[3] == 0).length *
              10000 ~/
              min(20, rows.length),
  };
}

Future<Response> qualityView(Session session, Json who) async {
  Future<DatabaseResult> q(String sql, Json params) =>
      session.db.unsafeQuery(sql, parameters: QueryParameters.named(params));
  final org = who['organisation'];
  final inspector = who['role'] == 'inspector';
  final rows = await q(
    """SELECT l.code,l.revision,l.form,l.grade,l.grams,l.state,a.declared,a.assessed,a.outcome,l.reason FROM t2t_listing l
 LEFT JOIN LATERAL (SELECT declared,assessed,outcome FROM t2t_assessment WHERE lot=l.code ORDER BY revision DESC LIMIT 1) a ON TRUE
 WHERE l.direction='offer' AND l.state<>'Block' AND (l.owner=@org OR @inspector::boolean) ORDER BY l.id DESC LIMIT 100""",
    {'org': org, 'inspector': inspector},
  );
  return reply(200, {
    'items': rows
        .map(
          (r) => {
            'code': r[0],
            'revision': r[1],
            'form': r[2],
            'grade': r[3],
            'grams': r[4],
            'state': r[5],
            'declared': r[6] ?? r[3],
            'assessed': r[7] ?? 'Unknown',
            'outcome': r[8] ?? r[9],
          },
        )
        .toList(),
    'profiles': {
      for (final form in ['HDPE', 'Wood boards'])
        form: await supplierProfile(q, org, form),
    },
  });
}

Future<Json> assess(Query q, Json body, Json who) async {
  if (who['role'] != 'inspector') throw Refusal(404, 'unavailable');
  final code = body['code'],
      grade = body['grade'],
      x = body['estimate'],
      u = body['uncertainty'],
      gross = body['gross'],
      tare = body['tare'];
  if (code is! String ||
      !limits.containsKey(grade) ||
      body['revision'] is! int ||
      (x != null && (x is! int || x < 0 || x > 10000)) ||
      (u != null && (u is! int || u < 0 || u > 10000)) ||
      gross is! int ||
      tare is! int ||
      gross > 2000000000 ||
      tare < 0 ||
      gross <= tare ||
      body['scaleValid'] != true)
    throw Refusal(422, 'invalid_ticket');
  final rows = await q(
    """SELECT owner,form,grams,grade,revision,held FROM t2t_listing WHERE code=@code AND direction='offer' AND state<>'Block' AND owner<>@org FOR UPDATE""",
    {'code': code, 'org': who['organisation']},
  );
  if (rows.isEmpty) throw Refusal(404, 'unavailable');
  final r = rows.single;
  if (r[4] != body['revision'] || r[5] != 0)
    throw Refusal(409, 'stale_or_reserved');
  final previous = await q(
    'SELECT declared FROM t2t_assessment WHERE lot=@code ORDER BY revision LIMIT 1',
    {'code': code},
  );
  final declared = previous.isEmpty ? r[3] : previous.single[0];
  final revision = r[4] + 1;
  final decision = gross - tare != r[2]
      ? 'Mass mismatch'
      : classify(x, u, limits[grade]!);
  final eligible = decision == 'Pass';
  final readings = {
    'gross': gross,
    'tare': tare,
    'net': gross - tare,
    'estimate': x,
    'uncertainty': u,
    'limit': limits[grade],
    'scaleValid': true,
  };
  await q(
    """INSERT INTO t2t_assessment(lot,supplier,form,spec,revision,declared,assessed,outcome,rejected,grams,inspector,procedure,readings,recorded)
 VALUES(@code,@org,@form,@spec,@rev,@declared,@grade,@outcome,0,@grams,@inspector,'Manual weight and impurity v1',@readings,now())""",
    {
      'code': code,
      'org': r[0],
      'form': r[1],
      'spec': spec,
      'rev': revision,
      'declared': declared,
      'grade': grade,
      'outcome': decision,
      'grams': r[2],
      'inspector': who['person'],
      'readings': jsonEncode(readings),
    },
  );
  await q(
    'UPDATE t2t_listing SET grade=@grade,state=@state,reason=@reason,revision=revision+1 WHERE code=@code',
    {
      'grade': grade,
      'state': eligible ? 'Eligible' : 'Hold',
      'reason': decision,
      'code': code,
    },
  );
  // Dependent drafts are checked from their saved lot revisions on read and on commit.
  return {
    'resource_id': code,
    'revision': revision,
    'status': decision,
    'next_action': eligible ? 'eligible' : 'manual_review',
  };
}

import 'dart:convert';
import 'dart:math';
import 'package:serverpod/serverpod.dart';
import 'market.dart';
import 'api.dart';

const categories = [
  'Reuse hotspot',
  'Overflowing bin',
  'Dumping',
  'Battery',
  'Biomedical',
  'E-waste',
  'Hazardous',
];
const workflow = {
  'verify': ['Queued', 'Reported'],
  'send': ['Sent', 'Queued'],
  'follow': ['Follow-up', 'Sent'],
  'ack': ['Acknowledged', 'Follow-up'],
  'close': ['Closed', 'Acknowledged'],
  'reopenCase': ['Follow-up', 'Closed'],
};

Future<void> grant(
  Query q,
  String person,
  String code,
  String cell,
  String rule,
) async {
  await q('SELECT pg_advisory_xact_lock(hashtextextended(@key,10))', {
    'key': 'awards',
  });
  final counts = (await q(
    """SELECT
 COALESCE(sum(delta) FILTER(WHERE person=@person AND created>now()-interval '1 day'),0)::bigint,
 COALESCE(sum(delta) FILTER(WHERE person=@person),0)::bigint,
 COALESCE(sum(delta) FILTER(WHERE cell=@cell AND created>now()-interval '1 day'),0)::bigint
 FROM t2t_points WHERE delta>0 AND created>now()-interval '7 days'""",
    {'person': person, 'cell': cell},
  )).single;
  final daily = counts[0] as int,
      weekly = counts[1] as int,
      local = counts[2] as int;
  final amount = [
    daily == 0 ? 10 : 5,
    20 - daily,
    60 - weekly,
    30 - local,
  ].reduce(min);
  if (amount <= 0) return;
  await q(
    """INSERT INTO t2t_points(person,delta,rule,source,cell,state,created)
 VALUES(@person,@amount,@rule,@code,@cell,'Vested',now()) ON CONFLICT(rule,source) DO NOTHING""",
    {
      'person': person,
      'amount': amount,
      'rule': rule,
      'code': code,
      'cell': cell,
    },
  );
}

Future<Json> report(Query q, Json b, Json who) async {
  final actor = who['person'], category = b['category'], area = b['area'];
  if (!who['role'].startsWith('resident')) throw Refusal(404, 'unavailable');
  if (!categories.contains(category) ||
      !areas.contains(area) ||
      b['attest'] != true)
    throw Refusal(422, 'invalid_report');
  await q('SELECT pg_advisory_xact_lock(hashtextextended(@key,20))', {
    'key': category,
  });
  final match = await q(
    """SELECT i.code,i.revision FROM t2t_incident i
 JOIN t2t_area a ON i.cell=a.cell JOIN t2t_area b ON b.label=@area
 WHERE i.category=@category AND i.opened>now()-interval '48 hours' AND i.state NOT IN ('Closed','Overturned')
 AND ST_DWithin(ST_SetSRID(ST_MakePoint(a."longitudeE6"/1e6,a."latitudeE6"/1e6),4326)::geography,
 ST_SetSRID(ST_MakePoint(b."longitudeE6"/1e6,b."latitudeE6"/1e6),4326)::geography,750)
 ORDER BY i.opened LIMIT 1 FOR UPDATE OF i""",
    {'area': area, 'category': category},
  );
  final code = match.isEmpty ? uuid.v4() : match.single[0];
  if (match.isEmpty) {
    await q(
      """INSERT INTO t2t_incident(code,cell,area,category,state,route,evidence,opened,updated,revision)
 SELECT @code,cell,label,@category,'Reported',@route,'{}',now(),now(),1 FROM t2t_area WHERE label=@area""",
      {
        'code': code,
        'area': area,
        'category': category,
        'route': gate(category) == 'Route to specialist'
            ? 'Specialist'
            : 'Pending',
      },
    );
  }
  await q(
    'INSERT INTO t2t_report(code,actor,created) VALUES(@code,@actor,now()) ON CONFLICT(code,actor) DO NOTHING',
    {'code': code, 'actor': actor},
  );
  return {
    'resource_id': code,
    'revision': match.isEmpty ? 1 : match.single[1],
    'status': match.isEmpty ? 'Reported' : 'Linked',
    'next_action': 'track',
  };
}

Future<Json> changeCase(Query q, Json b, Json who) async {
  final code = b['code'], action = b['action'], role = who['role'];
  if (code is! String || b['revision'] is! int) throw Refusal(422, 'input');
  if (role != 'caseDesk' && action != 'confirmClosure')
    throw Refusal(404, 'unavailable');
  final rows = await q(
    """SELECT i.state,i.route,i.revision,i.category,i.cell,i.evidence,
 (SELECT actor FROM t2t_report WHERE code=i.code ORDER BY id LIMIT 1)
 FROM t2t_incident i WHERE i.code=@code FOR UPDATE""",
    {'code': code},
  );
  if (rows.isEmpty) throw Refusal(404, 'unavailable');
  final r = rows.single;
  if (action == 'confirmClosure' && who['person'] != r[6])
    throw Refusal(404, 'unavailable');
  if (r[2] != b['revision']) throw Refusal(409, 'stale');
  final Json evidence = jsonDecode(r[5]);
  String state = r[0], route = r[1];
  if (action == 'overturn' || action == 'reopenCase') {
    if (state == 'Overturned' || (action == 'reopenCase' && state != 'Closed'))
      throw Refusal(409, 'invalid_transition');
    await q(
      """INSERT INTO t2t_points(person,delta,rule,source,cell,state,reversal,created)
 SELECT person,-delta,'reverse-'||rule,source,cell,'Reversed',rule,now() FROM t2t_points WHERE source=@code AND delta>0 AND (rule='closure-v1' OR @all::boolean)
 ON CONFLICT(rule,source) DO NOTHING""",
      {'code': code, 'all': action == 'overturn'},
    );
    state = action == 'overturn' ? 'Overturned' : 'Follow-up';
    evidence.remove('receipt');
  } else if (action == 'confirmClosure') {
    if (state != 'Closed' ||
        route == 'Specialist' ||
        evidence['confirmed'] == true)
      throw Refusal(409, 'not_eligible');
    evidence['confirmed'] = true;
    await grant(q, r[6], code, r[4], 'closure-v1');
  } else {
    final transition = workflow[action];
    if (transition == null || transition[1] != state)
      throw Refusal(409, 'invalid_transition');
    state = transition.first;
    if (action == 'verify') {
      if (r[6] == who['person']) throw Refusal(404, 'unavailable');
      route = gate(r[3]) == 'Route to specialist'
          ? 'Specialist'
          : b['route'] == 'Authorised collector' && r[3] == 'Reuse hotspot'
          ? 'Authorised collector'
          : 'Municipal';
      if (route != 'Specialist')
        await grant(q, r[6], code, r[4], 'verified-report-v1');
    }
    if (action == 'ack' || action == 'close') {
      if (b['evidence'] is! String || b['evidence'].trim().length < 4)
        throw Refusal(422, 'evidence_required');
      evidence[action == 'ack' ? 'receipt' : 'closure'] = b['evidence'];
    }
  }
  evidence['lastActor'] = who['person'];
  await q(
    'UPDATE t2t_incident SET state=@state,route=@route,evidence=@data,updated=now(),revision=revision+1 WHERE code=@code',
    {
      'code': code,
      'state': state,
      'route': route,
      'data': jsonEncode(evidence),
    },
  );
  return {
    'resource_id': code,
    'revision': r[2] + 1,
    'status': state,
    'next_action': 'track',
  };
}

Future<Response> civicView(Session s, Json who) async {
  final user = who['person'];
  final rows = await s.db.unsafeQuery(
    """SELECT i.code,i.category,i.area,i.state,i.route,i.revision,
 (SELECT count(*) FROM t2t_report WHERE code=i.code),i.evidence,
 (SELECT actor FROM t2t_report WHERE code=i.code ORDER BY id LIMIT 1)=@user
 FROM t2t_incident i WHERE @desk::boolean OR EXISTS(SELECT 1 FROM t2t_report WHERE code=i.code AND actor=@user)
 ORDER BY i.updated DESC LIMIT 100""",
    parameters: QueryParameters.named({
      'user': user,
      'desk': who['role'] == 'caseDesk',
    }),
  );
  final history = await s.db.unsafeQuery(
    'SELECT delta,rule,state,created FROM t2t_points WHERE person=@person ORDER BY id DESC',
    parameters: QueryParameters.named({'person': user}),
  );
  final cells = await s.db.unsafeQuery(
    """SELECT i.cell,i.area,count(distinct i.code),max(i.updated),least(100,COALESCE((SELECT sum(delta) FROM t2t_points WHERE cell=i.cell),0)::bigint)
 FROM t2t_incident i JOIN t2t_report r ON r.code=i.code WHERE i.route='Authorised collector'
 AND i.category='Reuse hotspot' AND i.state NOT IN ('Reported','Overturned','Closed')
 AND i.updated>now()-interval '7 days'
 GROUP BY i.cell,i.area HAVING count(distinct r.actor)>=3 ORDER BY 5 DESC,i.cell LIMIT 10""",
  );
  return reply(200, {
    'cases': rows
        .map(
          (r) => {
            'code': r[0],
            'category': r[1],
            'area': r[2],
            'state': r[3],
            'route': r[4],
            'revision': r[5],
            'reports': r[6],
            'confirmed': jsonDecode(r[7])['confirmed'] == true,
            'first': r[8],
          },
        )
        .toList(),
    'points': history.fold<int>(0, (sum, r) => sum + (r[0] as int)),
    'history': history
        .map((r) => {'delta': r[0], 'rule': r[1], 'state': r[2]})
        .toList(),
    'cells': cells
        .map(
          (r) => {
            'cell': r[0],
            'area': r[1],
            'count': r[2],
            'updated': (r[3] as DateTime).toUtc().toIso8601String(),
            'score': r[4],
          },
        )
        .toList(),
  });
}

import 'dart:convert';
import 'dart:math';
import 'package:serverpod/serverpod.dart';
import 'api.dart';
import 'market.dart';
import 'quality.dart';

const opsRoles = ['admin', 'finance', 'inspector', 'caseDesk'];
const exportScopes = ['events', 'ledger', 'cases', 'assessments'];

/// Neutralizes CSV formula injection and escapes quotes per RFC 4180.
String csvCell(Object? raw) {
  final text = (raw ?? '').toString();
  final safe =
      text.isNotEmpty &&
          (text.startsWith('=') ||
              text.startsWith('+') ||
              text.startsWith('-') ||
              text.startsWith('@') ||
              text.startsWith('\t') ||
              text.startsWith('\r'))
      ? "'$text"
      : text;
  if (safe.contains(',') ||
      safe.contains('"') ||
      safe.contains('\n') ||
      safe.contains('\r')) {
    return '"${safe.replaceAll('"', '""')}"';
  }
  return safe;
}

String toCsv(List<String> columns, List<List<Object?>> rows) {
  final buffer = StringBuffer()..writeln(columns.map(csvCell).join(','));
  for (final row in rows) {
    buffer.writeln(row.map(csvCell).join(','));
  }
  return buffer.toString();
}

int percentileMs(List<int> samples, double p) {
  if (samples.isEmpty) return 0;
  final sorted = List<int>.from(samples)..sort();
  final index = ((sorted.length - 1) * p).ceil().clamp(0, sorted.length - 1);
  return sorted[index];
}

/// Rolling in-memory redacted latency tracker (never stores tokens, GPS or PII).
class Telemetry {
  static const int _cap = 200;
  final Map<String, List<int>> _latencies = {};
  final Map<String, int> _counts = {};
  final Map<String, int> _errors = {};

  void record(String route, int durationMs, int status) {
    final list = _latencies.putIfAbsent(route, () => []);
    list.add(durationMs < 0 ? 0 : durationMs);
    if (list.length > _cap) list.removeAt(0);
    _counts[route] = (_counts[route] ?? 0) + 1;
    if (status >= 400) _errors[route] = (_errors[route] ?? 0) + 1;
  }

  List<Json> snapshot() {
    final routes = _counts.keys.toList()..sort();
    return routes
        .map(
          (route) => {
            'route': route,
            'count': _counts[route] ?? 0,
            'errors': _errors[route] ?? 0,
            'p95Ms': percentileMs(_latencies[route] ?? const [], 0.95),
            'targetMs': route == 'plan' ? 2000 : 500,
          },
        )
        .toList();
  }
}

final telemetry = Telemetry();

bool exportAllowed(String role, String scope) {
  if (!exportScopes.contains(scope)) return false;
  if (role == 'admin' || role == 'finance') return true;
  return switch (scope) {
    'cases' => role == 'caseDesk' || role.startsWith('resident'),
    'assessments' =>
      role == 'inspector' || role == 'producer' || role.startsWith('seller'),
    'ledger' =>
      role == 'buyer' ||
          role == 'buyer2' ||
          role == 'producer' ||
          role.startsWith('seller'),
    'events' => false,
    _ => false,
  };
}

Json evaluateCheck({
  required String id,
  required String label,
  required int violations,
  required String detail,
}) => {
  'id': id,
  'label': label,
  'status': violations == 0 ? 'PASS' : 'ALERT',
  'violations': violations,
  'detail': detail,
};

Json summarizeReconciliation(List<Json> checks) {
  final alerts = checks.where((c) => c['status'] == 'ALERT').length;
  return {
    'status': alerts == 0 ? 'OK' : 'PAUSED',
    'alertCount': alerts,
    'checks': checks,
    'dispatchPaused': alerts > 0,
  };
}

List<Json> launchGates({required bool demoLocked}) => [
  {
    'id': 'local-ops',
    'owner': 'Local operations',
    'status': 'LOCKED',
    'evidenceRequired':
        'Local body, collector mandate, site obligations, receiving facility scope, fallback, worker training and current route documents.',
    'disabledUntilApproved':
        'Automatic public submissions, real pickups and restricted streams.',
  },
  {
    'id': 'compliance',
    'owner': 'Compliance lead',
    'status': 'LOCKED',
    'evidenceRequired':
        '2026 solid waste framework, source separation, bulk-generator status, specialist rules and dated evidence register.',
    'disabledUntilApproved':
        'Any new material scope. Biomedical and hazardous material remain outside the general exchange.',
  },
  {
    'id': 'finance-counsel',
    'owner': 'Finance and counsel',
    'status': 'LOCKED',
    'evidenceRequired':
        'Commercial weighing, tax, invoices, transport documents, returns, payment provider scope and liability for rejected material.',
    'disabledUntilApproved':
        'Money movement, deposits, financed leases and cash-equivalent points.',
  },
  {
    'id': 'privacy-security',
    'owner': 'Privacy and security',
    'status': 'LOCKED',
    'evidenceRequired':
        'Roles, notice, permissions, retention, deletion, reporting obligations, vendor terms, incident plan and backup restoration.',
    'disabledUntilApproved':
        'Real identities, location history, external AI processing and unrestricted public maps.',
  },
  {
    'id': 'product-owner',
    'owner': 'Product owner',
    'status': 'LOCKED',
    'evidenceRequired':
        'Observed actual stops, cost and time comparison with existing collectors, verified downstream evidence and stop conditions.',
    'disabledUntilApproved':
        'Public claims about emissions, diversion, earnings, legal compliance or recovery forecasts.',
  },
  {
    'id': 'runtime-guard',
    'owner': 'Platform guard',
    'status': demoLocked ? 'ENFORCED' : 'ALERT',
    'evidenceRequired':
        'Demo mode refused outside local development/test; live identity provider required before production startup.',
    'disabledUntilApproved': 'Live production traffic.',
  },
];

List<Json> buildMetricDictionary(String refreshedAt) => [
  {
    'id': 'producer_free_kg',
    'view': 'Producer',
    'label': 'Free, held and committed stock',
    'window': 'Live snapshot',
    'denominator': 'Confirmed eligible lot grams',
    'owner': 'Producer site lead',
    'refreshedAt': refreshedAt,
  },
  {
    'id': 'buyer_fill_bp',
    'view': 'Buyer',
    'label': 'Order fill rate',
    'window': 'All recorded receipts',
    'denominator': 'Requested target grams (original demand counted once)',
    'owner': 'Buyer procurement lead',
    'refreshedAt': refreshedAt,
  },
  {
    'id': 'buyer_landed_paise',
    'view': 'Buyer',
    'label': 'Landed cost per accepted kg',
    'window': 'All received orders',
    'denominator': 'Accepted grams (dividing paise × 1000)',
    'owner': 'Finance & buyer',
    'refreshedAt': refreshedAt,
  },
  {
    'id': 'two_sided_wilson',
    'view': 'Two-sided history',
    'label': 'Eligible handover success (95% Wilson CI)',
    'window': 'All verified receipts (open disputes excluded)',
    'denominator': 'Verified receipt attempts (n >= 10 before rate tier)',
    'owner': 'Quality & operations',
    'refreshedAt': refreshedAt,
  },
  {
    'id': 'community_cells',
    'view': 'Community',
    'label': 'Coarse zone supply & incident aggregates',
    'window': 'Last 7 days (incidents) / live eligible stock',
    'denominator': 'Minimum 3 distinct organisations or reporters per H3 cell',
    'owner': 'Case desk',
    'refreshedAt': refreshedAt,
  },
  {
    'id': 'operator_coverage_bp',
    'view': 'Operator',
    'label': 'Recovery evidence coverage',
    'window': 'All received trips',
    'denominator': 'Accepted grams with verified output or residue proof',
    'owner': 'Operations & QA',
    'refreshedAt': refreshedAt,
  },
];

Future<List<Json>> runReconciliation(Query q) async {
  final negStock =
      (await q(
        '''SELECT count(*)::bigint FROM t2t_listing
 WHERE grams - held - committed < 0 OR held < 0 OR committed < 0''',
        {},
      )).single[0]
          as int;

  final negCap =
      (await q(
        'SELECT count(*)::bigint FROM t2t_capacity WHERE available < 0',
        {},
      )).single[0]
          as int;

  final holdMismatch =
      (await q(
        '''WITH active AS (
 SELECT lot, COALESCE(sum(grams), 0)::bigint AS held
 FROM t2t_allocation WHERE state IN ('Held','In transit','Inspection')
 GROUP BY lot
)
SELECT count(*)::bigint FROM t2t_listing l
LEFT JOIN active a ON a.lot = l.code
WHERE l.direction='offer' AND l.held <> COALESCE(a.held, 0)''',
        {},
      )).single[0]
          as int;

  final dupPayable =
      (await q(
        '''SELECT count(*)::bigint FROM (
 SELECT plan, lot FROM t2t_ledger
 WHERE account='payable'
 GROUP BY plan, lot HAVING count(*) > 1
) dup''',
        {},
      )).single[0]
          as int;

  final tripRows = await q(
    '''SELECT t.evidence, p.terms FROM t2t_trip t
 JOIN t2t_plan p ON p.code=t.plan WHERE t.state='Received' ''',
    {},
  );
  int massViolations = 0;
  for (final r in tripRows) {
    final Json data = jsonDecode(r[0]);
    final Json terms = jsonDecode(r[1]);
    final int grams = (terms['grams'] as int?) ?? 0;
    final int accepted = (data['accepted'] as int?) ?? 0;
    final int pending = (data['pending'] as int?) ?? 0;
    final int rejected = (data['details'] is List)
        ? (data['details'] as List).fold<int>(
            0,
            (s, d) => s + (((d as Map)['rejected'] as int?) ?? 0),
          )
        : 0;
    final int output = (data['output'] as int?) ?? 0;
    final int residue = (data['residue'] as int?) ?? 0;
    final int unproven = (data['unproven'] as int?) ?? accepted;
    if (accepted + rejected != grams ||
        pending > rejected ||
        output + residue + unproven != accepted) {
      massViolations++;
    }
  }

  return [
    evaluateCheck(
      id: 'negative_stock',
      label: 'No negative stock or held balance',
      violations: negStock,
      detail: negStock == 0
          ? 'All listing balances non-negative'
          : '$negStock listing row(s) violated balance invariant',
    ),
    evaluateCheck(
      id: 'negative_capacity',
      label: 'No negative route capacity',
      violations: negCap,
      detail: negCap == 0
          ? 'All route capacities non-negative'
          : '$negCap route(s) below zero capacity',
    ),
    evaluateCheck(
      id: 'hold_mismatch',
      label: 'Offer holds match active allocations',
      violations: holdMismatch,
      detail: holdMismatch == 0
          ? 'Every offer hold equals sum of active allocations'
          : '$holdMismatch offer(s) diverge from allocation ledger',
    ),
    evaluateCheck(
      id: 'trip_mass_balance',
      label: 'Received trip mass reconciles',
      violations: massViolations,
      detail: massViolations == 0
          ? '${tripRows.length} received trip(s) reconcile exactly'
          : '$massViolations received trip(s) have unexplained mass',
    ),
    evaluateCheck(
      id: 'duplicate_payable',
      label: 'No duplicate payable entries',
      violations: dupPayable,
      detail: dupPayable == 0
          ? 'At most one payable ledger line per plan and lot'
          : '$dupPayable duplicate payable pair(s) detected',
    ),
  ];
}

Future<Response> opsView(Session session, Json who) async {
  if (!opsRoles.contains(who['role'])) return error(404, 'unavailable');
  Future<DatabaseResult> q(String sql, Json args) =>
      session.db.unsafeQuery(sql, parameters: QueryParameters.named(args));
  final checks = await runReconciliation(q);
  final reconciliation = summarizeReconciliation(checks);

  final outboxSummary = (await q(
    '''SELECT
 count(*) FILTER (WHERE o."sentAt" IS NULL)::bigint,
 count(*) FILTER (WHERE o."sentAt" IS NOT NULL)::bigint,
 count(*) FILTER (WHERE o."sentAt" IS NULL AND e."createdAt" < now() - interval '300 seconds')::bigint,
 COALESCE(EXTRACT(EPOCH FROM (now() - min(e."createdAt") FILTER (WHERE o."sentAt" IS NULL)))::bigint, 0)
FROM t2t_outbox o JOIN t2t_event e USING ("eventKey")''',
    {},
  )).single;

  final recentOutbox = await q(
    '''SELECT o."eventKey", e.action, e."createdAt", o."sentAt", o.revision,
 EXTRACT(EPOCH FROM (COALESCE(o."sentAt", now()) - e."createdAt"))::bigint
FROM t2t_outbox o JOIN t2t_event e USING ("eventKey")
ORDER BY o.id DESC LIMIT 25''',
    {},
  );

  final caseBacklog = (await q(
    '''SELECT count(*) FILTER (WHERE state NOT IN ('Closed','Overturned'))::bigint,
 count(*) FILTER (WHERE state='Follow-up')::bigint,
 count(*) FILTER (WHERE route='Specialist' AND state NOT IN ('Closed','Overturned'))::bigint
FROM t2t_incident''',
    {},
  )).single;

  return reply(200, {
    'demoMode': true,
    'liveMode': 'blocked',
    'refreshedAt': DateTime.timestamp().toIso8601String(),
    'reconciliation': reconciliation,
    'latency': telemetry.snapshot(),
    'outbox': {
      'pending': outboxSummary[0],
      'sent': outboxSummary[1],
      'stale': outboxSummary[2],
      'oldestPendingSeconds': outboxSummary[3],
      'items': recentOutbox
          .map(
            (r) => {
              'eventKey': r[0],
              'action': r[1],
              'createdAt': (r[2] as DateTime).toUtc().toIso8601String(),
              'sentAt': r[3] == null
                  ? null
                  : (r[3] as DateTime).toUtc().toIso8601String(),
              'revision': r[4],
              'ageSeconds': max(0, r[5] as int),
              'status': r[3] != null
                  ? 'Delivered (local)'
                  : (r[5] as int) > 300
                  ? 'Stale pending'
                  : 'Pending',
            },
          )
          .toList(),
    },
    'cases': {
      'open': caseBacklog[0],
      'followUp': caseBacklog[1],
      'specialistOpen': caseBacklog[2],
    },
  });
}

Future<Json> retryOutbox(Query q, Json b, Json who) async {
  if (!['admin', 'finance'].contains(who['role'])) {
    throw Refusal(404, 'unavailable');
  }
  final pending = await q(
    '''WITH batch AS (
 SELECT o.id FROM t2t_outbox o
 JOIN t2t_event e USING ("eventKey")
 WHERE o."sentAt" IS NULL AND e.action='session.created'
 ORDER BY o.id LIMIT 50 FOR UPDATE OF o SKIP LOCKED
)
UPDATE t2t_outbox o SET "sentAt"=now(), revision=revision+1
FROM batch WHERE o.id=batch.id
RETURNING pg_notify('t2t_session_audit', o."eventKey"), o."eventKey"''',
    {},
  );
  return {
    'resource_id': 'outbox-retry',
    'revision': pending.length + 1,
    'status': pending.isEmpty ? 'no_eligible_pending' : 'retried_local',
    'next_action': 'ops',
  };
}

Future<Response> metricsView(Session session, Json who) async {
  Future<DatabaseResult> q(String sql, Json args) =>
      session.db.unsafeQuery(sql, parameters: QueryParameters.named(args));
  final org = who['organisation'] as String;
  final role = who['role'] as String;
  final nowIso = DateTime.timestamp().toIso8601String();
  final privileged = opsRoles.contains(role);

  // Producer stock summary (own org or all for ops)
  final stock = (await q(
    '''SELECT
 COALESCE(sum(grams - held - committed), 0)::bigint,
 COALESCE(sum(held), 0)::bigint,
 COALESCE(sum(committed), 0)::bigint,
 count(*)::bigint
FROM t2t_listing
WHERE direction='offer' AND state<>'Block' AND (owner=@org OR @all::boolean)''',
    {'org': org, 'all': privileged},
  )).single;

  // Payable summary (own org or all for ops)
  final payableRow = (await q(
    '''SELECT COALESCE(sum(l.amount), 0)::bigint, count(*)::bigint
FROM t2t_ledger l
JOIN t2t_listing s ON s.code=l.lot
WHERE l.account='payable' AND (s.owner=@org OR @all::boolean)''',
    {'org': org, 'all': privileged},
  )).single;

  // Buyer demand accounting partition (own org or all for ops)
  final demandTotals = (await q(
    '''SELECT
 COALESCE(sum(grams), 0)::bigint,
 COALESCE(sum(grams - held - committed), 0)::bigint,
 COALESCE(sum(held), 0)::bigint,
 COALESCE(sum(committed), 0)::bigint,
 count(*)::bigint
FROM t2t_listing
WHERE direction='request' AND (owner=@org OR @all::boolean)''',
    {'org': org, 'all': privileged},
  )).single;

  final tripScope = (await q(
    '''SELECT t.evidence, p.terms FROM t2t_trip t
 JOIN t2t_plan p ON p.code=t.plan
 WHERE t.state='Received' AND (t.buyer=@org OR @all::boolean)''',
    {'org': org, 'all': privileged},
  ));
  int acceptedG = 0,
      pendingDecisionG = 0,
      closedUnfilledG = 0,
      outputG = 0,
      residueG = 0,
      unprovenG = 0,
      payablePaise = 0,
      receivedTrips = tripScope.length;
  for (final r in tripScope) {
    final Json data = jsonDecode(r[0]);
    final int acc = (data['accepted'] as int?) ?? 0;
    final int pend = (data['pending'] as int?) ?? 0;
    final int rej = (data['details'] is List)
        ? (data['details'] as List).fold<int>(
            0,
            (s, d) => s + (((d as Map)['rejected'] as int?) ?? 0),
          )
        : 0;
    acceptedG += acc;
    pendingDecisionG += pend;
    if (data['replacement'] == null && pend == 0 && rej > 0) {
      closedUnfilledG += rej;
    }
    outputG += (data['output'] as int?) ?? 0;
    residueG += (data['residue'] as int?) ?? 0;
    unprovenG += (data['unproven'] as int?) ?? acc;
    payablePaise += (data['payable'] as int?) ?? 0;
  }

  final totalTarget = demandTotals[0] as int;
  final openG = demandTotals[1] as int;
  final heldG = demandTotals[2] as int;

  // Two-sided verified history (Wilson 95% interval, excludes open disputes)
  final historyRows = await q(
    '''SELECT rejected, receiver, assessed FROM t2t_assessment
 WHERE outcome='Verified' AND receiver IS NOT NULL
 AND (supplier=@org OR @all::boolean)
 ORDER BY recorded DESC, id DESC LIMIT 200''',
    {'org': org, 'all': privileged},
  );
  final historyFlags = historyRows
      .map((r) => r[0] == 0 && r[1] == r[2])
      .toList();
  final twoSided = profile(historyFlags);

  // Community coarse zones (>= 3 distinct organisations/reporters)
  final supplyCells = await q(
    '''SELECT a.cell, l.area, count(distinct l.owner)::bigint,
 COALESCE(sum(l.grams - l.held - l.committed), 0)::bigint
FROM t2t_listing l JOIN t2t_area a ON a.label=l.area
WHERE l.direction='offer' AND l.state='Eligible'
GROUP BY a.cell, l.area HAVING count(distinct l.owner) >= 3
ORDER BY 4 DESC, a.cell LIMIT 10''',
    {},
  );
  final incidentCells = await q(
    '''SELECT i.cell, i.area, count(distinct i.code)::bigint, count(distinct r.actor)::bigint
FROM t2t_incident i JOIN t2t_report r ON r.code=i.code
WHERE i.state NOT IN ('Overturned') AND i.updated > now() - interval '7 days'
GROUP BY i.cell, i.area HAVING count(distinct r.actor) >= 3
ORDER BY 3 DESC, i.cell LIMIT 10''',
    {},
  );

  // Case resolution counts
  final caseStats = (await q(
    '''SELECT count(*)::bigint,
 count(*) FILTER (WHERE state='Closed')::bigint,
 count(*) FILTER (WHERE state NOT IN ('Closed','Overturned'))::bigint
FROM t2t_incident''',
    {},
  )).single;

  final coveredG = outputG + residueG;
  final checks = privileged ? await runReconciliation(q) : const <Json>[];
  final recon = privileged ? summarizeReconciliation(checks) : null;

  return reply(200, {
    'refreshedAt': nowIso,
    'scope': privileged ? 'pilot-wide (ops)' : org,
    'producer': {
      'freeGrams': stock[0],
      'heldGrams': stock[1],
      'committedGrams': stock[2],
      'listingCount': stock[3],
      'payablePaise': payableRow[0],
      'payableLines': payableRow[1],
      'status': (stock[3] as int) == 0 ? 'Insufficient history' : 'Recorded',
    },
    'buyer': {
      'requestedGrams': totalTarget,
      'openGrams': openG,
      'heldGrams': heldG,
      'acceptedGrams': acceptedG,
      'awaitingDecisionGrams': pendingDecisionG,
      'closedUnfilledGrams': closedUnfilledG,
      'fillBp': totalTarget == 0 ? null : acceptedG * 10000 ~/ totalTarget,
      'landedPaisePerKg': acceptedG == 0
          ? null
          : (payablePaise * 1000 + acceptedG ~/ 2) ~/ acceptedG,
      'receivedTrips': receivedTrips,
      'status': totalTarget == 0 ? 'Insufficient history' : 'Recorded',
    },
    'twoSided': twoSided,
    'community': {
      'supplyZones': supplyCells
          .map(
            (r) => {
              'cell': r[0],
              'area': r[1],
              'organisations': r[2],
              'availableGrams': r[3],
            },
          )
          .toList(),
      'incidentZones': incidentCells
          .map(
            (r) => {
              'cell': r[0],
              'area': r[1],
              'incidents': r[2],
              'reporters': r[3],
            },
          )
          .toList(),
    },
    'operator': {
      'acceptedGrams': acceptedG,
      'outputGrams': outputG,
      'residueGrams': residueG,
      'unprovenGrams': unprovenG,
      'coverageBp': acceptedG == 0 ? null : coveredG * 10000 ~/ acceptedG,
      'yieldBp': coveredG == 0 ? null : outputG * 10000 ~/ coveredG,
      'casesTotal': caseStats[0],
      'casesClosed': caseStats[1],
      'casesOpen': caseStats[2],
      'reconciliationStatus': recon?['status'] ?? 'Restricted',
    },
    'dictionary': buildMetricDictionary(nowIso),
  });
}

Future<Response> exportView(Session session, Request req, Json who) async {
  final p = req.url.queryParameters;
  final scope = p['scope'] ?? 'ledger';
  final format = p['format'] ?? 'json';
  final role = who['role'] as String;
  final org = who['organisation'] as String;
  final person = who['person'] as String;
  if (!['json', 'csv'].contains(format)) return error(422, 'invalid_format');
  if (!exportAllowed(role, scope)) return error(404, 'unavailable');

  final all = role == 'admin' || role == 'finance';
  Future<DatabaseResult> q(String sql, Json args) =>
      session.db.unsafeQuery(sql, parameters: QueryParameters.named(args));

  List<String> columns;
  List<List<Object?>> rows;

  switch (scope) {
    case 'events':
      columns = ['eventKey', 'action', 'createdAt', 'sentAt'];
      final res = await q(
        '''SELECT e."eventKey", e.action, e."createdAt", o."sentAt"
 FROM t2t_event e LEFT JOIN t2t_outbox o USING ("eventKey")
 ORDER BY e.id DESC LIMIT 200''',
        {},
      );
      rows = res
          .map(
            (r) => [
              r[0],
              r[1],
              (r[2] as DateTime).toUtc().toIso8601String(),
              r[3] == null ? '' : (r[3] as DateTime).toUtc().toIso8601String(),
            ],
          )
          .toList();
    case 'ledger':
      columns = [
        'plan',
        'lot',
        'account',
        'unit',
        'amount',
        'source',
        'createdAt',
      ];
      final res = await q(
        '''SELECT l.plan, l.lot, l.account, l.unit, l.amount, l.source, l."createdAt"
 FROM t2t_ledger l
 LEFT JOIN t2t_listing s ON s.code=l.lot
 LEFT JOIN t2t_plan p ON p.code=l.plan
 WHERE @all::boolean OR s.owner=@org OR p.owner=@org
 ORDER BY l.id DESC LIMIT 500''',
        {'all': all, 'org': org},
      );
      rows = res
          .map(
            (r) => [
              r[0],
              r[1],
              r[2],
              r[3],
              r[4],
              r[5],
              (r[6] as DateTime).toUtc().toIso8601String(),
            ],
          )
          .toList();
    case 'cases':
      columns = ['code', 'category', 'area', 'state', 'route', 'revision'];
      final desk = all || role == 'caseDesk';
      final res = await q(
        '''SELECT i.code, i.category, i.area, i.state, i.route, i.revision
 FROM t2t_incident i
 WHERE @desk::boolean OR EXISTS (SELECT 1 FROM t2t_report r WHERE r.code=i.code AND r.actor=@person)
 ORDER BY i.updated DESC LIMIT 200''',
        {'desk': desk, 'person': person},
      );
      rows = res.map((r) => [r[0], r[1], r[2], r[3], r[4], r[5]]).toList();
    case 'assessments':
      columns = [
        'lot',
        'form',
        'spec',
        'revision',
        'declared',
        'assessed',
        'receiver',
        'outcome',
        'rejected',
        'grams',
        'recorded',
      ];
      final inspect = all || role == 'inspector';
      final res = await q(
        '''SELECT lot, form, spec, revision, declared, assessed, receiver, outcome, rejected, grams, recorded
 FROM t2t_assessment
 WHERE @inspect::boolean OR supplier=@org
 ORDER BY recorded DESC, id DESC LIMIT 200''',
        {'inspect': inspect, 'org': org},
      );
      rows = res
          .map(
            (r) => [
              r[0],
              r[1],
              r[2],
              r[3],
              r[4],
              r[5],
              r[6] ?? '',
              r[7],
              r[8],
              r[9],
              (r[10] as DateTime).toUtc().toIso8601String(),
            ],
          )
          .toList();
    default:
      return error(404, 'unavailable');
  }

  final filename = 't2t-export-$scope.$format';
  if (format == 'csv') {
    return Response(
      200,
      headers: Headers.fromMap({
        'cache-control': ['no-store'],
        'content-disposition': ['attachment; filename="$filename"'],
        'x-content-type-options': ['nosniff'],
      }),
      body: Body.fromString(
        toCsv(columns, rows),
        mimeType: MimeType('text', 'csv'),
      ),
    );
  }
  final objects = rows
      .map((r) => {for (var i = 0; i < columns.length; i++) columns[i]: r[i]})
      .toList();
  return Response(
    200,
    headers: Headers.fromMap({
      'cache-control': ['no-store'],
      'content-disposition': ['attachment; filename="$filename"'],
      'x-content-type-options': ['nosniff'],
    }),
    body: Body.fromString(
      jsonEncode({
        'scope': scope,
        'demoMode': true,
        'redacted': true,
        'exportedAt': DateTime.timestamp().toIso8601String(),
        'count': objects.length,
        'rows': objects,
      }),
      mimeType: MimeType.json,
    ),
  );
}

Response launchView(Json who) {
  return reply(200, {
    'demoMode': true,
    'liveMode': 'blocked',
    'checkedBy': who['role'],
    'checkedAt': DateTime.timestamp().toIso8601String(),
    'gates': launchGates(demoLocked: true),
  });
}

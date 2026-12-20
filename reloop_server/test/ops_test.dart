import 'package:t2t_server/src/ops.dart';
import 'package:test/test.dart';

void main() {
  test('csvCell neutralizes formula injection and escapes RFC 4180', () {
    expect(csvCell('=SUM(A1)'), "'=SUM(A1)");
    expect(csvCell('+cmd'), "'+cmd");
    expect(csvCell('-10'), "'-10");
    expect(csvCell('@eval'), "'@eval");
    expect(csvCell('a,b'), '"a,b"');
    expect(csvCell('say "hi"'), '"say ""hi"""');
    expect(csvCell(null), '');
    expect(toCsv(['h'], [['=1'], ['ok']]), "h\n'=1\nok\n");
  });

  test('percentileMs computes p95 accurately and handles empty lists', () {
    expect(percentileMs([], 0.95), 0);
    expect(percentileMs([42], 0.95), 42);
    final samples = List.generate(20, (i) => (i + 1) * 10);
    expect(percentileMs(samples, 0.95), 200);
  });

  test('exportAllowed enforces role and scope boundaries', () {
    expect(exportAllowed('admin', 'events'), true);
    expect(exportAllowed('finance', 'ledger'), true);
    expect(exportAllowed('buyer', 'events'), false);
    expect(exportAllowed('buyer', 'ledger'), true);
    expect(exportAllowed('buyer', 'cases'), false);
    expect(exportAllowed('resident', 'cases'), true);
    expect(exportAllowed('resident', 'assessments'), false);
    expect(exportAllowed('inspector', 'assessments'), true);
    expect(exportAllowed('driver', 'ledger'), false);
    expect(exportAllowed('admin', 'secrets'), false);
  });

  test('summarizeReconciliation pauses dispatch on any alert', () {
    final ok = summarizeReconciliation([
      evaluateCheck(id: 'a', label: 'A', violations: 0, detail: 'ok'),
    ]);
    expect(ok['status'], 'OK');
    expect(ok['dispatchPaused'], false);

    final bad = summarizeReconciliation([
      evaluateCheck(id: 'a', label: 'A', violations: 0, detail: 'ok'),
      evaluateCheck(id: 'b', label: 'B', violations: 2, detail: 'bad'),
    ]);
    expect(bad['status'], 'PAUSED');
    expect(bad['alertCount'], 1);
    expect(bad['dispatchPaused'], true);
  });

  test('launchGates keep live pilot gates locked and runtime guard enforced', () {
    final gates = launchGates(demoLocked: true);
    expect(gates.length, 6);
    expect(gates.where((g) => g['status'] == 'LOCKED').length, 5);
    expect(
      gates.singleWhere((g) => g['id'] == 'runtime-guard')['status'],
      'ENFORCED',
    );
    expect(
      launchGates(demoLocked: false)
          .singleWhere((g) => g['id'] == 'runtime-guard')['status'],
      'ALERT',
    );
  });

  test('telemetry records bounded redacted latency metrics', () {
    final t = Telemetry();
    t.record('market', 120, 200);
    t.record('market', 240, 404);
    t.record('plan', 800, 200);
    final snap = t.snapshot();
    expect(snap.length, 2);
    final market = snap.singleWhere((r) => r['route'] == 'market');
    expect(market['count'], 2);
    expect(market['errors'], 1);
    expect(market['targetMs'], 500);
    final plan = snap.singleWhere((r) => r['route'] == 'plan');
    expect(plan['targetMs'], 2000);
  });

  test('metric dictionary defines required metadata for all views', () {
    final dict = buildMetricDictionary('2026-12-19T04:30:00Z');
    expect(dict.length, 6);
    for (final entry in dict) {
      expect(entry['window'], isNotEmpty);
      expect(entry['denominator'], isNotEmpty);
      expect(entry['owner'], isNotEmpty);
      expect(entry['refreshedAt'], '2026-12-19T04:30:00Z');
    }
  });
}

import 'package:t2t_server/src/plans.dart';
import 'package:test/test.dart';

void main() {
  test('fewest stops, then distance, stable ID and integer split', () {
    final solutions = allocate([
      (code: 'B', grams: 100000, revision: 1, metres: 4000),
      (code: 'A', grams: 100000, revision: 2, metres: 4000),
      (code: 'C', grams: 180000, revision: 1, metres: 5000),
    ], 150001);
    expect(solutions.first.order, 'C');
    expect(solutions[1].order, 'A,B');
    expect(solutions[1].lines.last['grams'], 50001);
  });
  test('large-pool adapter returns only complete plans', () async {
    final lots = List.generate(
      16,
      (i) => (code: 'L$i', grams: 10000, revision: 1, metres: 1000 + i),
    );
    final solutions = await solveLarge(lots, 15001);
    expect(solutions.first.order, 'L0,L1');
    expect(solutions.first.lines.last['grams'], 5001);
  });
}

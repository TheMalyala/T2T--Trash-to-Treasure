import 'package:t2t_server/src/trade.dart';
import 'package:test/test.dart';

void main() {
  test('deterministic ranking preserves first losing reason', () {
    final data = [
      for (final lot in ['B', 'A'])
        {'lot': lot, 'yieldCost': 500, 'landed': 100, 'risk': 10},
      {'lot': 'C', 'yieldCost': 500, 'landed': 100, 'risk': 11},
      {'lot': 'D', 'yieldCost': 500, 'landed': 101, 'risk': 0},
      {'lot': 'E', 'yieldCost': 501, 'landed': 1, 'risk': 0},
    ];
    final ranking = rank(data);
    expect(ranking.first['lot'], 'A');
    expect(ranking.map((r) => r['reason']), [
      'WINNER',
      'STABLE_ID',
      'RELIABILITY',
      'LANDED_COST',
      'YIELD_COST',
    ]);
  });
}

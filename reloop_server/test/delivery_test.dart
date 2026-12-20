import 'package:t2t_server/src/delivery.dart';
import 'package:test/test.dart';

void main() {
  test('half up per line, not on aggregate', () {
    expect(payable(1, 500), 1);
    expect(payable(1, 499), 0);
    expect(payable(20000, 0), 0);
  });
  test('GPS thresholds', () {
    expect(gps(90), 'Current');
    expect(gps(91), 'Delayed');
    expect(gps(300), 'Delayed');
    expect(gps(361), 'Stale');
  });
}

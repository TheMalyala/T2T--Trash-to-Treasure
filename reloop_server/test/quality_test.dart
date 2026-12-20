import 'package:t2t_server/src/quality.dart';
import 'package:test/test.dart';

void main() {
  test('uncertainty interval includes boundaries and missing values', () {
    expect(classify(460, 70, 500), 'Review');
    expect(classify(410, 50, 500), 'Pass');
    expect(classify(450, 50, 500), 'Pass');
    expect(classify(551, 50, 500), 'Fail');
    expect(classify(550, 50, 500), 'Review');
    expect(classify(null, 50, 500), 'Review');
  });
  test('Wilson interval, sample count and drift', () {
    expect(profile([])['status'], 'Insufficient history');
    final stable = profile(List.filled(20, true));
    expect(stable['lower'], 8389);
    expect(stable['sampling'], 2500);
    final drift = profile([...List.filled(5, false), ...List.filled(15, true)]);
    expect(drift['drift'], true);
    expect(drift['sampling'], 10000);
  });
}

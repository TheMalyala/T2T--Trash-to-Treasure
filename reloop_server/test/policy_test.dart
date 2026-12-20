import 'package:t2t_server/src/policy.dart';
import 'package:test/test.dart';

void main() {
  test('live startup refuses demo sessions', () {
    for (final mode in ['production', 'live', 'staging', '']) {
      expect(() => guardMode(mode, true), throwsStateError);
    }
  });
  test('only development on t2t_demo admits reset', () {
    expect(() => guardReset('production', 'development'), throwsStateError);
    expect(() => guardReset('t2t_test', 'test'), throwsStateError);
    expect(() => guardReset('t2t_demo', 'production'), throwsStateError);
    guardReset('t2t_demo', 'development');
  });
}

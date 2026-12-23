import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/call_time/call_time_format.dart';

import '../../helpers/test_l10n.dart';

void main() {
  final Map<Duration, (String, String, String)> table =
      <Duration, (String, String, String)>{
        Duration.zero: ('< 1 min', 'less than a minute', '0m 0s'),
        const Duration(seconds: 59): (
          '< 1 min',
          'less than a minute',
          '0m 59s',
        ),
        const Duration(seconds: 60): ('1 min', '1 minute', '1m 0s'),
        const Duration(minutes: 59, seconds: 59): (
          '59 min',
          '59 minutes',
          '59m 59s',
        ),
        const Duration(hours: 1): ('1 h', '1 hour', '1h 0m 0s'),
        const Duration(hours: 1, minutes: 1): (
          '1 h 1 min',
          '1 hour 1 minute',
          '1h 1m 0s',
        ),
        const Duration(minutes: 187, seconds: 5): (
          '3 h 7 min',
          '3 hours 7 minutes',
          '3h 7m 5s',
        ),
        const Duration(hours: 25): ('25 h', '25 hours', '25h 0m 0s'),
      };
  for (final MapEntry<Duration, (String, String, String)> row
      in table.entries) {
    test('${row.key}', () {
      expect(callTimeShort(testL10n, row.key), row.value.$1);
      expect(callTimeWords(testL10n, row.key), row.value.$2);
      expect(callTimeExact(testL10n, row.key), row.value.$3);
    });
  }

  test('untilNextStep', () {
    const Duration minute = Duration(minutes: 1);
    expect(untilNextStep(Duration.zero, minute), minute);
    expect(
      untilNextStep(const Duration(seconds: 59), minute),
      const Duration(seconds: 1),
    );
    expect(untilNextStep(minute, minute), minute);
    expect(
      untilNextStep(const Duration(hours: 1, seconds: 10), minute),
      const Duration(seconds: 50),
    );
    // A timer that fired a hair early must not spin.
    expect(
      untilNextStep(const Duration(milliseconds: 59999), minute),
      kCallTimeMinimumWait,
    );
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/presence/desktop_afk.dart';

void main() {
  const Duration timeout = Duration(minutes: 5);

  group('desktopShouldReportAfk', () {
    final List<(Duration?, bool, bool)> table = <(Duration?, bool, bool)>[
      // (idle, inVoice, expected)
      (null, false, false),
      (null, true, false),
      (const Duration(minutes: 4, seconds: 59), false, false),
      (const Duration(minutes: 4, seconds: 59), true, false),
      (timeout, false, true),
      (timeout, true, false),
      (const Duration(hours: 2), false, true),
      (const Duration(hours: 2), true, false),
    ];

    for (final (Duration? idle, bool inVoice, bool expected) in table) {
      test('idle $idle, in voice $inVoice -> $expected', () {
        expect(
          desktopShouldReportAfk(
            idle: idle,
            afkTimeout: timeout,
            inVoice: inVoice,
          ),
          expected,
        );
      });
    }
  });

  group('partyAfkTimeoutFromSeconds', () {
    test('reads the setting in seconds', () {
      expect(partyAfkTimeoutFromSeconds(600), const Duration(minutes: 10));
    });

    test('falls back to five minutes when missing or invalid', () {
      expect(partyAfkTimeoutFromSeconds(null), kPartyDefaultAfkTimeout);
      expect(partyAfkTimeoutFromSeconds(0), kPartyDefaultAfkTimeout);
      expect(kPartyDefaultAfkTimeout, const Duration(minutes: 5));
    });
  });
}

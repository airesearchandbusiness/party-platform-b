import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/presence/desktop_afk.dart';

void main() {
  const Duration timeout = Duration(minutes: 5);

  group('desktopAfkIdleReached', () {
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
          desktopAfkIdleReached(
            idle: idle,
            afkTimeout: timeout,
            inVoice: inVoice,
          ),
          expected,
        );
      });
    }
  });

  group('desktopShouldReportAfk', () {
    const Duration below = Duration(minutes: 4, seconds: 59);
    final List<(Duration?, bool, bool?, bool)> table =
        <(Duration?, bool, bool?, bool)>[
          // (idle, inVoice, fullScreenGameInFront, expected)
          (null, false, null, false),
          (null, false, false, false),
          (null, false, true, false),
          (below, false, null, false),
          (below, false, false, false),
          (below, false, true, false),
          // Past the timeout: away unless a full-screen game is in front.
          // Unknown counts as no game.
          (timeout, false, null, true),
          (timeout, false, false, true),
          (timeout, false, true, false),
          (const Duration(hours: 2), false, null, true),
          (const Duration(hours: 2), false, false, true),
          (const Duration(hours: 2), false, true, false),
          // In voice: never away, game or not.
          (timeout, true, null, false),
          (timeout, true, false, false),
          (timeout, true, true, false),
        ];

    for (final (Duration? idle, bool inVoice, bool? game, bool expected)
        in table) {
      test('idle $idle, in voice $inVoice, game $game -> $expected', () {
        expect(
          desktopShouldReportAfk(
            idle: idle,
            afkTimeout: timeout,
            inVoice: inVoice,
            fullScreenGameInFront: game,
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

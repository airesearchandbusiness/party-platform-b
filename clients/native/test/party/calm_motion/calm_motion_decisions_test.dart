import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/calm_motion/calm_motion.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';

void main() {
  test('the Windows probe maps animations on to no reduced motion', () {
    expect(windowsReducedMotionFromProbe(null), isNull);
    expect(windowsReducedMotionFromProbe(true), isFalse);
    expect(windowsReducedMotionFromProbe(false), isTrue);
  });

  test('the Windows reading only adds to the platform signal', () {
    final List<(bool, bool?, bool)> rows = <(bool, bool?, bool)>[
      (false, null, false),
      (false, false, false),
      (false, true, true),
      (true, null, true),
      (true, false, true),
      (true, true, true),
    ];
    for (final (bool upstream, bool? windows, bool expected) in rows) {
      expect(
        partyPlatformReducedMotion(
          upstream: upstream,
          windowsReducedMotion: windows,
        ),
        expected,
        reason: 'upstream $upstream, windows $windows',
      );
    }
  });

  test('calm motion applies only with the setting on and a game', () {
    final List<(String, bool, OsQuietState, bool)> rows =
        <(String, bool, OsQuietState, bool)>[
          (
            'setting off with a game',
            false,
            const OsQuietState(fullScreenGame: true),
            false,
          ),
          ('detection off or no probe', true, OsQuietState.none, false),
          (
            'game covering Party',
            true,
            const OsQuietState(fullScreenGame: true),
            true,
          ),
          (
            'game beside Party',
            true,
            const OsQuietState(fullScreenGame: true, gameBesideParty: true),
            true,
          ),
          (
            'quiet hours without a game',
            true,
            const OsQuietState(osQuiet: true),
            false,
          ),
        ];
    for (final (String name, bool on, OsQuietState quiet, bool expected)
        in rows) {
      expect(
        calmMotionDuringGame(settingOn: on, quiet: quiet),
        expected,
        reason: name,
      );
    }
  });

  test('the app flag adds calm and never clears upstream', () {
    for (final bool upstream in <bool>[false, true]) {
      for (final bool calm in <bool>[false, true]) {
        expect(
          appReducedMotion(upstreamResolved: upstream, calmDuringGame: calm),
          upstream || calm,
          reason: 'upstream $upstream, calm $calm',
        );
      }
    }
  });

  test('the row needs detection when detection is off', () {
    expect(calmMotionRowState(detectionOn: true), CalmMotionRowState.available);
    expect(
      calmMotionRowState(detectionOn: false),
      CalmMotionRowState.needsDetection,
    );
  });
}

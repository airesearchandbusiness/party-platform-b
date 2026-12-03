import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/os_quiet/foreground_fullscreen.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_mapping.dart';
import 'package:fluxer_app/party/os_quiet/windows_user_notification_state.dart';

void main() {
  const OsQuietReading game = OsQuietReading(gameLikely: true);
  const OsQuietReading quiet = OsQuietReading(osQuiet: true);

  group('mapQuns', () {
    test('every notification state, with and without a full-screen window', () {
      final Map<int?, (OsQuietReading, OsQuietReading)> expected =
          <int?, (OsQuietReading, OsQuietReading)>{
            null: (OsQuietReading.none, OsQuietReading.none),
            Quns.notPresent: (OsQuietReading.none, OsQuietReading.none),
            Quns.busy: (OsQuietReading.none, game),
            Quns.runningD3dFullScreen: (game, game),
            Quns.presentationMode: (quiet, quiet),
            Quns.acceptsNotifications: (OsQuietReading.none, game),
            Quns.quietTime: (quiet, quiet),
            Quns.app: (OsQuietReading.none, OsQuietReading.none),
            99: (OsQuietReading.none, OsQuietReading.none),
          };
      for (final MapEntry<int?, (OsQuietReading, OsQuietReading)> e
          in expected.entries) {
        expect(
          mapQuns(e.key, foregroundFullScreen: false),
          e.value.$1,
          reason: 'QUNS ${e.key}, windowed',
        );
        expect(
          mapQuns(e.key, foregroundFullScreen: true),
          e.value.$2,
          reason: 'QUNS ${e.key}, full screen',
        );
      }
    });

    test('a borderless game reports busy or accepts and still counts', () {
      expect(mapQuns(Quns.busy, foregroundFullScreen: true).gameLikely, isTrue);
      expect(
        mapQuns(
          Quns.acceptsNotifications,
          foregroundFullScreen: true,
        ).gameLikely,
        isTrue,
      );
      // A full-screen Store app is not taken for a game.
      expect(mapQuns(Quns.app, foregroundFullScreen: true).gameLikely, isFalse);
    });
  });

  group('isForegroundFullScreen', () {
    const ScreenRect monitor = ScreenRect(1920, 0, 3840, 1080);

    test('a window covering its monitor counts', () {
      expect(
        isForegroundFullScreen(
          window: monitor,
          monitor: monitor,
          windowClass: 'UnrealWindow',
          ownProcess: false,
        ),
        isTrue,
      );
      // Borderless windows often overhang by a few pixels.
      expect(
        isForegroundFullScreen(
          window: const ScreenRect(1912, -8, 3848, 1088),
          monitor: monitor,
          windowClass: 'SDL_app',
          ownProcess: false,
        ),
        isTrue,
      );
    });

    test('a smaller window, the shell or Party itself does not', () {
      expect(
        isForegroundFullScreen(
          window: const ScreenRect(1920, 0, 3840, 1040),
          monitor: monitor,
          windowClass: 'Chrome_WidgetWin_1',
          ownProcess: false,
        ),
        isFalse,
      );
      for (final String shell in kShellWindowClasses) {
        expect(
          isForegroundFullScreen(
            window: monitor,
            monitor: monitor,
            windowClass: shell,
            ownProcess: false,
          ),
          isFalse,
          reason: shell,
        );
      }
      expect(
        isForegroundFullScreen(
          window: monitor,
          monitor: monitor,
          windowClass: 'FLUTTER_RUNNER_WIN32_WINDOW',
          ownProcess: true,
        ),
        isFalse,
      );
    });
  });
}

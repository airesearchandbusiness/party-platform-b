import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/os_quiet/foreground_fullscreen.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_mapping.dart';
import 'package:fluxer_app/party/os_quiet/windows_user_notification_state.dart';

void main() {
  const OsQuietReading game = OsQuietReading(gameLikely: true);
  const OsQuietReading quiet = OsQuietReading(osQuiet: true);
  const OsQuietReading quietGame = OsQuietReading(
    osQuiet: true,
    gameLikely: true,
  );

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
            Quns.quietTime: (quiet, quietGame),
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

    test('a borderless game under quiet time or do not disturb still '
        'counts, and stays quiet', () {
      expect(mapQuns(Quns.quietTime, foregroundFullScreen: true), quietGame);
      expect(mapQuns(Quns.quietTime, foregroundFullScreen: false), quiet);
      // A full-screen slideshow in presentation mode is not a game.
      expect(mapQuns(Quns.presentationMode, foregroundFullScreen: true), quiet);
    });

    test('the foreground window is checked exactly where it decides', () {
      final Set<int?> checked = <int?>{
        null,
        Quns.notPresent,
        Quns.busy,
        Quns.runningD3dFullScreen,
        Quns.presentationMode,
        Quns.acceptsNotifications,
        Quns.quietTime,
        Quns.app,
        99,
      }.where(qunsNeedsForegroundCheck).toSet();
      expect(checked, <int?>{
        Quns.busy,
        Quns.acceptsNotifications,
        Quns.quietTime,
      });
      // Wherever the window is not checked, the reading must not depend on it.
      for (final int? v in <int?>[
        null,
        Quns.notPresent,
        Quns.runningD3dFullScreen,
        Quns.presentationMode,
        Quns.app,
        99,
      ]) {
        expect(
          mapQuns(v, foregroundFullScreen: true),
          mapQuns(v, foregroundFullScreen: false),
          reason: 'QUNS $v',
        );
      }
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
          captioned: false,
          maximised: false,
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
          captioned: false,
          maximised: false,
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
          captioned: false,
          maximised: false,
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
            captioned: false,
            maximised: false,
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
          captioned: false,
          maximised: false,
        ),
        isFalse,
      );
    });

    test('a maximised window on a monitor without a taskbar does not', () {
      // GetWindowRect of a maximised window overhangs by the resize border.
      const ScreenRect overhang = ScreenRect(1912, -8, 3848, 1088);
      expect(
        isForegroundFullScreen(
          window: overhang,
          monitor: monitor,
          windowClass: 'Chrome_WidgetWin_1',
          ownProcess: false,
          captioned: true,
          maximised: true,
        ),
        isFalse,
      );
      // Even without a title bar (a frameless app), a maximised window that
      // spills over its monitor is not full screen.
      expect(
        isForegroundFullScreen(
          window: overhang,
          monitor: monitor,
          windowClass: 'Chrome_WidgetWin_1',
          ownProcess: false,
          captioned: false,
          maximised: true,
        ),
        isFalse,
      );
      // A captioned window sized over the monitor by hand is not either.
      expect(
        isForegroundFullScreen(
          window: monitor,
          monitor: monitor,
          windowClass: 'Notepad',
          ownProcess: false,
          captioned: true,
          maximised: false,
        ),
        isFalse,
      );
    });

    test('a maximised window on a monitor with a taskbar does not', () {
      // The work area stops above the taskbar, so the window falls short.
      expect(
        isForegroundFullScreen(
          window: const ScreenRect(1912, -8, 3848, 1048),
          monitor: monitor,
          windowClass: 'Chrome_WidgetWin_1',
          ownProcess: false,
          captioned: true,
          maximised: true,
        ),
        isFalse,
      );
    });

    test('a borderless game that maximises itself still counts', () {
      expect(
        isForegroundFullScreen(
          window: monitor,
          monitor: monitor,
          windowClass: 'UnityWndClass',
          ownProcess: false,
          captioned: false,
          maximised: true,
        ),
        isTrue,
      );
    });
  });
}

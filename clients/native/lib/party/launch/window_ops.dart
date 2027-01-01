import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/desktop/window/desktop_main_window.dart';
import 'package:fluxer_app/party/launch/launch_presentation.dart';
import 'package:fluxer_app/party/launch/windows_show_window.dart';
import 'package:window_manager/window_manager.dart';

/// What [PartyWindowOps.showMinimizedNoActivate] managed to do.
enum MinimizedShow {
  /// The window could not be shown without focus; it is still hidden.
  notShown,

  /// Shown minimised; a restore opens it at its normal size.
  shown,

  /// Shown minimised, and the platform itself restores it maximised.
  shownRestoresMaximized,
}

/// The window operations the first presentation needs. Injectable so tests
/// can prove which calls a launch makes.
abstract interface class PartyWindowOps {
  /// Shows the window. On Windows this also brings it to the foreground.
  Future<void> show();

  /// Gives the window keyboard focus.
  Future<void> focus();

  /// Maximises the window.
  Future<void> maximize();

  /// Shows the window minimised without activating it. With
  /// [restoreMaximized], asks the platform to restore it maximised where it
  /// can (Windows), so the first restore is one step.
  Future<MinimizedShow> showMinimizedNoActivate({
    required bool restoreMaximized,
  });

  /// Re-reads the window state into [desktopMainWindow].
  Future<void> refresh();

  /// Runs [action] once, the first time the player restores the window from
  /// the taskbar.
  void runOnFirstRestore(VoidCallback action);

  /// Makes the first reveal of the still hidden window open it maximised.
  void maximizeOnFirstShow();
}

/// Presents the main window for [presentation].
///
/// The focusing presentations do what the upstream launch did (maximise
/// when remembered, show, focus). [LaunchPresentation.showMinimizedNoActivate]
/// never calls [PartyWindowOps.show], [PartyWindowOps.focus] or
/// [PartyWindowOps.maximize] during the launch; when [savedMaximized] is
/// set, the first restore opens it maximised: natively where the platform
/// can, otherwise by maximising on the player's first restore.
/// When the window cannot be shown without focus, it stays hidden. A window
/// left hidden opens maximised on its first reveal when [savedMaximized].
Future<void> presentDesktopLaunch({
  required LaunchPresentation presentation,
  required bool savedMaximized,
  required PartyWindowOps ops,
}) async {
  switch (presentation) {
    case LaunchPresentation.hidden:
      if (savedMaximized) {
        ops.maximizeOnFirstShow();
      }
    case LaunchPresentation.showMinimizedNoActivate:
      final MinimizedShow shown = await ops.showMinimizedNoActivate(
        restoreMaximized: savedMaximized,
      );
      if (savedMaximized) {
        switch (shown) {
          case MinimizedShow.notShown:
            ops.maximizeOnFirstShow();
          case MinimizedShow.shown:
            ops.runOnFirstRestore(() => unawaited(ops.maximize()));
          case MinimizedShow.shownRestoresMaximized:
            break;
        }
      }
    case LaunchPresentation.showAndFocus:
      await ops.show();
      await ops.focus();
    case LaunchPresentation.showMaximizedAndFocus:
      await ops.maximize();
      await ops.show();
      await ops.focus();
  }
  await ops.refresh();
}

/// [PartyWindowOps] over `window_manager` and, on Windows, user32.
final class DesktopPartyWindowOps implements PartyWindowOps {
  const DesktopPartyWindowOps();

  // window_manager's Dart `show()` restores a minimised window first, which
  // presents it; the raw method only maps it.
  static const MethodChannel _windowManagerChannel = MethodChannel(
    'window_manager',
  );

  @override
  Future<void> show() => windowManager.show();

  @override
  Future<void> focus() => windowManager.focus();

  @override
  Future<void> maximize() => windowManager.maximize();

  @override
  Future<MinimizedShow> showMinimizedNoActivate({
    required bool restoreMaximized,
  }) async {
    try {
      if (Platform.isWindows) {
        if (restoreMaximized && showPartyWindowMinimizedRestoringMaximized()) {
          return MinimizedShow.shownRestoresMaximized;
        }
        return showPartyWindowMinimizedNoActivate()
            ? MinimizedShow.shown
            : MinimizedShow.notShown;
      }
      if (Platform.isLinux) {
        // GTK applies an iconify made before the window is shown when it is
        // first mapped, so the window appears minimised and unfocused.
        await windowManager.minimize();
        await _windowManagerChannel.invokeMethod<Object?>(
          'show',
          <String, Object?>{'inactive': true},
        );
        return MinimizedShow.shown;
      }
    } on Object catch (error) {
      debugPrint('Party: showing the window without focus failed: $error');
    }
    // macOS: stays hidden; clicking the Dock icon shows it.
    return MinimizedShow.notShown;
  }

  @override
  Future<void> refresh() => desktopMainWindow.refresh();

  @override
  void runOnFirstRestore(VoidCallback action) {
    windowManager.addListener(_FirstRestoreListener(action));
  }

  @override
  void maximizeOnFirstShow() => desktopMainWindow.maximizeOnFirstShow();
}

final class _FirstRestoreListener with WindowListener {
  _FirstRestoreListener(this._action);

  final VoidCallback _action;

  @override
  void onWindowRestore() {
    windowManager.removeListener(this);
    _action();
  }
}

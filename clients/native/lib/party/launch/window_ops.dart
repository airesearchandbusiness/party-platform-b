import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/desktop/window/desktop_main_window.dart';
import 'package:fluxer_app/party/launch/launch_presentation.dart';
import 'package:fluxer_app/party/launch/windows_show_window.dart';
import 'package:window_manager/window_manager.dart';

/// The window operations the first presentation needs. Injectable so tests
/// can prove which calls a launch makes.
abstract interface class PartyWindowOps {
  /// Shows the window. On Windows this also brings it to the foreground.
  Future<void> show();

  /// Gives the window keyboard focus.
  Future<void> focus();

  /// Maximises the window.
  Future<void> maximize();

  /// Shows the window minimised without activating it. Returns false when
  /// that is not possible here; the window is then still hidden.
  Future<bool> showMinimizedNoActivate();

  /// Re-reads the window state into [desktopMainWindow].
  Future<void> refresh();

  /// Runs [action] once, the first time the player restores the window from
  /// the taskbar.
  void runOnFirstRestore(VoidCallback action);
}

/// Presents the main window for [presentation].
///
/// The focusing presentations do what the upstream launch did (maximise
/// when remembered, show, focus). [LaunchPresentation.showMinimizedNoActivate]
/// never calls [PartyWindowOps.show], [PartyWindowOps.focus] or
/// [PartyWindowOps.maximize] during the launch; when [savedMaximized] is
/// set, the window is maximised on the player's first restore instead.
/// When the window cannot be shown without focus, it stays hidden.
Future<void> presentDesktopLaunch({
  required LaunchPresentation presentation,
  required bool savedMaximized,
  required PartyWindowOps ops,
}) async {
  switch (presentation) {
    case LaunchPresentation.hidden:
      break;
    case LaunchPresentation.showMinimizedNoActivate:
      final bool shown = await ops.showMinimizedNoActivate();
      if (shown && savedMaximized) {
        ops.runOnFirstRestore(() => unawaited(ops.maximize()));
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
  Future<bool> showMinimizedNoActivate() async {
    try {
      if (Platform.isWindows) {
        return showPartyWindowMinimizedNoActivate();
      }
      if (Platform.isLinux) {
        // GTK applies an iconify made before the window is shown when it is
        // first mapped, so the window appears minimised and unfocused.
        await windowManager.minimize();
        await _windowManagerChannel.invokeMethod<Object?>(
          'show',
          <String, Object?>{'inactive': true},
        );
        return true;
      }
    } on Object catch (error) {
      debugPrint('Party: showing the window without focus failed: $error');
    }
    // macOS: stays hidden; clicking the Dock icon shows it.
    return false;
  }

  @override
  Future<void> refresh() => desktopMainWindow.refresh();

  @override
  void runOnFirstRestore(VoidCallback action) {
    windowManager.addListener(_FirstRestoreListener(action));
  }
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

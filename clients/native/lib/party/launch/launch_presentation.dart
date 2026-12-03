/// How the main window first appears when Party starts on the desktop.
enum LaunchPresentation {
  /// Stays hidden (tray only). Started with the computer and set to start
  /// minimised.
  hidden,

  /// Appears minimised on the taskbar without taking focus, so a game the
  /// player already started keeps it. Started with the computer.
  showMinimizedNoActivate,

  /// Appears and takes focus. Started by the player.
  showAndFocus,

  /// Appears maximised and takes focus. Started by the player, with the
  /// remembered window state maximised.
  showMaximizedAndFocus,
}

/// Picks the first presentation of the main window.
///
/// A launch at login never takes focus: the player may already be in a
/// game, and taking focus would minimise a full-screen game. Only a launch
/// the player started brings the window forward.
LaunchPresentation desktopLaunchPresentation({
  required bool launchedAtLogin,
  required bool startMinimized,
  required bool maximized,
}) {
  if (launchedAtLogin) {
    return startMinimized
        ? LaunchPresentation.hidden
        : LaunchPresentation.showMinimizedNoActivate;
  }
  return maximized
      ? LaunchPresentation.showMaximizedAndFocus
      : LaunchPresentation.showAndFocus;
}

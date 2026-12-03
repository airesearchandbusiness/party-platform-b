import 'dart:ui' show AppLifecycleState;

/// How much of the user's attention the Party window can have right now.
///
/// Ordered from least to most attention, so a drop is a move to a lower
/// [index].
enum WindowAttention {
  /// Minimised, hidden to the tray, or the app is in the background.
  hidden,

  /// On screen (for example on a second monitor) while another window, such
  /// as a game, has keyboard focus.
  visibleUnfocused,

  /// The focused window: the user is looking at Party.
  focused,
}

/// How long attention must stay lower before a pause takes effect.
///
/// A quick Alt-Tab and back inside this window does not stop and restart
/// image decoders or loops. Raised attention always applies at once.
const Duration kWindowAttentionPauseHold = Duration(milliseconds: 300);

/// Resolves [WindowAttention] from the app lifecycle and the desktop window.
///
/// [appForeground] is the app-wide foreground signal (on desktop it is still
/// true for a visible but unfocused window). [tracksDesktopWindow] is false on
/// Android and iOS, where being in the foreground is the same as being
/// focused, and on a desktop whose window could not be tracked, where pausing
/// on a guess would freeze content for good. [desktopWindowShown] means
/// visible and not minimised.
WindowAttention resolveWindowAttention({
  required bool appForeground,
  required bool tracksDesktopWindow,
  required bool desktopWindowShown,
  required bool desktopWindowFocused,
}) {
  if (!appForeground) {
    return WindowAttention.hidden;
  }
  if (!tracksDesktopWindow) {
    return WindowAttention.focused;
  }
  if (!desktopWindowShown) {
    return WindowAttention.hidden;
  }
  return desktopWindowFocused
      ? WindowAttention.focused
      : WindowAttention.visibleUnfocused;
}

/// Whether animated content (GIFs, stickers, animated emoji and avatars, the
/// animated guild icon) may play.
///
/// With [pauseWhenUnfocused] off nothing changes from the upstream behaviour.
bool resolveContentAnimationActive({
  required WindowAttention attention,
  required bool pauseWhenUnfocused,
}) {
  return !pauseWhenUnfocused || attention == WindowAttention.focused;
}

/// Whether a repeating ambient loop (spinner, pulse, shimmer) may run in an
/// app lifecycle state.
///
/// Only `resumed` runs: on desktop a visible window that lost focus reports
/// `inactive`. An unknown state (before the platform reports one) runs, so a
/// loop is never stuck on a guess.
bool lifecycleAllowsAmbientAnimation(AppLifecycleState? state) {
  return state == null || state == AppLifecycleState.resumed;
}

/// Whether repeating ambient loops may run, from the app lifecycle and, on
/// desktop, the main window's own focus report.
///
/// Both are read because nothing guarantees that every embedder reports
/// `inactive` for every focus loss the window manager sees. A null
/// [desktopWindowFocused] means there is no tracked desktop window (Android,
/// iOS, or a desktop window that never attached), and only the lifecycle
/// counts.
bool resolveAmbientAnimationForeground({
  required AppLifecycleState? lifecycle,
  required bool? desktopWindowFocused,
}) {
  return lifecycleAllowsAmbientAnimation(lifecycle) &&
      (desktopWindowFocused ?? true);
}

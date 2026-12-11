import 'package:fluxer_app/party/os_quiet/foreground_fullscreen.dart'
    show ScreenRect;

/// Where a full-screen game's monitor is relative to Party's window.
enum FullScreenPlacement {
  /// The game's monitor overlaps Party's window: the game hides Party, or
  /// hides part of it.
  coversParty,

  /// Party's window is wholly on another monitor beside the game, where
  /// the player can see it.
  besideParty,

  /// Not known: Party's window was not found, is minimised, or a system
  /// call failed. Treated like [coversParty] wherever it matters.
  unknown,
}

/// The coordinate Windows moves a minimised window's frame to. A frame
/// there is never on a monitor, so it says nothing about placement.
const int kMinimisedWindowCoordinate = -32000;

/// Whether [a] and [b] share at least one pixel. Right and bottom are
/// exclusive (see [ScreenRect]), so rectangles that only touch at an edge
/// do not intersect.
bool screenRectsIntersect(ScreenRect a, ScreenRect b) =>
    a.left < b.right &&
    b.left < a.right &&
    a.top < b.bottom &&
    b.top < a.bottom;

bool _isEmpty(ScreenRect r) => r.right <= r.left || r.bottom <= r.top;

/// Where the game's [gameMonitor] is relative to Party's visible
/// [partyFrame], both in the same physical-pixel desktop space.
///
/// - [FullScreenPlacement.unknown] when either rectangle is missing or
///   empty, or Party is minimised (or its frame sits at the minimised
///   position).
/// - [FullScreenPlacement.coversParty] when they share any pixel. A Party
///   window straddling the game's monitor counts as covered: leaving a
///   message unread loses nothing, marking it read behind a game does.
/// - [FullScreenPlacement.besideParty] otherwise.
///
/// Pure, so it is tested on every platform.
FullScreenPlacement resolveFullScreenPlacement({
  required ScreenRect? gameMonitor,
  required ScreenRect? partyFrame,
  required bool partyMinimised,
}) {
  if (gameMonitor == null || partyFrame == null || partyMinimised) {
    return FullScreenPlacement.unknown;
  }
  if (_isEmpty(gameMonitor) || _isEmpty(partyFrame)) {
    return FullScreenPlacement.unknown;
  }
  if (partyFrame.left <= kMinimisedWindowCoordinate &&
      partyFrame.top <= kMinimisedWindowCoordinate) {
    return FullScreenPlacement.unknown;
  }
  return screenRectsIntersect(gameMonitor, partyFrame)
      ? FullScreenPlacement.coversParty
      : FullScreenPlacement.besideParty;
}

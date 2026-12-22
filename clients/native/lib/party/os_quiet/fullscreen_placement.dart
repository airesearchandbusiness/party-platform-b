import 'package:fluxer_app/party/os_quiet/foreground_fullscreen.dart'
    show ScreenRect;

/// Where a full-screen game's monitor is relative to Party's window.
enum FullScreenPlacement {
  /// Party's visible frame lies wholly inside the game's monitor (within
  /// [kCoveredFrameSlack]): the game hides all of Party, unless Party is
  /// pinned on top.
  coversParty,

  /// The game's monitor shares some of Party's window, but part of Party is
  /// on another monitor, where the player can see it. Read hold treats this
  /// like [coversParty]; the video saver leaves video alone.
  overlapsParty,

  /// Party's window is wholly on another monitor beside the game, where
  /// the player can see it.
  besideParty,

  /// Not known: Party's window was not found, is minimised, or a system
  /// call failed. Read hold treats this like [coversParty], because leaving
  /// a message unread loses nothing; the video saver acts on [coversParty]
  /// only, because pausing video on a guess would.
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

/// How far, in physical pixels per side, Party's frame may spill over the
/// game's monitor and still count as covered. Frame rounding at mixed
/// display scaling moves an edge by a few pixels; nobody can watch a video
/// in what is left.
const int kCoveredFrameSlack = 8;

/// Whether [inner] lies wholly inside [outer], each side allowed to spill
/// over by up to [slack] pixels.
bool screenRectContains(ScreenRect outer, ScreenRect inner, {int slack = 0}) =>
    inner.left >= outer.left - slack &&
    inner.top >= outer.top - slack &&
    inner.right <= outer.right + slack &&
    inner.bottom <= outer.bottom + slack;

bool _isEmpty(ScreenRect r) => r.right <= r.left || r.bottom <= r.top;

/// Where the game's [gameMonitor] is relative to Party's visible
/// [partyFrame], both in the same physical-pixel desktop space.
///
/// - [FullScreenPlacement.unknown] when either rectangle is missing or
///   empty, or Party is minimised (or its frame sits at the minimised
///   position).
/// - [FullScreenPlacement.coversParty] when they intersect and Party's
///   frame lies inside the game's monitor, within [kCoveredFrameSlack].
/// - [FullScreenPlacement.overlapsParty] when they share any pixel but part
///   of Party is on another monitor. Read hold still holds there: leaving a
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
  if (!screenRectsIntersect(gameMonitor, partyFrame)) {
    return FullScreenPlacement.besideParty;
  }
  return screenRectContains(gameMonitor, partyFrame, slack: kCoveredFrameSlack)
      ? FullScreenPlacement.coversParty
      : FullScreenPlacement.overlapsParty;
}

import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';

/// How long the reason to pause must hold before video pauses, on top of
/// the detector's own two readings. An Alt-Tab back into the game to check
/// something does not drop a stream the player returns to at once.
const Duration kStreamSaverPauseDwell = Duration(seconds: 3);

/// How long a tile may still say why its video is missing after the pause
/// has ended. Longer than a normal return, short enough not to explain a
/// real network problem away.
const Duration kStreamSaverResumeNote = Duration(seconds: 5);

/// Where the video saver is.
enum StreamSaverPhase {
  /// Nothing is held back.
  off,

  /// Call video is unsubscribed because a game covers Party.
  paused,

  /// The pause has just ended and the video is on its way back.
  resuming,
}

/// Whether call video should be paused because the player cannot see it
/// under a full-screen game.
///
/// Acts only on a positive reading ([OsQuietState.gameCoversParty]): a
/// partial or unknown cover never pauses. A Party [pinnedOnTop] may be
/// visible over a borderless game, so it never pauses either.
///
/// While the window is hidden the minimised saver decides. An existing
/// pause is only held ([alreadyPaused] and [hiddenSaverOn]), so video is not
/// asked for again between the two savers; with that saver off, the player
/// chose to keep video while minimised, so hiding lifts the pause.
bool shouldPauseCoveredVideo({
  required bool settingOn,
  required bool inVoice,
  required WindowAttention attention,
  required OsQuietState quiet,
  required bool pinnedOnTop,
  required bool alreadyPaused,
  required bool hiddenSaverOn,
}) {
  if (!settingOn || !inVoice) {
    return false;
  }
  return switch (attention) {
    WindowAttention.focused => false,
    WindowAttention.hidden => alreadyPaused && hiddenSaverOn,
    WindowAttention.visibleUnfocused =>
      quiet.fullScreenGame && quiet.gameCoversParty && !pinnedOnTop,
  };
}

/// Whether a tile should say its video is paused for the game.
///
/// Only when the pause is the likely reason nothing shows: video is wanted
/// here ([videoWanted]), the player did not choose to keep it ([kept]), no
/// track is present ([hasTrack]) and the direct connection has not failed,
/// which has its own message ([connectionFailed]).
bool showStreamSaverNote({
  required StreamSaverPhase phase,
  required bool kept,
  required bool videoWanted,
  required bool hasTrack,
  required bool connectionFailed,
}) =>
    phase != StreamSaverPhase.off &&
    !kept &&
    videoWanted &&
    !hasTrack &&
    !connectionFailed;

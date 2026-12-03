import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_mapping.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';

/// Reads whether a full-screen game is in front, or null when that is
/// unknown.
typedef PartyFullScreenGameSource = bool? Function();

/// Whether a full-screen game is in front, from the Game mode sampler's
/// settled reading and, when that does not already say so, one fresh
/// reading.
///
/// - [settledGame] is the sampler's state after its hysteresis, or null
///   when the sampler is not running (Game mode auto-detection is off). It
///   is trusted only while Party is not focused ([partyFocused]): while
///   Party is focused the sampler stops reading and keeps its last state,
///   which can outlive the game.
/// - Otherwise [readOnce] decides. A fresh reading means a game brought to
///   the front ends away at once, without waiting for the sampler's
///   hysteresis; the sampler's settled "yes" keeps one odd reading (a
///   loading screen) from marking a playing player away.
bool? resolvePartyFullScreenGameInFront({
  required bool partyFocused,
  required bool? settledGame,
  required bool? Function() readOnce,
}) {
  if ((settledGame ?? false) && !partyFocused) {
    return true;
  }
  return readOnce();
}

/// One reading through [probe]: whether a full-screen game is likely in
/// front, by the same mapping Game mode uses, or null when Windows gave no
/// answer or the reading failed.
bool? readPartyFullScreenGameOnce(OsQuietProbe probe) {
  try {
    final OsQuietSample sample = probe();
    if (sample.quns == null) {
      return null;
    }
    return mapQuns(
      sample.quns,
      foregroundFullScreen: sample.foregroundFullScreen,
    ).gameLikely;
  } on Object catch (error, stackTrace) {
    talker.error(
      '[DesktopAfk] full-screen game check failed',
      error,
      stackTrace,
    );
    return null;
  }
}

/// The full-screen game source for desktop away. Null readings everywhere
/// but Windows (no probe, so no library is opened).
///
/// Reuses the Game mode sampler when it is already running and never
/// starts it, so turning Game mode auto-detection off still stops its
/// sampling; the fresh reading is taken only when the binding asks, which
/// is only once the idle timeout has passed.
final Provider<PartyFullScreenGameSource> partyDesktopFullScreenGameProvider =
    Provider<PartyFullScreenGameSource>((Ref ref) {
      return () {
        final OsQuietProbe? probe = ref.read(osQuietProbeProvider);
        if (probe == null) {
          return null;
        }
        final bool? settledGame = ref.read(osQuietSamplerProvider.exists)
            ? ref.read(osQuietSamplerProvider).fullScreenGame
            : null;
        return resolvePartyFullScreenGameInFront(
          partyFocused:
              (settledGame ?? false) &&
              ref.read(windowAttentionProvider) == WindowAttention.focused,
          settledGame: settledGame,
          readOnce: () => readPartyFullScreenGameOnce(probe),
        );
      };
    }, name: 'partyDesktopFullScreenGame');

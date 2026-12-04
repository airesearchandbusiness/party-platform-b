import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/global_keys/elevation/windows_elevation.dart';

/// How often the foreground window is read while the checks run.
const Duration kElevationCheckInterval = Duration(seconds: 5);

/// Whether the foreground window should be read now: only on Windows
/// ([supported]), while the system-wide listener runs (the voice keys are
/// on and at least one global bind exists), while the player is in voice
/// and while Party is not the focused window. Otherwise nothing is read and
/// no timer runs.
bool elevationChecksWanted({
  required bool supported,
  required bool keysListening,
  required bool inVoice,
  required WindowAttention attention,
}) =>
    supported &&
    keysListening &&
    inVoice &&
    attention != WindowAttention.focused;

/// What a reading changes.
enum ElevatedNoticeStep {
  /// Nothing: the reading says nothing new.
  keep,

  /// The keys are not blocked (or no longer matter): drop the line.
  clear,

  /// Blocked, and the player was already told about this program: show the
  /// line in settings, no toast.
  showLine,

  /// Blocked, and the player was not told yet: one toast, and the line.
  notify,
}

/// The notice rule. [reading] is the latest foreground reading (null when
/// unknown); [alreadyNotified] says whether a toast was already shown for
/// its program this session.
///
/// Out of voice, or with the listener stopped, the voice keys do not
/// matter: clear. While Party is focused its own window is in front, so a
/// reading says nothing about the game: keep. An unknown reading keeps what
/// is shown; a foreground that does not block clears it.
ElevatedNoticeStep decideElevatedNotice({
  required bool keysListening,
  required bool inVoice,
  required bool partyFocused,
  required ForegroundElevation? reading,
  required bool alreadyNotified,
}) {
  if (!keysListening || !inVoice) {
    return ElevatedNoticeStep.clear;
  }
  if (partyFocused || reading == null) {
    return ElevatedNoticeStep.keep;
  }
  if (!reading.blocked) {
    return ElevatedNoticeStep.clear;
  }
  return alreadyNotified
      ? ElevatedNoticeStep.showLine
      : ElevatedNoticeStep.notify;
}

/// The key a toast is remembered by: the program's file name, ignoring
/// case, so restarting the same game does not tell the player again; the
/// process id when the name could not be read.
String elevatedNoticeKey(ForegroundElevation reading) {
  final String? name = reading.programName;
  return name != null ? 'name:${name.toLowerCase()}' : 'pid:${reading.pid}';
}

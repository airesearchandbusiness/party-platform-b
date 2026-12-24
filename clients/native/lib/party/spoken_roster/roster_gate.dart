import 'package:flutter/foundation.dart' show immutable;

/// What decides whether joins and leaves may be spoken now.
///
/// Not among them, on purpose:
/// - The join and leave chimes. Turning a chime off does not turn speech
///   off; they are separate choices.
/// - Game mode and the system's quiet hours. They hold back other people's
///   messages; this is about the call the player is in, and hearing it
///   behind a game is what it is for.
/// - Streamer mode's "hide personal information". It does not silence the
///   sentence, it takes the names out of it (`hideNames` in rosterPhrase).
@immutable
final class RosterGateInputs {
  const RosterGateInputs({
    required this.volume,
    required this.speakerOff,
    required this.doNotDisturb,
    required this.streamerMutesSounds,
    required this.allSoundsDisabled,
  });

  /// The resulting volume, from [rosterSpeechVolume].
  final double volume;

  /// Deafened by the player or by a moderator.
  final bool speakerOff;
  final bool doNotDisturb;
  final bool streamerMutesSounds;

  /// The "disable all sounds" switch in Notifications.
  final bool allSoundsDisabled;
}

/// Whether an announcement may start, or go on.
bool rosterMaySpeak(RosterGateInputs inputs) =>
    inputs.volume > 0 &&
    !inputs.speakerOff &&
    !inputs.doNotDisturb &&
    !inputs.streamerMutesSounds &&
    !inputs.allSoundsDisabled;

/// The voice's volume from 0 to 1: the sound volume in Notifications times
/// this feature's own. `kPartySelfCueVolume` is not applied, because it is
/// for the player's own mute and push-to-talk blips.
double rosterSpeechVolume({
  required double masterPercent,
  required int ownPercent,
}) => (masterPercent / 100 * ownPercent / 100).clamp(0.0, 1.0);

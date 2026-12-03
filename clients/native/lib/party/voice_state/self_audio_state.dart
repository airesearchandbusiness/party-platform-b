// Pure rules for the player's own mute and deafen state.
//
// Kept free of the SDK (only Flutter's @immutable) so the rules can be tested as a table.
// The provider in self_audio_intent_provider.dart feeds them.

import 'package:flutter/foundation.dart' show immutable;

/// How long after a send the app keeps showing the player's choice while the
/// server's echo still disagrees. After that the echo is believed again.
const Duration kSelfAudioPendingWindow = Duration(seconds: 3);

/// The player's own mute and deafen state, as every control should show it.
@immutable
class SelfAudioState {
  const SelfAudioState({
    this.muted = false,
    this.deafened = false,
    this.pending = false,
    this.unsynced = false,
    this.micBlocked = false,
    this.serverMuted = false,
    this.serverDeafened = false,
  });

  /// Muted by the player. Always true when [deafened] is.
  final bool muted;

  /// Deafened by the player.
  final bool deafened;

  /// The choice was sent (or an unmute is opening the microphone) and is not
  /// confirmed yet.
  final bool pending;

  /// The choice could not be sent: others may still see the old state.
  final bool unsynced;

  /// The last unmute failed because the microphone could not be opened.
  final bool micBlocked;

  /// Muted (or suppressed) by a moderator or the server.
  final bool serverMuted;

  /// Deafened by a moderator or the server.
  final bool serverDeafened;

  @override
  bool operator ==(Object other) =>
      other is SelfAudioState &&
      other.muted == muted &&
      other.deafened == deafened &&
      other.pending == pending &&
      other.unsynced == unsynced &&
      other.micBlocked == micBlocked &&
      other.serverMuted == serverMuted &&
      other.serverDeafened == serverDeafened;

  @override
  int get hashCode => Object.hash(
    muted,
    deafened,
    pending,
    unsynced,
    micBlocked,
    serverMuted,
    serverDeafened,
  );

  @override
  String toString() =>
      'SelfAudioState(muted: $muted, deafened: $deafened, pending: $pending, '
      'unsynced: $unsynced, micBlocked: $micBlocked, '
      'serverMuted: $serverMuted, serverDeafened: $serverDeafened)';
}

/// Resolves what the controls show.
///
/// Outside voice the player's choice ([intentMute], [intentDeaf]) is the
/// truth. In voice the choice wins while the server has not caught up:
/// while the echo is missing (joining, or recovering a connection), while
/// the choice could not be sent ([unsynced]), and for
/// [kSelfAudioPendingWindow] after a send ([pendingSince]) while the echo
/// still differs. Otherwise the server's echo wins. Deafened implies muted.
///
/// [awaitingMic] marks an unmute that is still opening the microphone; it
/// only sets [SelfAudioState.pending].
SelfAudioState resolveSelfAudioState({
  required bool inVoice,
  required bool intentMute,
  required bool intentDeaf,
  required DateTime now,
  bool? echoMute,
  bool? echoDeaf,
  DateTime? pendingSince,
  bool unsynced = false,
  bool micBlocked = false,
  bool awaitingMic = false,
  bool serverMute = false,
  bool serverDeaf = false,
}) {
  if (!inVoice) {
    return SelfAudioState(
      muted: intentMute || intentDeaf,
      deafened: intentDeaf,
    );
  }
  final bool hasEcho = echoMute != null && echoDeaf != null;
  final bool echoMatches =
      hasEcho && echoMute == intentMute && echoDeaf == intentDeaf;
  final bool withinWindow =
      pendingSince != null &&
      now.difference(pendingSince) < kSelfAudioPendingWindow;
  final bool echoPending = hasEcho && !echoMatches && withinWindow;
  final bool useIntent = !hasEcho || unsynced || echoPending;
  final bool deaf = useIntent ? intentDeaf : echoDeaf;
  final bool mute = (useIntent ? intentMute : echoMute) || deaf;
  return SelfAudioState(
    muted: mute,
    deafened: deaf,
    pending: echoPending || (awaitingMic && !intentMute),
    unsynced: unsynced,
    micBlocked: micBlocked,
    serverMuted: serverMute,
    serverDeafened: serverDeaf,
  );
}

/// The cue a self-audio change plays.
enum SelfAudioCue { mute, unmute, deaf, undeaf }

/// The next choice after a toggle, and the cue it plays.
@immutable
class SelfAudioTransition {
  const SelfAudioTransition({
    required this.mute,
    required this.deaf,
    required this.mutedBeforeDeafen,
    required this.cue,
  });

  final bool mute;
  final bool deaf;

  /// Whether the player was muted before deafening; undeafen restores it.
  final bool mutedBeforeDeafen;
  final SelfAudioCue cue;

  @override
  bool operator ==(Object other) =>
      other is SelfAudioTransition &&
      other.mute == mute &&
      other.deaf == deaf &&
      other.mutedBeforeDeafen == mutedBeforeDeafen &&
      other.cue == cue;

  @override
  int get hashCode => Object.hash(mute, deaf, mutedBeforeDeafen, cue);

  @override
  String toString() =>
      'SelfAudioTransition(mute: $mute, deaf: $deaf, '
      'mutedBeforeDeafen: $mutedBeforeDeafen, cue: $cue)';
}

/// Toggling mute, with the coupling Mumble players know: unmuting while
/// deafened also undeafens (and plays the undeafen cue).
SelfAudioTransition nextOnToggleMute({
  required bool mute,
  required bool deaf,
  required bool mutedBeforeDeafen,
}) {
  if (deaf) {
    return const SelfAudioTransition(
      mute: false,
      deaf: false,
      mutedBeforeDeafen: false,
      cue: SelfAudioCue.undeaf,
    );
  }
  if (mute) {
    return SelfAudioTransition(
      mute: false,
      deaf: false,
      mutedBeforeDeafen: mutedBeforeDeafen,
      cue: SelfAudioCue.unmute,
    );
  }
  return SelfAudioTransition(
    mute: true,
    deaf: false,
    mutedBeforeDeafen: mutedBeforeDeafen,
    cue: SelfAudioCue.mute,
  );
}

/// Toggling deafen: deafening also mutes and remembers whether the player
/// was already muted; undeafening restores that.
SelfAudioTransition nextOnToggleDeafen({
  required bool mute,
  required bool deaf,
  required bool mutedBeforeDeafen,
}) {
  if (deaf) {
    return SelfAudioTransition(
      mute: mutedBeforeDeafen,
      deaf: false,
      mutedBeforeDeafen: mutedBeforeDeafen,
      cue: SelfAudioCue.undeaf,
    );
  }
  return SelfAudioTransition(
    mute: true,
    deaf: true,
    mutedBeforeDeafen: mute,
    cue: SelfAudioCue.deaf,
  );
}

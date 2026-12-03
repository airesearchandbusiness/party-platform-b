// Pure rules for the player's own mute and deafen state.
//
// Kept free of the SDK (only Flutter's @immutable) so the rules can be tested as a table.
// The provider in self_audio_intent_provider.dart feeds them.

import 'package:flutter/foundation.dart' show immutable;

/// How long after a send the app waits for the server's echo before it
/// treats the choice as not synced (and re-sends it once).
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

  /// The server does not show the choice: the send failed, or no echo
  /// confirmed it within [kSelfAudioPendingWindow]. Others may still see the
  /// old state. The controls still show the choice, which the microphone
  /// follows.
  final bool unsynced;

  /// The last unmute failed because the microphone could not be opened.
  final bool micBlocked;

  /// Muted (or suppressed) by a moderator or the server.
  final bool serverMuted;

  /// Deafened by a moderator or the server.
  final bool serverDeafened;

  /// Whether the microphone button shows the microphone as off: muted by
  /// the player or by a moderator or the server. [muted] alone stays the
  /// player's own choice, which the button toggles.
  bool get micOff => muted || serverMuted;

  /// Whether the deafen button shows the speaker as off: deafened by the
  /// player or by a moderator or the server.
  bool get speakerOff => deafened || serverDeafened;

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
/// truth. In voice the server's echo is shown only while the player has sent
/// nothing that disagrees with it. The choice wins while the echo is missing
/// (joining, or recovering a connection), while the choice could not be sent
/// ([unsynced]), and whenever a sent choice ([pendingSince] set) differs from
/// the echo: for [kSelfAudioPendingWindow] that is a pending change, after it
/// the choice is reported as not synced. It never silently falls back to an
/// old echo, because the microphone follows the choice; the echo replaces
/// the choice only when VoiceSession adopts a newer one into the intent.
/// Deafened implies muted.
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
  final bool sentDiffers = hasEcho && !echoMatches && pendingSince != null;
  final bool withinWindow =
      pendingSince != null &&
      now.difference(pendingSince) < kSelfAudioPendingWindow;
  final bool echoPending = sentDiffers && withinWindow && !unsynced;
  final bool unconfirmed = sentDiffers && !withinWindow;
  final bool useIntent = !hasEcho || unsynced || sentDiffers;
  final bool deaf = useIntent ? intentDeaf : echoDeaf;
  final bool mute = (useIntent ? intentMute : echoMute) || deaf;
  return SelfAudioState(
    muted: mute,
    deafened: deaf,
    pending: echoPending || (awaitingMic && !intentMute),
    // A matching echo means the server has the choice, whatever the send
    // path reported.
    unsynced: !echoMatches && (unsynced || unconfirmed),
    micBlocked: micBlocked,
    serverMuted: serverMute,
    serverDeafened: serverDeaf,
  );
}

/// What applying a self voice state did to the microphone.
enum SelfMicOutcome {
  /// The choice is muted: the microphone was closed.
  closed,

  /// The microphone is open and publishing.
  live,

  /// The choice is unmuted but nothing is captured or published yet: the
  /// server muted or suppressed the player, the channel denies Speak, the
  /// call has no connected transport yet, or media work is deferred. Not a
  /// failure, so the player is not muted again, but the unmute cue is not
  /// played either.
  held,

  /// Opening the microphone failed (device error or permission denied).
  failed,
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

// What the player's own microphone is doing in a voice call, as one answer
// with a fixed precedence. Pure: the chip in voice_self_status_chip.dart
// feeds it from the providers of w1-self-audio-truth, w1-voice-phase,
// w1-ptt-safety and w1-audio-devices, so the rules are tested as a table.

import 'package:flutter/foundation.dart' show immutable;
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_state/self_audio_state.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// The player's own transmit state. The order is the precedence: the first
/// that applies wins.
enum SelfTransmitStatus {
  /// Joining the call: nobody hears the player yet.
  connecting,

  /// The call dropped and is being restored.
  reconnecting,

  /// The microphone could not be opened, or Android gave it to another app.
  micBlocked,

  /// Push-to-talk is on with no key, so the microphone stays closed.
  pttNoKey,

  /// A moderator or the server muted the player.
  serverMuted,

  /// The player deafened themselves, or a moderator deafened them.
  deafened,

  /// The player muted themselves, or is holding push-to-mute.
  muted,

  /// Push-to-talk, key not held.
  pttIdle,

  /// Push-to-talk, key held: others hear the player.
  pttTalking,

  /// Voice activity: the microphone is open.
  live,

  /// Voice activity: the player is speaking past the threshold.
  liveTalking;

  /// Whether others hear the player right now.
  bool get isTalking =>
      this == SelfTransmitStatus.pttTalking ||
      this == SelfTransmitStatus.liveTalking;

  /// The steady state a talking state falls back to between words. Screen
  /// readers hear this one, so they do not announce every word spoken.
  SelfTransmitStatus get steady => switch (this) {
    SelfTransmitStatus.pttTalking => SelfTransmitStatus.pttIdle,
    SelfTransmitStatus.liveTalking => SelfTransmitStatus.live,
    _ => this,
  };
}

/// Whether the session reports that the call could not open or publish the
/// microphone, which the player's own audio state does not record. Every
/// surface that says whether the player is heard (the chip, the transmit
/// ring, the tray and taskbar) reads this one rule.
bool voiceSessionMicFailed(VoiceSessionState state) =>
    state.errorMessage == kVoiceSessionErrorMicPublish ||
    state.errorMessage == kVoiceSessionErrorMicPermission;

/// Resolves [SelfTransmitStatus], or null outside a call (the phase is idle
/// or failed).
///
/// [gateOpen] is the local microphone gate (voiceMicrophoneGateOpenProvider),
/// never the server's active-speaker echo. [gateTracksSpeech] says whether
/// the gate follows the player's voice in voice-activity mode: with automatic
/// sensitivity the app keeps the gate open and the call engine decides, so an
/// open gate there means "live", not "talking". [pushToMuteHeld] closes the
/// microphone like a mute. [micFailed] is a microphone the call could not
/// open or publish (the session's mic publish or mic permission error),
/// which the player's own audio state does not record.
SelfTransmitStatus? resolveSelfTransmitStatus({
  required VoiceConnectionPhase phase,
  required SelfAudioState audio,
  required TransmitMode mode,
  required bool gateOpen,
  required bool androidMicSilenced,
  bool gateTracksSpeech = true,
  bool pushToMuteHeld = false,
  bool micFailed = false,
}) {
  switch (phase) {
    case VoiceConnectionPhase.idle:
    case VoiceConnectionPhase.failed:
      return null;
    case VoiceConnectionPhase.connecting:
      return SelfTransmitStatus.connecting;
    case VoiceConnectionPhase.resuming:
    case VoiceConnectionPhase.reconnecting:
    case VoiceConnectionPhase.recovering:
      return SelfTransmitStatus.reconnecting;
    case VoiceConnectionPhase.connected:
      break;
  }
  if (audio.micBlocked || androidMicSilenced || micFailed) {
    return SelfTransmitStatus.micBlocked;
  }
  if (mode == TransmitMode.pushToTalkNoKey) {
    return SelfTransmitStatus.pttNoKey;
  }
  if (audio.serverMuted) {
    return SelfTransmitStatus.serverMuted;
  }
  if (audio.deafened || audio.serverDeafened) {
    return SelfTransmitStatus.deafened;
  }
  if (audio.muted || pushToMuteHeld) {
    return SelfTransmitStatus.muted;
  }
  return switch (mode) {
    TransmitMode.pushToTalk =>
      gateOpen ? SelfTransmitStatus.pttTalking : SelfTransmitStatus.pttIdle,
    TransmitMode.voiceActivity =>
      gateOpen && gateTracksSpeech
          ? SelfTransmitStatus.liveTalking
          : SelfTransmitStatus.live,
    // Handled above; kept for an exhaustive switch.
    TransmitMode.pushToTalkNoKey => SelfTransmitStatus.pttNoKey,
  };
}

/// Everything the chip shows: the status and the details its tooltip names.
@immutable
class SelfTransmitView {
  const SelfTransmitView({
    required this.status,
    this.audio = const SelfAudioState(),
    this.androidMicSilenced = false,
    this.pushToMuteHeld = false,
    this.micFailed = false,
  });

  final SelfTransmitStatus status;

  /// The player's own audio state (mute, deafen, pending, not synced).
  final SelfAudioState audio;

  /// Android has paused the microphone for another app.
  final bool androidMicSilenced;

  /// The player is holding push-to-mute.
  final bool pushToMuteHeld;

  /// The call could not open or publish the microphone.
  final bool micFailed;

  /// This view with a talking status replaced by its steady state.
  SelfTransmitView get steady => status.isTalking
      ? SelfTransmitView(
          status: status.steady,
          audio: audio,
          androidMicSilenced: androidMicSilenced,
          pushToMuteHeld: pushToMuteHeld,
          micFailed: micFailed,
        )
      : this;

  @override
  bool operator ==(Object other) =>
      other is SelfTransmitView &&
      other.status == status &&
      other.audio == audio &&
      other.androidMicSilenced == androidMicSilenced &&
      other.pushToMuteHeld == pushToMuteHeld &&
      other.micFailed == micFailed;

  @override
  int get hashCode =>
      Object.hash(status, audio, androidMicSilenced, pushToMuteHeld, micFailed);

  @override
  String toString() =>
      'SelfTransmitView($status, $audio, '
      'androidMicSilenced: $androidMicSilenced, '
      'pushToMuteHeld: $pushToMuteHeld, micFailed: $micFailed)';
}

/// The colour family of a status. Colour is never the only code: every
/// status also has its own glyph and words.
enum SelfTransmitTone {
  /// Not transmitting by choice (push-to-talk idle).
  neutral,

  /// Others hear the player (live or talking).
  live,

  /// Not settled yet (joining, reconnecting).
  pending,

  /// Something stops the player being heard that they did not choose.
  warning,

  /// Muted or deafened.
  danger,
}

/// The tone of [status].
SelfTransmitTone selfTransmitTone(SelfTransmitStatus status) =>
    switch (status) {
      SelfTransmitStatus.connecting ||
      SelfTransmitStatus.reconnecting => SelfTransmitTone.pending,
      SelfTransmitStatus.micBlocked ||
      SelfTransmitStatus.pttNoKey => SelfTransmitTone.warning,
      SelfTransmitStatus.serverMuted ||
      SelfTransmitStatus.deafened ||
      SelfTransmitStatus.muted => SelfTransmitTone.danger,
      SelfTransmitStatus.pttIdle => SelfTransmitTone.neutral,
      SelfTransmitStatus.pttTalking ||
      SelfTransmitStatus.live ||
      SelfTransmitStatus.liveTalking => SelfTransmitTone.live,
    };

/// The main glyph of [status]. Muted states use struck-through glyphs, so
/// the state reads without colour. [SelfTransmitStatus.serverMuted] adds
/// [kSelfTransmitServerBadge] on top of this one.
PhosphorIconData selfTransmitGlyph(SelfTransmitStatus status) =>
    switch (status) {
      SelfTransmitStatus.connecting => PhosphorIconsBold.hourglassMedium,
      SelfTransmitStatus.reconnecting => PhosphorIconsBold.arrowsClockwise,
      SelfTransmitStatus.micBlocked => PhosphorIconsFill.warning,
      SelfTransmitStatus.pttNoKey => PhosphorIconsFill.warningCircle,
      SelfTransmitStatus.serverMuted => PhosphorIconsFill.microphoneSlash,
      SelfTransmitStatus.deafened => PhosphorIconsFill.speakerSlash,
      SelfTransmitStatus.muted => PhosphorIconsFill.microphoneSlash,
      SelfTransmitStatus.pttIdle => PhosphorIconsRegular.microphone,
      SelfTransmitStatus.pttTalking ||
      SelfTransmitStatus.live ||
      SelfTransmitStatus.liveTalking => PhosphorIconsFill.microphone,
    };

/// The lock drawn over the microphone-slash for
/// [SelfTransmitStatus.serverMuted]: the player cannot lift that mute.
const PhosphorIconData kSelfTransmitServerBadge = PhosphorIconsFill.lockSimple;

/// The short label of [status].
String selfTransmitLabel(FluxerLocalizations l10n, SelfTransmitStatus status) =>
    switch (status) {
      SelfTransmitStatus.connecting => l10n.partyVoiceSelfStatusConnecting,
      SelfTransmitStatus.reconnecting => l10n.partyVoiceSelfStatusReconnecting,
      SelfTransmitStatus.micBlocked => l10n.partyVoiceSelfStatusMicBlocked,
      SelfTransmitStatus.pttNoKey => l10n.partyVoiceSelfStatusNoPttKey,
      SelfTransmitStatus.serverMuted => l10n.partyVoiceSelfStatusServerMuted,
      SelfTransmitStatus.deafened => l10n.partyVoiceSelfStatusDeafened,
      SelfTransmitStatus.muted => l10n.partyVoiceSelfStatusMuted,
      SelfTransmitStatus.pttIdle => l10n.partyVoiceSelfStatusPushToTalk,
      SelfTransmitStatus.pttTalking ||
      SelfTransmitStatus.liveTalking => l10n.partyVoiceSelfStatusTalking,
      SelfTransmitStatus.live => l10n.partyVoiceSelfStatusLive,
    };

/// What keeps the player from being heard that their own Mute and Deafen
/// cannot lift, for a surface whose controls are those toggles (the tray
/// menu): the microphone not working, a server mute or a server deafen, in
/// the chip's precedence. Null when nothing is imposed, or while joining or
/// reconnecting.
String? selfTransmitImposedLabel(
  FluxerLocalizations l10n,
  SelfTransmitView? view,
) {
  if (view == null) {
    return null;
  }
  return switch (view.status) {
    SelfTransmitStatus.connecting || SelfTransmitStatus.reconnecting => null,
    SelfTransmitStatus.micBlocked => l10n.partyVoiceSelfStatusMicBlocked,
    _ when view.audio.serverMuted => l10n.partyVoiceSelfStatusServerMuted,
    _ when view.audio.serverDeafened => l10n.partyVoiceTrayServerDeafened,
    _ => null,
  };
}

/// The screen reader label: the steady state, so it is announced when the
/// state changes and not with every word the player says.
String selfTransmitSemanticsLabel(
  FluxerLocalizations l10n,
  SelfTransmitStatus status,
) => l10n.partyVoiceSelfStatusSemantics(selfTransmitLabel(l10n, status.steady));

/// The tooltip: what the status means, then whatever it hides (a mute under
/// a reconnect), then whether the server has the player's choice yet.
/// [pttKeyLabel] names the push-to-talk key when there is one.
String selfTransmitTooltip(
  FluxerLocalizations l10n,
  SelfTransmitView view, {
  String? pttKeyLabel,
}) {
  final SelfAudioState audio = view.audio;
  final SelfTransmitStatus status = view.status;
  final List<String> lines = <String>[
    switch (status) {
      SelfTransmitStatus.connecting =>
        l10n.partyVoiceSelfStatusConnectingDetail,
      SelfTransmitStatus.reconnecting =>
        l10n.partyVoiceSelfStatusReconnectingDetail,
      SelfTransmitStatus.micBlocked =>
        view.androidMicSilenced && !audio.micBlocked && !view.micFailed
            ? l10n.partyAudioDeviceMicSilenced
            : l10n.partyVoiceSelfStatusMicBlockedDetail,
      SelfTransmitStatus.pttNoKey => l10n.partyVoiceSelfStatusNoPttKeyDetail,
      SelfTransmitStatus.serverMuted =>
        l10n.partyVoiceSelfStatusServerMutedDetail,
      SelfTransmitStatus.deafened =>
        audio.deafened
            ? l10n.partyVoiceSelfStatusDeafenedDetail
            : l10n.partyVoiceSelfStatusServerDeafenedDetail,
      SelfTransmitStatus.muted =>
        !audio.muted && view.pushToMuteHeld
            ? l10n.partyVoiceSelfStatusPushToMuteDetail
            : l10n.partyVoiceSelfStatusMutedDetail,
      SelfTransmitStatus.pttIdle || SelfTransmitStatus.pttTalking =>
        pttKeyLabel == null || pttKeyLabel.isEmpty
            ? l10n.partyVoiceSelfStatusPushToTalkDetailNoKeyName
            : l10n.partyVoiceSelfStatusPushToTalkDetail(pttKeyLabel),
      SelfTransmitStatus.live => l10n.partyVoiceSelfStatusLiveDetail,
      SelfTransmitStatus.liveTalking => l10n.partyVoiceSelfStatusTalkingDetail,
    },
  ];
  final int rank = status.index;
  if (audio.serverMuted && rank < SelfTransmitStatus.serverMuted.index) {
    lines.add(l10n.partyVoiceSelfStatusAlsoServerMuted);
  }
  if (audio.deafened) {
    // Deafened implies muted, so only one of the two is named.
    if (rank < SelfTransmitStatus.deafened.index) {
      lines.add(l10n.partyVoiceSelfStatusAlsoDeafened);
    }
  } else if (audio.muted && rank < SelfTransmitStatus.muted.index) {
    lines.add(l10n.partyVoiceSelfStatusAlsoMuted);
  }
  if (audio.unsynced) {
    lines.add(l10n.partyVoiceSelfStateNotSynced);
  } else if (audio.pending) {
    lines.add(l10n.partyVoiceSelfStatusPending);
  }
  return lines.join('\n');
}

/// The screen reader hint: the tooltip of the steady state, so a screen
/// reader user hears what the tooltip shows (a mute hidden under a
/// reconnect, a moderator mute, not synced, the push-to-talk key) without
/// the hint changing with every word the player says.
String selfTransmitSemanticsHint(
  FluxerLocalizations l10n,
  SelfTransmitView view, {
  String? pttKeyLabel,
}) => selfTransmitTooltip(l10n, view.steady, pttKeyLabel: pttKeyLabel);

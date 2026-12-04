// One answer to "what is my voice connection doing right now?", shared by
// every surface that shows it and by the loss/back cue controller.
//
// VoiceSessionState keeps upstream's booleans (isConnecting, isConnected,
// isReconnecting). Party adds reconnectKind so a dropped call is never shown
// as "In voice chat": during an SDK reconnect LiveKit keeps isConnected true.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';

/// Why a voice session is reconnecting.
enum VoiceReconnectKind {
  /// Not reconnecting.
  none,

  /// LiveKit lost the signal connection and is resuming it; media may still
  /// flow. Short and usually silent for the player.
  sdkResuming,

  /// LiveKit is rebuilding the whole connection; media has stopped.
  sdkReconnecting,

  /// The app is rejoining the call after the transport was lost.
  appRecovery,

  /// The server moved the call to another region. Media keeps flowing on the
  /// old room until the new one is ready, so this is not a drop.
  regionSwap,
}

/// The voice connection as the player should see and hear it.
enum VoiceConnectionPhase {
  idle,
  connecting,
  connected,
  resuming,
  reconnecting,
  recovering,
  failed;

  /// True while an established call is being restored: every surface shows
  /// "Reconnecting to voice" with the reconnect glyph.
  bool get isRestoring => switch (this) {
    VoiceConnectionPhase.resuming ||
    VoiceConnectionPhase.reconnecting ||
    VoiceConnectionPhase.recovering => true,
    VoiceConnectionPhase.idle ||
    VoiceConnectionPhase.connecting ||
    VoiceConnectionPhase.connected ||
    VoiceConnectionPhase.failed => false,
  };
}

/// Resolves the phase from the session flags. Any reconnect kind except
/// [VoiceReconnectKind.regionSwap] beats [isConnected]; a region swap
/// resolves to connected because media keeps flowing.
VoiceConnectionPhase resolveVoiceConnectionPhase({
  required bool isConnecting,
  required bool isConnected,
  required VoiceReconnectKind reconnectKind,
  bool hasFailed = false,
}) {
  if (isConnecting || isConnected) {
    switch (reconnectKind) {
      case VoiceReconnectKind.sdkResuming:
        return VoiceConnectionPhase.resuming;
      case VoiceReconnectKind.sdkReconnecting:
        return VoiceConnectionPhase.reconnecting;
      case VoiceReconnectKind.appRecovery:
        return VoiceConnectionPhase.recovering;
      case VoiceReconnectKind.none:
      case VoiceReconnectKind.regionSwap:
        break;
    }
    return isConnected
        ? VoiceConnectionPhase.connected
        : VoiceConnectionPhase.connecting;
  }
  return hasFailed ? VoiceConnectionPhase.failed : VoiceConnectionPhase.idle;
}

/// The reconnect kind [state] stands for. An upstream writer that sets
/// isReconnecting without a kind counts as an SDK reconnect, so the drop is
/// still shown.
VoiceReconnectKind effectiveVoiceReconnectKind(VoiceSessionState state) {
  if (!state.isConnecting && !state.isConnected) {
    return VoiceReconnectKind.none;
  }
  if (state.reconnectKind != VoiceReconnectKind.none) {
    return state.reconnectKind;
  }
  return state.isReconnecting
      ? VoiceReconnectKind.sdkReconnecting
      : VoiceReconnectKind.none;
}

/// The phase of [state].
VoiceConnectionPhase voiceConnectionPhaseOf(VoiceSessionState state) =>
    resolveVoiceConnectionPhase(
      isConnecting: state.isConnecting,
      isConnected: state.isConnected,
      reconnectKind: effectiveVoiceReconnectKind(state),
      hasFailed: state.connectFailed || state.errorMessage != null,
    );

/// Which reconnect kind a [VoiceSessionState.copyWith] result keeps, given
/// the kind it would carry ([requested]) and its resulting flags.
///
/// The kind ends with the drop: when the session leaves voice, or when
/// isReconnecting clears while connected. The app's own recovery is the
/// exception: it clears isReconnecting when it creates the replacement room,
/// but the call is not back until the session is connected again, so
/// [VoiceReconnectKind.appRecovery] is kept while still connecting.
VoiceReconnectKind carryVoiceReconnectKind({
  required VoiceReconnectKind requested,
  required bool isConnecting,
  required bool isConnected,
  required bool isReconnecting,
}) {
  if (requested == VoiceReconnectKind.none || (!isConnecting && !isConnected)) {
    return VoiceReconnectKind.none;
  }
  if (isReconnecting) {
    return requested;
  }
  if (requested == VoiceReconnectKind.appRecovery &&
      isConnecting &&
      !isConnected) {
    return requested;
  }
  return VoiceReconnectKind.none;
}

/// Which reconnect attempt number a [VoiceSessionState.copyWith] result
/// keeps. [requested] is the number the caller passed, if any.
///
/// The number counts LiveKit's retries, so it carries across the SDK kinds
/// (a resume and a full restart share one counter) but not into or out of the
/// app's own recovery, whose retries LiveKit does not count: a number frozen
/// at LiveKit's last attempt would read as stuck.
int? carryVoiceReconnectAttempt({
  required VoiceReconnectKind previousKind,
  required VoiceReconnectKind nextKind,
  required int? previous,
  required int? requested,
}) {
  if (nextKind == VoiceReconnectKind.none) {
    return null;
  }
  if (requested != null) {
    return requested;
  }
  return _sameAttemptCounter(previousKind, nextKind) ? previous : null;
}

bool _sameAttemptCounter(VoiceReconnectKind a, VoiceReconnectKind b) =>
    a == b || (_isSdkKind(a) && _isSdkKind(b));

bool _isSdkKind(VoiceReconnectKind kind) =>
    kind == VoiceReconnectKind.sdkResuming ||
    kind == VoiceReconnectKind.sdkReconnecting;

/// How long LiveKit may be retrying before the session shows the call as
/// dropped. Most SDK resumes finish well inside this, and showing them would
/// flash the label, glyph and colour (and make a screen reader say
/// "Reconnecting" then "Reconnected") for a blip the player never heard. A
/// full restart (RoomReconnectingEvent) skips the wait: media is down.
const Duration kVoiceReconnectShowDelay = Duration(milliseconds: 400);

/// The current [VoiceConnectionPhase]. Rebuilds only when the phase changes.
final Provider<VoiceConnectionPhase> voiceConnectionPhaseProvider =
    Provider<VoiceConnectionPhase>(
      (Ref ref) =>
          ref.watch(voiceSessionProvider.select(voiceConnectionPhaseOf)),
    );

/// The SDK's reconnect attempt number while the call is being restored, or
/// null when unknown or not restoring.
final Provider<int?> voiceReconnectAttemptProvider = Provider<int?>(
  (Ref ref) => ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState state) => voiceConnectionPhaseOf(state).isRestoring
          ? state.reconnectAttempt
          : null,
    ),
  ),
);

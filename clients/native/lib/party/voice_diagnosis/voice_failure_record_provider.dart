// Keeps what is known about the last failed voice join, and exposes it only
// while the voice session still shows that failure, so "Copy details" never
// copies the details of an older failure.

import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_reconnect_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_cause.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_diagnostics_line.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_redaction.dart';
import 'package:livekit_client/livekit_client.dart' as lk;

export 'package:fluxer_app/party/voice_diagnosis/voice_failure_cause.dart';
export 'package:fluxer_app/party/voice_diagnosis/voice_failure_diagnostics_line.dart';

/// The last failure the voice session diagnosed, whether or not it was
/// shown. Widgets read [visibleVoiceFailureRecordProvider] instead.
final NotifierProvider<VoiceFailureRecordNotifier, VoiceFailureRecord?>
voiceFailureRecordProvider =
    NotifierProvider<VoiceFailureRecordNotifier, VoiceFailureRecord?>(
      VoiceFailureRecordNotifier.new,
      name: 'voiceFailureRecordProvider',
    );

/// Notifier of [voiceFailureRecordProvider].
class VoiceFailureRecordNotifier extends Notifier<VoiceFailureRecord?> {
  @override
  VoiceFailureRecord? build() => null;

  /// Stores [value] as the last failure.
  // ignore: use_setters_to_change_properties -- reads as an event ("record a failure") at the voice session's call sites.
  void record(VoiceFailureRecord value) {
    state = value;
  }

  /// Forgets the last failure.
  void clear() {
    state = null;
  }
}

/// The failure record for the error the voice session shows now, or null.
///
/// A stored record is shown only while the session's errorMessage is its
/// code: a failure whose handler bailed out before setting the error (a
/// superseded join, a transport recovery retry) is never shown. For codes
/// other paths set (microphone permission, full channel, missing permission,
/// chat not ready, the generic transport failure) a minimal record is made
/// up from what can be read now. Anything else (screen share, microphone
/// publish, raw text) has no record.
final Provider<VoiceFailureRecord?> visibleVoiceFailureRecordProvider =
    Provider<VoiceFailureRecord?>((Ref ref) {
      final String? code = ref.watch(
        voiceSessionProvider.select((VoiceSessionState s) => s.errorMessage),
      );
      if (code == null) {
        return null;
      }
      final VoiceFailureRecord? stored = ref.watch(voiceFailureRecordProvider);
      if (stored != null && stored.code == code) {
        return stored;
      }
      final VoiceFailureLabel? label = causeForExistingCode(code);
      if (label == null) {
        return null;
      }
      final VoiceSessionState session = ref.read(voiceSessionProvider);
      return VoiceFailureRecord(
        code: code,
        label: label,
        stage: null,
        errorType: '-',
        httpStatus: null,
        redactedMessage: '',
        gatewayState: _readGatewayStateName(ref),
        deviceOffline: _readDeviceOffline(ref),
        e2ee: _e2eeOf(session),
        transport: _transportOf(session),
        occurredAt: clock.now().toUtc(),
      );
    }, name: 'visibleVoiceFailureRecordProvider');

/// Classifies a voice failure at [stage], stores its record and returns the
/// voice session error code to show.
///
/// Called by the voice session at each failed-join site. Never throws: if
/// anything goes wrong it still returns a code, falling back to the upstream
/// transport-failed code.
String partyDiagnoseVoiceFailure(
  Ref ref, {
  required VoiceFailureStage stage,
  required VoiceSessionState session,
  Object? error,
}) {
  final bool offline = _readDeviceOffline(ref);
  final VoiceFailureCause cause;
  try {
    cause = classifyVoiceFailure(
      stage: stage,
      error: error,
      deviceOffline: offline,
    );
  } on Object catch (e, stackTrace) {
    talker.debug('[Voice][Diagnosis] Classification failed: $e', e, stackTrace);
    return kVoiceSessionErrorTransportFailed;
  }
  final String code = voiceSessionErrorCodeForCause(cause);
  try {
    ref
        .read(voiceFailureRecordProvider.notifier)
        .record(
          buildVoiceFailureRecord(
            code: code,
            label: VoiceFailureLabel.forCause(cause),
            stage: stage,
            error: error,
            gatewayState: _readGatewayStateName(ref),
            deviceOffline: offline,
            e2ee: _e2eeOf(session),
            transport: _transportOf(session),
            occurredAt: clock.now().toUtc(),
          ),
        );
  } on Object catch (e, stackTrace) {
    talker.debug('[Voice][Diagnosis] Record failed: $e', e, stackTrace);
  }
  return code;
}

/// A record for a failure with [error], with its type, HTTP status and
/// redacted text filled in.
VoiceFailureRecord buildVoiceFailureRecord({
  required String code,
  required VoiceFailureLabel label,
  required VoiceFailureStage? stage,
  required Object? error,
  required String gatewayState,
  required bool deviceOffline,
  required bool? e2ee,
  required String transport,
  required DateTime occurredAt,
}) {
  int? httpStatus;
  for (final Object node in walkVoiceFailureError(error)) {
    if (node is lk.ConnectException && node.statusCode != 0) {
      httpStatus = node.statusCode;
      break;
    }
  }
  String message = '';
  if (error != null) {
    try {
      message = redactVoiceErrorText(error.toString());
    } on Object {
      message = '';
    }
  }
  return VoiceFailureRecord(
    code: code,
    label: label,
    stage: stage,
    errorType: error == null ? '-' : voiceFailureTypeName(error),
    httpStatus: httpStatus,
    redactedMessage: message,
    gatewayState: gatewayState,
    deviceOffline: deviceOffline,
    e2ee: e2ee,
    transport: transport,
    occurredAt: occurredAt.toUtc(),
  );
}

bool _readDeviceOffline(Ref ref) {
  try {
    return ref.read(gatewayDeviceOfflineProvider);
  } on Object {
    return false;
  }
}

String _readGatewayStateName(Ref ref) {
  try {
    return ref.read(gatewayConnectionProvider).state.name;
  } on Object {
    // Signed out, or no gateway yet: the provider throws without a token.
    return '-';
  }
}

/// True when the session holds an encryption key; null when it is not known
/// (no voice server update yet, or a call without a key).
bool? _e2eeOf(VoiceSessionState session) {
  final String? key = session.e2eeKey;
  return key != null && key.isNotEmpty ? true : null;
}

String _transportOf(VoiceSessionState session) => session.mesh != null
    ? kVoiceFailureTransportMesh
    : kVoiceFailureTransportLiveKit;

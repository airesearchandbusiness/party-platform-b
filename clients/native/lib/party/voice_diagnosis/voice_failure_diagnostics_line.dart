// The one-line, redacted description of a failed voice join that "Copy
// details" puts on the clipboard. Fixed-order key=value pairs, never
// localised, so a server admin can read it in any language and a script can
// split it.

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_cause.dart';

/// What is known about one failed voice join.
@immutable
class VoiceFailureRecord {
  const VoiceFailureRecord({
    required this.code,
    required this.label,
    required this.stage,
    required this.errorType,
    required this.httpStatus,
    required this.redactedMessage,
    required this.gatewayState,
    required this.deviceOffline,
    required this.e2ee,
    required this.transport,
    required this.occurredAt,
  });

  /// The voice session errorMessage this record belongs to.
  final String code;

  /// The cause token for the line.
  final VoiceFailureLabel label;

  /// Where the join failed; null for a record made up from an error code
  /// another path set.
  final VoiceFailureStage? stage;

  /// The runtime type of the error, or '-'.
  final String errorType;

  /// The HTTP status LiveKit's validate step returned, if any.
  final int? httpStatus;

  /// The error text after `redactVoiceErrorText`; may be empty.
  final String redactedMessage;

  /// The chat connection state name (GatewayState.name), or '-'.
  final String gatewayState;

  /// Whether the device reported no network.
  final bool deviceOffline;

  /// Whether the call was end-to-end encrypted; null when unknown.
  final bool? e2ee;

  /// 'livekit' or 'mesh'.
  final String transport;

  /// When the failure happened, in UTC.
  final DateTime occurredAt;

  @override
  bool operator ==(Object other) =>
      other is VoiceFailureRecord &&
      other.code == code &&
      other.label == label &&
      other.stage == stage &&
      other.errorType == errorType &&
      other.httpStatus == httpStatus &&
      other.redactedMessage == redactedMessage &&
      other.gatewayState == gatewayState &&
      other.deviceOffline == deviceOffline &&
      other.e2ee == e2ee &&
      other.transport == transport &&
      other.occurredAt == occurredAt;

  @override
  int get hashCode => Object.hash(
    code,
    label,
    stage,
    errorType,
    httpStatus,
    redactedMessage,
    gatewayState,
    deviceOffline,
    e2ee,
    transport,
    occurredAt,
  );
}

/// Transport name for a LiveKit call.
const String kVoiceFailureTransportLiveKit = 'livekit';

/// Transport name for a peer-to-peer (mesh) call.
const String kVoiceFailureTransportMesh = 'mesh';

/// [record] as one line, for example:
///
/// `Party voice: cause=udp_blocked stage=media error=MediaConnectException
/// http=- gateway=connected offline=no e2ee=yes transport=livekit
/// platform=windows at=2026-12-11T10:04:05Z msg="Ice connection failed"`
///
/// (shown wrapped). '-' marks an unknown value. [productName] starts the line
/// so a pasted line says which app it came from.
String formatVoiceFailureLine(
  VoiceFailureRecord record, {
  required String platform,
  required String productName,
}) {
  final String message = record.redactedMessage.isEmpty
      ? '-'
      : '"${record.redactedMessage.replaceAll(r'\', r'\\').replaceAll('"', r'\"')}"';
  return <String>[
    '$productName voice:',
    'cause=${record.label.token}',
    'stage=${record.stage?.token ?? '-'}',
    'error=${_orDash(record.errorType)}',
    'http=${record.httpStatus ?? '-'}',
    'gateway=${_orDash(record.gatewayState)}',
    'offline=${record.deviceOffline ? 'yes' : 'no'}',
    'e2ee=${switch (record.e2ee) {
      true => 'yes',
      false => 'no',
      null => '-',
    }}',
    'transport=${_orDash(record.transport)}',
    'platform=${_orDash(platform)}',
    'at=${_formatUtc(record.occurredAt)}',
    'msg=$message',
  ].join(' ');
}

String _orDash(String value) => value.isEmpty ? '-' : value;

String _two(int value) => value.toString().padLeft(2, '0');

String _formatUtc(DateTime time) {
  final DateTime utc = time.toUtc();
  return '${utc.year.toString().padLeft(4, '0')}-${_two(utc.month)}-'
      '${_two(utc.day)}T${_two(utc.hour)}:${_two(utc.minute)}:'
      '${_two(utc.second)}Z';
}

// Names the likely cause of a failed voice join from the stage it failed at
// and the error it failed with, so the player sees one plain sentence
// ("Can't reach the voice server") instead of one generic one.
//
// Pure: no providers, no I/O. dart:io types (SocketException,
// HandshakeException, TlsException) are matched by runtime type name and by
// their text, so this file has no dart:io import and runs on every platform.
// The cause is a best guess: when nothing is recognised the answer is
// unknown, and the caller keeps the upstream wording.

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:http/http.dart' show ClientException;
import 'package:livekit_client/livekit_client.dart' as lk;
import 'package:web_socket_channel/web_socket_channel.dart';

/// Where in the join (or call) the failure happened.
enum VoiceFailureStage {
  /// LiveKit's signal connection (validate, WebSocket, join response).
  signal('signal'),

  /// Signalling worked; the media (ICE) connection did not.
  media('media'),

  /// Setting up the end-to-end encryption key provider.
  keySetup('key_setup'),

  /// The server's voice update came without a token or endpoint.
  serverDetails('server_details'),

  /// The whole join took longer than the join watchdog.
  joinWatchdog('join_watchdog'),

  /// The LiveKit connect took longer than its watchdog.
  liveKitWatchdog('livekit_watchdog'),

  /// The chat connection was not up, so the join was never sent.
  gatewayNotReady('gateway_not_ready'),

  /// The chat connection dropped between the check and the join send.
  lostBeforeJoin('lost_before_join'),

  /// Mid-call transport recovery ran out of attempts.
  recoveryGaveUp('recovery_gave_up'),

  /// A peer-to-peer call did not become a standard call in time.
  meshConversion('mesh_conversion');

  const VoiceFailureStage(this.token);

  /// Stable snake_case name for the diagnostics line.
  final String token;
}

/// The likely cause of a failed voice join, as far as the error tells.
enum VoiceFailureCause {
  noNetwork,
  serverUnreachable,
  tlsProblem,
  mediaBlocked,
  notAllowed,
  gatewayNotReady,
  lostBeforeJoin,
  joinTimedOut,
  noServerDetails,
  unknown,
}

/// The cause token written in the diagnostics line. It extends
/// [VoiceFailureCause] with labels for codes other paths set (microphone
/// permission, full channel, missing permission), which this package does
/// not reword.
enum VoiceFailureLabel {
  noNetwork('no_network'),
  serverUnreachable('server_unreachable'),
  tls('tls'),
  udpBlocked('udp_blocked'),
  notAllowed('not_allowed'),
  gatewayNotReady('gateway_not_ready'),
  lostBeforeJoin('lost_before_join'),
  joinTimedOut('join_timed_out'),
  noServerDetails('no_server_details'),
  unknown('unknown'),
  micDenied('mic_denied'),
  serverFull('server_full'),
  noPermission('no_permission');

  const VoiceFailureLabel(this.token);

  /// Stable snake_case name for the diagnostics line.
  final String token;

  /// The label for a classified cause.
  static VoiceFailureLabel forCause(VoiceFailureCause cause) => switch (cause) {
    VoiceFailureCause.noNetwork => VoiceFailureLabel.noNetwork,
    VoiceFailureCause.serverUnreachable => VoiceFailureLabel.serverUnreachable,
    VoiceFailureCause.tlsProblem => VoiceFailureLabel.tls,
    VoiceFailureCause.mediaBlocked => VoiceFailureLabel.udpBlocked,
    VoiceFailureCause.notAllowed => VoiceFailureLabel.notAllowed,
    VoiceFailureCause.gatewayNotReady => VoiceFailureLabel.gatewayNotReady,
    VoiceFailureCause.lostBeforeJoin => VoiceFailureLabel.lostBeforeJoin,
    VoiceFailureCause.joinTimedOut => VoiceFailureLabel.joinTimedOut,
    VoiceFailureCause.noServerDetails => VoiceFailureLabel.noServerDetails,
    VoiceFailureCause.unknown => VoiceFailureLabel.unknown,
  };
}

/// How deep [classifyVoiceFailure] follows nested errors.
const int kVoiceFailureWalkMaxDepth = 8;

/// The likely cause of a voice failure at [stage] with [error].
///
/// The first matching rule wins: no network, TLS, refused token, server
/// error, media blocked, server unreachable, then the stage alone.
VoiceFailureCause classifyVoiceFailure({
  required VoiceFailureStage stage,
  required bool deviceOffline,
  Object? error,
}) {
  final List<Object> nodes = walkVoiceFailureError(error);
  final String text = _walkedText(nodes);

  // (1) No network.
  if (deviceOffline ||
      nodes.any(_isLiveKitNoInternet) ||
      text.contains('failed host lookup') ||
      text.contains('network is unreachable')) {
    return VoiceFailureCause.noNetwork;
  }

  // (2) TLS.
  if (nodes.any(_isTlsError) ||
      text.contains('certificate_verify_failed') ||
      text.contains('handshakeexception')) {
    return VoiceFailureCause.tlsProblem;
  }

  // (3) and (4) LiveKit's validate step: NotAllowed is set for every HTTP
  // status of 400 or above, so the status decides.
  for (final Object node in nodes) {
    if (node is lk.ConnectException &&
        node.reason == lk.ConnectionErrorReason.NotAllowed &&
        (node.statusCode == 401 || node.statusCode == 403)) {
      return VoiceFailureCause.notAllowed;
    }
  }
  for (final Object node in nodes) {
    if (node is lk.ConnectException &&
        node.reason == lk.ConnectionErrorReason.NotAllowed &&
        node.statusCode >= 500) {
      return VoiceFailureCause.serverUnreachable;
    }
  }

  // (5) Media blocked.
  if (stage == VoiceFailureStage.media ||
      nodes.any((Object node) => node is lk.MediaConnectException)) {
    return VoiceFailureCause.mediaBlocked;
  }

  // (6) Server unreachable.
  if (nodes.any(_isUnreachableNode) ||
      text.contains('connection refused') ||
      text.contains('timed out')) {
    return VoiceFailureCause.serverUnreachable;
  }

  // (7) The stage alone.
  return switch (stage) {
    VoiceFailureStage.gatewayNotReady => VoiceFailureCause.gatewayNotReady,
    VoiceFailureStage.lostBeforeJoin => VoiceFailureCause.lostBeforeJoin,
    VoiceFailureStage.joinWatchdog ||
    VoiceFailureStage.liveKitWatchdog => VoiceFailureCause.joinTimedOut,
    VoiceFailureStage.serverDetails => VoiceFailureCause.noServerDetails,
    // (8) Nothing recognised.
    VoiceFailureStage.signal ||
    VoiceFailureStage.media ||
    VoiceFailureStage.keySetup ||
    VoiceFailureStage.recoveryGaveUp ||
    VoiceFailureStage.meshConversion => VoiceFailureCause.unknown,
  };
}

/// The diagnostics label for an error code another path set, or null for a
/// code this package does not label. Used only by the diagnostics line; the
/// wording of these codes does not change.
VoiceFailureLabel? causeForExistingCode(String code) => switch (code) {
  kVoiceSessionErrorMicPermission => VoiceFailureLabel.micDenied,
  kVoiceSessionErrorChannelFull ||
  kVoiceSessionErrorUserLimit ||
  kVoiceSessionErrorConnectionLimit => VoiceFailureLabel.serverFull,
  kVoiceSessionErrorNoConnectPermission => VoiceFailureLabel.noPermission,
  kVoiceSessionErrorGatewayNotReady => VoiceFailureLabel.gatewayNotReady,
  kVoiceSessionErrorTransportFailed => VoiceFailureLabel.unknown,
  _ => null,
};

/// [error] and every error nested in it, outermost first, without repeats,
/// at most [kVoiceFailureWalkMaxDepth] levels deep.
List<Object> walkVoiceFailureError(Object? error) {
  final List<Object> nodes = <Object>[];
  final Set<int> seen = <int>{};
  Object? current = error;
  int depth = 0;
  // Every wrapper this walks has exactly one inner error, so the chain is a
  // list, not a tree.
  while (current != null && depth <= kVoiceFailureWalkMaxDepth) {
    final int identity = identityHashCode(current);
    if (!seen.add(identity)) {
      break;
    }
    nodes.add(current);
    current = _innerError(current);
    depth++;
  }
  return nodes;
}

/// The runtime type name of [error], used for dart:io types this file does
/// not import and for LiveKit's unexported WebSocketException.
/// Release builds are not obfuscated, so the name is the class name.
String voiceFailureTypeName(Object error) => error.runtimeType.toString();

Object? _innerError(Object node) {
  if (node is DioException) {
    return node.error;
  }
  if (node is WebSocketChannelException) {
    return node.inner;
  }
  if (voiceFailureTypeName(node) == 'WebSocketException') {
    // LiveKit's WebSocketException(message, error) is not exported and has
    // no toString, so its inner error is read dynamically.
    try {
      return (node as dynamic).error as Object?;
    } on Object {
      // No such field after a LiveKit update: stop walking here.
      return null;
    }
  }
  return null;
}

String _walkedText(List<Object> nodes) {
  final StringBuffer buffer = StringBuffer();
  for (final Object node in nodes) {
    buffer
      ..write(_safeToString(node))
      ..write(' ');
    if (node is ClientException) {
      buffer
        ..write(node.message)
        ..write(' ');
    }
  }
  return buffer.toString().toLowerCase();
}

String _safeToString(Object node) {
  try {
    return node.toString();
  } on Object {
    return '';
  }
}

bool _isLiveKitNoInternet(Object node) =>
    node is lk.ConnectException &&
    node.statusCode == 503 &&
    node.message.toLowerCase().contains('no internet connection');

const Set<String> _kTlsTypeNames = <String>{
  'HandshakeException',
  'TlsException',
  'CertificateException',
};

bool _isTlsError(Object node) =>
    node is lk.CertificatePinningException ||
    _kTlsTypeNames.contains(voiceFailureTypeName(node));

const Set<String> _kSocketTypeNames = <String>{
  'SocketException',
  // package:http wraps a SocketException in this private subclass.
  '_ClientSocketException',
};

bool _isUnreachableNode(Object node) =>
    node is TimeoutException ||
    (node is lk.ConnectException &&
        node.reason == lk.ConnectionErrorReason.Timeout) ||
    _kSocketTypeNames.contains(voiceFailureTypeName(node));

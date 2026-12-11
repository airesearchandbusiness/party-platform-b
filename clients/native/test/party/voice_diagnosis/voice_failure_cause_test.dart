import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_cause.dart';
import 'package:http/http.dart' as http;
import 'package:livekit_client/livekit_client.dart' as lk;
import 'package:web_socket_channel/web_socket_channel.dart';

/// Stands in for LiveKit's unexported WebSocketException(message, error),
/// which has no toString: the classifier finds it by type name and reads
/// its error field dynamically.
class WebSocketException implements Exception {
  WebSocketException(this.message, [this.error]);

  // ignore: unreachable_from_main -- mirrors the shape of LiveKit's class.
  final String message;
  dynamic error;
}

/// A wrapper type the classifier does not know: its inner error is not
/// walked, only its text.
class _Opaque implements Exception {
  _Opaque(this.text);
  final String text;
  @override
  String toString() => text;
}

lk.ConnectException _connect(
  String message, {
  lk.ConnectionErrorReason reason = lk.ConnectionErrorReason.NotAllowed,
  int statusCode = 0,
}) => lk.ConnectException(message, reason: reason, statusCode: statusCode);

VoiceFailureCause _classify(
  Object? error, {
  VoiceFailureStage stage = VoiceFailureStage.signal,
  bool offline = false,
}) => classifyVoiceFailure(stage: stage, error: error, deviceOffline: offline);

void main() {
  group('rules', () {
    final List<(String, Object?, VoiceFailureStage, bool, VoiceFailureCause)>
    table = <(String, Object?, VoiceFailureStage, bool, VoiceFailureCause)>[
      (
        '1: device offline',
        null,
        VoiceFailureStage.signal,
        true,
        VoiceFailureCause.noNetwork,
      ),
      (
        "1: LiveKit's 503 no internet connection",
        _connect(
          'no internet connection',
          reason: lk.ConnectionErrorReason.InternalError,
          statusCode: 503,
        ),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.noNetwork,
      ),
      (
        '1: failed host lookup',
        const SocketException(
          "Failed host lookup: 'voice.example.org'",
          osError: OSError('No address associated with hostname', 7),
        ),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.noNetwork,
      ),
      (
        '1: network is unreachable',
        const SocketException('Network is unreachable'),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.noNetwork,
      ),
      (
        '2: HandshakeException',
        const HandshakeException(
          'Handshake error in client',
          OSError('CERTIFICATE_VERIFY_FAILED: unable to get local issuer'),
        ),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.tlsProblem,
      ),
      (
        '2: TlsException',
        const TlsException('bad record'),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.tlsProblem,
      ),
      (
        '2: CertificatePinningException',
        lk.CertificatePinningException('pin mismatch', host: 'voice.example'),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.tlsProblem,
      ),
      (
        '2: CERTIFICATE_VERIFY_FAILED text in an unknown wrapper',
        _Opaque('wrapped: CERTIFICATE_VERIFY_FAILED: self signed'),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.tlsProblem,
      ),
      (
        '2: the bare word certificate is not enough',
        _Opaque('certificate rotated'),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.unknown,
      ),
      (
        '3: validate 401',
        _connect('invalid token', statusCode: 401),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.notAllowed,
      ),
      (
        '3: validate 403',
        _connect('permission denied', statusCode: 403),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.notAllowed,
      ),
      (
        '4: validate 500',
        _connect('internal error', statusCode: 500),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.serverUnreachable,
      ),
      (
        '4: validate 502',
        _connect('bad gateway', statusCode: 502),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.serverUnreachable,
      ),
      (
        '404 is not a refusal: unknown',
        _connect('404 page not found', statusCode: 404),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.unknown,
      ),
      (
        '5: MediaConnectException',
        lk.MediaConnectException(),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.mediaBlocked,
      ),
      (
        '5: stage media without an error',
        null,
        VoiceFailureStage.media,
        false,
        VoiceFailureCause.mediaBlocked,
      ),
      (
        '6: SocketException',
        const SocketException('Connection reset by peer'),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.serverUnreachable,
      ),
      (
        '6: connection refused text',
        http.ClientException(
          'Connection refused (OS Error: Connection refused, errno = 111)',
        ),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.serverUnreachable,
      ),
      (
        '6: timed out text',
        _Opaque('the operation timed out'),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.serverUnreachable,
      ),
      (
        '6: ConnectException Timeout',
        _connect('waiting', reason: lk.ConnectionErrorReason.Timeout),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.serverUnreachable,
      ),
      (
        '6: dart:async TimeoutException',
        TimeoutException('connect', const Duration(seconds: 10)),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.serverUnreachable,
      ),
      (
        '6: SocketException inside a DioException',
        DioException(
          requestOptions: RequestOptions(path: '/rtc'),
          error: const SocketException('Connection reset by peer'),
        ),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.serverUnreachable,
      ),
      (
        '6: inside WebSocketChannelException.inner',
        WebSocketChannelException.from(const SocketException('reset')),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.serverUnreachable,
      ),
      (
        "dynamic walk: LiveKit's WebSocketException error field",
        WebSocketException('connect failed', lk.MediaConnectException()),
        VoiceFailureStage.signal,
        false,
        VoiceFailureCause.mediaBlocked,
      ),
      (
        '7: gateway not ready',
        null,
        VoiceFailureStage.gatewayNotReady,
        false,
        VoiceFailureCause.gatewayNotReady,
      ),
      (
        '7: lost before join',
        null,
        VoiceFailureStage.lostBeforeJoin,
        false,
        VoiceFailureCause.lostBeforeJoin,
      ),
      (
        '7: join watchdog',
        null,
        VoiceFailureStage.joinWatchdog,
        false,
        VoiceFailureCause.joinTimedOut,
      ),
      (
        '7: LiveKit watchdog',
        null,
        VoiceFailureStage.liveKitWatchdog,
        false,
        VoiceFailureCause.joinTimedOut,
      ),
      (
        '7: no server details',
        null,
        VoiceFailureStage.serverDetails,
        false,
        VoiceFailureCause.noServerDetails,
      ),
      (
        '8: key setup with an unrecognised error',
        StateError('key provider'),
        VoiceFailureStage.keySetup,
        false,
        VoiceFailureCause.unknown,
      ),
    ];
    for (final (
          String name,
          Object? error,
          VoiceFailureStage stage,
          bool offline,
          VoiceFailureCause expected,
        )
        in table) {
      test(name, () {
        expect(_classify(error, stage: stage, offline: offline), expected);
      });
    }
  });

  group('precedence', () {
    test('offline beats TLS', () {
      expect(
        _classify(
          const HandshakeException('Handshake error in client'),
          offline: true,
        ),
        VoiceFailureCause.noNetwork,
      );
    });

    test('TLS nested in a ClientException beats connection refused', () {
      expect(
        _classify(
          http.ClientException(
            'HandshakeException: Handshake error in client (OS Error: '
            'CERTIFICATE_VERIFY_FAILED), then connection refused',
          ),
        ),
        VoiceFailureCause.tlsProblem,
      );
    });

    test('TLS nested in a WebSocketException beats connection refused', () {
      expect(
        _classify(
          WebSocketException(
            'connection refused',
            const HandshakeException('Handshake error in client'),
          ),
        ),
        VoiceFailureCause.tlsProblem,
      );
    });

    test("LiveKit's 503 no internet connection beats rule 4", () {
      expect(
        _classify(_connect('no internet connection', statusCode: 503)),
        VoiceFailureCause.noNetwork,
      );
    });

    test('a refused token beats stage media', () {
      expect(
        _classify(
          _connect('unauthorized', statusCode: 401),
          stage: VoiceFailureStage.media,
        ),
        VoiceFailureCause.notAllowed,
      );
    });

    test('a recognised error beats the stage-only mapping', () {
      expect(
        _classify(
          const SocketException('Connection refused'),
          stage: VoiceFailureStage.serverDetails,
        ),
        VoiceFailureCause.serverUnreachable,
      );
    });
  });

  group('walking', () {
    test('a cyclic chain ends', () {
      final WebSocketException a = WebSocketException('a');
      final WebSocketException b = WebSocketException('b', a);
      a.error = b;
      expect(walkVoiceFailureError(a), hasLength(2));
      expect(_classify(a), VoiceFailureCause.unknown);
    });

    test('a self-referencing node is visited once', () {
      final WebSocketException a = WebSocketException('a');
      a.error = a;
      expect(walkVoiceFailureError(a), hasLength(1));
    });

    test('depth is capped', () {
      Object chain = lk.MediaConnectException();
      for (int i = 0; i < 20; i++) {
        chain = WebSocketException('level $i', chain);
      }
      expect(
        walkVoiceFailureError(chain),
        hasLength(kVoiceFailureWalkMaxDepth + 1),
      );
      expect(
        _classify(chain),
        VoiceFailureCause.unknown,
        reason: 'the media error sits below the depth cap',
      );
    });

    test('a field that is not there is not fatal', () {
      expect(walkVoiceFailureError(_Opaque('x')), hasLength(1));
    });
  });

  group('null error at every stage', () {
    const Map<VoiceFailureStage, VoiceFailureCause> expected =
        <VoiceFailureStage, VoiceFailureCause>{
          VoiceFailureStage.signal: VoiceFailureCause.unknown,
          VoiceFailureStage.media: VoiceFailureCause.mediaBlocked,
          VoiceFailureStage.keySetup: VoiceFailureCause.unknown,
          VoiceFailureStage.serverDetails: VoiceFailureCause.noServerDetails,
          VoiceFailureStage.joinWatchdog: VoiceFailureCause.joinTimedOut,
          VoiceFailureStage.liveKitWatchdog: VoiceFailureCause.joinTimedOut,
          VoiceFailureStage.gatewayNotReady: VoiceFailureCause.gatewayNotReady,
          VoiceFailureStage.lostBeforeJoin: VoiceFailureCause.lostBeforeJoin,
          VoiceFailureStage.recoveryGaveUp: VoiceFailureCause.unknown,
          VoiceFailureStage.meshConversion: VoiceFailureCause.unknown,
        };
    test('covers every stage', () {
      expect(expected.keys.toSet(), VoiceFailureStage.values.toSet());
    });
    for (final MapEntry<VoiceFailureStage, VoiceFailureCause> entry
        in expected.entries) {
      test(entry.key.name, () {
        expect(_classify(null, stage: entry.key), entry.value);
        expect(
          _classify(null, stage: entry.key, offline: true),
          VoiceFailureCause.noNetwork,
        );
      });
    }
  });

  group('labels', () {
    test('every cause has a label', () {
      for (final VoiceFailureCause cause in VoiceFailureCause.values) {
        expect(VoiceFailureLabel.forCause(cause), isA<VoiceFailureLabel>());
      }
      expect(
        VoiceFailureLabel.forCause(VoiceFailureCause.mediaBlocked).token,
        'udp_blocked',
      );
    });

    test('existing codes get a label; others do not', () {
      expect(
        causeForExistingCode(kVoiceSessionErrorMicPermission),
        VoiceFailureLabel.micDenied,
      );
      expect(
        causeForExistingCode(kVoiceSessionErrorChannelFull),
        VoiceFailureLabel.serverFull,
      );
      expect(
        causeForExistingCode(kVoiceSessionErrorUserLimit),
        VoiceFailureLabel.serverFull,
      );
      expect(
        causeForExistingCode(kVoiceSessionErrorConnectionLimit),
        VoiceFailureLabel.serverFull,
      );
      expect(
        causeForExistingCode(kVoiceSessionErrorNoConnectPermission),
        VoiceFailureLabel.noPermission,
      );
      expect(
        causeForExistingCode(kVoiceSessionErrorGatewayNotReady),
        VoiceFailureLabel.gatewayNotReady,
      );
      expect(
        causeForExistingCode(kVoiceSessionErrorTransportFailed),
        VoiceFailureLabel.unknown,
      );
      expect(causeForExistingCode(kVoiceSessionErrorMicPublish), isNull);
      expect(causeForExistingCode('Some raw text'), isNull);
    });
  });
}

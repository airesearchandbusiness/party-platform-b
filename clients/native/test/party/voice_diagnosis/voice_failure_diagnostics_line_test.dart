import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_cause.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_diagnostics_line.dart';

VoiceFailureRecord _record({
  VoiceFailureLabel label = VoiceFailureLabel.udpBlocked,
  VoiceFailureStage? stage = VoiceFailureStage.media,
  String errorType = 'MediaConnectException',
  int? httpStatus,
  String message = '',
  String gateway = 'connected',
  bool offline = false,
  bool? e2ee = true,
  String transport = kVoiceFailureTransportLiveKit,
}) => VoiceFailureRecord(
  code: 'VOICE_ERR_PARTY_MEDIA_BLOCKED',
  label: label,
  stage: stage,
  errorType: errorType,
  httpStatus: httpStatus,
  redactedMessage: message,
  gatewayState: gateway,
  deviceOffline: offline,
  e2ee: e2ee,
  transport: transport,
  occurredAt: DateTime.utc(2026, 12, 11, 10, 4, 5, 678),
);

String _line(VoiceFailureRecord record, {String platform = 'windows'}) =>
    formatVoiceFailureLine(record, platform: platform, productName: 'Party');

void main() {
  final List<(String, VoiceFailureRecord, String, String)> table =
      <(String, VoiceFailureRecord, String, String)>[
        (
          'media blocked',
          _record(),
          'windows',
          'Party voice: cause=udp_blocked stage=media '
              'error=MediaConnectException http=- gateway=connected '
              'offline=no e2ee=yes transport=livekit platform=windows '
              'at=2026-12-11T10:04:05Z msg=-',
        ),
        (
          'refused token with an HTTP status and a message',
          _record(
            label: VoiceFailureLabel.notAllowed,
            stage: VoiceFailureStage.signal,
            errorType: 'ConnectException',
            httpStatus: 401,
            message: 'LiveKit Exception: [ConnectException] invalid token',
            e2ee: null,
          ),
          'android',
          'Party voice: cause=not_allowed stage=signal '
              'error=ConnectException http=401 gateway=connected offline=no '
              'e2ee=- transport=livekit platform=android '
              'at=2026-12-11T10:04:05Z '
              'msg="LiveKit Exception: [ConnectException] invalid token"',
        ),
        (
          'synthesised record (no stage, no error)',
          _record(
            label: VoiceFailureLabel.micDenied,
            stage: null,
            errorType: '-',
            gateway: '-',
            offline: true,
            e2ee: false,
            transport: kVoiceFailureTransportMesh,
          ),
          'linux',
          'Party voice: cause=mic_denied stage=- error=- http=- gateway=- '
              'offline=yes e2ee=no transport=mesh platform=linux '
              'at=2026-12-11T10:04:05Z msg=-',
        ),
        (
          'a message with quotes and a backslash',
          _record(message: r'body {"error":"no room"} at C:\x'),
          'windows',
          'Party voice: cause=udp_blocked stage=media '
              'error=MediaConnectException http=- gateway=connected '
              'offline=no e2ee=yes transport=livekit platform=windows '
              'at=2026-12-11T10:04:05Z '
              r'msg="body {\"error\":\"no room\"} at C:\\x"',
        ),
        (
          'empty values become a dash',
          _record(errorType: '', gateway: ''),
          '',
          'Party voice: cause=udp_blocked stage=media error=- http=- '
              'gateway=- offline=no e2ee=yes transport=livekit platform=- '
              'at=2026-12-11T10:04:05Z msg=-',
        ),
      ];

  for (final (
        String name,
        VoiceFailureRecord record,
        String platform,
        String expected,
      )
      in table) {
    test(name, () {
      expect(_line(record, platform: platform), expected);
    });
  }

  test('a local time is written as UTC', () {
    final DateTime local = DateTime.utc(2026, 12, 11, 10, 4, 5).toLocal();
    final VoiceFailureRecord record = VoiceFailureRecord(
      code: 'x',
      label: VoiceFailureLabel.unknown,
      stage: null,
      errorType: '-',
      httpStatus: null,
      redactedMessage: '',
      gatewayState: '-',
      deviceOffline: false,
      e2ee: null,
      transport: kVoiceFailureTransportLiveKit,
      occurredAt: local,
    );
    expect(_line(record), contains('at=2026-12-11T10:04:05Z'));
  });

  test('every label and stage has a distinct snake_case token', () {
    final RegExp snake = RegExp(r'^[a-z0-9]+(_[a-z0-9]+)*$');
    final Set<String> labels = <String>{
      for (final VoiceFailureLabel label in VoiceFailureLabel.values)
        label.token,
    };
    expect(labels, hasLength(VoiceFailureLabel.values.length));
    expect(labels.every(snake.hasMatch), isTrue);
    final Set<String> stages = <String>{
      for (final VoiceFailureStage stage in VoiceFailureStage.values)
        stage.token,
    };
    expect(stages, hasLength(VoiceFailureStage.values.length));
    expect(stages.every(snake.hasMatch), isTrue);
    expect(labels, <String>{
      'no_network',
      'server_unreachable',
      'tls',
      'udp_blocked',
      'not_allowed',
      'gateway_not_ready',
      'lost_before_join',
      'join_timed_out',
      'no_server_details',
      'unknown',
      'mic_denied',
      'server_full',
      'no_permission',
    });
  });
}

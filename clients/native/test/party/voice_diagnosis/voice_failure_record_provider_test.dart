import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_reconnect_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_record_provider.dart';
import 'package:livekit_client/livekit_client.dart' as lk;

import '../support/voice_session_harness.dart';

final DateTime _fixed = DateTime.utc(2026, 12, 11, 10, 4, 5);

class _FakeVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();

  void showError(String? code) {
    state = code == null
        ? state.copyWith(clearError: true)
        : state.copyWith(errorMessage: code);
  }
}

class _Fixture {
  _Fixture() : gateway = FakeGatewayConnection() {
    container = ProviderContainer(
      overrides: <Override>[
        voiceSessionProvider.overrideWith(_FakeVoiceSession.new),
        gatewayConnectionProvider.overrideWithValue(gateway),
      ],
    );
    addTearDown(() async {
      container.dispose();
      await gateway.dispose();
    });
    container.listen<VoiceFailureRecord?>(
      visibleVoiceFailureRecordProvider,
      (VoiceFailureRecord? _, VoiceFailureRecord? _) {},
    );
  }

  final FakeGatewayConnection gateway;
  late final ProviderContainer container;

  _FakeVoiceSession get session =>
      container.read(voiceSessionProvider.notifier) as _FakeVoiceSession;

  VoiceFailureRecord? get visible =>
      container.read(visibleVoiceFailureRecordProvider);

  void setOffline({required bool value}) => container
      .read(gatewayDeviceOfflineProvider.notifier)
      .setOffline(value: value);

  void store(VoiceFailureRecord record) =>
      container.read(voiceFailureRecordProvider.notifier).record(record);
}

VoiceFailureRecord _record(String code) => VoiceFailureRecord(
  code: code,
  label: VoiceFailureLabel.udpBlocked,
  stage: VoiceFailureStage.media,
  errorType: 'MediaConnectException',
  httpStatus: null,
  redactedMessage: 'Ice connection failed',
  gatewayState: 'connected',
  deviceOffline: false,
  e2ee: null,
  transport: kVoiceFailureTransportLiveKit,
  occurredAt: _fixed,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('visibleVoiceFailureRecordProvider', () {
    test('shows the stored record while its code is shown', () {
      withClock(Clock.fixed(_fixed), () {
        final _Fixture f = _Fixture();
        final VoiceFailureRecord record = _record(
          kVoiceSessionErrorPartyMediaBlocked,
        );
        f.store(record);
        expect(f.visible, isNull, reason: 'no error shown yet');
        f.session.showError(kVoiceSessionErrorPartyMediaBlocked);
        expect(f.visible, record);
      });
    });

    test('hides a stale record once the error changes', () {
      withClock(Clock.fixed(_fixed), () {
        final _Fixture f = _Fixture()
          ..store(_record(kVoiceSessionErrorPartyMediaBlocked));
        f.session.showError(kVoiceSessionErrorPartyMediaBlocked);
        expect(f.visible, isNotNull);
        f.session.showError(kVoiceSessionErrorPartyNoNetwork);
        expect(f.visible, isNull);
      });
    });

    test('null after clear and after the error goes away', () {
      withClock(Clock.fixed(_fixed), () {
        final _Fixture f = _Fixture()
          ..store(_record(kVoiceSessionErrorPartyTls));
        f.session.showError(kVoiceSessionErrorPartyTls);
        expect(f.visible, isNotNull);
        f.container.read(voiceFailureRecordProvider.notifier).clear();
        expect(f.visible, isNull);

        f
          ..store(_record(kVoiceSessionErrorPartyTls))
          ..session.showError(kVoiceSessionErrorPartyTls);
        expect(f.visible, isNotNull);
        f.session.showError(null);
        expect(f.visible, isNull);
      });
    });

    test('makes up a record for the microphone permission code', () {
      withClock(Clock.fixed(_fixed), () {
        final _Fixture f = _Fixture()..setOffline(value: true);
        f.session.showError(kVoiceSessionErrorMicPermission);
        final VoiceFailureRecord? record = f.visible;
        expect(record, isNotNull);
        expect(record!.code, kVoiceSessionErrorMicPermission);
        expect(record.label, VoiceFailureLabel.micDenied);
        expect(record.stage, isNull);
        expect(record.errorType, '-');
        expect(record.deviceOffline, isTrue);
        expect(record.gatewayState, 'disconnected');
        expect(record.occurredAt, _fixed);
      });
    });

    test('makes up a record for the pending-join give-up code', () {
      withClock(Clock.fixed(_fixed), () {
        final _Fixture f = _Fixture();
        f.session.showError(kVoiceSessionErrorGatewayNotReady);
        expect(f.visible?.label, VoiceFailureLabel.gatewayNotReady);
        expect(f.visible?.deviceOffline, isFalse);
      });
    });

    test('no record for the microphone publish code or raw text', () {
      withClock(Clock.fixed(_fixed), () {
        final _Fixture f = _Fixture();
        f.session.showError(kVoiceSessionErrorMicPublish);
        expect(f.visible, isNull);
        f.session.showError('Something went wrong.');
        expect(f.visible, isNull);
      });
    });
  });

  group('buildVoiceFailureRecord', () {
    test('fills type, HTTP status and redacted text', () {
      final VoiceFailureRecord record = buildVoiceFailureRecord(
        code: kVoiceSessionErrorPartyNotAllowed,
        label: VoiceFailureLabel.notAllowed,
        stage: VoiceFailureStage.signal,
        error: lk.ConnectException(
          'token rejected for 123456789012345678 at wss://10.0.0.1:7880/rtc',
          reason: lk.ConnectionErrorReason.NotAllowed,
          statusCode: 401,
        ),
        gatewayState: 'connected',
        deviceOffline: false,
        e2ee: true,
        transport: kVoiceFailureTransportLiveKit,
        occurredAt: _fixed,
      );
      expect(record.errorType, 'ConnectException');
      expect(record.httpStatus, 401);
      expect(record.redactedMessage, isNot(contains('123456789012345678')));
      expect(record.redactedMessage, isNot(contains('10.0.0.1')));
      expect(record.redactedMessage, contains('token rejected'));
    });

    test('no error gives dashes and an empty message', () {
      final VoiceFailureRecord record = buildVoiceFailureRecord(
        code: kVoiceSessionErrorPartyJoinTimedOut,
        label: VoiceFailureLabel.joinTimedOut,
        stage: VoiceFailureStage.joinWatchdog,
        error: null,
        gatewayState: 'connected',
        deviceOffline: false,
        e2ee: null,
        transport: kVoiceFailureTransportLiveKit,
        occurredAt: _fixed,
      );
      expect(record.errorType, '-');
      expect(record.httpStatus, isNull);
      expect(record.redactedMessage, isEmpty);
    });
  });

  // Drives the real VoiceSession to the "gateway not connected" refusal in
  // connectToVoiceChannel. The harness's gateway never opens, so its state
  // is disconnected, and an unknown guild channel passes the cached
  // eligibility check.
  group('real voice session, gateway not connected', () {
    Future<void> join(VoiceSessionHarness harness) async {
      final bool joined = await harness.session.connectToVoiceChannel(
        guildId: 'harness-guild',
        channelId: 'harness-voice',
        forceJoin: true,
        skipChannelGate: true,
      );
      expect(joined, isFalse);
      await harness.pumpMicrotasks();
    }

    test('says chat is reconnecting and keeps a record', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create();
      harness.container.listen<VoiceFailureRecord?>(
        visibleVoiceFailureRecordProvider,
        (VoiceFailureRecord? _, VoiceFailureRecord? _) {},
      );

      await join(harness);

      expect(
        harness.state.errorMessage,
        kVoiceSessionErrorPartyChatReconnecting,
      );
      final VoiceFailureRecord? record = harness.container.read(
        visibleVoiceFailureRecordProvider,
      );
      expect(record, isNotNull);
      expect(record!.stage, VoiceFailureStage.gatewayNotReady);
      expect(record.label, VoiceFailureLabel.gatewayNotReady);
      expect(record.gatewayState, 'disconnected');
      expect(record.deviceOffline, isFalse);
      expect(harness.gateway.voiceStateUpdates, isEmpty);
    });

    test('says offline when the device reports no network', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create();
      harness.container
          .read(gatewayDeviceOfflineProvider.notifier)
          .setOffline(value: true);

      await join(harness);

      expect(harness.state.errorMessage, kVoiceSessionErrorPartyNoNetwork);
      final VoiceFailureRecord? record = harness.container.read(
        visibleVoiceFailureRecordProvider,
      );
      expect(record?.stage, VoiceFailureStage.gatewayNotReady);
      expect(record?.label, VoiceFailureLabel.noNetwork);
      expect(record?.deviceOffline, isTrue);
    });
  });
}

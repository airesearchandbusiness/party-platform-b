import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/services/voice_callkit_coordinator.dart';
import 'package:fluxer_app/features/voice/utils/callkit/callkit_policy.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/test_account_user_id.dart';
import '../support/voice_session_harness.dart';

const String _events = 'flutter_callkit_incoming_events';
const MethodChannel _connectivity = MethodChannel(
  'dev.fluttercommunity.plus/connectivity',
);
const String _callId = 'callkit-call';
const String _prefix = 'com.hiennv.flutter_callkit_incoming.';

/// A gateway that is already connecting, so the coordinator's nudge leaves
/// it alone.
class _ConnectingGateway extends FakeGatewayConnection {
  bool connected = false;

  @override
  GatewayState get state =>
      connected ? GatewayState.connected : GatewayState.connecting;
}

/// A connected call with [gateway].
VoiceSessionHarness _call(
  _ConnectingGateway gateway, {
  bool selfMute = false,
}) => VoiceSessionHarness.create(
  overrides: <Override>[gatewayConnectionProvider.overrideWithValue(gateway)],
)..seedConnected(selfMute: selfMute);

/// The mute and hold buttons of the phone's own call screen, driven through
/// the real coordinator and the real VoiceSession.
class _CallScreen {
  _CallScreen(this.harness);

  final VoiceSessionHarness harness;

  static Future<_CallScreen> open(VoiceSessionHarness harness) async {
    final TestDefaultBinaryMessenger messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const EventChannel channel = EventChannel(_events);
    messenger.setMockStreamHandler(
      channel,
      MockStreamHandler.inline(onListen: (_, _) {}),
    );
    addTearDown(() => messenger.setMockStreamHandler(channel, null));
    // The coordinator checks the network before it nudges the gateway.
    messenger.setMockMethodCallHandler(
      _connectivity,
      (MethodCall _) async => <String>['wifi'],
    );
    addTearDown(() => messenger.setMockMethodCallHandler(_connectivity, null));
    final Provider<VoiceCallKitCoordinatorLogic> coordinator =
        Provider<VoiceCallKitCoordinatorLogic>((Ref ref) {
          final VoiceCallKitCoordinatorLogic logic =
              VoiceCallKitCoordinatorLogic(ref)..init();
          ref.onDispose(logic.dispose);
          return logic;
        });
    harness.container.listen(coordinator, (_, _) {});
    final _CallScreen screen = _CallScreen(harness);
    await screen._send('ACTION_CALL_INCOMING', <String, Object>{
      'id': _callId,
      'extra': <String, Object>{kVoiceCallKitExtraChannelId: 'harness-voice'},
    });
    return screen;
  }

  Future<void> mute({required bool muted}) => _send(
    'ACTION_CALL_TOGGLE_MUTE',
    <String, Object>{'id': _callId, 'isMuted': muted},
  );

  Future<void> hold({required bool held}) => _send(
    'ACTION_CALL_TOGGLE_HOLD',
    <String, Object>{'id': _callId, 'isOnHold': held},
  );

  Future<void> _send(String event, Map<String, Object> body) async {
    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
          _events,
          const StandardMethodCodec().encodeSuccessEnvelope(<String, Object>{
            'event': '$_prefix$event',
            'body': body,
          }),
          (_) {},
        );
    await harness.pumpMicrotasks();
  }
}

bool _muted(VoiceSessionHarness harness) =>
    harness.container.read(selfAudioStateProvider).muted;

LocalVoiceStateData _saved(VoiceSessionHarness harness) =>
    harness.container.read(localVoiceStateProvider);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a mute on the call screen is applied while the echo still says muted '
      'after an unsent unmute', () async {
    final _ConnectingGateway gateway = _ConnectingGateway();
    final VoiceSessionHarness harness = _call(gateway, selfMute: true);
    final _CallScreen screen = await _CallScreen.open(harness);
    gateway.updateVoiceStateResult = false;
    await harness.session.toggleSelfMute();
    expect(_muted(harness), isFalse);

    await screen.mute(muted: true);

    expect(_muted(harness), isTrue);
    expect(harness.applicator.calls.last.enabled, isFalse);
  });

  test('ending a hold keeps a player muted whose own mute was unsent when '
      'the hold began', () async {
    final _ConnectingGateway gateway = _ConnectingGateway();
    final VoiceSessionHarness harness = _call(gateway);
    final _CallScreen screen = await _CallScreen.open(harness);
    gateway.updateVoiceStateResult = false;
    await harness.session.toggleSelfMute();

    await screen.hold(held: true);
    // The gateway is back: the mute is echoed.
    harness.container
        .read(voiceStatesMapProvider(kTestAccountUserId).notifier)
        .update(
          const VoiceState(
            userId: kTestAccountUserId,
            channelId: 'harness-voice',
            guildId: 'harness-guild',
            connectionId: 'harness-connection',
            selfMute: true,
          ),
        );
    await screen.hold(held: false);

    expect(_muted(harness), isTrue);
    expect(
      harness.applicator.calls.where(
        (RecordedApplicatorCall call) => call.enabled ?? false,
      ),
      isEmpty,
    );
  });

  test('a hold still mutes an unmuted player and unmutes afterwards', () async {
    final VoiceSessionHarness harness = _call(_ConnectingGateway());
    final _CallScreen screen = await _CallScreen.open(harness);

    await screen.hold(held: true);
    expect(_muted(harness), isTrue);
    await screen.hold(held: false);
    expect(_muted(harness), isFalse);
  });

  group('a hold is not the saved choice', () {
    test('a call that ends on hold leaves the next one unmuted', () async {
      final VoiceSessionHarness harness = _call(_ConnectingGateway());
      final _CallScreen screen = await _CallScreen.open(harness);

      await screen.hold(held: true);
      expect(_muted(harness), isTrue);
      expect(_saved(harness).selfMute, isFalse);

      await harness.session.leaveVoice(endCall: false);
      await harness.pumpMicrotasks();
      expect(_saved(harness).selfMute, isFalse);
      expect(_muted(harness), isFalse);
    });

    test('a mute on the call screen is still saved', () async {
      final VoiceSessionHarness harness = _call(_ConnectingGateway());
      final _CallScreen screen = await _CallScreen.open(harness);

      await screen.mute(muted: true);

      expect(_saved(harness).selfMute, isTrue);
    });

    test('a microphone that does not open after the hold is not saved as '
        'muted', () async {
      final VoiceSessionHarness harness = _call(_ConnectingGateway());
      final _CallScreen screen = await _CallScreen.open(harness);
      await screen.hold(held: true);
      harness.applicator.microphoneFailure = Exception('busy');

      await screen.hold(held: false);
      for (int i = 0; i < 100 && !_muted(harness); i++) {
        await harness.pumpMicrotasks();
      }

      expect(_muted(harness), isTrue);
      expect(_saved(harness).selfMute, isFalse);
    });

    test('deafening on hold lasts past the hold and undeafening then opens '
        'the microphone', () async {
      final VoiceSessionHarness harness = _call(_ConnectingGateway());
      final _CallScreen screen = await _CallScreen.open(harness);
      await screen.hold(held: true);

      await harness.session.toggleSelfDeafen();
      await screen.hold(held: false);
      expect(harness.container.read(selfAudioStateProvider).deafened, isTrue);

      await harness.session.toggleSelfDeafen();
      expect(_muted(harness), isFalse);
      expect(_saved(harness).selfMute, isFalse);
    });

    test('undeafening on hold keeps the microphone closed until the hold '
        'ends', () async {
      final VoiceSessionHarness harness = _call(_ConnectingGateway());
      final _CallScreen screen = await _CallScreen.open(harness);
      await screen.hold(held: true);

      await harness.session.toggleSelfDeafen();
      await harness.session.toggleSelfDeafen();
      expect(harness.container.read(selfAudioStateProvider).deafened, isFalse);
      expect(_muted(harness), isTrue);
      expect(_saved(harness).selfMute, isFalse);
      expect(_saved(harness).selfDeaf, isFalse);

      await screen.hold(held: false);
      expect(_muted(harness), isFalse);
    });

    test('a mute chosen on hold stays after the hold', () async {
      final VoiceSessionHarness harness = _call(_ConnectingGateway());
      final _CallScreen screen = await _CallScreen.open(harness);
      await screen.hold(held: true);

      await harness.session.toggleSelfMute();
      await harness.session.toggleSelfMute();
      await screen.hold(held: false);

      expect(_muted(harness), isTrue);
      expect(_saved(harness).selfMute, isTrue);
    });

    test('asking to be muted on hold counts as a choice', () async {
      final VoiceSessionHarness harness = _call(_ConnectingGateway());
      final _CallScreen screen = await _CallScreen.open(harness);
      await screen.hold(held: true);

      await harness.session.setSelfMute(isMuted: true);
      await screen.hold(held: false);

      expect(_muted(harness), isTrue);
      expect(_saved(harness).selfMute, isTrue);
    });

    test('changing channels on hold keeps the microphone closed', () async {
      final _ConnectingGateway gateway = _ConnectingGateway();
      final VoiceSessionHarness harness = _call(gateway);
      final _CallScreen screen = await _CallScreen.open(harness);
      await screen.hold(held: true);

      gateway.connected = true;
      await harness.session.connectToVoiceChannel(
        guildId: null,
        channelId: 'other-voice',
        skipChannelGate: true,
      );

      final GatewayVoiceStateUpdate join =
          gateway.voiceStateUpdates.last.update;
      expect(join.channelId, 'other-voice');
      expect(join.selfMute, isTrue);
      expect(_saved(harness).selfMute, isFalse);
    });
  });
}

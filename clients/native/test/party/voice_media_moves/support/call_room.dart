import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_capability_providers.dart';
import 'package:fluxer_app/features/voice/services/voice_settings_applicator.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_notices.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';

import '../../../helpers/test_account_user_id.dart';
import '../../audio_devices/support/audio_device_test_support.dart';
import '../../support/voice_session_harness.dart';

const String kGuild = 'guild';

// ignore: avoid_implementing_value_types -- a stand-in, never compared
class _SharePublication implements LocalTrackPublication<LocalVideoTrack> {
  @override
  bool get isScreenShare => true;

  @override
  bool get muted => false;

  @override
  final LocalVideoTrack track = _ShareTrack();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// A camera that was on in this room, as livekit_client keeps it: the track
/// stays published, and closed while [muted].
// ignore: avoid_implementing_value_types -- a stand-in, never compared
class CameraPublication implements LocalTrackPublication<LocalVideoTrack> {
  @override
  bool get isScreenShare => false;

  @override
  bool muted = false;

  @override
  final CameraTrack track = CameraTrack();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class CameraTrack extends Fake implements LocalVideoTrack {
  int restarts = 0;

  @override
  Future<void> restartTrack([
    LocalTrackOptions? options,
    bool stopProcessor = true,
  ]) async => restarts++;
}

class _ShareTrack extends Fake implements LocalVideoTrack {}

/// The player in one room. Only what runs here counts as on.
// ignore: avoid_implementing_value_types -- a stand-in, never compared
class CallParticipant implements LocalParticipant {
  CallParticipant(this._call);

  final Call _call;
  final ChangeNotifier _listeners = ChangeNotifier();

  @override
  void addListener(VoidCallback listener) => _listeners.addListener(listener);

  @override
  void removeListener(VoidCallback listener) =>
      _listeners.removeListener(listener);

  @override
  void notifyListeners() => _listeners.notifyListeners();

  bool cameraOn = false;
  bool sharing = false;
  CameraPublication? camera;

  @override
  String get identity => 'user_$kTestAccountUserId';

  @override
  List<LocalTrackPublication<LocalVideoTrack>> get videoTrackPublications =>
      <LocalTrackPublication<LocalVideoTrack>>[
        ?camera,
        if (sharing) _SharePublication(),
      ];

  @override
  List<LocalTrackPublication<LocalAudioTrack>> get audioTrackPublications =>
      const <LocalTrackPublication<LocalAudioTrack>>[];

  @override
  LocalTrackPublication? getTrackPublicationBySource(TrackSource source) =>
      null;

  @override
  bool isCameraEnabled() => cameraOn;

  @override
  Future<LocalTrackPublication?> setCameraEnabled(
    bool enabled, {
    CameraCaptureOptions? cameraCaptureOptions,
  }) async {
    if (enabled) {
      _call.log.add('camera');
      await _call.beforeCamera?.call();
      if (_call.cameraFails) {
        throw StateError('no camera');
      }
    }
    cameraOn = enabled;
    notifyListeners();
    return null;
  }

  @override
  Future<LocalTrackPublication?> setMicrophoneEnabled(
    bool enabled, {
    AudioCaptureOptions? audioCaptureOptions,
  }) async => null;

  @override
  Future<LocalTrackPublication?> setScreenShareEnabled(
    bool enabled, {
    bool? captureScreenAudio,
    ScreenShareCaptureOptions? screenShareCaptureOptions,
  }) async {
    if (enabled) {
      _call.log.add('share');
      if (_call.shareFails) {
        throw StateError('no capture');
      }
    }
    if (sharing != enabled) {
      sharing = enabled;
      notifyListeners();
    }
    return null;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Someone else, already in the room with an open microphone.
// ignore: avoid_implementing_value_types -- a stand-in, never compared
class _Teammate extends Fake implements RemoteParticipant {
  _Teammate(Call call) : audioTrackPublications = [_RemoteMic(call)];

  @override
  final List<RemoteTrackPublication<RemoteAudioTrack>> audioTrackPublications;

  @override
  String get identity => 'user_2_teammate';
}

// ignore: avoid_implementing_value_types -- a stand-in, never compared
class _RemoteMic implements RemoteTrackPublication<RemoteAudioTrack> {
  _RemoteMic(this._call);

  final Call _call;

  @override
  TrackSource get source => TrackSource.microphone;

  @override
  RemoteAudioTrack? get track => null;

  @override
  bool subscribed = false;

  @override
  Future<void> subscribe() async {
    subscribed = true;
    _call.log.add('hear');
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class CallRoom extends Room {
  CallRoom(this._call) : me = CallParticipant(_call);

  final Call _call;
  final CallParticipant me;
  bool _joined = false;

  @override
  ConnectionState get connectionState =>
      _joined ? ConnectionState.connected : ConnectionState.disconnected;

  @override
  LocalParticipant? get localParticipant => _joined ? me : null;

  @override
  late final UnmodifiableMapView<String, RemoteParticipant> remoteParticipants =
      UnmodifiableMapView<String, RemoteParticipant>(
        <String, RemoteParticipant>{'2': _Teammate(_call)},
      );

  @override
  Future<void> connect(
    String url,
    String token, {
    ConnectOptions? connectOptions,
    RoomOptions? roomOptions,
    FastConnectOptions? fastConnectOptions,
  }) async => _joined = true;

  @override
  Future<void> disconnect() async {
    _joined = false;
    me
      ..cameraOn = false
      ..sharing = false;
  }
}

class _CallApplicator extends FakeVoiceSettingsApplicator {
  _CallApplicator(this._call);

  final Call _call;

  @override
  Future<void> setMicrophoneEnabled({
    required Room room,
    required VoiceSettingsState settings,
    required bool enabled,
    int? channelBitrate,
  }) async {
    if (enabled && _call.microphoneFails) {
      throw StateError('no microphone');
    }
  }

  @override
  Future<bool> setScreenShareEnabled({
    required LocalParticipant participant,
    required Room room,
    required VoiceSettingsState settings,
    required bool enabled,
    bool captureScreenAudio = false,
    String? sourceId,
    void Function(Object? error)? onBroadcastSettled,
  }) async {
    if (enabled && _call.shareAsksFirst) {
      _call.log.add('ask');
      return true;
    }
    await participant.setScreenShareEnabled(enabled);
    return false;
  }
}

class _OnlineGateway extends FakeGatewayConnection {
  @override
  GatewayState get state => GatewayState.connected;
}

/// A call through the real VoiceSession, from the join on: the rooms, the
/// capture and the server's answers are stand-ins.
class Call {
  Call({List<Override> overrides = const <Override>[]}) {
    harness = VoiceSessionHarness.create(
      overrides: <Override>[
        audioDevicesWindowShownProvider.overrideWithValue(true),
        audioDevicesWindowFocusedProvider.overrideWithValue(true),
        gatewayConnectionProvider.overrideWithValue(gateway),
        voiceSettingsApplicatorProvider.overrideWithValue(
          _CallApplicator(this),
        ),
        screenShareCapabilityProvider.overrideWith(
          (Ref ref) => Future<bool>.value(true),
        ),
        ...overrides,
      ],
    );
    harness.container.listen(
      screenShareCapabilityProvider,
      (AsyncValue<bool>? _, AsyncValue<bool> _) {},
    );
    toasts = recordToasts(harness.container);
    gateway.onVoiceStateUpdate = _answer;
    harness.session.debugCreateRoom = (RoomOptions _) {
      final CallRoom room = CallRoom(this);
      rooms.add(room);
      addTearDown(room.dispose);
      return room;
    };
  }

  late final VoiceSessionHarness harness;
  late final List<String> toasts;
  final FakeGatewayConnection gateway = _OnlineGateway();
  final List<CallRoom> rooms = <CallRoom>[];

  /// What was opened, and whom the player can hear, in order.
  final List<String> log = <String>[];
  bool cameraFails = false;
  bool shareFails = false;
  bool microphoneFails = false;

  /// As on an iPhone: a start only asks the player, and nothing runs yet.
  bool shareAsksFirst = false;
  Future<void> Function()? beforeCamera;

  /// While false the server's answers are held back.
  bool answers = true;
  String _connection = '';

  CallParticipant get me => rooms.last.me;

  VoiceState? get server => harness.voiceStates[_connection];

  List<GatewayVoiceStateUpdate> get sent => <GatewayVoiceStateUpdate>[
    for (final RecordedVoiceStateUpdate sent in gateway.voiceStateUpdates)
      sent.update,
  ];

  void _answer(GatewayVoiceStateUpdate update) {
    if (answers && update.connectionId == _connection) {
      _tell(
        channelId: update.channelId,
        selfVideo: update.selfVideo,
        selfStream: update.selfStream,
      );
    }
  }

  void _tell({
    required String? channelId,
    bool selfVideo = false,
    bool selfStream = false,
  }) {
    final VoiceState state = VoiceState(
      userId: kTestAccountUserId,
      channelId: channelId,
      guildId: kGuild,
      connectionId: _connection,
      selfVideo: selfVideo,
      selfStream: selfStream,
    );
    harness.container
        .read(voiceStatesMapProvider(kTestAccountUserId).notifier)
        .update(state);
    harness.session.handleSelfVoiceStateUpdate(state);
  }

  void _serve(String channelId, {String endpoint = 'voice-1'}) =>
      harness.session.handleVoiceServerUpdate(
        VoiceServerUpdateEvent(
          token: 'token',
          endpoint: endpoint,
          connectionId: _connection,
          guildId: kGuild,
          channelId: channelId,
        ),
      );

  Future<void> join(String channelId, {required String connection}) async {
    final bool joined = await harness.session.connectToVoiceChannel(
      guildId: kGuild,
      channelId: channelId,
      forceJoin: true,
      skipChannelGate: true,
    );
    expect(joined, isTrue);
    _connection = connection;
    _tell(channelId: channelId);
    _serve(channelId);
    await settle();
    expect(harness.state.isConnected, isTrue);
    expect(harness.state.channelId, channelId);
  }

  /// A moderator moves the player: the server keeps the connection and what
  /// it says about the camera and the share.
  Future<void> moveTo(String channelId) async {
    final VoiceState before = server!;
    _tell(
      channelId: channelId,
      selfVideo: before.selfVideo,
      selfStream: before.selfStream,
    );
    _serve(channelId);
    await settle();
    expect(harness.state.isConnected, isTrue);
    expect(harness.state.channelId, channelId);
  }

  /// The connection to the server is down while the call itself goes on.
  void loseGateway() {
    gateway.updateVoiceStateResult = false;
    answers = false;
  }

  Future<void> resumeGateway() async {
    gateway.updateVoiceStateResult = true;
    answers = true;
    harness.session.handleGatewayResumed();
    await settle();
  }

  /// The server says something this device never reported.
  void claim({required bool selfStream}) =>
      _tell(channelId: harness.state.channelId, selfStream: selfStream);

  void startRegionChange() =>
      _serve(harness.state.channelId!, endpoint: 'voice-${rooms.length + 1}');

  Future<void> changeRegion() async {
    startRegionChange();
    await settle();
    expect(harness.state.isReconnecting, isFalse);
  }

  Future<void> share() => harness.session.toggleSelfStream(
    screenShareNotificationText: 'sharing',
    source: const ScreenShareSource(
      id: 'game',
      name: 'Game',
      kind: ScreenShareSourceKind.window,
    ),
  );

  Future<void> settle() async {
    for (int i = 0; i < 30; i++) {
      await harness.pumpMicrotasks();
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
  }
}

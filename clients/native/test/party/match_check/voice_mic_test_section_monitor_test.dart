// The real microphone test section over a pretend WebRTC plugin: what a
// monitor sees, and that stopping at any moment lets go of the microphone.

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/voice_mic_test_section.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/video_quality_caps.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_noise_filter_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/services/voice_settings_applicator.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/audio_devices/default_output_binding.dart';
import 'package:fluxer_app/party/match_check/mic_test_monitor.dart';

import '../../helpers/core_test_provider_overrides.dart';
import '../../helpers/test_l10n.dart';
import 'support/match_check_app.dart';
import 'support/match_check_fakes.dart';

const MethodCodec _codec = StandardMethodCodec();

/// Plays the native side of the WebRTC and LiveKit plugins.
class _FakePlugins {
  _FakePlugins(this.messenger) {
    messenger.allMessagesHandler = _answer;
    addTearDown(() => messenger.allMessagesHandler = null);
  }

  final TestDefaultBinaryMessenger messenger;
  final List<MethodCall> calls = <MethodCall>[];

  /// While set, opening the microphone waits for it.
  Completer<void>? holdMicrophone;

  /// While set, opening the first peer connection waits for it.
  Completer<void>? holdPeerConnection;
  PlatformException? microphoneError;
  int _streams = 0;
  int _peers = 0;
  final Set<String> liveStreams = <String>{};
  final Set<String> livePeers = <String>{};
  String? visualizerChannel;

  int count(String method) =>
      calls.where((MethodCall call) => call.method == method).length;

  Future<ByteData?>? _answer(
    String channel,
    MessageHandler? handler,
    ByteData? message,
  ) {
    if (channel == 'FlutterWebRTC.Method' || channel == 'livekit_client') {
      return _reply(message);
    }
    // Event channels: accept the listen and the cancel.
    if (channel.startsWith('FlutterWebRTC') ||
        channel.startsWith('io.livekit.audio.visualizer/')) {
      if (channel.startsWith('io.livekit') &&
          _codec.decodeMethodCall(message).method == 'listen') {
        visualizerChannel = channel;
      }
      return Future<ByteData?>.value(_codec.encodeSuccessEnvelope(null));
    }
    if (handler != null) {
      return handler(message);
    }
    return Future<ByteData?>.value();
  }

  Future<ByteData?> _reply(ByteData? message) async {
    final MethodCall call = _codec.decodeMethodCall(message);
    calls.add(call);
    try {
      return _codec.encodeSuccessEnvelope(await _result(call));
    } on PlatformException catch (error) {
      return _codec.encodeErrorEnvelope(
        code: error.code,
        message: error.message,
      );
    }
  }

  String _argument(MethodCall call, String name) =>
      (call.arguments as Map<Object?, Object?>)[name]! as String;

  Map<String, Object?> _track(int number) => <String, Object?>{
    'id': 'track-$number',
    'label': 'Yeti',
    'kind': 'audio',
    'enabled': true,
  };

  Future<Object?> _result(MethodCall call) async {
    switch (call.method) {
      case 'getUserMedia':
        await holdMicrophone?.future;
        if (microphoneError case final PlatformException error) {
          throw error;
        }
        final int number = ++_streams;
        liveStreams.add('stream-$number');
        return <String, Object?>{
          'streamId': 'stream-$number',
          'audioTracks': <Object?>[_track(number)],
          'videoTracks': <Object?>[],
        };
      case 'streamDispose':
        liveStreams.remove(_argument(call, 'streamId'));
        return null;
      case 'createPeerConnection':
        await holdPeerConnection?.future;
        final String id = 'peer-${++_peers}';
        livePeers.add(id);
        return <String, Object?>{'peerConnectionId': id};
      case 'peerConnectionDispose':
        livePeers.remove(_argument(call, 'peerConnectionId'));
        return null;
      case 'createVideoRenderer':
        return <String, Object?>{'textureId': 7};
      case 'createOffer' || 'createAnswer':
        return <String, Object?>{
          'sdp': 'v=0',
          'type': call.method == 'createOffer' ? 'offer' : 'answer',
        };
      case 'addTrack':
        return <String, Object?>{
          'senderId': 'sender',
          'track': _track(_streams),
          'ownsTrack': true,
          'rtpParameters': <String, Object?>{
            'transactionId': '',
            'rtcp': <String, Object?>{'cname': '', 'reducedSize': false},
            'headerExtensions': <Object?>[],
            'encodings': <Object?>[],
            'codecs': <Object?>[],
          },
        };
      case 'startVisualizer':
        return true;
      default:
        return null;
    }
  }

  /// One reading of the level meter.
  Future<void> emitLevel(List<double> bars) => messenger.handlePlatformMessage(
    visualizerChannel!,
    _codec.encodeSuccessEnvelope(bars),
    (ByteData? _) {},
  );
}

class _NoNoiseFilter extends VoiceNoiseFilter {
  @override
  Set<NoiseSuppressionBackend> build() => const <NoiseSuppressionBackend>{};

  @override
  Future<void> prepareCapture() async {}
}

/// Everything a monitor was told, in order.
class _Log {
  final List<String> events = <String>[];
  final List<double> levels = <double>[];

  late final MicTestMonitor monitor = MicTestMonitor(
    onStarting: () => events.add('starting'),
    onStarted: () => events.add('started'),
    onLevel: levels.add,
    onFailed: ({required bool permissionDenied}) =>
        events.add('failed${permissionDenied ? ' denied' : ''}'),
    onStopped: () => events.add('stopped'),
  );
}

/// The same list for every pump of a test: a second database would be one
/// too many.
List<Override> _overrides() => <Override>[
  ...coreTestProviderOverrides(),
  voiceSessionProvider.overrideWith(FakeMatchVoiceSession.new),
  voiceSettingsProvider.overrideWith(FakeMatchVoiceSettings.new),
  voiceNoiseFilterProvider.overrideWith(_NoNoiseFilter.new),
  defaultAudioOutputHookProvider.overrideWithValue(() async {}),
  voiceSettingsApplicatorProvider.overrideWithValue(
    const VoiceSettingsApplicator(
      unavailableBackends: NoiseSuppressionBackend.native,
      videoQualityCaps: VideoQualityCaps.base,
    ),
  ),
];

/// Lets every pending plugin call answer. Not pumpAndSettle: a live track
/// keeps a statistics timer. Cancelling a stream answers outside the test's
/// fake time, so real turns of the event loop are needed between the pumps.
Future<void> _settle(WidgetTester tester) async {
  for (int i = 0; i < 20; i++) {
    await tester.pump();
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
  }
  await tester.pump();
}

FluxerButton _button(WidgetTester tester) =>
    tester.widget<FluxerButton>(find.byType(FluxerButton));

Future<void> _start(WidgetTester tester) async {
  unawaited(_button(tester).onPressedAsync!());
  await _settle(tester);
}

final TargetPlatformVariant _linux = TargetPlatformVariant.only(
  TargetPlatform.linux,
);

void main() {
  late _FakePlugins plugins;
  late List<Override> overrides;

  void install(WidgetTester tester) {
    plugins = _FakePlugins(tester.binding.defaultBinaryMessenger);
    overrides = _overrides();
  }

  Future<void> show(WidgetTester tester, MicTestMonitor? monitor) =>
      tester.pumpWidget(
        matchCheckApp(
          overrides: overrides,
          child: VoiceMicTestSection(monitor: monitor),
        ),
      );

  void expectAllReleased() {
    expect(plugins.liveStreams, isEmpty);
    expect(plugins.livePeers, isEmpty);
    expect(
      plugins.count('videoRendererDispose'),
      plugins.count('createVideoRenderer'),
    );
  }

  testWidgets('a run reports its start, its levels and its stop', (
    WidgetTester tester,
  ) async {
    install(tester);
    final _Log log = _Log();
    await show(tester, log.monitor);
    expect(log.monitor.isAttached, isTrue);
    await _start(tester);
    expect(log.events, <String>['starting', 'started']);
    expect(plugins.liveStreams, hasLength(1));
    expect(plugins.livePeers, hasLength(2));

    await plugins.emitLevel(<double>[0.1, 0.7, 0.3]);
    await _settle(tester);
    expect(log.levels, <double>[0.7]);

    await tester.tap(find.byType(FluxerButton));
    await _settle(tester);
    expect(log.events, <String>['starting', 'started', 'stopped']);
    expect(
      _button(tester).semanticLabel,
      testL10n.audioAndVideoMicTestStartLabel,
    );
    expectAllReleased();
  }, variant: _linux);

  testWidgets('without a monitor it starts and stops as before', (
    WidgetTester tester,
  ) async {
    install(tester);
    await show(tester, null);
    await _start(tester);
    expect(
      _button(tester).semanticLabel,
      testL10n.audioAndVideoMicTestStopLabel,
    );
    expect(plugins.liveStreams, hasLength(1));
    await tester.tap(find.byType(FluxerButton));
    await _settle(tester);
    expectAllReleased();
    expect(plugins.count('getUserMedia'), 1);
    expect(plugins.count('createPeerConnection'), 2);
  }, variant: _linux);

  testWidgets('a stop while the microphone opens leaves nothing open', (
    WidgetTester tester,
  ) async {
    install(tester);
    final _Log log = _Log();
    await show(tester, log.monitor);
    final Completer<void> hold = plugins.holdMicrophone = Completer<void>();
    await _start(tester);
    expect(plugins.count('getUserMedia'), 1);
    unawaited(log.monitor.stop());
    await _settle(tester);
    expect(log.events, <String>['starting', 'stopped']);
    hold.complete();
    await _settle(tester);
    expectAllReleased();
    expect(plugins.count('streamDispose'), 1);
    expect(plugins.count('createPeerConnection'), 0);
    expect(log.events, <String>['starting', 'stopped']);
  }, variant: _linux);

  testWidgets('leaving while the microphone opens leaves nothing open', (
    WidgetTester tester,
  ) async {
    install(tester);
    final _Log log = _Log();
    await show(tester, log.monitor);
    final Completer<void> hold = plugins.holdMicrophone = Completer<void>();
    await _start(tester);
    await tester.pumpWidget(const SizedBox());
    expect(log.monitor.isAttached, isFalse);
    hold.complete();
    await _settle(tester);
    expectAllReleased();
    expect(plugins.count('streamDispose'), 1);
    expect(plugins.count('createPeerConnection'), 0);
    expect(log.events, <String>['starting', 'stopped']);
    expect(tester.takeException(), isNull);
  }, variant: _linux);

  testWidgets('a stop while the playback opens closes it too', (
    WidgetTester tester,
  ) async {
    install(tester);
    final _Log log = _Log();
    await show(tester, log.monitor);
    final Completer<void> hold = plugins.holdPeerConnection = Completer<void>();
    await _start(tester);
    expect(plugins.liveStreams, hasLength(1));
    unawaited(log.monitor.stop());
    await _settle(tester);
    expect(plugins.liveStreams, isEmpty, reason: 'does not wait for playback');
    hold.complete();
    await _settle(tester);
    expectAllReleased();
    expect(plugins.count('createPeerConnection'), 1);
  }, variant: _linux);

  testWidgets('a new start right after a stop leaves exactly one test', (
    WidgetTester tester,
  ) async {
    install(tester);
    final _Log log = _Log();
    await show(tester, log.monitor);
    final Completer<void> hold = plugins.holdMicrophone = Completer<void>();
    final Future<void> Function() start = _button(tester).onPressedAsync!;
    unawaited(start());
    await _settle(tester);
    unawaited(log.monitor.stop());
    unawaited(start());
    await _settle(tester);
    expect(plugins.count('getUserMedia'), 2);
    hold.complete();
    await _settle(tester);
    expect(log.events, <String>['starting', 'stopped', 'starting', 'started']);
    expect(plugins.liveStreams, hasLength(1));
    expect(plugins.livePeers, hasLength(2));
    expect(
      _button(tester).semanticLabel,
      testL10n.audioAndVideoMicTestStopLabel,
    );

    await tester.pumpWidget(const SizedBox());
    await _settle(tester);
    expectAllReleased();
  }, variant: _linux);

  testWidgets('a stop and a dispose at once release each part once', (
    WidgetTester tester,
  ) async {
    install(tester);
    final _Log log = _Log();
    await show(tester, log.monitor);
    await _start(tester);
    unawaited(log.monitor.stop());
    unawaited(log.monitor.stop());
    await tester.pumpWidget(const SizedBox());
    await _settle(tester);
    expectAllReleased();
    expect(plugins.count('streamDispose'), 1);
    expect(plugins.count('peerConnectionDispose'), 2);
    expect(plugins.count('videoRendererDispose'), 1);
    expect(plugins.count('stopVisualizer'), 1);
    expect(log.events, <String>['starting', 'started', 'stopped']);
    expect(tester.takeException(), isNull);
  }, variant: _linux);

  testWidgets('a microphone that does not open is reported once', (
    WidgetTester tester,
  ) async {
    install(tester);
    plugins.microphoneError = PlatformException(
      code: 'getUserMediaFailed',
      message: 'device busy',
    );
    final _Log log = _Log();
    await show(tester, log.monitor);
    await _start(tester);
    expect(log.events, <String>['starting', 'failed']);
    expectAllReleased();
  }, variant: _linux);

  testWidgets('a new monitor takes over from the old one', (
    WidgetTester tester,
  ) async {
    install(tester);
    final _Log first = _Log();
    final _Log second = _Log();
    await show(tester, first.monitor);
    await show(tester, second.monitor);
    expect(first.monitor.isAttached, isFalse);
    expect(second.monitor.isAttached, isTrue);
  }, variant: _linux);
}

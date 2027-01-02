// The microphone a LiveKit call captures from after the player picks another
// one. The track is livekit_client's own, so its mute, unmute and restart
// rules are real; only the native capture is a stand-in.

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' as rtc;
import 'package:fluxer_app/features/voice/domain/video_quality_caps.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/services/voice_settings_applicator.dart';
import 'package:livekit_client/livekit_client.dart';

const MethodChannel _webrtc = MethodChannel('FlutterWebRTC.Method');

const VoiceSettingsApplicator _applicator = VoiceSettingsApplicator(
  unavailableBackends: <NoiseSuppressionBackend>{},
  videoQualityCaps: VideoQualityCaps.full,
);

class _Sender extends Fake implements rtc.RTCRtpSender {
  rtc.MediaStreamTrack? sending;

  @override
  Future<void> replaceTrack(rtc.MediaStreamTrack? track) async =>
      sending = track;
}

class _Transceiver extends Fake implements rtc.RTCRtpTransceiver {
  @override
  final _Sender sender = _Sender();
}

// ignore: avoid_implementing_value_types -- a stand-in, never compared
class _Publication implements LocalTrackPublication<LocalAudioTrack> {
  _Publication(this.track);

  @override
  final LocalAudioTrack track;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Switches a published microphone as livekit_client does: one call at a
/// time, and only by muting and unmuting the track.
// ignore: avoid_implementing_value_types -- a stand-in, never compared
class _Participant implements LocalParticipant {
  _Participant(LocalAudioTrack track) : _microphone = _Publication(track);

  final _Publication _microphone;
  Future<void> _last = Future<void>.value();

  @override
  LocalTrackPublication? getTrackPublicationBySource(TrackSource source) =>
      source == TrackSource.microphone ? _microphone : null;

  @override
  Future<LocalTrackPublication?> setMicrophoneEnabled(
    bool enabled, {
    AudioCaptureOptions? audioCaptureOptions,
  }) {
    final Future<void> run = _last.then(
      (_) => enabled ? _microphone.track.unmute() : _microphone.track.mute(),
    );
    _last = run.catchError((Object _) {});
    return run.then((_) => _microphone);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Room extends Room {
  _Room(this.localParticipant);

  @override
  final LocalParticipant localParticipant;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final List<Map<Object?, Object?>> captures = <Map<Object?, Object?>>[];
  Completer<void>? captureGate;
  bool busy = false;

  setUp(() {
    captures.clear();
    busy = false;
    captureGate = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_webrtc, (MethodCall call) async {
          if (call.method != 'getUserMedia') {
            return null;
          }
          final Map<Object?, Object?> arguments =
              call.arguments as Map<Object?, Object?>;
          final Map<Object?, Object?> constraints =
              arguments['constraints']! as Map<Object?, Object?>;
          captures.add(constraints['audio']! as Map<Object?, Object?>);
          final String id = '${captures.length}';
          await captureGate?.future;
          if (busy) {
            throw PlatformException(code: 'getUserMedia', message: 'busy');
          }
          return <String, Object?>{
            'streamId': 'stream$id',
            'audioTracks': <Object?>[
              <String, Object?>{
                'id': 'track$id',
                'label': 'microphone',
                'kind': 'audio',
                'enabled': true,
              },
            ],
            'videoTracks': <Object?>[],
          };
        });
  });
  tearDown(
    () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_webrtc, null),
  );

  const VoiceSettingsState webcam = VoiceSettingsState(inputDeviceId: 'webcam');
  const VoiceSettingsState headset = VoiceSettingsState(
    inputDeviceId: 'headset',
  );

  String? source(Map<Object?, Object?> audio) {
    for (final Object? entry
        in (audio['optional'] as List<Object?>?) ?? const <Object?>[]) {
      if (entry is Map && entry.containsKey('sourceId')) {
        return entry['sourceId'] as String?;
      }
    }
    return null;
  }

  Future<(_Room, LocalAudioTrack)> talkingOn(
    VoiceSettingsState settings,
  ) async {
    final LocalAudioTrack track = await LocalAudioTrack.create(
      _applicator.buildAudioCaptureOptions(settings),
    );
    track.transceiver = _Transceiver();
    await track.start();
    final _Room room = _Room(_Participant(track));
    addTearDown(room.dispose);
    addTearDown(track.dispose);
    return (room, track);
  }

  Future<void> change(_Room room, VoiceSettingsState settings) =>
      _applicator.refreshMicrophone(
        room: room,
        settings: settings,
        microphoneEnabled: true,
      );

  Future<void> set(
    _Room room,
    VoiceSettingsState settings, {
    required bool enabled,
  }) => _applicator.setMicrophoneEnabled(
    room: room,
    settings: settings,
    enabled: enabled,
  );

  test('another microphone is used at once', () async {
    final (_Room room, LocalAudioTrack track) = await talkingOn(webcam);
    expect(source(captures.single), 'webcam');

    await change(room, headset);

    expect(captures.map(source), <String>['webcam', 'headset']);
    expect(track.muted, isFalse);
  });

  test('going back to the default microphone asks for no device', () async {
    final (_Room room, LocalAudioTrack _) = await talkingOn(webcam);
    await change(room, const VoiceSettingsState());
    expect(captures.map(source), <String?>['webcam', null]);
  });

  test('a changed noise setting is used at once', () async {
    final (_Room room, LocalAudioTrack track) = await talkingOn(headset);
    await change(
      room,
      headset.copyWith(voiceProcessingMode: VoiceProcessingMode.studio),
    );
    expect(track.currentOptions.echoCancellation, isFalse);
    expect(captures.last, isNot(captures.first));
  });

  test('a microphone picked while muted is used on unmute', () async {
    final (_Room room, LocalAudioTrack track) = await talkingOn(webcam);
    await set(room, webcam, enabled: false);
    expect(track.muted, isTrue);
    expect(captures, hasLength(1));

    await set(room, headset, enabled: true);

    expect(captures.map(source), <String>['webcam', 'headset']);
    expect(track.muted, isFalse);
  });

  test('a device change after a pick that did not open is heard', () async {
    final (_Room room, LocalAudioTrack track) = await talkingOn(webcam);
    busy = true;
    await expectLater(change(room, headset), throwsA(anything));
    expect(track.muted, isTrue);

    Future<void> deviceChange() => _applicator
        .refreshMicrophoneAfterRouteChange(room: room, settings: webcam);
    await expectLater(deviceChange(), throwsA(anything));
    expect(track.muted, isTrue);

    busy = false;
    await deviceChange();

    expect(source(captures.last), 'webcam');
    expect(track.mediaStreamTrack.enabled, isTrue);
    expect(track.muted, isFalse, reason: 'the others hear the player');
  });

  test('a microphone lost while talking is heard once one opens', () async {
    final (_Room room, LocalAudioTrack track) = await talkingOn(headset);
    busy = true;
    await expectLater(
      _applicator.refreshMicrophoneAfterRouteChange(
        room: room,
        settings: webcam,
      ),
      throwsA(anything),
    );
    expect(track.muted, isTrue, reason: 'nothing captures');

    busy = false;
    await set(room, webcam, enabled: true);

    expect(source(captures.last), 'webcam');
    expect(track.muted, isFalse);
  });

  test('two quick picks end on the last one', () async {
    final (_Room room, LocalAudioTrack track) = await talkingOn(webcam);
    final Completer<void> gate = captureGate = Completer<void>();
    final Future<void> first = change(room, headset);
    await pumpEventQueue();
    expect(source(captures.last), 'headset');

    final Future<void> second = change(
      room,
      const VoiceSettingsState(inputDeviceId: 'desk'),
    );
    await pumpEventQueue();
    gate.complete();
    await Future.wait(<Future<void>>[first, second]);

    expect(source(captures.last), 'desk');
    expect(track.currentOptions.deviceId, 'desk');
    expect(track.muted, isFalse);
  });
}

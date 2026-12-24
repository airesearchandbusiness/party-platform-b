// Stand-ins for remote voice tracks and for the WebRTC plugin's channel, so a
// test sees which volume each track would really get.

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' show MediaStreamTrack;
import 'package:fluxer_app/features/voice/domain/voice_media_participant.dart';
import 'package:livekit_client/livekit_client.dart';

import '../../support/voice_session_harness.dart';

class FakeMediaTrack extends Fake implements MediaStreamTrack {
  FakeMediaTrack(this.id);

  @override
  final String id;

  /// Only audio tracks reach the platform's setVolume.
  @override
  String get kind => 'audio';
}

class FakeRemoteAudio extends Fake implements RemoteAudioTrack {
  FakeRemoteAudio(String id) : mediaStreamTrack = FakeMediaTrack(id);

  @override
  final MediaStreamTrack mediaStreamTrack;
}

/// Someone in the call with one microphone track per id in `trackIds`.
class FakeMediaParticipant extends Fake implements VoiceMediaParticipant {
  FakeMediaParticipant(this.userId, List<String> trackIds)
    : voiceAudioTracks = <AudioTrack>[
        for (final String id in trackIds) FakeRemoteAudio(id),
      ];

  @override
  final String userId;

  @override
  final List<AudioTrack> voiceAudioTracks;
}

class FakeMediaRoom extends Fake implements VoiceMediaRoom {
  FakeMediaRoom(this.participants);

  @override
  final List<VoiceMediaParticipant> participants;
}

/// The shared fake mesh, with people in it.
class PeopledMesh extends FakeVoiceMeshTransport {
  PeopledMesh(this.participants);

  @override
  final List<VoiceMediaParticipant> participants;
}

/// Records every setVolume the WebRTC plugin receives, in order.
class VolumeChannel {
  VolumeChannel._();

  factory VolumeChannel.install() {
    final VolumeChannel channel = VolumeChannel._();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, channel._answer);
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(_channel, null),
    );
    return channel;
  }

  static const MethodChannel _channel = MethodChannel('FlutterWebRTC.Method');

  final List<(String trackId, double volume)> calls = <(String, double)>[];

  /// Tracks the platform no longer knows.
  final Set<String> gone = <String>{};

  /// While set, no setVolume call is answered until it completes.
  Completer<void>? gate;

  /// The volume each track ended on.
  Map<String, double> get last => <String, double>{
    for (final (String id, double volume) in calls) id: volume,
  };

  Future<Object?> _answer(MethodCall call) async {
    if (call.method != 'setVolume') {
      return null;
    }
    final Map<Object?, Object?> args = call.arguments as Map<Object?, Object?>;
    final String id = args['trackId']! as String;
    calls.add((id, args['volume']! as double));
    await gate?.future;
    if (gone.contains(id)) {
      throw PlatformException(
        code: 'setVolume',
        message: 'Unable to find provided track',
      );
    }
    return null;
  }
}

import 'package:flutter_webrtc/flutter_webrtc.dart' as rtc;
import 'package:livekit_client/livekit_client.dart';

class _FakeMediaTrack implements rtc.MediaStreamTrack {
  @override
  bool enabled = true;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// A published microphone track with livekit_client's own rules: mute and
/// unmute do nothing when the track is already in that state, and a restart
/// installs a new, enabled capture track without looking at the mute.
class FakeMicrophoneTrack implements LocalAudioTrack {
  /// Runs while a restart is creating its new capture track.
  Future<void> Function()? beforeRestart;

  int restarts = 0;
  bool _muted = false;
  bool _active = true;
  rtc.MediaStreamTrack _track = _FakeMediaTrack();

  @override
  bool get muted => _muted;

  @override
  bool get isActive => _active;

  @override
  rtc.MediaStreamTrack get mediaStreamTrack => _track;

  @override
  rtc.RTCRtpSender? get sender => null;

  @override
  Future<bool> mute({bool stopOnMute = true}) async {
    if (_muted) {
      return false;
    }
    _track.enabled = false;
    await stop();
    return _muted = true;
  }

  @override
  Future<bool> unmute({bool stopOnMute = true}) async {
    if (!_muted) {
      return false;
    }
    await restartTrack();
    _muted = false;
    return true;
  }

  @override
  Future<void> restartTrack([LocalTrackOptions? options]) async {
    await beforeRestart?.call();
    restarts++;
    _track = _FakeMediaTrack();
    _active = true;
  }

  @override
  Future<bool> stop() async {
    final bool wasActive = _active;
    _active = false;
    return wasActive;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// ignore: avoid_implementing_value_types -- a real one needs a connected engine.
class _FakePublication implements LocalTrackPublication<LocalAudioTrack> {
  _FakePublication(this.track);

  @override
  TrackSource get source => TrackSource.microphone;

  @override
  final LocalAudioTrack track;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// ignore: avoid_implementing_value_types -- a real one needs a connected engine.
class _FakeParticipant implements LocalParticipant {
  _FakeParticipant(this._publication);

  final _FakePublication _publication;

  @override
  String get identity => 'harness-self';

  @override
  List<LocalTrackPublication<LocalVideoTrack>> get videoTrackPublications =>
      const <LocalTrackPublication<LocalVideoTrack>>[];

  @override
  List<LocalTrackPublication<LocalAudioTrack>> get audioTrackPublications =>
      <LocalTrackPublication<LocalAudioTrack>>[_publication];

  @override
  LocalTrackPublication? getTrackPublicationBySource(TrackSource source) =>
      source == TrackSource.microphone ? _publication : null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// A never-connected room whose local participant publishes the given track.
class RoomWithMicrophone extends Room {
  RoomWithMicrophone(FakeMicrophoneTrack track)
    : _participant = _FakeParticipant(_FakePublication(track));

  final LocalParticipant _participant;

  @override
  LocalParticipant? get localParticipant => _participant;
}

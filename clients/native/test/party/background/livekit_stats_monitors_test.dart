import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart'
    show MediaStream, MediaStreamTrack;
import 'package:fluxer_app/party/background/livekit_stats_monitors.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:livekit_client/livekit_client.dart';

class _FakeStream extends Fake implements MediaStream {}

class _FakeMediaTrack extends Fake implements MediaStreamTrack {
  @override
  String? get id => 'audio-1';

  @override
  bool get enabled => true;

  @override
  set enabled(bool value) {}
}

class _FakeRemoteAudio extends Fake implements RemoteAudioTrack {
  _FakeRemoteAudio({required this.isActive});

  @override
  final bool isActive;
}

class _FakeRemoteVideo extends Fake implements RemoteVideoTrack {
  @override
  bool get isActive => true;
}

class _FakeLocalAudio extends Fake implements LocalAudioTrack {
  @override
  bool get isActive => true;
}

class _FakeLocalVideo extends Fake implements LocalVideoTrack {
  @override
  bool get isActive => true;
}

RemoteAudioTrack _realRemoteAudio() =>
    RemoteAudioTrack(TrackSource.microphone, _FakeStream(), _FakeMediaTrack());

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('stops started remote audio only, never local tracks or video', () {
    final _FakeRemoteAudio remoteAudio = _FakeRemoteAudio(isActive: true);
    final List<Track> stopped = <Track>[];

    stopRemoteAudioStatsMonitors(<Track?>[
      remoteAudio,
      _FakeRemoteAudio(isActive: false),
      _FakeRemoteVideo(),
      _FakeLocalAudio(),
      _FakeLocalVideo(),
      null,
    ], stop: stopped.add);

    expect(stopped, <Track>[remoteAudio]);
  });

  test('the SDK still has stopMonitor, and it really ends the 2 s getStats '
      'poll of a started remote audio track', () {
    fakeAsync((FakeAsync async) {
      final RemoteAudioTrack track = _realRemoteAudio();
      expect(async.periodicTimerCount, 0);

      unawaited(track.start());
      async.flushMicrotasks();
      expect(track.isActive, isTrue);
      expect(async.periodicTimerCount, 1, reason: 'the SDK monitor');

      stopRemoteAudioStatsMonitors(<Track?>[track]);
      expect(async.periodicTimerCount, 0);
    });
  });

  test('a track subscribed before it starts is stopped once it starts', () {
    fakeAsync((FakeAsync async) {
      final RemoteAudioTrack track = _realRemoteAudio();

      stopRemoteAudioStatsMonitorWhenStarted(track);
      expect(async.periodicTimerCount, 0);

      unawaited(track.start());
      async.flushMicrotasks();
      expect(async.periodicTimerCount, 1);

      async.elapse(kRemoteAudioMonitorRetry);
      expect(async.periodicTimerCount, 0);
      expect(async.pendingTimers, isEmpty);
    });
  });

  test('a track that never starts stops being checked', () {
    fakeAsync((FakeAsync async) {
      final List<Track> stopped = <Track>[];
      stopRemoteAudioStatsMonitorWhenStarted(
        _FakeRemoteAudio(isActive: false),
        stop: stopped.add,
      );
      async.elapse(kRemoteAudioMonitorRetry * (kRemoteAudioMonitorRetries + 1));
      expect(async.pendingTimers, isEmpty);
      expect(stopped, isEmpty);
    });
  });

  test('the shell keeps the binding alive', () {
    expect(
      partyShellBindings,
      contains(partyRemoteAudioStatsMonitorBindingProvider),
    );
  });
}

import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/voice_media_participant.dart';
import 'package:fluxer_app/features/voice/utils/media/video_subscription.dart';
import 'package:fluxer_app/features/voice/utils/media/voice_video_claims.dart';
import 'package:fluxer_app/party/background/hidden_video_suspend_binding.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_binding.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_policy.dart';
import 'package:livekit_client/livekit_client.dart';

import 'support/stream_saver_harness.dart';

/// A watched streamer; records the video requests.
class _Streamer extends Fake
    with ChangeNotifier
    implements VoiceMediaParticipant {
  final List<bool> video = <bool>[];
  final List<bool> audio = <bool>[];

  @override
  String? get userId => 'streamer';

  @override
  bool get hasScreenShare => true;

  @override
  VideoTrack? get screenShareTrack => null;

  @override
  bool get hasScreenShareAudio => true;

  @override
  AudioTrack? get screenShareAudioTrack => null;

  @override
  Future<void> setVideoWanted(
    TrackSource source, {
    required bool wanted,
    VideoQuality? quality,
  }) async => video.add(wanted);

  @override
  Future<void> setScreenShareAudioWanted({required bool wanted}) async =>
      audio.add(wanted);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tearDown(VoiceVideoClaims.debugResetBackgroundFocus);

  void listenBinding(StreamSaverHarness h) =>
      h.container.listen<void>(partyStreamSaverBindingProvider, (_, _) {});

  test('the shell keeps the binding alive', () {
    expect(partyShellBindings, contains(partyStreamSaverBindingProvider));
  });

  test('suspends while paused, lifts on focus and forwards the kept '
      'streams', () {
    fakeAsync((FakeAsync async) {
      final StreamSaverHarness h = StreamSaverHarness();
      listenBinding(h);
      expect(h.calls.every((SuspendCall c) => !c.suspended), isTrue);
      h.calls.clear();

      h.game(kCovered);
      async.elapse(kStreamSaverPauseDwell);
      expect(h.calls, hasLength(1));
      expect(h.calls.single.suspended, isTrue);
      expect(h.calls.single.keep, isEmpty);

      h.keep('streamer', on: true);
      expect(h.calls.last.suspended, isTrue);
      expect(h.calls.last.keep, <String>{'streamer'});
      h.keep('streamer', on: false);
      expect(h.calls.last.suspended, isTrue);
      expect(h.calls.last.keep, isEmpty);

      h.inputs.focus();
      expect(h.calls.last.suspended, isFalse);
      h.container.dispose();
    });
  });

  test('a stream kept before the game is kept when the pause starts', () {
    fakeAsync((FakeAsync async) {
      final StreamSaverHarness h = StreamSaverHarness();
      listenBinding(h);
      h
        ..keep('streamer', on: true)
        ..game(kCovered);
      async.elapse(kStreamSaverPauseDwell);
      expect(h.calls.last.suspended, isTrue);
      expect(h.calls.last.keep, <String>{'streamer'});
      h.container.dispose();
    });
  });

  test('the pause never outlives the shell', () {
    fakeAsync((FakeAsync async) {
      final StreamSaverHarness h = StreamSaverHarness();
      final ProviderSubscription<void> shell = h.container.listen<void>(
        partyStreamSaverBindingProvider,
        (_, _) {},
      );
      h.game(kCovered);
      async.elapse(kStreamSaverPauseDwell);
      h.calls.clear();
      // The container lives on while the login or reconnecting page shows.
      shell.close();
      async.elapse(Duration.zero);
      expect(h.calls.single.suspended, isFalse);
      h.container.dispose();
    });
  });

  test('without a detector it calls nothing and builds no sampler', () {
    fakeAsync((FakeAsync async) {
      final StreamSaverHarness h = StreamSaverHarness(windows: false);
      listenBinding(h);
      async.elapse(const Duration(minutes: 1));
      h.container.dispose();
      expect(h.calls, isEmpty);
      expect(FakeSampler.builds, 0);
    });
  });

  for (final bool gameFirst in <bool>[true, false]) {
    test('with real claims, hiding a paused window never asks for video again '
        '(${gameFirst ? 'this' : 'the minimised'} binding first)', () {
      fakeAsync((FakeAsync async) {
        final StreamSaverHarness h = StreamSaverHarness(realSuspend: true);
        final List<Provider<void>> bindings = <Provider<void>>[
          partyStreamSaverBindingProvider,
          hiddenVideoSuspendBindingProvider,
        ];
        for (final Provider<void> binding
            in gameFirst ? bindings : bindings.reversed) {
          h.container.listen<void>(binding, (_, _) {});
        }
        final _Streamer streamer = _Streamer();
        final VoiceVideoClaim claim = VoiceVideoClaims.of(
          streamer,
        ).claim(TrackSource.screenShareVideo, quality: VideoQuality.HIGH);
        async.flushMicrotasks();
        expect(streamer.video, <bool>[true]);

        h.game(kCovered);
        async.elapse(kStreamSaverPauseDwell + kVoiceVideoUnsubscribeGrace);
        expect(streamer.video, <bool>[true, false]);

        h.inputs.hide();
        async.elapse(const Duration(seconds: 30));
        expect(streamer.video, <bool>[true, false]);
        // Restored under the same game: still nothing to see.
        h.inputs.showUnfocused();
        async.elapse(const Duration(seconds: 30));
        expect(streamer.video, <bool>[true, false]);

        h.inputs.focus();
        async.flushMicrotasks();
        expect(streamer.video, <bool>[true, false, true]);
        expect(streamer.audio, isNot(contains(false)));

        claim.release();
        async.elapse(kVoiceVideoUnsubscribeGrace);
        h.container.dispose();
      });
    });
  }
}

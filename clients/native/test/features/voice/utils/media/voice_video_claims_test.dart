import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/voice_media_participant.dart';
import 'package:fluxer_app/features/voice/utils/media/video_subscription.dart';
import 'package:fluxer_app/features/voice/utils/media/voice_video_claims.dart';
import 'package:livekit_client/livekit_client.dart';

class _FakeVideoTrack extends Fake implements VideoTrack {}

class _FakeAudioTrack extends Fake implements AudioTrack {}

class _FakeParticipant extends ChangeNotifier implements VoiceMediaParticipant {
  final List<({TrackSource source, bool wanted, VideoQuality? quality})> video =
      <({TrackSource source, bool wanted, VideoQuality? quality})>[];
  final List<bool> screenAudio = <bool>[];
  VideoTrack? track;
  int listeners = 0;
  bool failNextVideo = false;
  bool audioPublished = true;
  AudioTrack? audioTrack;
  bool failNextAudio = false;

  void clear() {
    video.clear();
    screenAudio.clear();
  }

  List<bool> wantedFor(TrackSource source) => <bool>[
    for (final call in video)
      if (call.source == source) call.wanted,
  ];

  @override
  void addListener(VoidCallback listener) {
    listeners++;
    super.addListener(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    listeners--;
    super.removeListener(listener);
  }

  void emit() => notifyListeners();

  @override
  String get identity => 'user_1_conn';

  @override
  String? get userId => '1';

  @override
  bool get hasCamera => true;

  @override
  VideoTrack? get cameraTrack => track;

  @override
  bool get hasScreenShare => true;

  @override
  VideoTrack? get screenShareTrack => track;

  @override
  bool get hasScreenShareAudio => audioPublished;

  @override
  AudioTrack? get screenShareAudioTrack => audioTrack;

  @override
  VideoDimensions? get screenShareDimensions => null;

  @override
  Iterable<AudioTrack> get voiceAudioTracks => const <AudioTrack>[];

  @override
  bool get directConnectionFailed => false;

  @override
  Future<void> setVideoWanted(
    TrackSource source, {
    required bool wanted,
    VideoQuality? quality,
  }) async {
    video.add((source: source, wanted: wanted, quality: quality));
    if (failNextVideo) {
      failNextVideo = false;
      throw StateError('failed');
    }
  }

  @override
  Future<void> setScreenShareAudioWanted({required bool wanted}) async {
    screenAudio.add(wanted);
    if (failNextAudio) {
      failNextAudio = false;
      throw StateError('failed');
    }
  }
}

void main() {
  testWidgets('highest claimed quality wins', (WidgetTester tester) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaims claims = VoiceVideoClaims.of(participant);

    final VoiceVideoClaim low = claims.claim(
      TrackSource.camera,
      quality: VideoQuality.LOW,
    );
    final VoiceVideoClaim high = claims.claim(
      TrackSource.camera,
      quality: VideoQuality.HIGH,
    );
    await tester.pump();
    expect(participant.video.last.quality, VideoQuality.HIGH);

    high.release();
    await tester.pump();
    expect(participant.video.last.quality, VideoQuality.LOW);
    expect(participant.video.last.wanted, isTrue);

    low.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  testWidgets('quality is re-applied when the track arrives', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaim claim = VoiceVideoClaims.of(
      participant,
    ).claim(TrackSource.camera, quality: VideoQuality.LOW);
    await tester.pump();
    expect(participant.video, hasLength(1));

    participant
      ..track = _FakeVideoTrack()
      ..emit();
    await tester.pump();

    expect(participant.video, hasLength(2));
    expect(participant.video.last.quality, VideoQuality.LOW);

    claim.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  testWidgets('unrelated notifications do not resend subscriptions', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaim claim = VoiceVideoClaims.of(
      participant,
    ).claim(TrackSource.camera, quality: VideoQuality.LOW);

    participant
      ..emit()
      ..emit();
    await tester.pump();

    expect(participant.video, hasLength(1));

    claim.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  testWidgets('last release unsubscribes after the grace period', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    VoiceVideoClaims.of(
      participant,
    ).claim(TrackSource.camera, quality: VideoQuality.LOW).release();

    expect(participant.video.where((e) => !e.wanted), isEmpty);
    expect(participant.listeners, 1);

    await tester.pump(kVoiceVideoUnsubscribeGrace);

    expect(participant.video.last.wanted, isFalse);
    expect(participant.video.last.source, TrackSource.camera);
    expect(participant.listeners, 0);
  });

  testWidgets('a new claim during the grace period keeps the track', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaims claims = VoiceVideoClaims.of(participant);
    claims.claim(TrackSource.camera, quality: VideoQuality.LOW).release();

    await tester.pump(const Duration(milliseconds: 100));
    final VoiceVideoClaim next = claims.claim(
      TrackSource.camera,
      quality: VideoQuality.LOW,
    );
    await tester.pump(kVoiceVideoUnsubscribeGrace);

    expect(participant.video.where((e) => !e.wanted), isEmpty);

    next.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  testWidgets('screen share claims pair the audio subscription', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaim claim = VoiceVideoClaims.of(
      participant,
    ).claim(TrackSource.screenShareVideo, quality: VideoQuality.HIGH);
    await tester.pump();
    expect(participant.screenAudio, <bool>[true]);

    claim.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
    expect(participant.screenAudio, <bool>[true, false]);
  });

  testWidgets('sources are tracked independently', (WidgetTester tester) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaims claims = VoiceVideoClaims.of(participant);
    final VoiceVideoClaim camera = claims.claim(
      TrackSource.camera,
      quality: VideoQuality.LOW,
    );
    final VoiceVideoClaim screen = claims.claim(
      TrackSource.screenShareVideo,
      quality: VideoQuality.HIGH,
    );

    camera.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);

    expect(participant.video.last.source, TrackSource.camera);
    expect(participant.video.last.wanted, isFalse);
    expect(participant.listeners, 1);

    screen.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
    expect(participant.listeners, 0);
  });

  testWidgets('a failed subscribe retries on the next notification', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant()
      ..failNextVideo = true;
    final VoiceVideoClaim claim = VoiceVideoClaims.of(
      participant,
    ).claim(TrackSource.camera, quality: VideoQuality.LOW);
    await tester.pump();

    participant.emit();
    await tester.pump();

    expect(participant.video, hasLength(2));

    claim.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  testWidgets('claims never call the participant synchronously', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaim claim = VoiceVideoClaims.of(
      participant,
    ).claim(TrackSource.camera, quality: VideoQuality.LOW);

    expect(participant.video, isEmpty);

    await tester.pump();
    expect(participant.video, hasLength(1));

    claim.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  testWidgets('double release is ignored', (WidgetTester tester) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaims claims = VoiceVideoClaims.of(participant);
    final VoiceVideoClaim first = claims.claim(
      TrackSource.camera,
      quality: VideoQuality.LOW,
    );
    final VoiceVideoClaim second = claims.claim(
      TrackSource.camera,
      quality: VideoQuality.HIGH,
    );

    first
      ..release()
      ..release();
    await tester.pump();

    expect(participant.video.where((e) => !e.wanted), isEmpty);
    second.update(VideoQuality.MEDIUM);
    await tester.pump();
    expect(participant.video.last.quality, VideoQuality.MEDIUM);
  });

  group('background focus', () {
    tearDown(VoiceVideoClaims.debugResetBackgroundFocus);

    testWidgets('suspends cameras outside the focus and restores on resume', (
      WidgetTester tester,
    ) async {
      final _FakeParticipant focus = _FakeParticipant();
      final _FakeParticipant other = _FakeParticipant();
      final VoiceVideoClaim focusClaim = VoiceVideoClaims.of(
        focus,
      ).claim(TrackSource.camera, quality: VideoQuality.HIGH);
      final VoiceVideoClaim otherClaim = VoiceVideoClaims.of(
        other,
      ).claim(TrackSource.camera, quality: VideoQuality.HIGH);
      await tester.pump();

      VoiceVideoClaims.setBackgroundFocus(
        backgrounded: true,
        participant: focus,
        source: TrackSource.camera,
        quality: VideoQuality.LOW,
      );
      await tester.pump();
      expect(focus.video.last.quality, VideoQuality.LOW);
      expect(other.video.last.wanted, isTrue);

      await tester.pump(kVoiceVideoUnsubscribeGrace);
      await tester.pump();
      expect(other.video.last.wanted, isFalse);

      VoiceVideoClaims.setBackgroundFocus(backgrounded: false);
      await tester.pump();
      expect(other.video.last.wanted, isTrue);
      expect(other.video.last.quality, VideoQuality.HIGH);
      expect(focus.video.last.quality, VideoQuality.HIGH);

      focusClaim.release();
      otherClaim.release();
      await tester.pump(kVoiceVideoUnsubscribeGrace);
    });

    testWidgets('a quick resume keeps the subscription', (
      WidgetTester tester,
    ) async {
      final _FakeParticipant other = _FakeParticipant();
      final VoiceVideoClaim claim = VoiceVideoClaims.of(
        other,
      ).claim(TrackSource.camera, quality: VideoQuality.MEDIUM);
      await tester.pump();
      final int sent = other.video.length;

      VoiceVideoClaims.setBackgroundFocus(backgrounded: true);
      await tester.pump(const Duration(milliseconds: 100));
      VoiceVideoClaims.setBackgroundFocus(backgrounded: false);
      await tester.pump(kVoiceVideoUnsubscribeGrace);

      expect(other.video, hasLength(sent));

      claim.release();
      await tester.pump(kVoiceVideoUnsubscribeGrace);
    });

    testWidgets('screen shares stay subscribed in the background', (
      WidgetTester tester,
    ) async {
      final _FakeParticipant sharer = _FakeParticipant();
      final VoiceVideoClaim claim = VoiceVideoClaims.of(
        sharer,
      ).claim(TrackSource.screenShareVideo, quality: VideoQuality.HIGH);
      await tester.pump();
      final int sent = sharer.video.length;

      VoiceVideoClaims.setBackgroundFocus(backgrounded: true);
      await tester.pump(kVoiceVideoUnsubscribeGrace);
      await tester.pump();

      expect(sharer.video, hasLength(sent));
      expect(sharer.video.last.wanted, isTrue);

      claim.release();
      await tester.pump(kVoiceVideoUnsubscribeGrace);
    });
  });

  group('game suspend', () {
    tearDown(VoiceVideoClaims.debugResetBackgroundFocus);

    const Set<String> keepHim = <String>{'1'};

    VoiceVideoClaim claimScreen(_FakeParticipant participant) =>
        VoiceVideoClaims.of(
          participant,
        ).claim(TrackSource.screenShareVideo, quality: VideoQuality.HIGH);

    VoiceVideoClaim claimCamera(_FakeParticipant participant) =>
        VoiceVideoClaims.of(
          participant,
        ).claim(TrackSource.camera, quality: VideoQuality.HIGH);

    Future<void> releaseAll(
      WidgetTester tester,
      List<VoiceVideoClaim> claims,
    ) async {
      for (final VoiceVideoClaim claim in claims) {
        claim.release();
      }
      await tester.pump(kVoiceVideoUnsubscribeGrace);
    }

    testWidgets('unsubscribes camera and stream video after the grace, keeps '
        'stream audio, and resubscribes at once when lifted', (
      WidgetTester tester,
    ) async {
      final _FakeParticipant participant = _FakeParticipant();
      final List<VoiceVideoClaim> claims = <VoiceVideoClaim>[
        claimCamera(participant),
        claimScreen(participant),
      ];
      await tester.pump();
      participant.clear();

      VoiceVideoClaims.setGameSuspend(suspended: true);
      await tester.pump();
      expect(participant.video, isEmpty, reason: 'waits for the grace');
      await tester.pump(kVoiceVideoUnsubscribeGrace);
      expect(participant.wantedFor(TrackSource.camera), <bool>[false]);
      expect(participant.wantedFor(TrackSource.screenShareVideo), <bool>[
        false,
      ]);
      expect(participant.screenAudio, isEmpty);

      participant.emit();
      await tester.pump();
      expect(participant.video, hasLength(2));
      expect(participant.screenAudio, isEmpty);

      VoiceVideoClaims.setGameSuspend(suspended: false);
      await tester.pump();
      expect(participant.wantedFor(TrackSource.camera), <bool>[false, true]);
      expect(participant.wantedFor(TrackSource.screenShareVideo), <bool>[
        false,
        true,
      ]);
      expect(participant.screenAudio, isNot(contains(false)));
      await releaseAll(tester, claims);
    });

    testWidgets('a kept stream stays while the same person camera pauses, and '
        'toggling keep while suspended acts on the stream only', (
      WidgetTester tester,
    ) async {
      final _FakeParticipant participant = _FakeParticipant();
      final List<VoiceVideoClaim> claims = <VoiceVideoClaim>[
        claimCamera(participant),
        claimScreen(participant),
      ];
      await tester.pump();
      participant.clear();

      VoiceVideoClaims.setGameSuspend(suspended: true, keepStreamsOf: keepHim);
      await tester.pump(kVoiceVideoUnsubscribeGrace);
      expect(participant.wantedFor(TrackSource.camera), <bool>[false]);
      expect(participant.wantedFor(TrackSource.screenShareVideo), isEmpty);

      VoiceVideoClaims.setGameSuspend(suspended: true);
      await tester.pump(kVoiceVideoUnsubscribeGrace);
      expect(participant.wantedFor(TrackSource.screenShareVideo), <bool>[
        false,
      ]);

      VoiceVideoClaims.setGameSuspend(suspended: true, keepStreamsOf: keepHim);
      await tester.pump();
      expect(participant.wantedFor(TrackSource.screenShareVideo), <bool>[
        false,
        true,
      ]);
      expect(participant.wantedFor(TrackSource.camera), <bool>[false]);
      await releaseAll(tester, claims);
    });

    testWidgets('changing the caller set later does not change the choice', (
      WidgetTester tester,
    ) async {
      final _FakeParticipant participant = _FakeParticipant();
      final VoiceVideoClaim claim = claimScreen(participant);
      await tester.pump();
      participant.clear();

      final Set<String> keep = <String>{'1'};
      VoiceVideoClaims.setGameSuspend(suspended: true, keepStreamsOf: keep);
      keep.clear();
      participant.emit();
      await tester.pump(kVoiceVideoUnsubscribeGrace);
      expect(participant.video, isEmpty);
      await releaseAll(tester, <VoiceVideoClaim>[claim]);
    });

    testWidgets('hidden and game suspensions overlap in both orders without '
        'asking for video between them; hidden ignores the kept streams', (
      WidgetTester tester,
    ) async {
      void hidden({required bool on}) =>
          VoiceVideoClaims.setHiddenSuspend(suspended: on);
      void game({required bool on}) =>
          VoiceVideoClaims.setGameSuspend(suspended: on);
      for (final (
            void Function({required bool on}) first,
            void Function({required bool on}) second,
          )
          in <
            (
              void Function({required bool on}),
              void Function({required bool on}),
            )
          >[(game, hidden), (hidden, game)]) {
        final _FakeParticipant participant = _FakeParticipant();
        final VoiceVideoClaim claim = claimScreen(participant);
        await tester.pump();
        participant.clear();

        first(on: true);
        await tester.pump(kVoiceVideoUnsubscribeGrace);
        second(on: true);
        await tester.pump(kVoiceVideoUnsubscribeGrace);
        first(on: false);
        await tester.pump(kVoiceVideoUnsubscribeGrace);
        expect(participant.wantedFor(TrackSource.screenShareVideo), <bool>[
          false,
        ]);
        second(on: false);
        await tester.pump();
        expect(participant.wantedFor(TrackSource.screenShareVideo), <bool>[
          false,
          true,
        ]);
        await releaseAll(tester, <VoiceVideoClaim>[claim]);
      }

      final _FakeParticipant kept = _FakeParticipant();
      final VoiceVideoClaim claim = claimScreen(kept);
      await tester.pump();
      VoiceVideoClaims.setGameSuspend(suspended: true, keepStreamsOf: keepHim);
      hidden(on: true);
      await tester.pump(kVoiceVideoUnsubscribeGrace);
      expect(kept.wantedFor(TrackSource.screenShareVideo).last, isFalse);
      hidden(on: false);
      await tester.pump();
      expect(kept.wantedFor(TrackSource.screenShareVideo).last, isTrue);
      await releaseAll(tester, <VoiceVideoClaim>[claim]);
    });

    testWidgets('a stream claimed while suspended gets its audio but no '
        'video until the pause ends', (WidgetTester tester) async {
      final _FakeParticipant participant = _FakeParticipant();
      VoiceVideoClaims.setGameSuspend(suspended: true);
      final List<VoiceVideoClaim> claims = <VoiceVideoClaim>[
        claimCamera(participant),
        claimScreen(participant),
      ];
      await tester.pump(kVoiceVideoUnsubscribeGrace);
      participant.emit();
      await tester.pump();
      expect(participant.video, isEmpty);
      expect(participant.screenAudio, <bool>[true]);

      VoiceVideoClaims.setGameSuspend(suspended: false);
      await tester.pump();
      expect(participant.wantedFor(TrackSource.screenShareVideo), <bool>[true]);
      await releaseAll(tester, claims);
    });

    testWidgets('audio published again while suspended is asked for once', (
      WidgetTester tester,
    ) async {
      for (final AudioTrack? before in <AudioTrack?>[
        _FakeAudioTrack(),
        // The first request never led to a track.
        null,
      ]) {
        final _FakeParticipant participant = _FakeParticipant()
          ..audioTrack = before;
        final VoiceVideoClaim claim = claimScreen(participant);
        await tester.pump();
        VoiceVideoClaims.setGameSuspend(suspended: true);
        await tester.pump(kVoiceVideoUnsubscribeGrace);
        participant
          ..clear()
          ..audioPublished = false
          ..audioTrack = null
          ..emit();
        await tester.pump();
        expect(participant.screenAudio, isEmpty);

        participant
          ..audioPublished = true
          ..emit();
        await tester.pump();
        participant.emit();
        await tester.pump();
        expect(participant.screenAudio, <bool>[true]);
        expect(participant.video, isEmpty);

        VoiceVideoClaims.setGameSuspend(suspended: false);
        await releaseAll(tester, <VoiceVideoClaim>[claim]);
      }
    });

    testWidgets('a failed audio request is retried on the next notification', (
      WidgetTester tester,
    ) async {
      final _FakeParticipant participant = _FakeParticipant()
        ..failNextAudio = true;
      VoiceVideoClaims.setGameSuspend(suspended: true);
      final VoiceVideoClaim claim = claimScreen(participant);
      await tester.pump();
      expect(participant.screenAudio, <bool>[true]);
      participant.emit();
      await tester.pump();
      expect(participant.screenAudio, <bool>[true, true]);
      participant.emit();
      await tester.pump();
      expect(participant.screenAudio, hasLength(2));
      await releaseAll(tester, <VoiceVideoClaim>[claim]);
    });

    testWidgets('a failed video request, which skips the audio, still gets '
        'its audio while suspended', (WidgetTester tester) async {
      final _FakeParticipant participant = _FakeParticipant()
        ..failNextVideo = true;
      final VoiceVideoClaim claim = claimScreen(participant);
      await tester.pump();
      expect(participant.screenAudio, isEmpty);

      VoiceVideoClaims.setGameSuspend(suspended: true);
      await tester.pump();
      expect(participant.screenAudio, <bool>[true]);
      expect(participant.video, hasLength(1));
      await releaseAll(tester, <VoiceVideoClaim>[claim]);
    });

    testWidgets('releasing a claim while suspended releases the audio, and a '
        'later claim asks for it again', (WidgetTester tester) async {
      final _FakeParticipant participant = _FakeParticipant();
      final VoiceVideoClaim claim = claimScreen(participant);
      await tester.pump();
      VoiceVideoClaims.setGameSuspend(suspended: true);
      await tester.pump(kVoiceVideoUnsubscribeGrace);
      participant.clear();

      await releaseAll(tester, <VoiceVideoClaim>[claim]);
      expect(participant.screenAudio, <bool>[false]);
      expect(participant.listeners, 0);

      final VoiceVideoClaim again = claimScreen(participant);
      await tester.pump();
      expect(participant.screenAudio, <bool>[false, true]);
      expect(participant.wantedFor(TrackSource.screenShareVideo), <bool>[
        false,
      ]);
      await releaseAll(tester, <VoiceVideoClaim>[again]);
    });
  });
}

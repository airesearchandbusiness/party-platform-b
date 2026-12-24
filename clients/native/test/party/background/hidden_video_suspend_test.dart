import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/voice_media_participant.dart';
import 'package:fluxer_app/features/voice/utils/media/video_subscription.dart';
import 'package:fluxer_app/features/voice/utils/media/voice_video_claims.dart';
import 'package:fluxer_app/party/background/hidden_video_suspend_binding.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:livekit_client/livekit_client.dart';

import 'support/hidden_budget_harness.dart';

typedef _VideoCall = ({TrackSource source, bool wanted});

/// Records what the claims ask of a participant, like a LiveKit or mesh
/// participant would receive it.
class _FakeParticipant extends ChangeNotifier implements VoiceMediaParticipant {
  final List<_VideoCall> video = <_VideoCall>[];
  final List<bool> screenAudio = <bool>[];

  void emit() => notifyListeners();

  void clear() {
    video.clear();
    screenAudio.clear();
  }

  @override
  String get identity => 'user_1_conn';

  @override
  String? get userId => '1';

  @override
  bool get hasCamera => true;

  @override
  VideoTrack? get cameraTrack => null;

  @override
  bool get hasScreenShare => true;

  @override
  VideoTrack? get screenShareTrack => null;

  @override
  bool get hasScreenShareAudio => true;

  @override
  AudioTrack? get screenShareAudioTrack => null;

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
    video.add((source: source, wanted: wanted));
  }

  @override
  Future<void> setScreenShareAudioWanted({required bool wanted}) async {
    screenAudio.add(wanted);
  }
}

void main() {
  tearDown(VoiceVideoClaims.debugResetBackgroundFocus);

  ({VoiceVideoClaim camera, VoiceVideoClaim screen}) claimBoth(
    _FakeParticipant participant,
  ) {
    final VoiceVideoClaims claims = VoiceVideoClaims.of(participant);
    return (
      camera: claims.claim(TrackSource.camera, quality: VideoQuality.HIGH),
      screen: claims.claim(
        TrackSource.screenShareVideo,
        quality: VideoQuality.HIGH,
      ),
    );
  }

  testWidgets('suspending unsubscribes camera and screen-share video after '
      'the grace and keeps screen-share audio; lifting it resubscribes both', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    final (:VoiceVideoClaim camera, :VoiceVideoClaim screen) = claimBoth(
      participant,
    );
    await tester.pump();
    expect(participant.screenAudio, <bool>[true]);
    participant.clear();

    VoiceVideoClaims.setHiddenSuspend(suspended: true);
    await tester.pump();
    expect(participant.video, isEmpty, reason: 'waits for the grace');

    await tester.pump(kVoiceVideoUnsubscribeGrace);
    expect(
      participant.video,
      unorderedEquals(<_VideoCall>[
        (source: TrackSource.camera, wanted: false),
        (source: TrackSource.screenShareVideo, wanted: false),
      ]),
    );
    expect(participant.screenAudio, isEmpty, reason: 'stream audio plays on');
    // Participant updates while suspended do not resubscribe.
    participant
      ..clear()
      ..emit();
    await tester.pump();
    expect(participant.video, isEmpty);

    VoiceVideoClaims.setHiddenSuspend(suspended: false);
    await tester.pump();
    expect(
      participant.video,
      unorderedEquals(<_VideoCall>[
        (source: TrackSource.camera, wanted: true),
        (source: TrackSource.screenShareVideo, wanted: true),
      ]),
    );
    expect(participant.screenAudio, isNot(contains(false)));

    camera.release();
    screen.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  testWidgets('a show inside the grace changes nothing', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    final (:VoiceVideoClaim camera, :VoiceVideoClaim screen) = claimBoth(
      participant,
    );
    await tester.pump();
    participant.clear();

    VoiceVideoClaims.setHiddenSuspend(suspended: true);
    await tester.pump(kVoiceVideoUnsubscribeGrace ~/ 2);
    VoiceVideoClaims.setHiddenSuspend(suspended: false);
    await tester.pump(kVoiceVideoUnsubscribeGrace);
    expect(participant.video, isEmpty);
    expect(participant.screenAudio, isEmpty);

    camera.release();
    screen.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  testWidgets('a claim released while suspended leaves nothing wanted after '
      'the show, and a new claim subscribes normally', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    final (:VoiceVideoClaim camera, :VoiceVideoClaim screen) = claimBoth(
      participant,
    );
    await tester.pump();
    VoiceVideoClaims.setHiddenSuspend(suspended: true);
    await tester.pump(kVoiceVideoUnsubscribeGrace);
    participant.clear();

    // The tile goes away while Party is in the tray.
    screen.release();
    camera.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
    // Nobody watches the share any more, so its audio goes too, as upstream.
    expect(participant.screenAudio, <bool>[false]);
    participant.clear();

    VoiceVideoClaims.setHiddenSuspend(suspended: false);
    await tester.pump(kVoiceVideoUnsubscribeGrace);
    expect(participant.video, isEmpty);
    expect(participant.screenAudio, isEmpty);

    final VoiceVideoClaim again = VoiceVideoClaims.of(
      participant,
    ).claim(TrackSource.screenShareVideo, quality: VideoQuality.LOW);
    await tester.pump();
    expect(participant.video, <_VideoCall>[
      (source: TrackSource.screenShareVideo, wanted: true),
    ]);
    expect(participant.screenAudio, <bool>[true]);

    again.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  testWidgets('a claim made while suspended subscribes only on show', (
    WidgetTester tester,
  ) async {
    final _FakeParticipant participant = _FakeParticipant();
    VoiceVideoClaims.setHiddenSuspend(suspended: true);
    final VoiceVideoClaim camera = VoiceVideoClaims.of(
      participant,
    ).claim(TrackSource.camera, quality: VideoQuality.LOW);
    await tester.pump(kVoiceVideoUnsubscribeGrace);
    expect(participant.video, isEmpty);

    VoiceVideoClaims.setHiddenSuspend(suspended: false);
    await tester.pump();
    expect(participant.video, <_VideoCall>[
      (source: TrackSource.camera, wanted: true),
    ]);

    camera.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  testWidgets('the binding follows the budget and lifts the suspension when '
      'the shell goes away', (WidgetTester tester) async {
    final _FakeParticipant participant = _FakeParticipant();
    final VoiceVideoClaim camera = VoiceVideoClaims.of(
      participant,
    ).claim(TrackSource.camera, quality: VideoQuality.LOW);
    await tester.pump();
    participant.clear();

    final HiddenBudgetInputs inputs = HiddenBudgetInputs();
    final ProviderContainer container = ProviderContainer(
      overrides: inputs.overrides,
    );
    addTearDown(container.dispose);
    final ProviderSubscription<void> shell = container.listen<void>(
      hiddenVideoSuspendBindingProvider,
      (_, _) {},
    );

    inputs.hide();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
    expect(participant.video, <_VideoCall>[
      (source: TrackSource.camera, wanted: false),
    ]);

    inputs.showUnfocused();
    await tester.pump();
    expect(participant.video.last, (source: TrackSource.camera, wanted: true));

    inputs.hide();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
    expect(participant.video.last, (source: TrackSource.camera, wanted: false));

    // The container lives on while the login or reconnecting page shows.
    shell.close();
    // An unused provider is disposed from a timer of no length.
    await tester.pump(Duration.zero);
    await tester.pump();
    expect(participant.video.last, (source: TrackSource.camera, wanted: true));

    camera.release();
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  });

  test('the shell keeps the binding alive', () {
    expect(partyShellBindings, contains(hiddenVideoSuspendBindingProvider));
  });
}

// The player's own join cue confirms their own action, so streamer mode and
// the social policy (deafen, big rooms, the merge window) never hold it back.

import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/party/cues/sfx_suppression.dart';

import '../support/voice_session_harness.dart';

Future<List<FluxerSfxClip>> _ownJoinWith(
  bool Function(FluxerSfxClip clip) suppress,
) async {
  final RecordingFluxerSfx sfx = RecordingFluxerSfx(suppress: suppress);
  final VoiceSessionHarness harness = VoiceSessionHarness.create(
    inVoice: true,
    overrides: [fluxerSfxProvider.overrideWithValue(sfx)],
  );
  harness.session.debugCompleteTransportConnect(afterRecovery: false);
  // The own join cue is played from a post-frame callback.
  SchedulerBinding.instance
    ..handleBeginFrame(Duration.zero)
    ..handleDrawFrame();
  await harness.pumpMicrotasks();
  return sfx.oneShots;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the own join cue plays while streamer mode mutes sounds', () async {
    expect(
      await _ownJoinWith(
        (FluxerSfxClip clip) => suppressSfx(clip, streamerDisablesSounds: true),
      ),
      contains(FluxerSfxClip.userJoin),
    );
  });

  test('the own join cue plays in a room of 30 people', () async {
    expect(
      await _ownJoinWith(
        partySfxSuppressor(
          streamerDisablesSounds: () => false,
          selfDeafened: () => false,
          participantCount: () => 30,
        ),
      ),
      contains(FluxerSfxClip.userJoin),
    );
  });

  test('a teammate join is still held back by the same policy', () async {
    final RecordingFluxerSfx sfx = RecordingFluxerSfx(
      suppress: (FluxerSfxClip clip) =>
          suppressSfx(clip, streamerDisablesSounds: true),
    );
    await sfx.playOneShot(FluxerSfxClip.userJoin);
    expect(sfx.oneShots, isEmpty);
  });
}

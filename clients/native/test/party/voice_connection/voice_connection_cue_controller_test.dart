import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_cue_controller.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';

import '../support/recording_fluxer_sfx.dart';

class _PhaseHolder extends Notifier<VoiceConnectionPhase> {
  @override
  VoiceConnectionPhase build() => VoiceConnectionPhase.connected;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set(VoiceConnectionPhase next) => state = next;
}

class _DefaultSounds extends SoundPreferences {
  @override
  SoundPreferencesState build() => const SoundPreferencesState();
}

final NotifierProvider<_PhaseHolder, VoiceConnectionPhase> _phase =
    NotifierProvider<_PhaseHolder, VoiceConnectionPhase>(_PhaseHolder.new);

class _Rig {
  _Rig(this.async) {
    container = ProviderContainer(
      overrides: <Override>[
        voiceConnectionPhaseProvider.overrideWith(
          (Ref ref) => ref.watch(_phase),
        ),
        fluxerSfxProvider.overrideWithValue(sfx),
        soundPreferencesProvider.overrideWith(_DefaultSounds.new),
      ],
    );
    container.listen<void>(
      voiceConnectionCueControllerProvider,
      (void _, void _) {},
    );
    settle();
  }

  final FakeAsync async;
  final RecordingFluxerSfx sfx = RecordingFluxerSfx();
  late final ProviderContainer container;

  List<FluxerSfxClip> get cues => sfx.oneShots;

  bool get lossCuePlayed => container
      .read(voiceConnectionCueControllerProvider.notifier)
      .lossCuePlayedForCurrentDrop;

  void settle() => async.flushMicrotasks();

  void go(VoiceConnectionPhase phase, {Duration hold = Duration.zero}) {
    container.read(_phase.notifier).set(phase);
    settle();
    async.elapse(hold);
    settle();
  }

  void dispose() => container.dispose();
}

void _run(void Function(_Rig rig) body) {
  fakeAsync((FakeAsync async) {
    final _Rig rig = _Rig(async);
    body(rig);
    rig.dispose();
  });
}

const List<FluxerSfxClip> _lostThenBack = <FluxerSfxClip>[
  FluxerSfxClip.voiceConnectionLost,
  FluxerSfxClip.voiceReconnected,
];

void main() {
  test('a 1.4 s drop that comes back plays nothing', () {
    _run((_Rig rig) {
      rig
        ..go(
          VoiceConnectionPhase.reconnecting,
          hold: const Duration(milliseconds: 1400),
        )
        ..go(VoiceConnectionPhase.connected, hold: const Duration(seconds: 5));

      expect(rig.cues, isEmpty);
    });
  });

  test('a 1.6 s drop plays one lost cue, then one back cue', () {
    _run((_Rig rig) {
      rig.go(
        VoiceConnectionPhase.reconnecting,
        hold: const Duration(milliseconds: 1600),
      );
      expect(rig.cues, <FluxerSfxClip>[FluxerSfxClip.voiceConnectionLost]);

      rig.go(
        VoiceConnectionPhase.reconnecting,
        hold: const Duration(seconds: 10),
      );
      expect(rig.cues, hasLength(1), reason: 'the lost cue plays once');

      rig.go(VoiceConnectionPhase.connected);
      expect(rig.cues, _lostThenBack);
    });
  });

  test('an SDK resume that finishes inside its longer delay plays nothing', () {
    _run((_Rig rig) {
      rig
        ..go(
          VoiceConnectionPhase.resuming,
          hold: kVoiceResumeLossCueDelay - const Duration(milliseconds: 100),
        )
        ..go(VoiceConnectionPhase.connected, hold: const Duration(seconds: 5));

      expect(rig.cues, isEmpty);
    });
  });

  test('an SDK resume that drags on plays one lost cue, then one back cue', () {
    // A resume this long means the network is gone (LiveKit waits for it),
    // so the player cannot be heard.
    _run((_Rig rig) {
      rig.go(
        VoiceConnectionPhase.resuming,
        hold: kVoiceResumeLossCueDelay + const Duration(milliseconds: 100),
      );
      expect(rig.cues, <FluxerSfxClip>[FluxerSfxClip.voiceConnectionLost]);

      rig.go(VoiceConnectionPhase.connected);
      expect(rig.cues, _lostThenBack);
    });
  });

  test('a resume that escalates to a full reconnect is timed from the start '
      'of the drop', () {
    _run((_Rig rig) {
      rig.go(
        VoiceConnectionPhase.resuming,
        hold: const Duration(milliseconds: 2000),
      );
      expect(rig.cues, isEmpty, reason: 'still inside the resume delay');

      // Already 2 s into the drop: the shorter delay has passed.
      rig.go(VoiceConnectionPhase.reconnecting);
      expect(rig.cues, <FluxerSfxClip>[FluxerSfxClip.voiceConnectionLost]);
    });
  });

  test('a drop that settles into a resume keeps one timer for the drop', () {
    _run((_Rig rig) {
      rig
        ..go(
          VoiceConnectionPhase.reconnecting,
          hold: const Duration(milliseconds: 1000),
        )
        ..go(
          VoiceConnectionPhase.resuming,
          hold: const Duration(milliseconds: 2000),
        );
      expect(rig.cues, isEmpty, reason: '3 s into the drop, still resuming');

      rig.go(
        VoiceConnectionPhase.resuming,
        hold: const Duration(milliseconds: 1100),
      );
      expect(rig.cues, <FluxerSfxClip>[FluxerSfxClip.voiceConnectionLost]);
    });
  });

  test('an SDK reconnect that hands over to the app recovery is one drop', () {
    _run((_Rig rig) {
      rig
        ..go(
          VoiceConnectionPhase.reconnecting,
          hold: const Duration(milliseconds: 1000),
        )
        ..go(
          VoiceConnectionPhase.recovering,
          hold: const Duration(milliseconds: 600),
        );
      expect(rig.cues, <FluxerSfxClip>[FluxerSfxClip.voiceConnectionLost]);

      rig.go(VoiceConnectionPhase.connected);
      expect(rig.cues, _lostThenBack);
    });
  });

  test('two drops play two pairs', () {
    _run((_Rig rig) {
      for (int i = 0; i < 2; i++) {
        rig
          ..go(
            VoiceConnectionPhase.recovering,
            hold: const Duration(seconds: 2),
          )
          ..go(
            VoiceConnectionPhase.connected,
            hold: const Duration(seconds: 1),
          );
      }

      expect(rig.cues, <FluxerSfxClip>[..._lostThenBack, ..._lostThenBack]);
    });
  });

  test('a drop then a leave plays one lost cue and nothing after', () {
    _run((_Rig rig) {
      rig.go(
        VoiceConnectionPhase.reconnecting,
        hold: const Duration(milliseconds: 1600),
      );
      expect(rig.lossCuePlayed, isTrue);

      rig.go(VoiceConnectionPhase.idle, hold: const Duration(seconds: 5));
      expect(rig.cues, <FluxerSfxClip>[FluxerSfxClip.voiceConnectionLost]);
      expect(
        rig.lossCuePlayed,
        isTrue,
        reason: 'a late leave must still skip its disconnect sound',
      );

      // A new call starts clean: no back cue for the old drop.
      rig
        ..go(VoiceConnectionPhase.connecting)
        ..go(VoiceConnectionPhase.connected);
      expect(rig.cues, <FluxerSfxClip>[FluxerSfxClip.voiceConnectionLost]);
      expect(rig.lossCuePlayed, isFalse);
    });
  });

  test('a failure after the lost cue plays nothing more', () {
    _run((_Rig rig) {
      rig
        ..go(VoiceConnectionPhase.recovering, hold: const Duration(seconds: 2))
        ..go(VoiceConnectionPhase.failed, hold: const Duration(seconds: 5));

      expect(rig.cues, <FluxerSfxClip>[FluxerSfxClip.voiceConnectionLost]);
    });
  });

  test('a drop shorter than the delay leaves no loss flag behind', () {
    _run((_Rig rig) {
      rig.go(
        VoiceConnectionPhase.reconnecting,
        hold: const Duration(milliseconds: 1400),
      );
      expect(rig.lossCuePlayed, isFalse);
    });
  });

  test('both cues are feedback-lane clips under the voice connection type', () {
    // The presence lane (joins and leaves) is the one the social policy may
    // drop or coalesce; the feedback lane is never blocked while deafened.
    expect(FluxerSfxClip.voiceConnectionLost.lane, SfxLane.feedback);
    expect(FluxerSfxClip.voiceReconnected.lane, SfxLane.feedback);
  });
}

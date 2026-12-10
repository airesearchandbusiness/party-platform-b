import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_sfx_playback.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/party/voice_status_chip/voice_self_status_chip.dart'
    show SelfTransmitStatus, selfTransmitViewProvider;

/// Whether the push-to-talk hold that is starting began while a text field
/// had focus (the key also typed its letter).
///
/// The keybind scope marks it just before it presses push-to-talk; the cue
/// controller reads it on the gate's opening edge and stays quiet for such
/// a hold, so typing a word with the push-to-talk letter makes no noise.
class PttHoldStartedTyping extends Notifier<bool> {
  @override
  bool build() => false;

  // ignore: use_setters_to_change_properties -- a named call at the press site reads better than an assignment to state.
  void mark({required bool typing}) => state = typing;
}

final NotifierProvider<PttHoldStartedTyping, bool>
pttHoldStartedTypingProvider = NotifierProvider<PttHoldStartedTyping, bool>(
  PttHoldStartedTyping.new,
  name: 'pttHoldStartedTypingProvider',
);

/// Plays a short cue when push-to-talk opens and closes the microphone.
///
/// Registered in the shell bindings, so it lives while the signed-in shell
/// is mounted. It follows the edges of [voiceMicrophoneGateOpenProvider]:
/// an opening edge plays [FluxerSfxClip.pttActive] and the matching closing
/// edge plays [FluxerSfxClip.pttInactive], only while the voice status chip
/// ([selfTransmitViewProvider]) says push-to-talk is what decides whether
/// the player is heard. Anything the chip ranks above it keeps the cue
/// silent: joining or reconnecting (media is down), a microphone the call
/// could not open or publish or that Android gave to another app, muted or
/// deafened as the player chose it (not the server's possibly stale echo),
/// or push-to-mute held. A re-press within the release delay keeps the gate
/// open, so it makes no second cue. A hold that started in a text field is
/// silent (the gate still opens). Each cue respects its own sound type,
/// which follows the mute sound when unset.
final Provider<void> partyPttCueControllerProvider = Provider<void>((Ref ref) {
  bool openCued = false;
  ref.listen<bool>(voiceMicrophoneGateOpenProvider, (
    bool? previous,
    bool open,
  ) {
    if (previous == null || previous == open) {
      return;
    }
    try {
      if (open) {
        openCued =
            _pttCueEligible(ref) && !ref.read(pttHoldStartedTypingProvider);
        if (openCued) {
          _playCue(ref, FluxerSfxClip.pttActive);
        }
        return;
      }
      final bool cue = openCued && _pttCueEligible(ref);
      openCued = false;
      if (cue) {
        _playCue(ref, FluxerSfxClip.pttInactive);
      }
    } on Object catch (error, stackTrace) {
      talker.warning('[Party] Push-to-talk cue failed', error, stackTrace);
    }
  });
}, name: 'partyPttCueControllerProvider');

/// Whether the chip says the player is in push-to-talk and heard while the
/// key is held. One precedence table for every surface that says whether
/// the player is heard: behind a full-screen game the cue is the only one
/// left, so it must not say "live" while the chip says otherwise.
bool _pttCueEligible(Ref ref) {
  final SelfTransmitStatus? status = ref.read(selfTransmitViewProvider)?.status;
  return status == SelfTransmitStatus.pttIdle ||
      status == SelfTransmitStatus.pttTalking;
}

void _playCue(Ref ref, FluxerSfxClip clip) {
  unawaited(
    playFluxerSoundEffect(
      prefs: ref.read(soundPreferencesProvider),
      sfx: ref.read(fluxerSfxProvider),
      clip: clip,
    ),
  );
}

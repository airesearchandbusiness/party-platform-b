import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_sfx_playback.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/effective_audio_state.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';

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
/// edge plays [FluxerSfxClip.pttInactive], only while in voice, in
/// push-to-talk mode and not muted or deafened. A re-press within the
/// release delay keeps the gate open, so it makes no second cue. A hold
/// that started in a text field is silent (the gate still opens). Each cue
/// respects its own sound type, which follows the mute sound when unset.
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

bool _pttCueEligible(Ref ref) {
  if (!ref.read(voiceSessionProvider).isInVoice) {
    return false;
  }
  if (ref.read(voiceTransmitModeProvider) != TransmitMode.pushToTalk) {
    return false;
  }
  final LocalVoiceStateData local = ref.read(localVoiceStateProvider);
  return !effectiveAudioStateFromVoiceState(
    voiceState: ref.read(activeSelfVoiceStateProvider),
    fallbackSelfMute: local.selfMute,
    fallbackSelfDeaf: local.selfDeaf,
  ).effectiveMute;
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

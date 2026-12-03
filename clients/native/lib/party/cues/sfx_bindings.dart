import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/party/cues/self_cue_settings.dart';
import 'package:fluxer_app/party/cues/sfx_suppression.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// The `suppress` callback of the app's FluxerSFX, wired to live state.
///
/// Reads, only when a clip is about to play: streamer mode's sound muting,
/// whether the player is deafened, and how many people are in the call.
bool Function(FluxerSfxClip clip) partySfxSuppressorFor(
  Ref ref, {
  DateTime Function() now = DateTime.now,
}) => partySfxSuppressor(
  streamerDisablesSounds: () =>
      ref.read(streamerModeProvider).shouldDisableSounds,
  selfDeafened: () => ref.read(localVoiceStateProvider).selfDeaf,
  participantCount: () =>
      ref.read(voiceSessionProvider).media?.participants.length ?? 0,
  now: now,
);

/// The `feedbackVolumeScale` callback of the app's FluxerSFX: the own-cue
/// volume setting, read when a clip is about to play.
double Function(FluxerSfxClip clip) partySelfCueScaleFor(Ref ref) =>
    (FluxerSfxClip clip) => partySelfCueVolumeScaleFor(
      clip,
      percent: ref.read(partySettingProvider(kPartySelfCueVolume)),
    );

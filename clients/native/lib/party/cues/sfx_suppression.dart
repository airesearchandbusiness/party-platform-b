import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/party/cues/social_cue_policy.dart';

/// Whether streamer mode's "Disable all sound effects" silences [clip].
///
/// It silences other people's sounds (messages, mentions, joins and leaves)
/// but never the player's own feedback cues (mute, deafen, push-to-talk,
/// connection lost and back), which confirm an action they just took, and
/// never the incoming call ring, which has no visual replacement yet.
bool suppressSfx(FluxerSfxClip clip, {required bool streamerDisablesSounds}) {
  if (!streamerDisablesSounds) {
    return false;
  }
  return switch (clip.lane) {
    SfxLane.notification || SfxLane.presence => true,
    SfxLane.feedback || SfxLane.ring => false,
  };
}

/// Builds the `suppress` callback of `FluxerSFX` from live readers.
///
/// The readers are called when a clip is about to play, never earlier, and
/// only for lanes that need them: feedback and ring clips answer without
/// reading anything. A clip is suppressed when streamer mode silences it
/// ([suppressSfx]) or the social policy holds it back ([SocialCueGate]).
bool Function(FluxerSfxClip clip) partySfxSuppressor({
  required bool Function() streamerDisablesSounds,
  required bool Function() selfDeafened,
  required int Function() participantCount,
  DateTime Function() now = DateTime.now,
}) {
  final SocialCueGate gate = SocialCueGate();
  return (FluxerSfxClip clip) {
    if (clip.lane == SfxLane.feedback || clip.lane == SfxLane.ring) {
      return false;
    }
    if (suppressSfx(clip, streamerDisablesSounds: streamerDisablesSounds())) {
      return true;
    }
    return !gate.allow(
      clip,
      selfDeafened: selfDeafened(),
      participantCount: clip.lane == SfxLane.presence ? participantCount() : 0,
      now: now(),
    );
  };
}

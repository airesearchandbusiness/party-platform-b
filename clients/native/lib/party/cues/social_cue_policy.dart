import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';

/// Above this many people in the call, join and leave cues stop: in a big
/// room they arrive too often to mean anything. TUNE after play tests.
const int kSocialCueMaxParticipants = 25;

/// At most one join, leave or move cue per window; a burst of joins (a
/// squad arriving, a reconnect wave) becomes one cue.
const Duration kPresenceCueCoalesceWindow = Duration(milliseconds: 2000);

/// Whether a cue about other people may play now.
///
/// - Feedback clips (the player's own mute, deafen, push-to-talk and
///   connection cues) and the ring always pass.
/// - While the player is deafened, join and leave cues and the chatter of the
///   channel they are reading stay quiet: deafen means "I am not listening".
///   Messages from elsewhere, DMs and mentions still pass.
/// - Join and leave cues play at most once per [kPresenceCueCoalesceWindow]
///   after [lastPresenceCueAt], and not at all above
///   [kSocialCueMaxParticipants] people.
bool allowSocialCue({
  required FluxerSfxClip clip,
  required bool selfDeafened,
  required DateTime now,
  required DateTime? lastPresenceCueAt,
  required int participantCount,
}) {
  switch (clip.lane) {
    case SfxLane.feedback:
    case SfxLane.ring:
      return true;
    case SfxLane.notification:
      return !(selfDeafened && clip == FluxerSfxClip.sameChannelMessage);
    case SfxLane.presence:
      if (selfDeafened || participantCount > kSocialCueMaxParticipants) {
        return false;
      }
      if (lastPresenceCueAt == null) {
        return true;
      }
      return now.difference(lastPresenceCueAt) >= kPresenceCueCoalesceWindow;
  }
}

/// [allowSocialCue] with its memory: remembers when the last join or leave
/// cue was let through.
class SocialCueGate {
  DateTime? _lastPresenceCueAt;

  /// Whether [clip] may play at [now]; a presence clip that may play is
  /// remembered as the last one.
  bool allow(
    FluxerSfxClip clip, {
    required bool selfDeafened,
    required int participantCount,
    required DateTime now,
  }) {
    final bool allowed = allowSocialCue(
      clip: clip,
      selfDeafened: selfDeafened,
      now: now,
      lastPresenceCueAt: _lastPresenceCueAt,
      participantCount: participantCount,
    );
    if (allowed && clip.lane == SfxLane.presence) {
      _lastPresenceCueAt = now;
    }
    return allowed;
  }
}

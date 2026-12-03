import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';

/// Above this many people in the call, join and leave cues stop: in a big
/// room they arrive too often to mean anything. TUNE after play tests.
const int kSocialCueMaxParticipants = 25;

/// At most one arrival cue and one departure cue per window; a burst of
/// joins (a squad arriving, a reconnect wave) becomes one cue. Arrivals and
/// departures keep separate windows, so a leave is never hidden by a join.
/// The first cue of a burst plays; the rest are dropped (no trailing cue).
/// TUNE after play tests.
const Duration kPresenceCueCoalesceWindow = Duration(milliseconds: 2000);

/// Whether a cue about other people may play now.
///
/// - Feedback clips (the player's own mute, deafen, push-to-talk and
///   connection cues) and the ring always pass.
/// - While the player is deafened, join and leave cues and the chatter of the
///   channel they are reading stay quiet: deafen means "I am not listening".
///   Messages from elsewhere, DMs and mentions still pass.
/// - A join or leave cue plays at most once per [kPresenceCueCoalesceWindow]
///   after [lastPresenceCueAt], the last cue let through in the same
///   direction ([isPresenceArrival]), and not at all above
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

/// Whether a presence [clip] says someone arrived (join, move in, viewer
/// join) rather than left.
bool isPresenceArrival(FluxerSfxClip clip) => switch (clip) {
  FluxerSfxClip.userJoin ||
  FluxerSfxClip.userMove ||
  FluxerSfxClip.viewerJoin => true,
  _ => false,
};

/// [allowSocialCue] with its memory: remembers when the last arrival cue and
/// the last departure cue were let through.
class SocialCueGate {
  DateTime? _lastArrivalCueAt;
  DateTime? _lastDepartureCueAt;

  /// Whether [clip] may play at [now]; a presence clip that may play is
  /// remembered as the last one.
  bool allow(
    FluxerSfxClip clip, {
    required bool selfDeafened,
    required int participantCount,
    required DateTime now,
  }) {
    final bool arrival = isPresenceArrival(clip);
    final bool allowed = allowSocialCue(
      clip: clip,
      selfDeafened: selfDeafened,
      now: now,
      lastPresenceCueAt: arrival ? _lastArrivalCueAt : _lastDepartureCueAt,
      participantCount: participantCount,
    );
    if (allowed && clip.lane == SfxLane.presence) {
      if (arrival) {
        _lastArrivalCueAt = now;
      } else {
        _lastDepartureCueAt = now;
      }
    }
    return allowed;
  }
}

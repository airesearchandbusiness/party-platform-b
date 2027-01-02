import 'package:livekit_client/livekit_client.dart';

/// Whether [participant] sends a screen share right now.
bool hasPublishedScreenShare(
  LocalParticipant? participant, {
  bool requireTrack = false,
}) {
  if (participant == null) {
    return false;
  }
  for (final LocalTrackPublication<LocalVideoTrack> publication
      in participant.videoTrackPublications) {
    if (!publication.isScreenShare || publication.muted) {
      continue;
    }
    if (requireTrack && publication.track == null) {
      continue;
    }
    return true;
  }
  return false;
}

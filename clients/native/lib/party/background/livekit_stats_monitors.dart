import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:livekit_client/livekit_client.dart';

/// How often, and how many times, a freshly subscribed remote audio track is
/// checked for having started (and so having started its stats monitor).
const Duration kRemoteAudioMonitorRetry = Duration(milliseconds: 100);
const int kRemoteAudioMonitorRetries = 30;

/// Stops a track's stats monitor; [stopTrackStatsMonitor] outside tests.
typedef TrackStatsMonitorStop = void Function(Track track);

/// Stops the LiveKit stats monitor of [track].
///
/// Each started track polls WebRTC `getStats` every 2 s to emit
/// `AudioReceiverStatsEvent` and a bitrate, which nothing in the app reads.
/// Only the SDK can restart a monitor (on the next `start`), so this is
/// safe for remote tracks, which the SDK starts once per subscription.
void stopTrackStatsMonitor(Track track) {
  // stopMonitor is the SDK's own counterpart of the 2 s getStats poll it
  // starts in Track.start; it has no public equivalent.
  // ignore: invalid_use_of_internal_member
  track.stopMonitor();
}

/// Stops the stats monitor of every started remote audio track in
/// [tracks]. Local tracks are never touched: their monitor is restarted
/// only by the SDK's internal `startMonitor`, and video tracks feed the
/// stream info overlay (`VideoReceiverStatsEvent`).
void stopRemoteAudioStatsMonitors(
  Iterable<Track?> tracks, {
  @visibleForTesting TrackStatsMonitorStop stop = stopTrackStatsMonitor,
}) {
  for (final Track? track in tracks) {
    if (track is RemoteAudioTrack && track.isActive) {
      stop(track);
    }
  }
}

/// The remote audio tracks currently subscribed in [room].
Iterable<Track?> remoteAudioTracksOf(Room room) sync* {
  for (final RemoteParticipant participant in room.remoteParticipants.values) {
    for (final RemoteTrackPublication<RemoteAudioTrack> publication
        in participant.audioTrackPublications) {
      yield publication.track;
    }
  }
}

/// Stops the unused stats monitors of every remote audio track in [room].
void stopUnusedRemoteAudioStatsMonitors(
  Room room, {
  @visibleForTesting TrackStatsMonitorStop stop = stopTrackStatsMonitor,
}) {
  stopRemoteAudioStatsMonitors(remoteAudioTracksOf(room), stop: stop);
}

/// Stops [track]'s monitor once the SDK has started it.
///
/// `TrackSubscribedEvent` is emitted just before the SDK starts the track,
/// and events may be queued, so the track may not be active yet: it is
/// checked again every [kRemoteAudioMonitorRetry], at most
/// [kRemoteAudioMonitorRetries] times. The monitor's first poll is 2 s after
/// the start, so this stops it before it ever runs.
@visibleForTesting
void stopRemoteAudioStatsMonitorWhenStarted(
  RemoteAudioTrack track, {
  TrackStatsMonitorStop stop = stopTrackStatsMonitor,
  int retriesLeft = kRemoteAudioMonitorRetries,
}) {
  if (track.isActive) {
    stop(track);
    return;
  }
  if (retriesLeft <= 0) {
    return;
  }
  Timer(
    kRemoteAudioMonitorRetry,
    () => stopRemoteAudioStatsMonitorWhenStarted(
      track,
      stop: stop,
      retriesLeft: retriesLeft - 1,
    ),
  );
}

/// Keeps remote audio stats monitors stopped in the current LiveKit room:
/// those already running when the room appears and each one subscribed
/// later. Saves a `getStats` round trip every 2 s per remote speaker,
/// whether Party is shown or hidden. Kept alive by the shell bindings.
final Provider<void> partyRemoteAudioStatsMonitorBindingProvider =
    Provider<void>((Ref ref) {
      final Room? room = ref.watch(
        voiceSessionProvider.select(
          (VoiceSessionState state) => state.liveKitRoom,
        ),
      );
      if (room == null) {
        return;
      }
      try {
        stopUnusedRemoteAudioStatsMonitors(room);
        final EventsListener<RoomEvent> listener = room.createListener();
        ref.onDispose(() => unawaited(listener.dispose()));
        listener.on<TrackSubscribedEvent>((TrackSubscribedEvent event) {
          final Track track = event.track;
          if (track is RemoteAudioTrack) {
            stopRemoteAudioStatsMonitorWhenStarted(track);
          }
        });
      } on Object catch (error, stackTrace) {
        talker.warning(
          '[Party] Could not stop remote audio stats monitors',
          error,
          stackTrace,
        );
      }
    }, name: 'partyRemoteAudioStatsMonitorBinding');

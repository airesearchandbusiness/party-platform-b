import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/domain/voice_media_participant.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';
import 'package:livekit_client/livekit_client.dart';

String? parseUserIdFromParticipantIdentity(String identity) {
  final RegExpMatch? match = RegExp(r'^user_(\d+)').firstMatch(identity);
  return match?.group(1);
}

double resolveParticipantTrackVolume({
  required int participantVolumePercent,
  required int outputVolumePercent,
  bool locallyMuted = false,
  // Party (w10-shot-caller): a linear gain on top of the saved volumes.
  double duckGain = 1,
}) {
  if (locallyMuted) {
    return 0;
  }
  return clampVoiceTrackVolume(
    composedBoostedVoiceTrackVolume(<int>[
          participantVolumePercent,
          outputVolumePercent,
        ]) *
        duckGain,
  );
}

Future<void> applyParticipantVolumeToTrack({
  required AudioTrack track,
  required int participantVolumePercent,
  required int outputVolumePercent,
  bool locallyMuted = false,
  double duckGain = 1,
}) async {
  final double volume = resolveParticipantTrackVolume(
    participantVolumePercent: participantVolumePercent,
    outputVolumePercent: outputVolumePercent,
    locallyMuted: locallyMuted,
    duckGain: duckGain,
  );
  await Helper.setVolume(volume, track.mediaStreamTrack);
}

// Party (w10-shot-caller): both ...ToMedia functions compute and send every
// track's volume in one turn, so a slow pass cannot overwrite a newer one, and
// a track that has just gone cannot leave the people after it at an old volume.
Future<void> _applyGuarded(Future<void> apply) async {
  try {
    await apply;
  } on Object catch (error, stackTrace) {
    talker.debug('[Voice] A track took no volume: $error', error, stackTrace);
  }
}

Future<void> applyParticipantVolumeToMedia({
  required VoiceMediaRoom? media,
  required String userId,
  required int participantVolumePercent,
  required int outputVolumePercent,
  bool locallyMuted = false,
  double duckGain = 1,
}) async {
  if (media == null || userId.isEmpty) {
    return;
  }
  final List<Future<void>> pending = <Future<void>>[];
  for (final VoiceMediaParticipant participant in media.participants) {
    if (participant.userId != userId) {
      continue;
    }
    for (final AudioTrack track in participant.voiceAudioTracks) {
      pending.add(
        _applyGuarded(
          applyParticipantVolumeToTrack(
            track: track,
            participantVolumePercent: participantVolumePercent,
            outputVolumePercent: outputVolumePercent,
            locallyMuted: locallyMuted,
            duckGain: duckGain,
          ),
        ),
      );
    }
  }
  await Future.wait(pending);
}

Future<void> applyAllParticipantVolumesToMedia({
  required VoiceMediaRoom? media,
  required Map<String, int> participantVolumes,
  required Map<String, bool> participantLocalMutes,
  required int outputVolumePercent,
  double Function(String userId)? duckGainFor,
}) async {
  if (media == null) {
    return;
  }
  final List<Future<void>> pending = <Future<void>>[];
  for (final VoiceMediaParticipant participant in media.participants) {
    final String? userId = participant.userId;
    if (userId == null) {
      continue;
    }
    for (final AudioTrack track in participant.voiceAudioTracks) {
      pending.add(
        _applyGuarded(
          applyParticipantVolumeToTrack(
            track: track,
            participantVolumePercent: defaultParticipantVolumeForUser(
              participantVolumes: participantVolumes,
              userId: userId,
            ),
            outputVolumePercent: outputVolumePercent,
            locallyMuted: participantLocalMutes[userId] ?? false,
            duckGain: duckGainFor?.call(userId) ?? 1,
          ),
        ),
      );
    }
  }
  await Future.wait(pending);
}

Map<String, bool> effectiveParticipantLocalMutes({
  required Map<String, bool> participantLocalMutes,
  required Set<String> blockedUserIds,
}) {
  return <String, bool>{
    ...participantLocalMutes,
    for (final String userId in blockedUserIds) userId: true,
  };
}

int defaultParticipantVolumeForUser({
  required Map<String, int> participantVolumes,
  required String userId,
}) {
  return participantVolumes[userId] ?? kDefaultVoiceVolumePercent;
}

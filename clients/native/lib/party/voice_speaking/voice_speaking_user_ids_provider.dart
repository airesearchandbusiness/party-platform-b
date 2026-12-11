// Who is talking in the voice channel the player is connected to, by user id,
// and whether the player's own microphone is sending.
//
// The channel list and the user area read these instead of the voice
// engine's speaker keys, which are LiveKit identities and sids or
// peer-to-peer connection ids.

import 'package:flutter/foundation.dart' show immutable, setEquals;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_activity_gate_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/features/voice/services/mesh/voice_mesh_transport.dart';
import 'package:fluxer_app/party/audio_devices/android_mic_silenced.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_speaking/speaking_user_ids.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_app/party/voice_status_chip/self_transmit_status.dart'
    show voiceSessionMicFailed;
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;
import 'package:livekit_client/livekit_client.dart' show LocalParticipant, Room;

/// Who is talking in the connected voice channel.
///
/// Empty, with no channel, while the player is not in voice. Only the
/// connected channel is covered: the client hears no one else.
@immutable
class VoiceSpeakingUserIds {
  const VoiceSpeakingUserIds({
    this.guildId,
    this.channelId,
    this.speaking = const <String>{},
    this.recent = const <String>{},
  });

  /// Not in voice.
  static const VoiceSpeakingUserIds none = VoiceSpeakingUserIds();

  /// The connected channel's guild; null or empty for a private call.
  final String? guildId;

  /// The connected channel, or null when not in voice.
  final String? channelId;

  /// Users talking now.
  final Set<String> speaking;

  /// Users who stopped talking a moment ago (the voice engine's hold, a few
  /// seconds) and are not talking now.
  final Set<String> recent;

  /// Whether [channelId] in [guildId] is the connected channel.
  bool isChannel({required String? guildId, required String channelId}) {
    final String? connected = this.channelId;
    if (connected == null || connected != channelId) {
      return false;
    }
    final String own = this.guildId ?? '';
    return own == (guildId ?? '');
  }

  /// Whether [userId] is talking in [channelId] of [guildId].
  bool isSpeakingIn({
    required String? guildId,
    required String channelId,
    required String userId,
  }) =>
      speaking.contains(userId) &&
      isChannel(guildId: guildId, channelId: channelId);

  @override
  bool operator ==(Object other) =>
      other is VoiceSpeakingUserIds &&
      other.guildId == guildId &&
      other.channelId == channelId &&
      setEquals(other.speaking, speaking) &&
      setEquals(other.recent, recent);

  @override
  int get hashCode => Object.hash(
    guildId,
    channelId,
    Object.hashAllUnordered(speaking),
    Object.hashAllUnordered(recent),
  );

  @override
  String toString() =>
      'VoiceSpeakingUserIds($guildId/$channelId, speaking: $speaking, '
      'recent: $recent)';
}

/// [VoiceSpeakingUserIds] from the voice engine's active speakers.
///
/// Recomputed on each speaker change (the engine debounces them to 100 ms).
/// Widgets should `select` the one user they show, so only rows whose state
/// changed rebuild.
final Provider<VoiceSpeakingUserIds> voiceSpeakingUserIdsProvider =
    Provider<VoiceSpeakingUserIds>((Ref ref) {
      final (
        bool inVoice,
        String? guildId,
        String? channelId,
        Room? room,
        VoiceMeshTransport? mesh,
        String? connectionId,
      ) = ref.watch(
        voiceSessionProvider.select(
          (VoiceSessionState s) => (
            s.isInVoice,
            s.guildId,
            s.channelId,
            s.liveKitRoom,
            s.mesh,
            s.activeConnectionId,
          ),
        ),
      );
      if (!inVoice || channelId == null) {
        return VoiceSpeakingUserIds.none;
      }
      final VoiceActiveSpeakersState speakers = ref.watch(
        voiceActiveSpeakersProvider,
      );
      final String selfUserId = watchAccountUserId(ref);
      final LocalParticipant? local = room?.localParticipant;
      final Set<String> localKeys = <String>{
        ?connectionId,
        ?mesh?.connectionId,
        ?local?.identity,
        ?local?.sid,
      };
      Map<String, String> meshConnectionToUser = const <String, String>{};
      if (mesh != null) {
        final List<VoiceState> states = (guildId == null || guildId.isEmpty)
            ? ref.watch(voiceStatesInPrivateChannelProvider(channelId))
            : ref.watch(voiceStatesInChannelProvider(guildId, channelId));
        meshConnectionToUser = <String, String>{
          for (final VoiceState state in states)
            if (state.connectionId case final String id) id: state.userId,
        };
      }
      Set<String> resolve(Set<String> keys) =>
          speakingUserIds(<(String, String?)>[
            for (final String key in keys)
              (key, localKeys.contains(key) ? selfUserId : null),
          ], meshConnectionToUser: meshConnectionToUser);
      final Set<String> speaking = resolve(speakers.speakingKeys);
      final Set<String> recent = resolve(
        speakers.recentlySpokeKeys,
      ).difference(speaking);
      return VoiceSpeakingUserIds(
        guildId: guildId,
        channelId: channelId,
        speaking: Set<String>.unmodifiable(speaking),
        recent: Set<String>.unmodifiable(recent),
      );
    }, name: 'voiceSpeakingUserIdsProvider');

/// Whether the player's own avatar shows the transmit ring.
///
/// Off outside voice and while muted, deafened or muted by the server. In
/// voice it follows the local microphone gate, which opens with no server
/// round trip: the push-to-talk key, or the voice activity threshold when it
/// is set by hand ([gateTracksSpeech]). With automatic voice activity the
/// gate stays open while unmuted, so the ring would never go out; then it
/// follows the voice engine's speaker detection for the player instead
/// ([engineSaysSpeaking]).
bool selfTransmitRingOn({
  required bool inVoice,
  required bool muted,
  required bool gateOpen,
  required bool gateTracksSpeech,
  required bool engineSaysSpeaking,
}) {
  if (!inVoice || muted || !gateOpen) {
    return false;
  }
  return gateTracksSpeech || engineSaysSpeaking;
}

/// Whether the own ring follows the local microphone gate (push-to-talk, or
/// a voice activity threshold set by hand). False under automatic voice
/// activity, where the gate stays open while unmuted and the ring follows
/// the voice engine's speaker detection instead.
final Provider<bool> partySelfRingFollowsGateProvider = Provider<bool>((
  Ref ref,
) {
  final TransmitMode mode = ref.watch(voiceTransmitModeProvider);
  return mode != TransmitMode.voiceActivity ||
      ref.watch(voiceSettingsProvider.select(voiceActivityGateApplies));
}, name: 'partySelfRingFollowsGateProvider');

/// [selfTransmitRingOn] for the current session.
final Provider<bool> partySelfTransmittingProvider = Provider<bool>((Ref ref) {
  final bool inVoice = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) =>
          s.isConnected && (s.channelId?.isNotEmpty ?? false),
    ),
  );
  if (!inVoice) {
    return false;
  }
  // Everything the voice status chip ranks above a talking state: a ring
  // that lit while the chip says "Reconnecting", "Mic not working" or
  // "Deafened" would tell a push-to-talk player they are heard when nothing
  // is sent. LiveKit keeps isConnected true through a full reconnect, so
  // the shared phase (the one the chip reads) decides, not the flag.
  if (ref.watch(voiceConnectionPhaseProvider) !=
      VoiceConnectionPhase.connected) {
    return false;
  }
  final bool muted =
      ref.watch(
        selfAudioStateProvider.select(
          (SelfAudioState s) =>
              s.muted ||
              s.deafened ||
              s.serverMuted ||
              s.serverDeafened ||
              s.micBlocked,
        ),
      ) ||
      ref.watch(androidMicSilencedProvider) ||
      ref.watch(voiceSessionProvider.select(voiceSessionMicFailed));
  if (muted) {
    return false;
  }
  final bool gateOpen = ref.watch(voiceMicrophoneGateOpenProvider);
  if (!gateOpen) {
    return false;
  }
  final bool gateTracksSpeech = ref.watch(partySelfRingFollowsGateProvider);
  bool engineSaysSpeaking = false;
  if (!gateTracksSpeech) {
    final String selfUserId = watchAccountUserId(ref);
    engineSaysSpeaking = ref.watch(
      voiceSpeakingUserIdsProvider.select(
        (VoiceSpeakingUserIds s) => s.speaking.contains(selfUserId),
      ),
    );
  }
  return selfTransmitRingOn(
    inVoice: inVoice,
    muted: muted,
    gateOpen: gateOpen,
    gateTracksSpeech: gateTracksSpeech,
    engineSaysSpeaking: engineSaysSpeaking,
  );
}, name: 'partySelfTransmittingProvider');

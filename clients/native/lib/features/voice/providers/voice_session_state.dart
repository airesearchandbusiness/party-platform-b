import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/voice_connect_failed_target.dart';
import 'package:fluxer_app/features/voice/domain/voice_media_participant.dart';
import 'package:fluxer_app/features/voice/services/mesh/voice_mesh_transport.dart';
import 'package:fluxer_app/features/voice/utils/media/participant_track_resolver.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:livekit_client/livekit_client.dart';

@immutable
class VoiceSessionState {
  const VoiceSessionState({
    this.isConnecting = false,
    this.isConnected = false,
    this.isReconnecting = false,
    this.errorMessage,
    this.guildId,
    this.channelId,
    this.voiceServerEndpoint,
    this.activeConnectionId,
    this.liveKitRoom,
    this.mesh,
    this.e2eeKey,
    this.connectFailed = false,
    this.connectFailedTarget,
    this.reconnectKind = VoiceReconnectKind.none,
    this.reconnectAttempt,
  });

  final bool isConnecting;
  final bool isConnected;
  final bool isReconnecting;
  final String? errorMessage;
  final String? guildId;
  final String? channelId;
  final String? voiceServerEndpoint;
  final String? activeConnectionId;
  final Room? liveKitRoom;
  final VoiceMeshTransport? mesh;
  final String? e2eeKey;
  final bool connectFailed;
  final VoiceConnectFailedTarget? connectFailedTarget;

  /// Party: why the session is reconnecting (see voice_connection_phase.dart).
  /// copyWith resets it, and [reconnectAttempt], once the drop is over.
  final VoiceReconnectKind reconnectKind;

  /// Party: the SDK's reconnect attempt number for the current drop, if known.
  final int? reconnectAttempt;

  bool get isInVoice =>
      (isConnecting || isConnected) &&
      channelId != null &&
      channelId!.isNotEmpty;

  bool isInCall({required String channelId, required String? guildId}) {
    if (!isInVoice || this.channelId != channelId) {
      return false;
    }
    if (guildId == null) {
      return this.guildId == null || this.guildId!.isEmpty;
    }
    return this.guildId == guildId;
  }

  bool get showDesktopVoiceConnectionSection => isInVoice || connectFailed;

  VoiceMediaRoom? get media {
    final Room? room = liveKitRoom;
    return mesh ?? (room == null ? null : VoiceLiveKitMediaRoom.of(room));
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is VoiceSessionState &&
        other.isConnecting == isConnecting &&
        other.isConnected == isConnected &&
        other.isReconnecting == isReconnecting &&
        other.errorMessage == errorMessage &&
        other.guildId == guildId &&
        other.channelId == channelId &&
        other.voiceServerEndpoint == voiceServerEndpoint &&
        other.activeConnectionId == activeConnectionId &&
        identical(other.liveKitRoom, liveKitRoom) &&
        identical(other.mesh, mesh) &&
        other.e2eeKey == e2eeKey &&
        other.connectFailed == connectFailed &&
        other.connectFailedTarget?.channelId ==
            connectFailedTarget?.channelId &&
        other.connectFailedTarget?.guildId == connectFailedTarget?.guildId &&
        other.reconnectKind == reconnectKind &&
        other.reconnectAttempt == reconnectAttempt;
  }

  @override
  int get hashCode => Object.hash(
    isConnecting,
    isConnected,
    isReconnecting,
    errorMessage,
    guildId,
    channelId,
    voiceServerEndpoint,
    activeConnectionId,
    identityHashCode(liveKitRoom),
    identityHashCode(mesh),
    e2eeKey,
    connectFailed,
    connectFailedTarget?.channelId,
    connectFailedTarget?.guildId,
    reconnectKind,
    reconnectAttempt,
  );

  VoiceSessionState copyWith({
    bool? isConnecting,
    bool? isConnected,
    bool? isReconnecting,
    String? errorMessage,
    String? guildId,
    String? channelId,
    String? voiceServerEndpoint,
    String? activeConnectionId,
    Room? liveKitRoom,
    VoiceMeshTransport? mesh,
    String? e2eeKey,
    bool? connectFailed,
    VoiceConnectFailedTarget? connectFailedTarget,
    VoiceReconnectKind? reconnectKind,
    int? reconnectAttempt,
    bool clearError = false,
    bool clearRoom = false,
    bool clearE2eeKey = false,
    bool clearChannel = false,
    bool clearActiveConnectionId = false,
    bool clearConnectFailed = false,
    bool clearConnectFailedTarget = false,
  }) {
    final bool nextConnecting = isConnecting ?? this.isConnecting;
    final bool nextConnected = isConnected ?? this.isConnected;
    final bool nextReconnecting = isReconnecting ?? this.isReconnecting;
    final VoiceReconnectKind nextKind = carryVoiceReconnectKind(
      requested: reconnectKind ?? this.reconnectKind,
      isConnecting: nextConnecting,
      isConnected: nextConnected,
      isReconnecting: nextReconnecting,
    );
    return VoiceSessionState(
      isConnecting: nextConnecting,
      isConnected: nextConnected,
      isReconnecting: nextReconnecting,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      guildId: clearChannel ? null : (guildId ?? this.guildId),
      channelId: clearChannel ? null : (channelId ?? this.channelId),
      voiceServerEndpoint: clearActiveConnectionId
          ? null
          : (voiceServerEndpoint ?? this.voiceServerEndpoint),
      activeConnectionId: clearActiveConnectionId
          ? null
          : (activeConnectionId ?? this.activeConnectionId),
      liveKitRoom: clearRoom ? null : (liveKitRoom ?? this.liveKitRoom),
      mesh: clearRoom ? null : (mesh ?? this.mesh),
      e2eeKey: (clearRoom || clearE2eeKey) ? null : (e2eeKey ?? this.e2eeKey),
      connectFailed:
          !clearConnectFailed && (connectFailed ?? this.connectFailed),
      connectFailedTarget: clearConnectFailedTarget
          ? null
          : (connectFailedTarget ?? this.connectFailedTarget),
      reconnectKind: nextKind,
      reconnectAttempt: carryVoiceReconnectAttempt(
        previousKind: this.reconnectKind,
        nextKind: nextKind,
        previous: this.reconnectAttempt,
        requested: reconnectAttempt,
      ),
    );
  }
}

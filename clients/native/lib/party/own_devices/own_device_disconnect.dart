import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_dart/gateway.dart';

/// Asks the server to disconnect one of the player's own other voice
/// connections. Returns false when the update could not be sent (the
/// gateway is not connected); may throw.
typedef PartyOwnDeviceDisconnect =
    bool Function({required String? guildId, required String connectionId});

/// Sends exactly the update upstream's sendVoiceStateDisconnect (in
/// lib/features/voice/utils/connection/connection_actions.dart) sends for
/// "Switch to this device": no channel id, muted and deafened, with the
/// other connection's id. The server ends that connection. A join update
/// with another connection's id would re-issue it instead, so never use one
/// as a "mute there".
final Provider<PartyOwnDeviceDisconnect> partyOwnDeviceDisconnectProvider =
    Provider<PartyOwnDeviceDisconnect>(
      (Ref ref) =>
          ({required String? guildId, required String connectionId}) => ref
              .read(gatewayConnectionProvider)
              .updateVoiceState(
                GatewayVoiceStateUpdate(
                  guildId: guildId,
                  selfMute: true,
                  selfDeaf: true,
                  selfVideo: false,
                  selfStream: false,
                  connectionId: connectionId,
                  isMobile: isFluxerNativeMobileOs,
                ),
              ),
      name: 'partyOwnDeviceDisconnectProvider',
    );

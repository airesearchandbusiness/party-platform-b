import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_dart/gateway.dart' show GatewayConnection, GatewayState;

/// Whether the gateway session is live and its state applied, so what this
/// device knows is the server's current state. To watch from a widget or a
/// binding; [partyGatewayOnlineProvider] answers for one moment.
///
/// Disposed when nobody watches, so that a new watcher starts from the
/// connection as it is.
final NotifierProvider<PartyGatewayLive, bool> partyGatewayLiveProvider =
    NotifierProvider.autoDispose<PartyGatewayLive, bool>(
      PartyGatewayLive.new,
      name: 'partyGatewayLive',
    );

/// Backs [partyGatewayLiveProvider]. [gatewayReadyProvider] alone is not
/// enough: it stays true when the socket drops. The connection reads
/// connected as soon as READY arrives, before its settings are written, so
/// after a drop only the recovery bump, which follows that write, counts.
class PartyGatewayLive extends Notifier<bool> {
  @override
  bool build() {
    if (!ref.watch(gatewayHasAuthTokenProvider)) {
      return false;
    }
    final GatewayConnection connection = ref.watch(gatewayConnectionProvider);
    bool isLive() =>
        ref.read(gatewayReadyProvider) &&
        connection.state == GatewayState.connected;
    final StreamSubscription<GatewayState> subscription = connection
        .stateChanges
        .listen((GatewayState next) {
          if (next != GatewayState.connected) {
            state = false;
          }
        });
    ref
      ..onDispose(() => unawaited(subscription.cancel()))
      ..listen<bool>(gatewayReadyProvider, (bool? previous, bool next) {
        if (!next) {
          state = false;
        }
      })
      ..listen<int>(
        gatewaySessionRecoveryProvider,
        (int? previous, int next) => state = isLive(),
      );
    return isLive();
  }
}

/// Whether Party can reach the server at the moment it is called, as far as
/// this device knows. False too when the socket has been silent for too long
/// to be trusted, as on wake from sleep before the drop is noticed.
///
/// True while Party itself put the connection to rest (hidden outside voice
/// on macOS and Linux): the network is not known to be down, and requests
/// do not need the socket.
///
/// After a resume the last answer the connection knows of is still from the
/// old socket, and the first new one takes most of a heartbeat, so a session
/// that came back a moment ago counts as answered.
final Provider<bool Function()> partyGatewayOnlineProvider =
    Provider<bool Function()>(
      (Ref ref) => () {
        if (!ref.read(gatewayHasAuthTokenProvider) ||
            !ref.read(gatewayReadyProvider)) {
          return false;
        }
        final GatewayConnection connection = ref.read(
          gatewayConnectionProvider,
        );
        return connection.isReconnectSuspended ||
            (connection.state == GatewayState.connected &&
                (!connection.isLikelyStale || _recoveredJustNow(ref)));
      },
      name: 'partyGatewayOnline',
    );

/// Long enough for the first heartbeat on a new socket and its answer.
const Duration _kFirstAnswerWait = Duration(seconds: 50);

bool _recoveredJustNow(Ref ref) {
  final DateTime? at = ref.read(gatewaySessionRecoveryProvider.notifier).lastAt;
  return at != null && DateTime.now().difference(at) < _kFirstAnswerWait;
}

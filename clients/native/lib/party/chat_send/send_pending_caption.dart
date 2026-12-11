import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/chat_send/chat_send_blip_policy.dart';
import 'package:fluxer_app/party/chat_send/chat_send_blips.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart';

/// Whether the gateway reads connected right now, updated from the
/// connection's state stream. Signed out reads as connected, so no caption
/// claims to wait for a connection nobody is making.
final NotifierProvider<PartySendGatewayConnected, bool>
partySendGatewayConnectedProvider =
    NotifierProvider<PartySendGatewayConnected, bool>(
      PartySendGatewayConnected.new,
      name: 'partySendGatewayConnected',
    );

/// Backs [partySendGatewayConnectedProvider].
class PartySendGatewayConnected extends Notifier<bool> {
  @override
  bool build() {
    if (!ref.watch(gatewayHasAuthTokenProvider)) {
      return true;
    }
    final GatewayConnection connection = ref.watch(gatewayConnectionProvider);
    final StreamSubscription<GatewayState> subscription = connection
        .stateChanges
        .listen((GatewayState next) {
          state = next == GatewayState.connected;
        });
    ref.onDispose(() => unawaited(subscription.cancel()));
    return connection.state == GatewayState.connected;
  }
}

/// A line under an own message that is still sending, saying in words what
/// it waits for: the connection to come back, or a quiet resend.
///
/// Not dimmed with the rest of a sending message: muted text at half
/// opacity would fall below readable contrast. The icon and the words carry
/// the meaning, never the colour alone, and a live region lets a screen
/// reader hear the change.
class PartySendPendingCaption extends ConsumerWidget {
  const PartySendPendingCaption({required this.message, super.key});

  final Message message;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final PartySendBlipEntry? entry = ref.watch(
      partySendBlipEntryProvider(message.id),
    );
    final bool connected = ref.watch(partySendGatewayConnectedProvider);
    final PartySendPendingState caption = partySendPendingCaptionFor(
      isSending: message.isSending,
      hasEntry: entry != null,
      retryScheduled: entry?.retryScheduled ?? false,
      resending: entry?.resending ?? false,
      gatewayConnected: connected,
    );
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final (PhosphorIconData icon, String text) = switch (caption) {
      PartySendPendingState.none => (PhosphorIconsBold.wifiSlash, ''),
      PartySendPendingState.waitingForConnection => (
        PhosphorIconsBold.wifiSlash,
        l10n.partyChatSendWaitingForConnection,
      ),
      PartySendPendingState.retryingSoon => (
        PhosphorIconsBold.arrowsClockwise,
        l10n.partyChatSendRetryingSoon,
      ),
    };
    if (text.isEmpty) {
      return const SizedBox.shrink();
    }
    // Secondary text, not a muted tone: it must stay readable in a dark
    // room at a glance.
    final Color color = context.colors.textSecondary;
    return Semantics(
      liveRegion: true,
      container: true,
      label: text,
      child: ExcludeSemantics(
        child: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              PhosphorIcon(icon, size: 14, color: color),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  text,
                  style: context.textStyles.smallText.copyWith(color: color),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

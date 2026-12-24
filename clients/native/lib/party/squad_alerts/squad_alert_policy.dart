import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_tracker.dart';

/// What the player is doing now, as far as an alert cares.
@immutable
final class SquadDeliveryContext {
  const SquadDeliveryContext({
    required this.enabled,
    required this.live,
    required this.selfDnd,
    required this.streamerDisablesNotifications,
    required this.hidePersonalInfo,
    required this.gameMode,
    required this.alsoInGameMode,
    required this.notificationsEnabled,
    required this.attention,
    required this.ownVoiceChannelIds,
    this.quiet = false,
  });

  /// The feature's own switch.
  final bool enabled;

  /// Whether the voice list is up to date (the gateway is connected).
  final bool live;
  final bool selfDnd;
  final bool streamerDisablesNotifications;
  final bool hidePersonalInfo;
  final bool gameMode;

  /// The "Also during Game mode" switch.
  final bool alsoInGameMode;

  /// The app's own desktop notification switch.
  final bool notificationsEnabled;
  final WindowAttention attention;

  /// Channels the player is in, here or on another device.
  final Set<String> ownVoiceChannelIds;

  /// The player made the alert's channel, or its whole community, quiet on
  /// this device (lib/party/match_quiet).
  final bool quiet;
}

enum SquadDeliveryOutcome {
  /// Say nothing, now or later.
  drop,

  /// Wait for Game mode, or the quiet the player asked for, to end.
  hold,

  /// A toast inside Party, which has focus.
  inApp,

  /// A system notification.
  desktop,
}

/// How an alert reaches the player. `redact` leaves every name out.
typedef SquadDeliveryDecision = ({SquadDeliveryOutcome outcome, bool redact});

/// Decides about [alert]. The order matters: a reason to stay silent wins
/// over a reason to wait, so nothing dropped comes back after a match.
SquadDeliveryDecision decideSquadDelivery(
  SquadAlert alert,
  SquadDeliveryContext ctx,
) {
  final SquadDeliveryOutcome outcome;
  if (!ctx.enabled ||
      !ctx.live ||
      ctx.ownVoiceChannelIds.contains(alert.channelId) ||
      ctx.selfDnd ||
      ctx.streamerDisablesNotifications) {
    outcome = SquadDeliveryOutcome.drop;
  } else if (ctx.quiet || (ctx.gameMode && !ctx.alsoInGameMode)) {
    outcome = SquadDeliveryOutcome.hold;
  } else if (ctx.attention == WindowAttention.focused) {
    outcome = SquadDeliveryOutcome.inApp;
  } else if (!ctx.notificationsEnabled) {
    outcome = SquadDeliveryOutcome.drop;
  } else {
    outcome = SquadDeliveryOutcome.desktop;
  }
  return (outcome: outcome, redact: ctx.hidePersonalInfo);
}

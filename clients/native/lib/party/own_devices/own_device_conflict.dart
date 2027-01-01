import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/gateway.dart';

/// The player's own other connections in the call this device is in: the
/// same user, channel and guild (or DM), another connection id.
///
/// Empty while any of [channelId], [currentUserId] or [localConnectionId] is
/// unknown. Without the local connection id upstream's filter would count
/// this device's own connection as "another device".
///
/// Entries whose session id is this app's gateway session are left out:
/// they are stale connections of this same app, by the rule upstream's
/// partitionSelfVoiceConnectionsForJoin uses, not a second device.
List<VoiceState> partyOwnOtherDeviceConnections({
  required Map<String, VoiceState> voiceStates,
  required String? guildId,
  required String? channelId,
  required String? currentUserId,
  required String? localConnectionId,
  required String? gatewaySessionId,
}) {
  if (channelId == null || currentUserId == null || localConnectionId == null) {
    return const <VoiceState>[];
  }
  final List<VoiceState> candidates = otherUserConnectionsInChannel(
    voiceStates: voiceStates,
    guildId: guildId,
    channelId: channelId,
    currentUserId: currentUserId,
    localConnectionId: localConnectionId,
  );
  if (gatewaySessionId == null) {
    return candidates;
  }
  return <VoiceState>[
    for (final VoiceState vs in candidates)
      if (vs.sessionId != gatewaySessionId) vs,
  ];
}

/// The key of one call on this device: a new channel, or a reconnect that
/// was given a new connection id, is a new call.
String partyOwnDeviceCallKey({
  required String? guildId,
  required String channelId,
  required String localConnectionId,
}) => '$guildId/$channelId/$localConnectionId';

/// What the own-device notice should do after one snapshot.
@immutable
class PartyOwnDeviceNoticeDecision {
  const PartyOwnDeviceNoticeDecision({
    required this.show,
    required this.newcomers,
    required this.nextSeen,
    required this.callKey,
  });

  /// Whether to show the notice now.
  final bool show;

  /// The connections that arrived since the last snapshot (empty unless
  /// [show]).
  final List<VoiceState> newcomers;

  /// The connection ids to remember as already answered.
  final Set<String> nextSeen;

  /// The call this decision belongs to; null when not in a call.
  final String? callKey;
}

/// Decides whether a snapshot of [others] (from
/// [partyOwnOtherDeviceConnections]) should show the notice.
///
/// - Not connected: forget everything.
/// - A new [callKey]: the first snapshot of this call. Devices already there
///   are remembered without a notice; when this device joined second, the
///   upstream join prompt already asked.
/// - Reconnecting: remember, never notify.
/// - Otherwise a connection id not seen before is a newcomer, and the
///   notice shows unless upstream's "suppress new device alerts" is on.
///
/// The remembered set only keeps the ids listed now, so a device that
/// leaves and comes back counts as new.
PartyOwnDeviceNoticeDecision partyOwnDeviceNoticeDecision({
  required bool connected,
  required bool reconnecting,
  required bool alertsSuppressed,
  required String? callKey,
  required String? previousCallKey,
  required Set<String> seenConnectionIds,
  required List<VoiceState> others,
}) {
  if (!connected) {
    return const PartyOwnDeviceNoticeDecision(
      show: false,
      newcomers: <VoiceState>[],
      nextSeen: <String>{},
      callKey: null,
    );
  }
  final Set<String> current = <String>{
    for (final VoiceState vs in others)
      if (vs.connectionId case final String id) id,
  };
  if (callKey != previousCallKey || reconnecting) {
    return PartyOwnDeviceNoticeDecision(
      show: false,
      newcomers: const <VoiceState>[],
      nextSeen: current,
      callKey: callKey,
    );
  }
  final List<VoiceState> newcomers = <VoiceState>[
    for (final VoiceState vs in others)
      if (!seenConnectionIds.contains(vs.connectionId)) vs,
  ];
  final bool show = newcomers.isNotEmpty && !alertsSuppressed;
  return PartyOwnDeviceNoticeDecision(
    show: show,
    newcomers: show ? newcomers : const <VoiceState>[],
    nextSeen: current,
    callKey: callKey,
  );
}

/// The notice sentence. Whole sentences per case, so translators can
/// reorder them.
String partyOwnDeviceNoticeText(
  FluxerLocalizations l10n, {
  required String channelLabel,
  required int count,
  required bool guardOn,
  required String productName,
}) => switch ((guardOn, count)) {
  (true, 1) => l10n.partyOwnDeviceNoticeGuardedOne(channelLabel, productName),
  (true, _) => l10n.partyOwnDeviceNoticeGuarded(
    count,
    channelLabel,
    productName,
  ),
  (false, 1) => l10n.partyOwnDeviceNoticeUnguardedOne(channelLabel),
  (false, _) => l10n.partyOwnDeviceNoticeUnguarded(count, channelLabel),
};

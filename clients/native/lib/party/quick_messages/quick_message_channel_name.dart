import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

/// A channel or direct message as the player knows it.
@immutable
final class QuickMessageChannelName {
  const QuickMessageChannelName({required this.name, this.guildId});

  /// Without the `#`.
  final String name;

  /// Null for a direct message or a group.
  final String? guildId;

  /// `#general`, or a person's or group's name.
  String get label => quickMessageChannelLabel(name, guildId);
}

/// [name] with a `#` in front when it is a channel of a guild.
String quickMessageChannelLabel(String name, String? guildId) =>
    guildId == null ? name : '#$name';

/// Whether [channelId] was looked up and does not exist here.
bool watchQuickMessageChannelMissing(WidgetRef ref, String channelId) {
  final AsyncValue<Channel?> channel = ref.watch(
    channelByIdProvider(channelId),
  );
  return channel.hasValue && channel.value == null;
}

/// The name of [channelId], or null while it is unknown.
QuickMessageChannelName? watchQuickMessageChannelName(
  WidgetRef ref,
  FluxerLocalizations l10n,
  String channelId,
) {
  final String? conversation = ref.watch(
    dmViewModelProvider.select((DmViewState state) {
      for (final DmConversation dm in state.conversations) {
        if (dm.id == channelId) {
          return dmConversationDisplayName(l10n, dm);
        }
      }
      return null;
    }),
  );
  if (conversation != null) {
    return conversation.isEmpty
        ? null
        : QuickMessageChannelName(name: conversation);
  }
  final Channel? channel = ref.watch(channelByIdProvider(channelId)).value;
  if (channel == null || channel.name.isEmpty || channel.guildId.isEmpty) {
    return null;
  }
  return QuickMessageChannelName(name: channel.name, guildId: channel.guildId);
}

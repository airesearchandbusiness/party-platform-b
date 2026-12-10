import 'dart:ui' show FlutterView;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/mention_catchup/mention_jump_announcer.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';

/// The previous/next mention keys: step to the adjacent loaded mention, or,
/// when there is none that way, say so in a short toast.
///
/// A key press that changes nothing on screen reads as a key that did not
/// register; the toast tells the player the key worked and there is simply
/// nothing further that way in what is loaded. A landing is only a scroll
/// and a highlight, which a screen reader does not see, so it is announced:
/// who wrote the mention and where, once the keys rest.
bool stepToAdjacentMention({
  required WidgetRef ref,
  required BuildContext context,
  required bool older,
}) {
  final bool jumped = ref
      .read(chatViewModelProvider.notifier)
      .jumpToAdjacentMention(older: older);
  if (!context.mounted) {
    return jumped;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  if (jumped) {
    _announceLanding(ref: ref, context: context, l10n: l10n);
  } else {
    ref.read(mentionJumpAnnouncerProvider).cancel();
    ref
        .read(toastProvider.notifier)
        .show(
          FluxerToast(
            message: older
                ? l10n.partyMentionNoOlderLoaded
                : l10n.partyMentionNoNewerLoaded,
          ),
        );
  }
  return jumped;
}

void _announceLanding({
  required WidgetRef ref,
  required BuildContext context,
  required FluxerLocalizations l10n,
}) {
  final FlutterView? view = View.maybeOf(context);
  if (view == null) {
    return;
  }
  final ChatViewState chat = ref.read(chatViewModelProvider);
  final String? targetId = chat.highlightedMessageId;
  Message? target;
  for (final Message message in chat.messages) {
    if (message.id == targetId) {
      target = message;
      break;
    }
  }
  final Channel? channelRow = chat.channelId.isEmpty
      ? null
      : ref.read(channelByIdProvider(chat.channelId)).value;
  final String? guildId = (channelRow?.guildId.isEmpty ?? true)
      ? null
      : channelRow!.guildId;
  ref
      .read(mentionJumpAnnouncerProvider)
      .schedule(
        view: view,
        textDirection: Directionality.of(context),
        message: mentionJumpAnnouncement(
          l10n: l10n,
          hidePersonalInformation: ref
              .read(streamerModeProvider)
              .shouldHidePersonalInformation,
          author: target == null
              ? null
              : _authorDisplayName(ref: ref, message: target, guildId: guildId),
          channel: channelRow?.name,
        ),
      );
}

/// The author's name as the chat row shows it: the server or group DM
/// nickname over the global name or username, resolved as
/// [watchMessageAuthorDisplay] does, but read once because this runs in a
/// key handler. Null when only the account ID is known, so the announcement
/// never reads out a snowflake.
String? _authorDisplayName({
  required WidgetRef ref,
  required Message message,
  required String? guildId,
}) {
  GuildUserDisplay? guildDisplay;
  if (!messagePrefersPersistedAuthorDisplay(message)) {
    final String? me = ref.read(currentUserIdProvider);
    final (String, String?) key = (message.authorId, guildId);
    guildDisplay =
        (me != null && message.authorId == me
                ? ref.read(guildUserDisplayFromDbProvider(key))
                : ref.read(guildUserDisplayProvider(key)))
            .value;
  }
  String? channelNickname;
  if (guildId == null) {
    for (final DmConversation dm
        in ref.read(dmViewModelProvider).conversations) {
      if (dm.id == message.channelId) {
        channelNickname = dm.channelNicks[message.authorId];
        break;
      }
    }
  }
  final String name = resolveMessageAuthorDisplay(
    message: message,
    guildDisplay: guildDisplay,
    channelNickname: channelNickname,
    productName: ref.read(instanceRuntimeConfigProvider).productName,
  ).displayName.trim();
  return name.isEmpty || name == message.authorId ? null : name;
}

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
  final bool hidePersonalInformation = ref
      .read(streamerModeProvider)
      .shouldHidePersonalInformation;
  final String? channelName = channelRow?.name;
  final _AuthorName? author = target == null || hidePersonalInformation
      ? null
      : _AuthorName.hold(
          ref: ref,
          container: ProviderScope.containerOf(context, listen: false),
          message: target,
          guildId: guildId,
        );
  ref
      .read(mentionJumpAnnouncerProvider)
      .schedule(
        view: view,
        textDirection: Directionality.of(context),
        message: () => mentionJumpAnnouncement(
          l10n: l10n,
          hidePersonalInformation: hidePersonalInformation,
          author: author?.resolve(),
          channel: channelName,
        ),
        release: author?.release,
      );
}

/// The author's name as the chat row shows it: the server or group DM
/// nickname over the global name or username, resolved as
/// [watchMessageAuthorDisplay] does.
///
/// The landed row may not be built (a mention scrolled out of the lazily
/// built list), so nothing may be watching the author's display and the
/// first read is still loading. [_AuthorName.hold] therefore keeps that display alive
/// until the announcement fires, when [resolve] reads it; the debounce gives
/// the database time to answer. If it still has not, the message's own
/// author fields are used, never the account ID.
class _AuthorName {
  _AuthorName._(
    this._message,
    this._display,
    this._channelNickname,
    this._productName,
  );

  factory _AuthorName.hold({
    required WidgetRef ref,
    required ProviderContainer container,
    required Message message,
    required String? guildId,
  }) {
    ProviderSubscription<AsyncValue<GuildUserDisplay?>>? display;
    if (!messagePrefersPersistedAuthorDisplay(message)) {
      final String? me = ref.read(currentUserIdProvider);
      final (String, String?) key = (message.authorId, guildId);
      display = container.listen<AsyncValue<GuildUserDisplay?>>(
        me != null && message.authorId == me
            ? guildUserDisplayFromDbProvider(key)
            : guildUserDisplayProvider(key),
        (_, _) {},
      );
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
    return _AuthorName._(
      message,
      display,
      channelNickname,
      ref.read(instanceRuntimeConfigProvider).productName,
    );
  }

  final Message _message;
  final ProviderSubscription<AsyncValue<GuildUserDisplay?>>? _display;
  final String? _channelNickname;
  final String _productName;

  /// The name to speak, or null when only the account ID is known, so the
  /// announcement never reads out a snowflake.
  String? resolve() {
    final ProviderSubscription<AsyncValue<GuildUserDisplay?>>? display =
        _display;
    final GuildUserDisplay? guildDisplay = display == null || display.closed
        ? null
        : display.read().value;
    final String name = resolveMessageAuthorDisplay(
      message: _message,
      guildDisplay: guildDisplay,
      channelNickname: _channelNickname,
      productName: _productName,
    ).displayName.trim();
    return name.isEmpty || name == _message.authorId ? null : name;
  }

  /// Lets the held display go.
  void release() {
    _display?.close();
  }
}

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/notification/ids.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/notifications/data/mention_header_loader.dart';
import 'package:fluxer_app/features/notifications/domain/mention_header.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart' show BuildContext;
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice_route.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_list.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_opener.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_store.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_tap.dart';

/// How long a due reminder stays on screen inside Party.
const Duration kMessageReminderToastDuration = Duration(seconds: 10);

/// Where a reminder's message is, in words. Read when a reminder is due and
/// never stored.
@immutable
sealed class MessageReminderPlace {
  const MessageReminderPlace();

  /// Such as "#raid-plans (Night Raiders)" or a person's name.
  String label(FluxerLocalizations l10n);

  String reminderText(FluxerLocalizations l10n);
}

final class MessageReminderChannelPlace extends MessageReminderPlace {
  const MessageReminderChannelPlace({
    required this.channel,
    required this.server,
  });

  final String channel;

  /// Empty when it is not known.
  final String server;

  @override
  String label(FluxerLocalizations l10n) => server.isEmpty
      ? '#$channel'
      : l10n.partyMessageReminderPlace('#$channel', server);

  @override
  String reminderText(FluxerLocalizations l10n) =>
      l10n.partyMessageReminderDueInChannel(label(l10n));
}

final class MessageReminderChatPlace extends MessageReminderPlace {
  const MessageReminderChatPlace(this.name);

  /// The person's or the group's name.
  final String name;

  @override
  String label(FluxerLocalizations l10n) => name;

  @override
  String reminderText(FluxerLocalizations l10n) =>
      l10n.partyMessageReminderDueInChat(name);
}

/// The place of [reminder], or null when this device does not know it.
Future<MessageReminderPlace?> loadMessageReminderPlace(
  db.FluxerDatabase database,
  MessageReminder reminder,
) async {
  // The header loader answers with the word "DM" for anything it does not
  // know, so ask for the rows first.
  final bool known = reminder.guildId == null
      ? await database.dmChannelDao.getDmChannelById(reminder.channelId) != null
      : await database.channelDao.getChannelById(reminder.channelId) != null;
  if (!known) {
    return null;
  }
  final MentionHeader header = (await loadMentionHeaderForChannelId(
    database,
    reminder.channelId,
  )).header;
  final String name = header.primary.trim();
  if (name.isEmpty || (header.isDm && !header.isGroupDm && name == 'DM')) {
    return null;
  }
  return header.isDm
      ? MessageReminderChatPlace(name)
      : MessageReminderChannelPlace(
          channel: name,
          server: header.secondaryLine.trim(),
        );
}

/// The id of the system notification for the reminder on [messageId].
int messageReminderNotificationId(String messageId) =>
    pushMessageNotificationId('party-message-reminder:$messageId');

/// The id of the one notification for several reminders.
final int kMessageRemindersCombinedNotificationId = pushMessageNotificationId(
  'party-message-reminders',
);

/// What the notification for [due] carries: for one reminder its message,
/// so that pressing it opens the message; for several only the account.
Map<String, String> messageReminderPayload(
  List<MessageReminder> due, {
  required String accountId,
}) => <String, String>{
  kPartyNotificationRouteKey: kPartyRouteMessageReminder,
  'target_user_id': accountId,
  if (due.length == 1) ...<String, String>{
    'channel_id': due.first.channelId,
    'message_id': due.first.messageId,
    'guild_id': ?due.first.guildId,
  },
};

/// Opens the list over whatever is on screen; false when there is nothing to
/// open it on. Tests replace it.
final Provider<bool Function()> messageReminderOpenListProvider =
    Provider<bool Function()>(
      (Ref ref) => openMessageReminderList,
      name: 'messageReminderOpenList',
    );

bool openMessageReminderList() {
  final BuildContext? context = rootNavigatorKey.currentContext;
  if (context == null || !context.mounted) {
    return false;
  }
  unawaited(showMessageReminderList(context));
  return true;
}

/// Shows reminders. A list of reminders is never empty.
abstract interface class MessageReminderPresenter {
  /// Looks up where [reminder]'s message is. Never throws.
  Future<MessageReminderPlace?> lookUpPlace(MessageReminder reminder);

  /// Shows one silent system notification. Whether it was shown.
  Future<bool> notify(
    List<MessageReminder> due, {
    required String accountId,
    required MessageReminderPlace? place,
  });

  /// Shows one line inside Party, and returns it so it can be hidden again.
  FluxerToast showInApp(
    List<MessageReminder> due, {
    required String accountId,
    required MessageReminderPlace? place,
  });

  /// Takes system notifications back.
  Future<void> cancel(Set<int> notificationIds);
}

final Provider<MessageReminderPresenter> messageReminderPresenterProvider =
    Provider<MessageReminderPresenter>(
      _SystemMessageReminderPresenter.new,
      name: 'messageReminderPresenter',
    );

class _SystemMessageReminderPresenter implements MessageReminderPresenter {
  _SystemMessageReminderPresenter(this._ref);

  final Ref _ref;

  FluxerLocalizations get _l10n => _ref.read(appLocalizationsProvider);

  /// A stream must not show where the player talks or with whom.
  bool get _hidesNames {
    final StreamerModeState streamer = _ref.read(streamerModeProvider);
    return streamer.shouldHidePersonalInformation ||
        streamer.shouldDisableNotifications;
  }

  @override
  Future<MessageReminderPlace?> lookUpPlace(MessageReminder reminder) async {
    if (_hidesNames) {
      return null;
    }
    try {
      return await loadMessageReminderPlace(
        _ref.read(fluxerDatabaseProvider),
        reminder,
      );
    } on Object catch (e, st) {
      talker.error('[MessageReminders] place lookup failed', e, st);
      return null;
    }
  }

  /// Streamer mode is read here again: it may have come on since the lookup.
  String _text(List<MessageReminder> due, MessageReminderPlace? place) {
    final FluxerLocalizations l10n = _l10n;
    if (due.length > 1) {
      return l10n.partyMessageReminderDueSeveral(due.length);
    }
    return place == null || _hidesNames
        ? l10n.partyMessageReminderDueOne
        : place.reminderText(l10n);
  }

  @override
  Future<bool> notify(
    List<MessageReminder> due, {
    required String accountId,
    required MessageReminderPlace? place,
  }) => LocalPushNotifications().showDesktopMessage(
    id: due.length == 1
        ? messageReminderNotificationId(due.first.messageId)
        : kMessageRemindersCombinedNotificationId,
    title: _l10n.partyMessageReminderNotificationTitle,
    body: _text(due, place),
    payload: messageReminderPayload(due, accountId: accountId),
  );

  @override
  FluxerToast showInApp(
    List<MessageReminder> due, {
    required String accountId,
    required MessageReminderPlace? place,
  }) {
    final FluxerLocalizations l10n = _l10n;
    final MessageReminder first = due.first;
    final FluxerToast toast = FluxerToast(
      message: _text(due, place),
      duration: kMessageReminderToastDuration,
      action: due.length == 1
          ? FluxerToastAction(
              label: l10n.partyMessageReminderShowMessage,
              onPressed: () => unawaited(
                _ref
                    .read(messageReminderOpenerProvider)
                    .open(first, accountId: accountId),
              ),
            )
          : FluxerToastAction(
              label: l10n.partyMessageReminderShowList,
              onPressed: () {
                if (_ref.read(messageRemindersProvider).accountId ==
                    accountId) {
                  _ref.read(messageReminderOpenListProvider)();
                }
              },
            ),
    );
    _ref.read(toastProvider.notifier).show(toast);
    return toast;
  }

  @override
  Future<void> cancel(Set<int> notificationIds) =>
      LocalPushNotifications().cancelIds(notificationIds);
}

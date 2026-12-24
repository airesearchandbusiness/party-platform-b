import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_presenter.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_store.dart';

/// The `party_route` of a message reminder's notification.
const String kPartyRouteMessageReminder = 'message_reminder';

/// Handles a click on a reminder's system notification. Returns whether that
/// was all; false lets the normal notification routing open the message,
/// switching accounts when needed. Never throws.
///
/// Known limit: a message deleted while Party was offline opens its chat
/// without saying that the message is gone, unlike "Show message" in Party.
bool handleMessageReminderTap(Ref ref, Map<String, String> payload) {
  final String messageId = payload['message_id'] ?? '';
  final bool single = messageId.isNotEmpty;
  try {
    final String accountId = payload['target_user_id'] ?? '';
    if (accountId.isEmpty) {
      return !single;
    }
    final MessageRemindersNotifier store = ref.read(
      messageRemindersProvider.notifier,
    );
    if (single) {
      if (isMessageReminderId(messageId) && isMessageReminderId(accountId)) {
        store.removeStored(messageId, accountId: accountId);
      }
      return false;
    }
    final MessageRemindersState current = ref.read(messageRemindersProvider);
    // Several reminders. For another account, or before there is anything to
    // open the list on, the line inside Party follows instead.
    if (current.accountId == accountId &&
        ref.read(messageReminderOpenListProvider)()) {
      store.advanceStage(
        <String>{
          for (final MessageReminder reminder in current.reminders)
            if (reminder.stage == MessageReminderStage.notified)
              reminder.messageId,
        },
        MessageReminderStage.shown,
        accountId: accountId,
      );
    }
  } on Object catch (e, st) {
    talker.error('[MessageReminders] notification click failed', e, st);
  }
  return !single;
}

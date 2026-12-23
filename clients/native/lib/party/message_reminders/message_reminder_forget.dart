import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_binding.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_presenter.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_store.dart';

/// Deletes [userId]'s message reminders from this device, for signing out
/// and removing an account, which keep the account's other local settings.
/// Never throws and never waits for anything but the disk: it must not stop
/// a sign-out.
///
/// Called by the account manager, so nothing in this package may depend on
/// that provider: signing out would then fail with a circular dependency.
Future<void> forgetPartyMessageReminders(Ref ref, String userId) async {
  if (userId.isEmpty) {
    return;
  }
  try {
    final LocalSettingsStore store = ref.read(localSettingsStoreProvider);
    final Set<int> notifications = <int>{
      ...ref
          .read(messageReminderRunProvider)
          .takeGone(userId, remaining: const <String>{}),
      for (final MessageReminder reminder in decodeMessageReminders(
        store.readAccount(kPartyMessageRemindersKey, userId: userId),
      ))
        if (reminder.stage != MessageReminderStage.waiting)
          messageReminderNotificationId(reminder.messageId),
    };
    if (notifications.isNotEmpty) {
      unawaited(
        ref
            .read(messageReminderPresenterProvider)
            .cancel(notifications)
            .catchError((Object e, StackTrace st) {
              talker.error('[MessageReminders] cancel failed', e, st);
            }),
      );
    }
  } on Object catch (e, st) {
    talker.error('[MessageReminders] notifications not withdrawn', e, st);
  }
  try {
    final LocalSettingsStore store = ref.read(localSettingsStoreProvider)
      ..removeAccount(kPartyMessageRemindersKey, userId: userId);
    // Before the wait: a change to the old list would write it back.
    ref.invalidate(messageRemindersProvider);
    await store.flush();
  } on Object catch (e, st) {
    talker.error('[MessageReminders] not deleted', e, st);
  }
}

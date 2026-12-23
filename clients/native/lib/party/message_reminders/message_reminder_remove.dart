import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_store.dart';

/// Cancels [reminder] and says so, with Undo. The same from the menu and the
/// list. Holds no widget, so Undo works after either is gone.
void removeMessageReminder(
  MessageReminder reminder, {
  required MessageRemindersNotifier store,
  required String? accountId,
  required Toast toasts,
  required FluxerLocalizations l10n,
}) {
  store.remove(<String>{reminder.messageId}, accountId: accountId);
  toasts.show(
    FluxerToast(
      message: l10n.partyMessageReminderRemoved,
      variant: FluxerToastVariant.success,
      duration: const Duration(seconds: 5),
      action: FluxerToastAction(
        label: l10n.partyMessageReminderUndo,
        onPressed: () => store.restore(
          reminder.messageId,
          previous: reminder,
          accountId: accountId,
        ),
      ),
    ),
  );
}

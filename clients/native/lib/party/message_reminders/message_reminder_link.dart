import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_decision.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_game_watch.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_list.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_store.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// How many reminders are set, and how many of them are due.
({int total, int due}) watchMessageReminderCounts(WidgetRef ref) {
  final List<MessageReminder> reminders = ref.watch(
    messageRemindersProvider.select((MessageRemindersState s) => s.reminders),
  );
  final GameWatch watch = ref.watch(messageReminderGameWatchProvider);
  final int nowMs = ref
      .read(messageReminderClockProvider)()
      .millisecondsSinceEpoch;
  return (
    total: reminders.length,
    due: reminders
        .where(
          (MessageReminder reminder) =>
              isReminderListedAsDue(reminder, watch, nowMs),
        )
        .length,
  );
}

/// Puts the way to the message reminders above the bookmarks, where a player
/// looks for a message they wanted to keep.
class PartyMessageReminderLink extends ConsumerWidget {
  const PartyMessageReminderLink({
    required this.child,
    this.onClose,
    super.key,
  });

  /// Closes the sheet or popout the bookmarks are in; null on a page.
  final VoidCallback? onClose;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(messageReminderDesktopProvider)) {
      return child;
    }
    // The same shape with and without the row, so that the bookmarks keep
    // their scroll position when it comes or goes.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _LinkRow(onClose: onClose),
        Expanded(child: child),
      ],
    );
  }
}

class _LinkRow extends ConsumerWidget {
  const _LinkRow({required this.onClose});

  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ({int total, int due}) counts = watchMessageReminderCounts(ref);
    if (counts.total == 0) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.all(context.layout.s2),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: FluxerButton.secondary(
          label: counts.due > 0
              ? l10n.partyMessageReminderLinkDue(counts.due)
              : l10n.partyMessageReminderLink(counts.total),
          icon: counts.due > 0
              ? PhosphorIconsFill.bellRinging
              : PhosphorIconsRegular.bell,
          size: FluxerButtonSize.small,
          fitContent: true,
          onPressed: () {
            // Not this context: closing the host takes it away.
            final BuildContext root = Navigator.of(
              context,
              rootNavigator: true,
            ).context;
            onClose?.call();
            if (root.mounted) {
              showMessageReminderList(root).ignore();
            }
          },
        ),
      ),
    );
  }
}

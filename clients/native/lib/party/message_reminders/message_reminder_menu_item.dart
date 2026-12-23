import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/chat_fullscreen_video_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_decision.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_game_watch.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_labels.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_presenter.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_store.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_times.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// "Remind me" in a message's desktop context menu, with its submenu of
/// times. Nothing where a reminder could not work.
class PartyMessageReminderMenuItem extends ConsumerWidget {
  const PartyMessageReminderMenuItem({
    required this.message,
    required this.permissions,
    required this.onClose,
    super.key,
  });

  final Message message;
  final MessageActionPermissions permissions;

  /// Closes the whole menu.
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(messageReminderDesktopProvider) ||
        permissions.isPreviewing ||
        !message.isUserMessage ||
        !message.supportsInteractiveActions ||
        message.isSending ||
        message.hasFailed) {
      return const SizedBox.shrink();
    }
    final MessageRemindersState state = ref.watch(messageRemindersProvider);
    if (!state.isSignedIn) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    String? guildId;
    if (!permissions.isDmChannel) {
      final AsyncValue<Channel?> channel = ref.watch(
        channelByIdProvider(message.channelId),
      );
      guildId = channel.value?.guildId ?? _openGuildId(ref);
      if (guildId == null || guildId.isEmpty) {
        // The place is kept until it is known, so that no item moves under
        // the pointer.
        return channel.isLoading
            ? FluxerMenuSubmenuItem(
                label: l10n.partyMessageReminderMenu,
                enabled: false,
                submenuBuilder: (BuildContext _) => const <Widget>[],
              )
            : const SizedBox.shrink();
      }
    }
    final DateTime now = ref.read(messageReminderClockProvider)();
    final GameWatch watch = ref.watch(messageReminderGameWatchProvider);
    final MessageReminder? existing = state.find(message.id);
    final MessageReminderLabels labels = MessageReminderLabels.watch(ref, l10n);
    final String? resolvedGuildId = guildId;

    _MenuActions actions() => _MenuActions(
      store: ref.read(messageRemindersProvider.notifier),
      accountId: state.accountId,
      toasts: ref.read(toastProvider.notifier),
      openList: ref.read(messageReminderOpenListProvider),
      now: ref.read(messageReminderClockProvider),
      labels: MessageReminderLabels(
        l10n: l10n,
        use12Hour: ref.read(use12HourTimeFormatProvider),
      ),
    );

    return FluxerMenuSubmenuItem(
      label: l10n.partyMessageReminderMenu,
      submenuBuilder: (BuildContext _) => <Widget>[
        if (existing != null)
          ContextMenuItem(
            label: l10n.partyMessageReminderCurrent(
              labels.status(
                existing,
                isDue: isReminderListedAsDue(
                  existing,
                  watch,
                  now.millisecondsSinceEpoch,
                ),
                now: now,
              ),
            ),
            isDisabled: true,
            onTap: () {},
          ),
        for (final MessageReminderChoice choice in messageReminderChoices(
          now.toLocal(),
          offerAfterGame: offerAfterGame(watch),
        ))
          ContextMenuItem(
            label: labels.choice(choice),
            hint: labels.choiceHint(choice),
            onTap: () {
              // Read before the menu, and its ref, go away.
              final _MenuActions act = actions();
              onClose();
              act.set(message, resolvedGuildId, choice.kind);
            },
          ),
        if (existing != null)
          ContextMenuItem(
            label: l10n.partyMessageReminderRemove,
            icon: PhosphorIconsFill.bellSlash,
            onTap: () {
              final _MenuActions act = actions();
              onClose();
              act.remove(existing);
            },
          ),
      ],
    );
  }

  /// The open server, when this message is in the open channel.
  String? _openGuildId(WidgetRef ref) =>
      ref.watch(activeChannelIdProvider) == message.channelId
      ? ref.watch(contextualGuildIdProvider)
      : null;
}

/// Sets and removes one message's reminder and says so. Holds no widget, so
/// Undo works long after the menu is gone.
class _MenuActions {
  const _MenuActions({
    required this.store,
    required this.accountId,
    required this.toasts,
    required this.openList,
    required this.now,
    required this.labels,
  });

  final MessageRemindersNotifier store;

  /// Whose menu it was. Nothing is changed for another account.
  final String? accountId;
  final Toast toasts;
  final bool Function() openList;
  final DateTime Function() now;
  final MessageReminderLabels labels;

  FluxerLocalizations get _l10n => labels.l10n;

  void set(Message message, String? guildId, MessageReminderChoiceKind kind) {
    // Counted from the press: the menu may have been open for a while.
    final DateTime pressedAt = now();
    final MessageReminderChoice choice = messageReminderChoice(
      kind,
      pressedAt.toLocal(),
    );
    final SetMessageReminderResult result = store.set(
      MessageReminder(
        channelId: message.channelId,
        messageId: message.id,
        guildId: guildId,
        trigger: choice.trigger,
        dueAtMs: choice.dueAt.millisecondsSinceEpoch,
        createdAtMs: pressedAt.millisecondsSinceEpoch,
      ),
      accountId: accountId,
    );
    switch (result) {
      case MessageReminderWasSet(:final MessageReminder? previous):
        _say(
          labels.confirmation(choice),
          variant: FluxerToastVariant.success,
          action: _l10n.partyMessageReminderUndo,
          onAction: () => store.restore(
            message.id,
            previous: previous,
            accountId: accountId,
          ),
        );
      case MessageRemindersFull():
        _say(
          _l10n.partyMessageReminderFull(kMessageRemindersMax),
          variant: FluxerToastVariant.warning,
          action: _l10n.partyMessageReminderShowList,
          onAction: openList,
        );
      case MessageReminderAccountChanged():
        return;
    }
  }

  void remove(MessageReminder reminder) {
    store.remove(<String>{reminder.messageId}, accountId: accountId);
    _say(
      _l10n.partyMessageReminderRemoved,
      variant: FluxerToastVariant.success,
      action: _l10n.partyMessageReminderUndo,
      onAction: () => store.restore(
        reminder.messageId,
        previous: reminder,
        accountId: accountId,
      ),
    );
  }

  void _say(
    String message, {
    required FluxerToastVariant variant,
    required String action,
    required VoidCallback onAction,
  }) => toasts.show(
    FluxerToast(
      message: message,
      variant: variant,
      duration: const Duration(seconds: 5),
      action: FluxerToastAction(label: action, onPressed: onAction),
    ),
  );
}

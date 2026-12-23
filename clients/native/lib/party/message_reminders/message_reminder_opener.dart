import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/utils/channel_jump_link.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/utils/channel_jump_navigator.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_store.dart';

/// How long opening waits to learn whether the message still exists.
const Duration kMessageReminderFetchTimeout = Duration(seconds: 3);

typedef MessageReminderFetch =
    Future<Message> Function({
      required String channelId,
      required String messageId,
    });

/// Fetches one message from the server; tests replace it.
final Provider<MessageReminderFetch> messageReminderFetchProvider =
    Provider<MessageReminderFetch>(
      (Ref ref) =>
          ({required String channelId, required String messageId}) => ref
              .read(messageRepositoryProvider)
              .fetchMessage(channelId: channelId, messageId: messageId),
      name: 'messageReminderFetch',
    );

typedef MessageReminderNavigate = Future<void> Function(MessageJumpLink link);

/// Opens a message in its chat, over whatever covers it; tests replace it.
final Provider<MessageReminderNavigate> messageReminderNavigateProvider =
    Provider<MessageReminderNavigate>((Ref ref) {
      final ProviderContainer container = ref.container;
      return (MessageJumpLink link) => navigateToChannelJumpLink(
        container: container,
        link: link,
        dismissCoveringPages: true,
      );
    }, name: 'messageReminderNavigate');

/// Whether [error] says that the message does not exist.
bool isMessageGone(Object error) =>
    error is DioException && error.response?.statusCode == 404;

/// Opens the chat at a reminder's message, and drops the reminder once that
/// worked.
class MessageReminderOpener {
  MessageReminderOpener(this._ref);

  final Ref _ref;
  bool _running = false;

  /// Does nothing when [accountId] is not signed in any more, or while an
  /// earlier press is still being handled.
  Future<void> open(
    MessageReminder reminder, {
    required String accountId,
  }) async {
    if (_running) {
      return;
    }
    bool isCurrent() =>
        _ref.mounted &&
        _ref.read(messageRemindersProvider).accountId == accountId;
    if (!isCurrent()) {
      return;
    }
    // All read before waiting: the caller's widget may be gone afterwards.
    final FluxerLocalizations l10n = _ref.read(appLocalizationsProvider);
    final Toast toasts = _ref.read(toastProvider.notifier);
    final MessageRemindersNotifier store = _ref.read(
      messageRemindersProvider.notifier,
    );
    final MessageReminderFetch fetch = _ref.read(messageReminderFetchProvider);
    final MessageReminderNavigate navigate = _ref.read(
      messageReminderNavigateProvider,
    );
    void remove() =>
        store.remove(<String>{reminder.messageId}, accountId: accountId);

    _running = true;
    bool found = false;
    bool gone = false;
    try {
      await fetch(
        channelId: reminder.channelId,
        messageId: reminder.messageId,
      ).timeout(kMessageReminderFetchTimeout);
      found = true;
    } on Object catch (e) {
      gone = isMessageGone(e);
      if (!gone) {
        // Offline, no access or slow: the chat says so itself.
        talker.warning('[MessageReminders] message check failed');
      }
    } finally {
      _running = false;
    }
    if (!isCurrent()) {
      return;
    }
    if (gone) {
      remove();
      toasts.show(FluxerToast(message: l10n.partyMessageReminderDeletedNotice));
      return;
    }
    try {
      await navigate(
        MessageJumpLink(
          scope: reminder.guildId ?? '@me',
          channelId: reminder.channelId,
          messageId: reminder.messageId,
        ),
      );
    } on Object catch (e, st) {
      talker.error('[MessageReminders] opening failed', e, st);
      return;
    }
    // Kept after a failed check: the player may not have seen the message.
    if (found && _ref.mounted) {
      remove();
    }
  }
}

final Provider<MessageReminderOpener> messageReminderOpenerProvider =
    Provider<MessageReminderOpener>(
      MessageReminderOpener.new,
      name: 'messageReminderOpener',
    );

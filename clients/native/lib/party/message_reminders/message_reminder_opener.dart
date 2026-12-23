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

/// How long opening looks for whether the message still exists.
const Duration kMessageReminderFetchTimeout = Duration(seconds: 3);

/// How long the player waits for that. After it the chat opens and the check
/// goes on behind it: the pressed line is gone already, so a longer silence
/// would look like a press that did nothing.
const Duration kMessageReminderOpenDelay = Duration(milliseconds: 500);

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

enum _Check {
  found,
  gone,

  /// Offline, no access or too slow: the chat says so itself.
  failed,

  /// No answer yet.
  pending,
}

/// Opens the chat at a reminder's message, and drops the reminder once that
/// worked.
class MessageReminderOpener {
  MessageReminderOpener(this._ref);

  final Ref _ref;
  bool _running = false;

  /// Does nothing when [accountId] is not signed in any more, or while an
  /// earlier press has not opened anything yet.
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
    void dropDeleted() {
      remove();
      toasts.show(FluxerToast(message: l10n.partyMessageReminderDeletedNotice));
    }

    final Future<_Check> check = _check(fetch, reminder);
    _running = true;
    _Check result;
    try {
      result = await check.timeout(
        kMessageReminderOpenDelay,
        onTimeout: () => _Check.pending,
      );
    } finally {
      _running = false;
    }
    if (!isCurrent()) {
      return;
    }
    if (result == _Check.gone) {
      dropDeleted();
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
    if (result == _Check.pending) {
      result = await check;
    }
    if (!isCurrent()) {
      return;
    }
    switch (result) {
      case _Check.found:
        remove();
      case _Check.gone:
        dropDeleted();
      case _Check.failed || _Check.pending:
        // Kept: the player may not have seen the message.
        break;
    }
  }

  /// Asks the server for the message. Never throws.
  static Future<_Check> _check(
    MessageReminderFetch fetch,
    MessageReminder reminder,
  ) async {
    try {
      await fetch(
        channelId: reminder.channelId,
        messageId: reminder.messageId,
      ).timeout(kMessageReminderFetchTimeout);
      return _Check.found;
    } on Object catch (e) {
      if (isMessageGone(e)) {
        return _Check.gone;
      }
      talker.warning('[MessageReminders] message check failed');
      return _Check.failed;
    }
  }
}

final Provider<MessageReminderOpener> messageReminderOpenerProvider =
    Provider<MessageReminderOpener>(
      MessageReminderOpener.new,
      name: 'messageReminderOpener',
    );

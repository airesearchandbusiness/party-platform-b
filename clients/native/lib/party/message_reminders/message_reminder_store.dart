import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';

/// Whether this device offers message reminders. Phones do not: they put
/// Party to sleep, and a reminder that may not come is worse than none.
final Provider<bool> messageReminderDesktopProvider = Provider<bool>(
  (Ref ref) => isFluxerDesktopOs,
  name: 'messageReminderDesktop',
);

/// The time, for everything in this package.
final Provider<DateTime Function()> messageReminderClockProvider =
    Provider<DateTime Function()>(
      // Not a tear-off: a test's clock is looked up on every call.
      (Ref ref) =>
          () => clock.now(),
      name: 'messageReminderClock',
    );

/// The signed-in account's reminders.
@immutable
final class MessageRemindersState {
  const MessageRemindersState({
    this.accountId,
    this.reminders = const <MessageReminder>[],
    this.loadedIds = const <String>{},
  });

  static const MessageRemindersState signedOut = MessageRemindersState();

  /// Whose they are; null when signed out. Callers that wait for something
  /// pass it back.
  final String? accountId;

  /// The earliest first.
  final List<MessageReminder> reminders;

  /// [MessageReminder.instanceKey] of those read from storage when this
  /// account's list was loaded, as opposed to set since.
  final Set<String> loadedIds;

  bool get isSignedIn => accountId != null;

  MessageReminder? find(String messageId) {
    for (final MessageReminder reminder in reminders) {
      if (reminder.messageId == messageId) {
        return reminder;
      }
    }
    return null;
  }

  @override
  bool operator ==(Object other) =>
      other is MessageRemindersState &&
      other.accountId == accountId &&
      listEquals(other.reminders, reminders) &&
      setEquals(other.loadedIds, loadedIds);

  @override
  int get hashCode => Object.hash(
    accountId,
    Object.hashAll(reminders),
    Object.hashAllUnordered(loadedIds),
  );
}

sealed class SetMessageReminderResult {
  const SetMessageReminderResult();
}

final class MessageReminderWasSet extends SetMessageReminderResult {
  const MessageReminderWasSet({this.previous});

  /// The reminder it replaced, for Undo.
  final MessageReminder? previous;
}

/// [kMessageRemindersMax] are set.
final class MessageRemindersFull extends SetMessageReminderResult {
  const MessageRemindersFull();
}

/// Signed out, or another account signed in meanwhile.
final class MessageReminderAccountChanged extends SetMessageReminderResult {
  const MessageReminderAccountChanged();
}

/// Owns [kPartyMessageRemindersKey]. Every change names the account it was
/// started for and does nothing for any other, so an Undo left on screen
/// cannot write a list back after signing out.
class MessageRemindersNotifier extends Notifier<MessageRemindersState> {
  @override
  MessageRemindersState build() {
    final String? accountId = _currentAccount(watch: true);
    if (accountId == null) {
      return MessageRemindersState.signedOut;
    }
    final List<MessageReminder> reminders = _readStored(accountId);
    return MessageRemindersState(
      accountId: accountId,
      reminders: reminders,
      loadedIds: Set<String>.unmodifiable(<String>{
        for (final MessageReminder reminder in reminders) reminder.instanceKey,
      }),
    );
  }

  /// The user id stays set after signing out, so it means nothing without
  /// the signed-in flag.
  String? _currentAccount({bool watch = false}) {
    final bool signedIn = watch
        ? ref.watch(authStateProvider)
        : ref.read(authStateProvider);
    final String? userId = accountUserIdOrNull(ref, watch: watch);
    return signedIn ? userId : null;
  }

  int _nowMs() =>
      ref.read(messageReminderClockProvider)().millisecondsSinceEpoch;

  List<MessageReminder> _readStored(String accountId) => pruneMessageReminders(
    decodeMessageReminders(
      ref
          .read(localSettingsStoreProvider)
          .readAccount(kPartyMessageRemindersKey, userId: accountId),
    ),
    nowMs: _nowMs(),
  );

  void _writeStored(String accountId, List<MessageReminder> reminders) => ref
      .read(localSettingsStoreProvider)
      .writeAccount(
        kPartyMessageRemindersKey,
        encodeMessageReminders(reminders),
        userId: accountId,
      );

  bool _isCurrent(String? accountId) =>
      accountId != null &&
      accountId == _currentAccount() &&
      accountId == state.accountId;

  void _commit(Iterable<MessageReminder> reminders) {
    final List<MessageReminder> next = sortMessageReminders(reminders);
    if (listEquals(next, state.reminders)) {
      return;
    }
    // Stored first, so a listener that flushes the store saves this too.
    _writeStored(state.accountId!, next);
    state = MessageRemindersState(
      accountId: state.accountId,
      reminders: next,
      loadedIds: state.loadedIds,
    );
  }

  /// Adds [reminder], in place of the one its message already has.
  SetMessageReminderResult set(
    MessageReminder reminder, {
    required String? accountId,
  }) {
    if (!_isCurrent(accountId)) {
      return const MessageReminderAccountChanged();
    }
    final MessageReminder? previous = state.find(reminder.messageId);
    // Only here and when loading, not on every change: one that came due
    // while Party was closed for weeks must stay listed once it was shown.
    final List<MessageReminder> kept = pruneMessageReminders(
      state.reminders,
      nowMs: _nowMs(),
    );
    if (previous == null && kept.length >= kMessageRemindersMax) {
      return const MessageRemindersFull();
    }
    _commit(_replacing(kept, reminder));
    return MessageReminderWasSet(previous: previous);
  }

  static List<MessageReminder> _replacing(
    List<MessageReminder> reminders,
    MessageReminder next,
  ) => <MessageReminder>[
    for (final MessageReminder reminder in reminders)
      if (reminder.messageId != next.messageId) reminder,
    next,
  ];

  /// Undo: puts the message's reminder back to [previous], or to none.
  void restore(
    String messageId, {
    required MessageReminder? previous,
    required String? accountId,
  }) {
    if (previous == null) {
      remove(<String>{messageId}, accountId: accountId);
    } else {
      set(previous, accountId: accountId);
    }
  }

  /// Removes the reminders of [messageIds]. With [channelId], only those in
  /// that channel.
  void remove(
    Set<String> messageIds, {
    required String? accountId,
    String? channelId,
  }) {
    if (_isCurrent(accountId)) {
      _commit(
        state.reminders.where(
          (MessageReminder reminder) =>
              !messageIds.contains(reminder.messageId) ||
              (channelId != null && reminder.channelId != channelId),
        ),
      );
    }
  }

  /// Removes one reminder of any account on this device, also one that is
  /// not signed in: its notification can still be pressed.
  void removeStored(String messageId, {required String accountId}) {
    if (_isCurrent(accountId)) {
      remove(<String>{messageId}, accountId: accountId);
      return;
    }
    final List<MessageReminder> stored = _readStored(accountId);
    final List<MessageReminder> rest = <MessageReminder>[
      for (final MessageReminder reminder in stored)
        if (reminder.messageId != messageId) reminder,
    ];
    if (rest.length != stored.length) {
      _writeStored(accountId, rest);
    }
  }

  /// Records how far the reminders of [messageIds] have come. Never goes
  /// backwards.
  void advanceStage(
    Set<String> messageIds,
    MessageReminderStage stage, {
    required String? accountId,
  }) {
    if (_isCurrent(accountId)) {
      _commit(<MessageReminder>[
        for (final MessageReminder reminder in state.reminders)
          if (messageIds.contains(reminder.messageId) &&
              reminder.stage.index < stage.index)
            reminder.copyWith(stage: stage)
          else
            reminder,
      ]);
    }
  }

  /// Puts changes on disk now instead of after the write delay.
  Future<void> flush() => ref.read(localSettingsStoreProvider).flush();
}

final NotifierProvider<MessageRemindersNotifier, MessageRemindersState>
messageRemindersProvider =
    NotifierProvider<MessageRemindersNotifier, MessageRemindersState>(
      MessageRemindersNotifier.new,
      name: 'messageReminders',
    );

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_decision.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_store.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// Whether Party can tell that a full-screen game is running, and is one.
/// The detection itself reads "no game" both without a game and when it is
/// off; here the second is [GameSignal.unavailable], so that turning it off
/// during a game does not look like the end of the game.
final Provider<GameSignal> messageReminderGameSignalProvider =
    Provider<GameSignal>((Ref ref) {
      if (ref.watch(osQuietProbeProvider) == null ||
          !ref.watch(partySettingProvider(kGameModeAutoFullScreen))) {
        return GameSignal.unavailable;
      }
      return ref.watch(
            partyOsQuietProvider.select((OsQuietState s) => s.fullScreenGame),
          )
          ? GameSignal.playing
          : GameSignal.notPlaying;
    }, name: 'messageReminderGameSignal');

/// Holds the [GameWatch]. Only the reminder binding feeds it; it outlives
/// the shell, so a rebuilt shell does not forget that a game was running.
class MessageReminderGameWatch extends Notifier<GameWatch> {
  String? _accountId;

  @override
  GameWatch build() => const GameWatch();

  /// Brings the watch up to [nowMs]. Another account starts afresh.
  GameWatch update({
    required MessageRemindersState reminders,
    required GameSignal signal,
    required bool focused,
    required int nowMs,
  }) {
    GameWatch next = state;
    if (reminders.accountId != _accountId) {
      _accountId = reminders.accountId;
      next = const GameWatch();
    }
    next = next
        .onSignal(signal, nowMs)
        .onFocus(focused: focused, nowMs: nowMs)
        .onReminders(
          reminders.reminders,
          loadedIds: reminders.loadedIds,
          nowMs: nowMs,
        );
    if (next != state) {
      state = next;
    }
    return next;
  }
}

final NotifierProvider<MessageReminderGameWatch, GameWatch>
messageReminderGameWatchProvider =
    NotifierProvider<MessageReminderGameWatch, GameWatch>(
      MessageReminderGameWatch.new,
      name: 'messageReminderGameWatch',
    );

/// Which reminders are due, also those that quiet or a game holds back.
/// Only the reminder binding feeds it, at the moment each comes due: a widget
/// that read the clock itself would not be rebuilt then.
class MessageRemindersDue extends Notifier<Set<String>> {
  @override
  Set<String> build() => const <String>{};

  /// Takes the [MessageReminder.instanceKey]s of the due reminders.
  void update(Set<String> keys) {
    if (!setEquals(keys, state)) {
      state = Set<String>.unmodifiable(keys);
    }
  }
}

final NotifierProvider<MessageRemindersDue, Set<String>>
messageRemindersDueProvider =
    NotifierProvider<MessageRemindersDue, Set<String>>(
      MessageRemindersDue.new,
      name: 'messageRemindersDue',
    );

/// Whether a list shows [reminder] as due, given [messageRemindersDueProvider].
/// One the player was told about stays due.
bool isListedAsDue(MessageReminder reminder, Set<String> dueKeys) =>
    reminder.stage != MessageReminderStage.waiting ||
    dueKeys.contains(reminder.instanceKey);

/// Whether the menu offers "When I stop playing".
final Provider<bool> messageReminderOfferAfterGameProvider = Provider<bool>(
  (Ref ref) =>
      ref.watch(messageReminderGameWatchProvider.select(offerAfterGame)),
  name: 'messageReminderOfferAfterGame',
);

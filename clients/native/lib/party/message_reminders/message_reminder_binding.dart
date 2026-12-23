import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_provider.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_decision.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_game_watch.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_presenter.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_store.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/triage_binding.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';

/// How long Party must have been focused before a line may appear. A click on
/// the reminder's notification focuses Party first and is handled after, and
/// Game mode's "what waited" line appears on the same focus.
const Duration kReminderFocusSettle = Duration(seconds: 2);

/// How long the place for lines must have been free. A line that replaces
/// another leaves the place empty for an instant first; taking it then would
/// drop the one on its way.
const Duration kReminderToastGap = Duration(milliseconds: 500);

typedef MessageReminderTimerFactory =
    Timer Function(Duration delay, void Function() onFire);

/// Creates the one timer that waits for the next reminder.
final Provider<MessageReminderTimerFactory>
messageReminderTimerFactoryProvider = Provider<MessageReminderTimerFactory>(
  (Ref ref) => Timer.new,
  name: 'messageReminderTimerFactory',
);

/// What happened since Party started. Outlives the shell, which is rebuilt
/// when the player switches accounts.
class MessageReminderRun {
  /// Reminders whose system notification was tried. A failed one is not
  /// repeated: the next try would most likely fail too.
  final Set<String> attempted = <String>{};

  /// System notifications that may still be in the notification centre, and
  /// the reminders each covers.
  final Map<int, ({String accountId, Set<String> keys})> live =
      <int, ({String accountId, Set<String> keys})>{};

  /// Forgets and returns the live notifications of [accountId] of which no
  /// reminder is in [remaining].
  Set<int> takeGone(String accountId, {required Set<String> remaining}) {
    final Set<int> gone = <int>{
      for (final MapEntry<int, ({String accountId, Set<String> keys})> entry
          in live.entries)
        if (entry.value.accountId == accountId &&
            !entry.value.keys.any(remaining.contains))
          entry.key,
    };
    live.removeWhere((int id, _) => gone.contains(id));
    return gone;
  }
}

final Provider<MessageReminderRun> messageReminderRunProvider =
    Provider<MessageReminderRun>(
      (Ref ref) => MessageReminderRun(),
      name: 'messageReminderRun',
    );

/// Shell binding: brings messages back when their reminder is due, while
/// Party runs, also hidden in the tray. `autoDispose`, so that nothing is
/// left running on the login screen. Does nothing on phones, and keeps no
/// timer while time alone changes nothing.
final Provider<void> messageReminderBindingProvider =
    Provider.autoDispose<void>((Ref ref) {
      try {
        if (!ref.watch(messageReminderDesktopProvider)) {
          return;
        }
        final _ReminderBinding binding = _ReminderBinding(ref);
        final StreamSubscription<MessageRealtimeEvent> events = ref
            .watch(messageRealtimeBusProvider)
            .stream
            .listen(binding.onRealtime);
        ref
          ..onDispose(() {
            unawaited(events.cancel());
            binding.dispose();
          })
          ..listen(messageRemindersProvider, binding.onChanged)
          ..listen(messageReminderGameSignalProvider, binding.onChanged)
          ..listen(windowAttentionProvider, binding.onChanged)
          ..listen(
            gameModeStateProvider.select((GameModeState mode) => mode.active),
            binding.onChanged,
          )
          ..listen(partyOsQuietProvider, binding.onChanged)
          ..listen(streamerModeProvider, binding.onChanged)
          ..listen(userSettingsStatusProvider, (_, _) => binding.request())
          ..listen(notificationPreferencesProvider, binding.onChanged)
          ..listen(toastProvider, binding.onToasts);
        binding.request();
      } on Object catch (e, st) {
        talker.error('[MessageReminders] failed to start', e, st);
      }
    }, name: 'messageReminderBinding');

class _ReminderBinding {
  _ReminderBinding(this._ref)
    : _toasts = _ref.read(toastProvider.notifier),
      _run = _ref.read(messageReminderRunProvider);

  final Ref _ref;

  /// Held because [_ref] cannot be used any more while disposing.
  final Toast _toasts;
  final MessageReminderRun _run;

  Timer? _timer;
  bool _requested = false;
  bool _disposed = false;

  /// As of the last check.
  String? _accountId;
  List<MessageReminder> _reminders = const <MessageReminder>[];

  int? _focusedSinceMs;

  /// When the last line went away; null when none was seen.
  int? _toastGoneAtMs;

  /// Reminders whose system notification is being shown.
  final Set<String> _notifying = <String>{};

  /// A line inside Party is being prepared.
  bool _showing = false;

  /// Reminders stored as shown whose line has not appeared yet.
  final Set<String> _owed = <String>{};

  /// Reminders whose line failed. Not tried again in this run, or every
  /// check would fail and ask for the next.
  final Set<String> _failed = <String>{};

  /// Our line, which may still be on screen.
  FluxerToast? _toast;

  void dispose() {
    _disposed = true;
    _timer?.cancel();
    _timer = null;
    _hideToast();
  }

  void onChanged(Object? _, Object? _) => request();

  void onToasts(List<ToastEntry>? previous, List<ToastEntry> next) {
    if (next.isEmpty) {
      _toastGoneAtMs = _nowMs();
    }
    request();
  }

  /// A deleted message takes its reminder along, without a word.
  void onRealtime(MessageRealtimeEvent event) {
    final (String, Set<String>)? deleted = switch (event) {
      MessageDeleted(:final event) => (
        event.channelId,
        <String>{event.messageId},
      ),
      MessagesDeletedBulk(:final event) => (event.channelId, event.ids.toSet()),
      _ => null,
    };
    if (deleted == null || _disposed) {
      return;
    }
    try {
      _store.remove(
        deleted.$2,
        channelId: deleted.$1,
        accountId: _state.accountId,
      );
    } on Object catch (e, st) {
      talker.error('[MessageReminders] deletion not handled', e, st);
    }
  }

  /// Checks once, soon. Never at once: a change can arrive while a widget or
  /// a provider builds, when nothing may be changed, and one event often
  /// changes several of the things listened to.
  void request() {
    if (_disposed || _requested) {
      return;
    }
    _requested = true;
    scheduleMicrotask(() {
      _requested = false;
      _check();
    });
  }

  MessageRemindersNotifier get _store =>
      _ref.read(messageRemindersProvider.notifier);
  MessageRemindersState get _state => _ref.read(messageRemindersProvider);
  MessageReminderPresenter get _presenter =>
      _ref.read(messageReminderPresenterProvider);
  bool get _toastSlotFree => _ref.read(toastProvider).isEmpty;

  int _nowMs() =>
      _ref.read(messageReminderClockProvider)().millisecondsSinceEpoch;

  /// Whether work started for [accountId] may go on after waiting.
  bool _isCurrent(String accountId) =>
      !_disposed && _ref.mounted && _state.accountId == accountId;

  void _hideToast() {
    final FluxerToast? toast = _toast;
    _toast = null;
    if (toast == null) {
      return;
    }
    // Later: while the shell is taken down nothing may be changed.
    scheduleMicrotask(() {
      try {
        _toasts.hide(toast);
      } on Object {
        // The whole app is going away, and the line with it.
      }
    });
  }

  void _check() {
    if (_disposed || !_ref.mounted) {
      return;
    }
    _timer?.cancel();
    _timer = null;
    try {
      final int nowMs = _nowMs();
      final MessageRemindersState state = _state;
      final GameWatch watch = _updateWatch(state, nowMs);
      _focusedSinceMs = watch.focused
          ? _notAfter(_focusedSinceMs ?? nowMs, nowMs)
          : null;
      final String? accountId = state.accountId;
      if (accountId != _accountId) {
        _hideToast();
        _owed.clear();
        _accountId = accountId;
      } else if (accountId != null) {
        _cancelGone(accountId, state.reminders);
      }
      _reminders = state.reminders;
      _ref.read(messageRemindersDueProvider.notifier).update(<String>{
        for (final MessageReminder reminder in state.reminders)
          if (isReminderListedAsDue(reminder, watch, nowMs))
            reminder.instanceKey,
      });
      if (accountId == null || state.reminders.isEmpty) {
        return;
      }
      final Duration? wait = _deliver(accountId, state.reminders, watch, nowMs);
      if (wait != null) {
        _timer = _ref.read(messageReminderTimerFactoryProvider)(wait, () {
          _timer = null;
          _check();
        });
      }
    } on Object catch (e, st) {
      talker.error('[MessageReminders] check failed', e, st);
    }
  }

  /// [sinceMs], or [nowMs] when the clock was set back past it.
  static int _notAfter(int sinceMs, int nowMs) =>
      sinceMs > nowMs ? nowMs : sinceMs;

  GameWatch _updateWatch(MessageRemindersState state, int nowMs) => _ref
      .read(messageReminderGameWatchProvider.notifier)
      .update(
        reminders: state,
        signal: _ref.read(messageReminderGameSignalProvider),
        focused: _ref.read(windowAttentionProvider) == WindowAttention.focused,
        nowMs: nowMs,
      );

  MessageReminderDelivery _decide(
    MessageReminder reminder,
    GameWatch watch,
    int nowMs,
  ) {
    final TriageContext context = readTriageContext(_ref);
    return decideReminderDelivery(
      reminder,
      watch: watch,
      nowMs: nowMs,
      notificationsEnabled: _ref
          .read(notificationPreferencesProvider)
          .notificationsEnabled,
      gameMode: context.gameMode,
      selfDnd: context.selfDnd,
      osQuiet: context.osQuiet,
      streamerDisablesNotifications: context.streamerDisablesNotifications,
    );
  }

  /// Starts what can be shown now, and returns how long until the next
  /// check, or null when only an event can change anything.
  Duration? _deliver(
    String accountId,
    List<MessageReminder> reminders,
    GameWatch watch,
    int nowMs,
  ) {
    final List<MessageReminder> notify = <MessageReminder>[];
    final List<MessageReminder> inApp = <MessageReminder>[];
    for (final MessageReminder reminder in reminders) {
      final String key = reminder.instanceKey;
      if (_notifying.contains(key) || _failed.contains(key)) {
        continue;
      }
      if (_owed.contains(key)) {
        inApp.add(reminder);
        continue;
      }
      switch (_decide(reminder, watch, nowMs)) {
        case MessageReminderDelivery.none:
          break;
        case MessageReminderDelivery.notify:
          if (!_run.attempted.contains(key)) {
            notify.add(reminder);
          }
        case MessageReminderDelivery.showInApp:
          inApp.add(reminder);
      }
    }
    if (notify.isNotEmpty) {
      unawaited(_notify(accountId, notify));
    }
    Duration? wait = nextReminderCheck(reminders, watch, nowMs);
    if (inApp.isNotEmpty && watch.focused && !_showing && _toastSlotFree) {
      final int settleMs = _settleLeftMs(nowMs);
      if (settleMs <= 0) {
        unawaited(_showInApp(accountId, inApp));
      } else if (wait == null || settleMs < wait.inMilliseconds) {
        wait = Duration(milliseconds: settleMs);
      }
    }
    return wait;
  }

  int _settleLeftMs(int nowMs) {
    final int focusLeft =
        (_focusedSinceMs ?? nowMs) +
        kReminderFocusSettle.inMilliseconds -
        nowMs;
    final int? goneAt = _toastGoneAtMs;
    final int toastLeft = goneAt == null
        ? 0
        : _notAfter(goneAt, nowMs) + kReminderToastGap.inMilliseconds - nowMs;
    return focusLeft > toastLeft ? focusLeft : toastLeft;
  }

  List<MessageReminder> _remaining(Set<String> keys) => <MessageReminder>[
    for (final MessageReminder reminder in _state.reminders)
      if (keys.contains(reminder.instanceKey)) reminder,
  ];

  static Set<String> _keysOf(List<MessageReminder> reminders) => <String>{
    for (final MessageReminder reminder in reminders) reminder.instanceKey,
  };

  static Set<String> _idsOf(List<MessageReminder> reminders) => <String>{
    for (final MessageReminder reminder in reminders) reminder.messageId,
  };

  Future<MessageReminderPlace?> _placeOf(List<MessageReminder> due) async =>
      due.length == 1 ? await _presenter.lookUpPlace(due.first) : null;

  Future<void> _showInApp(String accountId, List<MessageReminder> due) async {
    final Set<String> keys = _keysOf(due);
    _showing = true;
    try {
      // Stored before it shows, so that a crash cannot show it twice.
      _owed.addAll(keys);
      _store.advanceStage(
        _idsOf(due),
        MessageReminderStage.shown,
        accountId: accountId,
      );
      await _store.flush();
      if (!_isCurrent(accountId)) {
        return;
      }
      final MessageReminderPlace? place = await _placeOf(due);
      if (!_isCurrent(accountId)) {
        return;
      }
      final List<MessageReminder> left = _remaining(keys);
      if (left.isEmpty) {
        _owed.removeAll(keys);
        return;
      }
      if (_ref.read(windowAttentionProvider) != WindowAttention.focused ||
          !_toastSlotFree) {
        // Still owed; the next check tries again.
        return;
      }
      _owed.removeAll(keys);
      _toast = _presenter.showInApp(left, accountId: accountId, place: place);
    } on Object catch (e, st) {
      // It stays listed as due.
      _owed.removeAll(keys);
      _failed.addAll(keys);
      talker.error('[MessageReminders] line not shown', e, st);
    } finally {
      _showing = false;
      request();
    }
  }

  Future<void> _notify(String accountId, List<MessageReminder> due) async {
    final Set<String> started = _keysOf(due);
    _notifying.addAll(started);
    try {
      final MessageReminderPlace? place = await _placeOf(due);
      if (!_isCurrent(accountId)) {
        return;
      }
      // A game may have started, or the player may be back.
      final int nowMs = _nowMs();
      final GameWatch watch = _updateWatch(_state, nowMs);
      final List<MessageReminder> left = <MessageReminder>[
        for (final MessageReminder reminder in _remaining(started))
          if (_decide(reminder, watch, nowMs) == MessageReminderDelivery.notify)
            reminder,
      ];
      if (left.isEmpty) {
        return;
      }
      final Set<String> keys = _keysOf(left);
      _run.attempted.addAll(keys);
      if (!await _presenter.notify(left, accountId: accountId, place: place)) {
        return;
      }
      final int id = left.length == 1
          ? messageReminderNotificationId(left.first.messageId)
          : kMessageRemindersCombinedNotificationId;
      _run.live[id] = (accountId: accountId, keys: keys);
      if (!_isCurrent(accountId)) {
        // Stays "waiting" in storage, so it is shown again on the next look.
        return;
      }
      _store.advanceStage(
        _idsOf(_remaining(keys)),
        MessageReminderStage.notified,
        accountId: accountId,
      );
      await _store.flush();
    } on Object catch (e, st) {
      talker.error('[MessageReminders] notification failed', e, st);
    } finally {
      _notifying.removeAll(started);
      request();
    }
  }

  /// Takes back the notifications whose reminders are all gone, also one
  /// from before a restart.
  void _cancelGone(String accountId, List<MessageReminder> now) {
    final Set<String> remaining = _keysOf(now);
    _owed.retainAll(remaining);
    final Set<int> gone = <int>{
      ..._run.takeGone(accountId, remaining: remaining),
      for (final MessageReminder reminder in _reminders)
        if (reminder.stage != MessageReminderStage.waiting &&
            !remaining.contains(reminder.instanceKey))
          messageReminderNotificationId(reminder.messageId),
    };
    if (gone.isNotEmpty) {
      unawaited(_cancel(gone));
    }
  }

  Future<void> _cancel(Set<int> ids) async {
    try {
      await _presenter.cancel(ids);
    } on Object catch (e, st) {
      talker.error('[MessageReminders] notification not withdrawn', e, st);
    }
  }
}

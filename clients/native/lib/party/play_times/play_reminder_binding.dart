import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/party/attention/notice_slot.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/play_times/play_reminder.dart';
import 'package:fluxer_app/party/play_times/play_reminder_decision.dart';
import 'package:fluxer_app/party/play_times/play_reminder_presenter.dart';
import 'package:fluxer_app/party/play_times/play_reminder_store.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/triage_binding.dart';

/// A new line inside Party replaces the one on screen, so "you missed"
/// waits this long after a reminder that is still useful.
const int kPlayReminderMissedHoldSeconds = 11;

/// Whether this device offers reminders. Phones do not: they put Party to
/// sleep, and a reminder that may not come is worse than none.
final Provider<bool> playRemindersSupportedProvider = Provider<bool>(
  (Ref ref) => isFluxerDesktopOs,
  name: 'playRemindersSupported',
);

typedef PlayReminderTimerFactory =
    Timer Function(Duration delay, void Function() onFire);

/// Creates the one timer that waits for the next reminder.
final Provider<PlayReminderTimerFactory> playReminderTimerFactoryProvider =
    Provider<PlayReminderTimerFactory>(
      (Ref ref) => Timer.new,
      name: 'playReminderTimerFactory',
    );

/// Identifies one firing of one reminder of one account, so a reminder set
/// again for another moment counts as new.
String _firingKey(String userId, PlayReminder reminder) =>
    '$userId|${reminder.id}|${reminder.fireAtUnix}';

/// What happened since Party started. Outlives the shell, which is rebuilt
/// when the player switches accounts.
class _ReminderRun {
  /// Firings whose system notification was shown.
  final Set<String> shown = <String>{};

  /// Firings whose notification was tried. A failed one is not repeated:
  /// the next try would most likely fail too, every few seconds.
  final Set<String> attempted = <String>{};

  /// System notifications that may still be in the notification centre.
  final Map<int, ({String userId, Set<String> ids})> live =
      <int, ({String userId, Set<String> ids})>{};
}

final Provider<_ReminderRun> _reminderRunProvider = Provider<_ReminderRun>(
  (Ref ref) => _ReminderRun(),
  name: 'playReminderRun',
);

/// Shell binding: reminds the player of the sessions they asked for, while
/// Party runs, also hidden in the tray. Does nothing on phones, and keeps no
/// timer while no reminder is set.
final Provider<void> playReminderBindingProvider = Provider<void>((Ref ref) {
  try {
    if (!ref.watch(playRemindersSupportedProvider)) {
      return;
    }
    final _ReminderBinding binding = _ReminderBinding(ref);
    ref
      ..onDispose(binding.dispose)
      ..listen(playRemindersProvider, binding.onChanged)
      ..listen(windowAttentionProvider, binding.onChanged)
      ..listen(
        gameModeStateProvider.select((GameModeState mode) => mode.active),
        binding.onChanged,
      )
      ..listen(streamerModeProvider, binding.onChanged)
      ..listen(userSettingsStatusProvider, (_, _) => binding.check())
      ..listen(notificationPreferencesProvider, binding.onChanged);
    // Not now: showing something while the shell builds would fail.
    scheduleMicrotask(binding.check);
  } on Object catch (e, st) {
    talker.error('[Party] Reminders failed to start: $e', e, st);
  }
}, name: 'playReminderBinding');

class _ReminderBinding {
  _ReminderBinding(this._ref);

  final Ref _ref;

  /// A line here must not replace another notice the player has not read.
  late final PartyNoticeSlot _slot = PartyNoticeSlot(
    _ref,
    gap: kPlayReminderNoticeGap,
    onFree: check,
  );
  Timer? _timer;
  bool _checking = false;
  bool _disposed = false;

  /// Until when, in Unix seconds, a "you missed" line waits.
  int _holdMissedUntil = 0;

  void dispose() {
    _disposed = true;
    _timer?.cancel();
    _timer = null;
  }

  void onChanged(Object? _, Object? _) => check();

  int _nowUnix() => unixSecondsOf(_ref.read(playTimeClockProvider)());

  bool get _focused =>
      _ref.read(windowAttentionProvider) == WindowAttention.focused;

  ReminderAlert _alert() => alertFor(
    readTriageContext(_ref),
    notificationsEnabled: _ref
        .read(notificationPreferencesProvider)
        .notificationsEnabled,
  );

  /// Handles whatever is due, then waits for the next one.
  void check() {
    // Its own changes to the list come back here.
    if (_disposed || _checking) {
      return;
    }
    _checking = true;
    try {
      _step();
    } on Object catch (e, st) {
      talker.error('[Party] Reminder check failed: $e', e, st);
    } finally {
      _checking = false;
    }
    try {
      _schedule();
    } on Object catch (e, st) {
      talker.error('[Party] Reminder timer failed: $e', e, st);
    }
  }

  /// [reminder] as this run knows it. The stored flag can lag behind when
  /// the account changed while its notification was being shown.
  PlayReminder _known(String userId, PlayReminder reminder) =>
      _run.shown.contains(_firingKey(userId, reminder))
      ? reminder.asNotified()
      : reminder;

  _ReminderRun get _run => _ref.read(_reminderRunProvider);

  void _step() {
    final PlayRemindersNotifier store = _ref.read(
      playRemindersProvider.notifier,
    );
    final List<PlayReminder> reminders = _ref.read(playRemindersProvider);
    final String? userId = store.userId;
    if (userId == null) {
      return;
    }
    _cancelGone(userId, reminders);
    if (reminders.isEmpty) {
      return;
    }
    final int nowUnix = _nowUnix();
    final bool focused = _focused;
    final ReminderAlert alert = _alert();
    final Map<ReminderStep, List<PlayReminder>> steps =
        <ReminderStep, List<PlayReminder>>{};
    for (final PlayReminder reminder in reminders) {
      final ReminderStep step = decideReminder(
        _known(userId, reminder),
        nowUnix: nowUnix,
        focused: focused,
        alert: alert,
      );
      (steps[step] ??= <PlayReminder>[]).add(reminder);
    }
    List<PlayReminder> having(ReminderStep step) =>
        steps[step] ?? const <PlayReminder>[];

    final Set<String> done = <String>{};
    for (final PlayReminder reminder in having(ReminderStep.forget)) {
      done.add(reminder.id);
      // Its notification stays: it is the only trace the player may find.
      _run.live.removeWhere(
        (int _, ({String userId, Set<String> ids}) live) =>
            live.userId == userId && live.ids.contains(reminder.id),
      );
    }
    final List<PlayReminder> inApp = having(ReminderStep.showInApp);
    final bool saysMissed =
        having(ReminderStep.missed).isNotEmpty && _missedHold(nowUnix) == 0;
    final bool slotFree = _slot.isFree;
    if (focused && !slotFree && (inApp.isNotEmpty || saysMissed)) {
      _slot.wait();
    }
    if (inApp.isNotEmpty && slotFree) {
      _ref
          .read(playReminderPresenterProvider)
          .showInApp(inApp, nowUnix: nowUnix);
      _holdMissedUntil = nowUnix + kPlayReminderMissedHoldSeconds;
      done.addAll(inApp.map((PlayReminder reminder) => reminder.id));
    }
    final List<PlayReminder> missed = having(ReminderStep.missed);
    if (missed.isNotEmpty && focused && slotFree && _missedHold(nowUnix) == 0) {
      _ref.read(playReminderPresenterProvider).showMissed(missed);
      done.addAll(missed.map((PlayReminder reminder) => reminder.id));
    }
    if (done.isNotEmpty) {
      store.remove(done, userId: userId);
      _flush(store);
      _cancelGone(userId, _ref.read(playRemindersProvider));
    }

    final List<PlayReminder> notify = <PlayReminder>[
      for (final PlayReminder reminder in having(ReminderStep.notify))
        if (_run.attempted.add(_firingKey(userId, reminder))) reminder,
    ];
    if (notify.isNotEmpty) {
      unawaited(_notify(store, userId, notify, nowUnix, alert));
    }
    // Shown for an account that was signed out before it could be stored.
    final Set<String> unmarked = <String>{
      for (final PlayReminder reminder in _ref.read(playRemindersProvider))
        if (!reminder.notified && _known(userId, reminder).notified)
          reminder.id,
    };
    if (unmarked.isNotEmpty) {
      store.markNotified(unmarked, userId: userId);
      _flush(store);
    }
  }

  /// Seconds a "you missed" line still waits. Bounded, so a clock set back
  /// does not hold it for long.
  int _missedHold(int nowUnix) {
    final int left = _holdMissedUntil - nowUnix;
    return left < 0 || left > kPlayReminderMissedHoldSeconds ? 0 : left;
  }

  Future<void> _notify(
    PlayRemindersNotifier store,
    String userId,
    List<PlayReminder> due,
    int nowUnix,
    ReminderAlert alert,
  ) async {
    final _ReminderRun run = _run;
    final PlayReminderPresenter presenter = _ref.read(
      playReminderPresenterProvider,
    );
    final Set<String> keys = <String>{
      for (final PlayReminder reminder in due) _firingKey(userId, reminder),
    };
    final Set<String> ids = <String>{
      for (final PlayReminder reminder in due) reminder.id,
    };
    bool shown = false;
    try {
      shown = await presenter.notify(
        due,
        nowUnix: nowUnix,
        redacted: alert.redacted,
      );
    } on Object catch (e, st) {
      talker.error('[Party] Reminder notification failed: $e', e, st);
    }
    if (!shown) {
      return;
    }
    run.shown.addAll(keys);
    run.live[playReminderNotificationId(due)] = (userId: userId, ids: ids);
    // The shell is gone, or another account is signed in: the next check of
    // this account stores the flag.
    if (_disposed || !_ref.mounted || store.userId != userId) {
      return;
    }
    final bool wanted = _ref
        .read(playRemindersProvider)
        .any((PlayReminder reminder) => ids.contains(reminder.id));
    if (wanted && _alert().sound) {
      presenter.playSound();
    }
    // Stores the flag, or takes the notification back if the player
    // cancelled the reminder, or saw it in Party, meanwhile.
    check();
  }

  /// Takes back the notifications whose reminders are all gone.
  void _cancelGone(String userId, List<PlayReminder> reminders) {
    final Set<String> left = <String>{
      for (final PlayReminder reminder in reminders) reminder.id,
    };
    final List<int> gone = <int>[
      for (final MapEntry<int, ({String userId, Set<String> ids})> entry
          in _run.live.entries)
        if (entry.value.userId == userId && !entry.value.ids.any(left.contains))
          entry.key,
    ];
    for (final int id in gone) {
      _run.live.remove(id);
      unawaited(
        _ref.read(playReminderPresenterProvider).cancel(id).catchError((
          Object e,
          StackTrace st,
        ) {
          talker.error('[Party] Reminder cancel failed: $e', e, st);
        }),
      );
    }
  }

  void _flush(PlayRemindersNotifier store) => unawaited(
    store.flush().catchError((Object e, StackTrace st) {
      talker.error('[Party] Reminders not saved: $e', e, st);
    }),
  );

  void _schedule() {
    _timer?.cancel();
    _timer = null;
    if (_disposed) {
      return;
    }
    final List<PlayReminder> reminders = _ref.read(playRemindersProvider);
    if (reminders.isEmpty) {
      return;
    }
    final int nowUnix = _nowUnix();
    final bool focused = _focused;
    final List<PlayReminder> waiting = <PlayReminder>[
      for (final PlayReminder reminder in reminders)
        // A missed one only waits for the window's focus, which is an event.
        if (focused ||
            nowUnix <= reminder.targetUnix + kPlayReminderGraceSeconds)
          reminder,
    ];
    if (waiting.isEmpty) {
      return;
    }
    Duration wait = nextCheck(waiting, nowUnix);
    final Duration hold = Duration(seconds: _missedHold(nowUnix));
    if (hold > Duration.zero && hold < wait) {
      wait = hold;
    }
    _timer = _ref.read(playReminderTimerFactoryProvider)(wait, check);
  }
}

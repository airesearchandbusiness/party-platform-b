import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_provider.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_binding.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_presenter.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_store.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../desktop_toasts/support/fake_window_attention.dart';
import '../../quiet_status/quiet_status_test_support.dart';
import 'message_reminders_support.dart';

class _Status extends Notifier<String> {
  @override
  String build() => 'online';

  // Driven like the app's own events; a setter would read as configuration.
  // ignore: use_setters_to_change_properties
  void set(String status) => state = status;
}

final NotifierProvider<_Status, String> _statusProvider =
    NotifierProvider<_Status, String>(_Status.new);

class _GameMode extends GameModeStateNotifier {
  @override
  GameModeState build() => const GameModeState();

  void turn({required bool on}) => state = GameModeState(
    sources: <GameModeSource>{if (on) GameModeSource.manual},
  );
}

class _Notifications extends NotificationPreferences {
  @override
  NotificationPreferencesState build() => const NotificationPreferencesState();

  void turn({required bool on}) =>
      state = state.copyWith(notificationsEnabled: on);
}

class _Sampler extends OsQuietSampler {
  @override
  OsQuietState build() => OsQuietState.none;

  // A setter would not read like the system report it stands in for.
  // ignore: use_setters_to_change_properties
  void report(OsQuietState value) => state = value;
}

class _FakeTimer implements Timer {
  _FakeTimer(this.fireAtMs, this.onFire);

  final int fireAtMs;
  final void Function() onFire;

  @override
  bool isActive = true;

  @override
  void cancel() => isActive = false;

  @override
  int get tick => 0;
}

/// Lets everything that waits for the disk or a microtask go on.
Future<void> settle() async {
  for (int i = 0; i < 20; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

/// The reminder binding of a running desktop app, with a clock moved by
/// hand. Party starts hidden, as during a game.
class BindingHarness {
  BindingHarness._(this.clock);

  static Future<BindingHarness> start({
    required FluxerDatabase database,
    FakeClock? clock,
    List<MessageReminder> stored = const <MessageReminder>[],
    bool isDesktop = true,
    bool hasGameDetection = true,
    bool bind = true,
    List<Override> overrides = const <Override>[],
  }) async {
    final BindingHarness harness = BindingHarness._(clock ?? FakeClock());
    harness.container = newContainer(
      clock: harness.clock,
      database: database,
      account: null,
      isDesktop: isDesktop,
      overrides: <Override>[
        messageReminderPresenterProvider.overrideWithValue(harness.presenter),
        messageReminderTimerFactoryProvider.overrideWithValue(harness._timer),
        gameModeStateProvider.overrideWith(_GameMode.new),
        notificationPreferencesProvider.overrideWith(_Notifications.new),
        osQuietProbeProvider.overrideWithValue(
          hasGameDetection ? () => const OsQuietSample() : null,
        ),
        osQuietSamplerProvider.overrideWith(_Sampler.new),
        userSettingsStatusProvider.overrideWith(
          (Ref ref) => quietTestSettings(status: ref.watch(_statusProvider)),
        ),
        ...overrides,
      ],
    );
    await harness.container.read(localSettingsStoreProvider).load();
    if (stored.isNotEmpty) {
      store(harness.container, stored);
      await harness.container.read(localSettingsStoreProvider).flush();
    }
    signIn(harness.container, kMe);
    if (bind) {
      await harness.mount();
    }
    return harness;
  }

  late final ProviderContainer container;
  final FakeClock clock;
  late final FakePresenter presenter = FakePresenter(() => container);
  final List<_FakeTimer> _timers = <_FakeTimer>[];
  ProviderSubscription<void>? _shell;

  Timer _timer(Duration delay, void Function() onFire) {
    final _FakeTimer timer = _FakeTimer(
      clock.ms + delay.inMilliseconds,
      onFire,
    );
    _timers.add(timer);
    return timer;
  }

  Future<void> mount() async {
    _shell = container.listen(messageReminderBindingProvider, (_, _) {});
    await settle();
  }

  Future<void> unmount() async {
    _shell?.close();
    _shell = null;
    await settle();
  }

  List<Timer> get activeTimers => <Timer>[
    for (final _FakeTimer timer in _timers)
      if (timer.isActive) timer,
  ];

  /// Lets [seconds] pass, firing the timer whenever its time comes.
  Future<void> pass(num seconds) async {
    final int end = clock.ms + (seconds * kSecond).round();
    for (;;) {
      final List<_FakeTimer> active = <_FakeTimer>[
        for (final _FakeTimer timer in _timers)
          if (timer.isActive) timer,
      ];
      expect(active.length, lessThan(2), reason: 'one timer at a time');
      final _FakeTimer? next = active.firstOrNull;
      if (next == null || next.fireAtMs > end) {
        break;
      }
      clock.ms = next.fireAtMs;
      next
        ..isActive = false
        ..onFire();
      await settle();
    }
    clock.ms = end;
  }

  /// The computer slept: the timer fires late, all at once.
  Future<void> sleep(int ms) async {
    clock.ms += ms;
    (activeTimers.single as _FakeTimer)
      ..isActive = false
      ..onFire();
    await settle();
  }

  Future<void> focus() => _attention(WindowAttention.focused);
  Future<void> hide() => _attention(WindowAttention.hidden);

  Future<void> _attention(WindowAttention value) async {
    fakeAttention(container).set(value);
    await settle();
  }

  Future<void> quiet({bool game = false, bool osQuiet = false}) async {
    (container.read(osQuietSamplerProvider.notifier) as _Sampler).report(
      OsQuietState(fullScreenGame: game, osQuiet: osQuiet),
    );
    await settle();
  }

  Future<void> gameMode({required bool on}) async {
    (container.read(gameModeStateProvider.notifier) as _GameMode).turn(on: on);
    await settle();
  }

  Future<void> notifications({required bool on}) async {
    (container.read(notificationPreferencesProvider.notifier) as _Notifications)
        .turn(on: on);
    await settle();
  }

  Future<void> status(String value) async {
    container.read(_statusProvider.notifier).set(value);
    await settle();
  }

  Future<void> set(MessageReminder reminder) async {
    expect(
      notifierOf(container).set(reminder, accountId: kMe),
      isA<MessageReminderWasSet>(),
    );
    await settle();
  }

  Future<void> remove(String messageId) async {
    notifierOf(container).remove(<String>{messageId}, accountId: kMe);
    await settle();
  }

  Future<void> deleted(
    List<String> messageIds, {
    String channelId = '500',
  }) async {
    container
        .read(messageRealtimeBusProvider)
        .emit(
          messageIds.length == 1
              ? MessageDeleted(
                  MessageDeleteEvent(
                    channelId: channelId,
                    messageId: messageIds.single,
                  ),
                )
              : MessagesDeletedBulk(
                  MessageDeleteBulkEvent(channelId: channelId, ids: messageIds),
                ),
        );
    await settle();
  }

  MessageReminderStage? stageOf(String messageId) =>
      stateOf(container).find(messageId)?.stage;

  List<List<String>> get notified => presenter.notified;
  List<List<String>> get shown => presenter.shown;
}

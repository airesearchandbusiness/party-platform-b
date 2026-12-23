import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_presenter.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_store.dart';

import '../../../helpers/instance_runtime_config_override.dart';
import '../../../helpers/open_test_database.dart';
import '../../desktop_toasts/support/fake_window_attention.dart';

const String kMe = '900';
const String kOther = '901';

const int kSecond = 1000;
const int kMinute = 60 * kSecond;
const int kHour = 60 * kMinute;
const int kDay = 24 * kHour;

/// Wednesday, 21:10 on the player's clock.
final DateTime kTestNow = DateTime(2026, 7, 15, 21, 10);
final int kNow = kTestNow.millisecondsSinceEpoch;

/// A clock the test moves by hand.
class FakeClock {
  int ms = kNow;

  DateTime now() => DateTime.fromMillisecondsSinceEpoch(ms);
}

MessageReminder reminderOf(
  String messageId, {
  String channelId = '500',
  String? guildId = '700',
  MessageReminderTrigger trigger = MessageReminderTrigger.time,
  int? dueAtMs,
  int? createdAtMs,
  MessageReminderStage stage = MessageReminderStage.waiting,
}) => MessageReminder(
  channelId: channelId,
  messageId: messageId,
  guildId: guildId,
  trigger: trigger,
  dueAtMs:
      dueAtMs ??
      (trigger == MessageReminderTrigger.time
          ? kNow + 30 * kMinute
          : kNow + 3 * kHour),
  createdAtMs: createdAtMs ?? kNow,
  stage: stage,
);

MessageReminder afterGameOf(
  String messageId, {
  int? dueAtMs,
  int? createdAtMs,
}) => reminderOf(
  messageId,
  trigger: MessageReminderTrigger.afterGame,
  dueAtMs: dueAtMs,
  createdAtMs: createdAtMs,
);

List<String> idsOf(Iterable<MessageReminder> reminders) => <String>[
  for (final MessageReminder reminder in reminders) reminder.messageId,
];

/// Signed out means signed out: no test account stands in.
void useNoFallbackAccount() {
  final String? fallback = accountUserIdTestFallback;
  accountUserIdTestFallback = null;
  addTearDown(() => accountUserIdTestFallback = fallback);
}

void signIn(ProviderContainer container, String userId) {
  container.read(currentUserIdProvider.notifier).set(userId);
  container.read(authStateProvider.notifier).setAuthenticated(value: true);
}

void signOut(ProviderContainer container) =>
    container.read(authStateProvider.notifier).setAuthenticated(value: false);

/// A signed-in desktop app with in-memory settings.
ProviderContainer newContainer({
  required FakeClock clock,
  FluxerDatabase? database,
  String? account = kMe,
  bool isDesktop = true,
  List<Override> overrides = const <Override>[],
}) {
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(database ?? openTestDatabase()),
      instanceRuntimeConfigOverride(),
      messageReminderDesktopProvider.overrideWithValue(isDesktop),
      messageReminderClockProvider.overrideWithValue(clock.now),
      windowAttentionProvider.overrideWith(FakeWindowAttention.new),
      ...overrides,
    ],
  );
  addTearDown(container.dispose);
  if (account != null) {
    signIn(container, account);
  }
  return container;
}

/// Puts [reminders] in storage, as an earlier run left them.
void store(
  ProviderContainer container,
  List<MessageReminder> reminders, {
  String userId = kMe,
}) => container
    .read(localSettingsStoreProvider)
    .writeAccount(
      kPartyMessageRemindersKey,
      encodeMessageReminders(reminders),
      userId: userId,
    );

List<MessageReminder> storedIn(
  ProviderContainer container, {
  String userId = kMe,
}) => decodeMessageReminders(
  container
      .read(localSettingsStoreProvider)
      .readAccount(kPartyMessageRemindersKey, userId: userId),
);

MessageRemindersNotifier notifierOf(ProviderContainer container) =>
    container.read(messageRemindersProvider.notifier);

MessageRemindersState stateOf(ProviderContainer container) =>
    container.read(messageRemindersProvider);

List<FluxerToast> toastsOf(ProviderContainer container) => <FluxerToast>[
  for (final ToastEntry entry in container.read(toastProvider)) entry.toast,
];

/// Records what reached the player. Set a gate to hold an answer back.
class FakePresenter implements MessageReminderPresenter {
  FakePresenter(this._container);

  final ProviderContainer Function() _container;

  final List<List<String>> notified = <List<String>>[];
  final List<List<String>> shown = <List<String>>[];
  final List<int> cancelled = <int>[];
  bool notifyResult = true;
  Exception? notifyError;
  Exception? showError;
  Completer<void>? placeGate;
  Completer<void>? notifyGate;

  @override
  Future<MessageReminderPlace?> lookUpPlace(MessageReminder reminder) async {
    await placeGate?.future;
    return null;
  }

  @override
  Future<bool> notify(
    List<MessageReminder> due, {
    required String accountId,
    required MessageReminderPlace? place,
  }) async {
    notified.add(idsOf(due));
    await notifyGate?.future;
    if (notifyError case final Exception error) {
      throw error;
    }
    return notifyResult;
  }

  @override
  FluxerToast showInApp(
    List<MessageReminder> due, {
    required String accountId,
    required MessageReminderPlace? place,
  }) {
    shown.add(idsOf(due));
    if (showError case final Exception error) {
      throw error;
    }
    const FluxerToast toast = FluxerToast(
      message: 'reminder',
      duration: kMessageReminderToastDuration,
    );
    _container().read(toastProvider.notifier).show(toast);
    return toast;
  }

  @override
  Future<void> cancel(Set<int> notificationIds) async =>
      cancelled.addAll(notificationIds);
}

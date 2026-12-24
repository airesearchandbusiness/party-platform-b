// The real shell runs the reminders, also while Party is hidden in the tray.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/push/push_notifications_coordinator.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/shell/presentation/shell_route_listeners.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/play_times/play_reminder.dart';
import 'package:fluxer_app/party/play_times/play_reminder_binding.dart';
import 'package:fluxer_app/party/play_times/play_reminder_presenter.dart';
import 'package:fluxer_app/party/play_times/play_reminder_store.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/open_test_database.dart';
import '../desktop_toasts/support/fake_window_attention.dart';
import 'support/play_times_support.dart';

class _Presenter implements PlayReminderPresenter {
  int notified = 0;

  @override
  Future<bool> notify(
    List<PlayReminder> due, {
    required int nowUnix,
    required bool redacted,
  }) async {
    notified++;
    return true;
  }

  @override
  void playSound() {}

  @override
  void showInApp(List<PlayReminder> due, {required int nowUnix}) {}

  @override
  void showMissed(List<PlayReminder> missed) {}

  @override
  Future<void> cancel(int notificationId) async {}
}

void main() {
  testWidgets('a reminder comes while the window is hidden', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final int target = unixOf(2026, 7, 15, 19);
    final FakeClock clock = FakeClock(DateTime.utc(2026, 7, 15, 12));
    final _Presenter presenter = _Presenter();
    final GatewayConnection gateway = GatewayConnection(
      token: 'test-token',
      dio: Dio(),
    );
    addTearDown(gateway.dispose);
    final ProviderContainer container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        gatewayConnectionProvider.overrideWithValue(gateway),
        pushNotificationsCoordinatorProvider.overrideWithValue(false),
        instanceRuntimeConfigOverride(),
        currentUserIdProvider.overrideWithValue('me'),
        authStateProvider.overrideWithValue(true),
        windowAttentionProvider.overrideWith(FakeWindowAttention.new),
        playRemindersSupportedProvider.overrideWithValue(true),
        playTimeClockProvider.overrideWithValue(clock.now),
        playReminderPresenterProvider.overrideWithValue(presenter),
      ],
    );
    addTearDown(container.dispose);
    await tester.runAsync(container.read(localSettingsStoreProvider).load);
    fakeAttention(container).set(WindowAttention.hidden);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const Directionality(
          textDirection: TextDirection.ltr,
          child: TickerMode(
            enabled: false,
            child: ShellRouteListeners(child: SizedBox.shrink()),
          ),
        ),
      ),
    );
    await tester.pump();
    container
        .read(playRemindersProvider.notifier)
        .add(testReminder(targetUnix: target), userId: 'me');
    await tester.pump(const Duration(minutes: 1));
    expect(presenter.notified, 0);

    clock.setUnix(target - 600);
    await tester.pump(const Duration(minutes: 1));
    expect(presenter.notified, 1);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}

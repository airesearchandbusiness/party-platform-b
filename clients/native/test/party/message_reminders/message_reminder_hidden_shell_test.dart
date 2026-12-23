// The real shell runs the reminders, also while Party is hidden in the tray.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/push/push_notifications_coordinator.dart';
import 'package:fluxer_app/features/shell/presentation/shell_route_listeners.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_presenter.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/message_reminders_support.dart';

void main() {
  testWidgets('a reminder comes while the window is hidden', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final FakeClock clock = FakeClock();
    late final ProviderContainer container;
    final FakePresenter presenter = FakePresenter(() => container);
    final GatewayConnection gateway = GatewayConnection(
      token: 'test-token',
      dio: Dio(),
    );
    addTearDown(gateway.dispose);
    container = newContainer(
      clock: clock,
      overrides: [
        gatewayConnectionProvider.overrideWithValue(gateway),
        pushNotificationsCoordinatorProvider.overrideWithValue(false),
        messageReminderPresenterProvider.overrideWithValue(presenter),
      ],
    );
    await tester.runAsync(container.read(localSettingsStoreProvider).load);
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
    notifierOf(container).set(reminderOf('1'), accountId: kMe);
    await tester.pump(const Duration(minutes: 1));
    expect(presenter.notified, isEmpty);

    clock.ms += kHour;
    await tester.pump(const Duration(minutes: 1));
    await tester.pump();
    expect(presenter.notified, <List<String>>[
      <String>['1'],
    ]);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}

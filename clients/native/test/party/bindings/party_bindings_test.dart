import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override, ProviderListenable;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/badge/app_icon_badge_coordinator.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/desktop/notifications/desktop_message_notification_binding.dart';
import 'package:fluxer_app/core/experiments/experiments_provider.dart';
import 'package:fluxer_app/core/gateway/gateway_presence_coordinator.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/core/permissions/route_warmup_listener_provider.dart';
import 'package:fluxer_app/core/premium/premium_state_sync_provider.dart';
import 'package:fluxer_app/core/providers/app/app_startup_provider.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_provider.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/push/push_notifications_coordinator.dart';
import 'package:fluxer_app/core/push/tray/background_listener_provider.dart';
import 'package:fluxer_app/features/channels/providers/ack_batcher_gateway_listener_provider.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_gateway_recovery_listener_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_sync_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_sync_provider.dart';
import 'package:fluxer_app/features/profile/providers/status_expiry_scheduler.dart';
import 'package:fluxer_app/features/shell/presentation/shell_route_listeners.dart';
import 'package:fluxer_app/features/voice/providers/voice_p2p_consent_provider.dart';
import 'package:fluxer_app/features/voice/services/voice_callkit_coordinator.dart';
import 'package:fluxer_app/features/voice/services/voice_system_pip_coordinator.dart';
import 'package:fluxer_app/features/voice/services/voice_wakelock_coordinator.dart';
import 'package:fluxer_app/features/voice/tts/fluxer_tts_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/bindings/party_startup_bindings.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/open_test_database.dart';

/// Counts how often each probe is built and disposed.
class _ProbeLog {
  int builds = 0;
  int disposals = 0;
}

/// A binding whose value the test can change, which rebuilds the shell
/// listeners because they watch it.
class _Ticker extends Notifier<int> {
  @override
  int build() => 0;

  void tick() => state++;
}

/// Registers [provider] in [bindings] for this test only.
void _registerForTest(
  List<ProviderListenable<Object?>> bindings,
  ProviderListenable<Object?> provider,
) {
  bindings.add(provider);
  addTearDown(() => bindings.remove(provider));
}

/// Overrides every upstream session binding with a no-op, so reading
/// [authenticatedSessionBindingsProvider] builds only the Party list.
List<Override> _quietSessionBindings() => <Override>[
  gatewayConnectBindingProvider.overrideWithValue(null),
  gatewayEventListenerProvider.overrideWithValue(null),
  gatewayStateListenerProvider.overrideWithValue(null),
  gatewayForegroundListenerProvider.overrideWithValue(null),
  gatewayReconnectBannerListenerProvider.overrideWithValue(null),
  connectivityListenerProvider.overrideWithValue(null),
  gatewayEphemeralStateRecoveryListenerProvider.overrideWithValue(null),
  experimentsProvider.overrideWithValue(null),
  voiceP2pConsentRetryProvider.overrideWithValue(null),
  ackBatcherGatewayListenerProvider.overrideWithValue(null),
  channelListGatewayRecoveryListenerProvider.overrideWithValue(null),
  routeWarmupListenerProvider.overrideWithValue(null),
  pushTrayBackgroundListenerProvider.overrideWithValue(null),
  fluxerSfxIncomingRingBindingProvider.overrideWithValue(null),
  fluxerMessageSfxBindingProvider.overrideWithValue(null),
  desktopMessageNotificationBindingProvider.overrideWithValue(null),
  fluxerTtsBindingProvider.overrideWithValue(null),
  voiceCallKitCoordinatorProvider.overrideWithValue(null),
  voiceWakelockCoordinatorProvider.overrideWithValue(null),
  voiceSystemPipCoordinatorProvider.overrideWith(
    (Ref ref) => VoiceSystemPipCoordinator(ref, enabled: false),
  ),
  gatewayPresenceCoordinatorProvider.overrideWithValue(null),
  guildListSyncProvider.overrideWithValue(null),
  slowmodeSyncProvider.overrideWithValue(null),
  statusExpiryBindingProvider.overrideWithValue(null),
  premiumStateSyncBindingProvider.overrideWithValue(null),
];

late FluxerDatabase _database;

void main() {
  setUp(() {
    _database = openTestDatabase();
  });

  test('both lists ship empty', () {
    expect(partyShellBindings, isEmpty);
    expect(partyStartupBindings, isEmpty);
  });

  group('shell bindings', () {
    Future<ProviderContainer> pumpShell(WidgetTester tester) async {
      final GatewayConnection gatewayConnection = GatewayConnection(
        token: 'test-token',
        dio: Dio(),
      );
      addTearDown(gatewayConnection.dispose);
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          fluxerDatabaseProvider.overrideWithValue(_database),
          gatewayConnectionProvider.overrideWithValue(gatewayConnection),
          pushNotificationsCoordinatorProvider.overrideWithValue(false),
          appIconBadgeCoordinatorProvider.overrideWithValue(null),
          instanceRuntimeConfigProvider.overrideWithValue(
            InstanceRuntimeConfig.defaults,
          ),
        ],
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const Directionality(
            textDirection: TextDirection.ltr,
            child: ShellRouteListeners(child: SizedBox.shrink()),
          ),
        ),
      );
      await tester.pump();
      return container;
    }

    testWidgets('an empty list leaves the shell as it was', (
      WidgetTester tester,
    ) async {
      await pumpShell(tester);

      expect(tester.takeException(), isNull);
      expect(find.byType(SizedBox), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('builds each probe once, in list order, and keeps it alive '
        'only while the shell is mounted', (WidgetTester tester) async {
      final List<String> order = <String>[];
      final _ProbeLog first = _ProbeLog();
      final _ProbeLog second = _ProbeLog();
      final Provider<int> firstProbe = Provider.autoDispose<int>((Ref ref) {
        order.add('first');
        first.builds++;
        ref.onDispose(() => first.disposals++);
        return 1;
      });
      final Provider<int> secondProbe = Provider.autoDispose<int>((Ref ref) {
        order.add('second');
        second.builds++;
        ref.onDispose(() => second.disposals++);
        return 2;
      });
      final NotifierProvider<_Ticker, int> ticker =
          NotifierProvider<_Ticker, int>(_Ticker.new);
      _registerForTest(partyShellBindings, firstProbe);
      _registerForTest(partyShellBindings, secondProbe);
      _registerForTest(partyShellBindings, ticker);

      final ProviderContainer container = await pumpShell(tester);
      // A watched binding that changes rebuilds the shell listeners; the
      // other bindings are watched again without being rebuilt.
      container.read(ticker.notifier).tick();
      await tester.pump();
      container.read(ticker.notifier).tick();
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(order, <String>['first', 'second']);
      expect(first.builds, 1);
      expect(second.builds, 1);
      expect(first.disposals, 0);
      expect(container.read(firstProbe.exists), isTrue);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const SizedBox.shrink(),
        ),
      );
      await tester.pump();

      expect(first.disposals, 1);
      expect(second.disposals, 1);
    });
  });

  group('startup bindings', () {
    ProviderContainer sessionContainer() {
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          fluxerDatabaseProvider.overrideWithValue(_database),
          ..._quietSessionBindings(),
        ],
      );
      addTearDown(container.dispose);
      return container;
    }

    test('an empty list leaves the session bindings as they were', () {
      final ProviderContainer container = sessionContainer()
        ..read(authenticatedSessionBindingsProvider);

      expect(
        container.read(authenticatedSessionBindingsProvider.exists),
        isTrue,
      );
    });

    test('reads each probe once, in list order, when a session starts', () {
      final List<String> order = <String>[];
      final Provider<int> firstProbe = Provider<int>((Ref ref) {
        order.add('first');
        return 1;
      });
      final Provider<int> secondProbe = Provider<int>((Ref ref) {
        order.add('second');
        return 2;
      });
      _registerForTest(partyStartupBindings, firstProbe);
      _registerForTest(partyStartupBindings, secondProbe);
      final ProviderContainer container = sessionContainer();

      expect(container.read(firstProbe.exists), isFalse);
      container
        ..read(authenticatedSessionBindingsProvider)
        ..read(authenticatedSessionBindingsProvider);

      expect(order, <String>['first', 'second']);
      expect(container.read(firstProbe.exists), isTrue);
      expect(container.read(secondProbe.exists), isTrue);
    });
  });
}

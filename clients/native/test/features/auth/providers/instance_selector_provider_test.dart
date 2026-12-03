import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/instance/instance_discovery_service.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/features/auth/providers/instance_selector_provider.dart';

import '../../../helpers/open_test_database.dart';

const InstanceConfigSnapshot _selfHosted = InstanceConfigSnapshot(
  apiBaseUrl: 'https://chat.example.com/api',
  gatewayUrl: 'wss://chat.example.com/gateway',
  displayDomain: 'chat.example.com',
);

Future<ProviderContainer> _container() async {
  final ProviderContainer container = ProviderContainer(
    overrides: [fluxerDatabaseProvider.overrideWithValue(openTestDatabase())],
  );
  addTearDown(container.dispose);
  container.read(activeInstanceProvider.notifier).applySnapshot(_selfHosted);
  await container.read(instanceSelectorProvider.future);
  return container;
}

void main() {
  for (final String input in <String>[
    'fluxer.app',
    'web.fluxer.app',
    'fluxer.com',
    'https://api.fluxer.app/v1',
  ]) {
    test('typing $input is refused, not connected to Party', () async {
      final ProviderContainer container = await _container();

      final bool connected = await container
          .read(instanceSelectorProvider.notifier)
          .connectToUrl(input);

      final InstanceSelectorState state = container
          .read(instanceSelectorProvider)
          .requireValue;
      expect(connected, isFalse);
      expect(state.status, InstanceDiscoveryStatus.error);
      expect(
        state.discoveryFailureReason,
        InstanceDiscoveryFailureReason.officialFluxerInstance,
      );
      expect(state.canAuthenticate, isFalse);
      expect(container.read(activeInstanceProvider), same(_selfHosted));
    });
  }

  for (final String input in <String>[
    InstanceConstants.defaultInstanceInputUrl,
    InstanceConstants.defaultApiBaseUrl,
    'https://65.109.219.246:8443/api',
  ]) {
    test('typing $input selects the built-in default', () async {
      final ProviderContainer container = await _container();

      final bool connected = await container
          .read(instanceSelectorProvider.notifier)
          .connectToUrl(input);

      final InstanceSelectorState state = container
          .read(instanceSelectorProvider)
          .requireValue;
      final InstanceConfigSnapshot active = container.read(
        activeInstanceProvider,
      );
      final InstanceConfigSnapshot builtIn =
          InstanceConfigSnapshot.officialDefault();
      expect(connected, isTrue);
      expect(state.status, InstanceDiscoveryStatus.success);
      expect(state.instanceUrl, InstanceConstants.defaultInstanceInputUrl);
      expect(active.apiBaseUrl, builtIn.apiBaseUrl);
      expect(active.gatewayUrl, builtIn.gatewayUrl);
      expect(active.displayDomain, builtIn.displayDomain);
    });
  }
}

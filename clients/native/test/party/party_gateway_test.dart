import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_dart/export.dart';

import '../helpers/well_known_fixture.dart';

class _Discovery extends WellKnown {
  @override
  Future<WellKnownFluxerResponse> build() async => wellKnownFixture(
    api: 'https://65.109.219.246:8443/api',
    gateway: InstanceConstants.defaultGatewayUrl,
    media: 'https://65.109.219.246:8443/media',
    staticCdn: 'https://65.109.219.246:8443',
  );
}

class _LoadingDiscovery extends WellKnown {
  @override
  Future<WellKnownFluxerResponse> build() =>
      Completer<WellKnownFluxerResponse>().future;
}

void main() {
  test('release API override retains the complete Party gateway endpoint', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    expect(
      container.read(activeInstanceProvider).gatewayUrl,
      InstanceConstants.defaultGatewayUrl,
    );
  });

  test(
    'an existing alpha session with no gateway uses discovered port and path',
    () async {
      final container = ProviderContainer(
        overrides: [wellKnownProvider.overrideWith(_Discovery.new)],
      );
      addTearDown(container.dispose);
      container
          .read(activeInstanceProvider.notifier)
          .applySnapshot(
            const InstanceConfigSnapshot(
              apiBaseUrl: InstanceConstants.defaultApiBaseUrl,
              gatewayUrl: '',
              displayDomain: '65.109.219.246',
            ),
          );
      await container.read(wellKnownProvider.future);
      expect(
        container.read(activeInstanceGatewayUrlProvider),
        'wss://65.109.219.246:8443/gateway',
      );
    },
  );

  test('an existing alpha session can reconnect before discovery finishes', () {
    final container = ProviderContainer(
      overrides: [wellKnownProvider.overrideWith(_LoadingDiscovery.new)],
    );
    addTearDown(container.dispose);
    container
        .read(activeInstanceProvider.notifier)
        .applySnapshot(
          const InstanceConfigSnapshot(
            apiBaseUrl: InstanceConstants.defaultApiBaseUrl,
            gatewayUrl: '',
            displayDomain: '65.109.219.246',
          ),
        );
    expect(
      container.read(activeInstanceGatewayUrlProvider),
      'wss://65.109.219.246:8443/gateway',
    );
  });

  test(
    'switching instances rejects stale discovery from the previous host',
    () async {
      final container = ProviderContainer(
        overrides: [wellKnownProvider.overrideWith(_Discovery.new)],
      );
      addTearDown(container.dispose);
      await container.read(wellKnownProvider.future);
      container
          .read(activeInstanceProvider.notifier)
          .applySnapshot(
            const InstanceConfigSnapshot(
              apiBaseUrl: 'https://another.example:9443/api',
              gatewayUrl: 'wss://another.example:9443/events',
              displayDomain: 'another.example',
            ),
          );
      expect(
        container.read(activeInstanceGatewayUrlProvider),
        'wss://another.example:9443/events',
      );
    },
  );
}

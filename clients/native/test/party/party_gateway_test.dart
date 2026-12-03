import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/instance/well_known_compat.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_dart/export.dart';

import '../helpers/well_known_fixture.dart';

// Advertises a gateway on Party's host that differs from the built-in
// default, so a test only passes if the discovered value is really used:
// ignoring discovery falls back to InstanceConstants.defaultGatewayUrl.
const String _discoveredGateway = 'wss://65.109.219.246:8443/gw2';

WellKnownFluxerResponse _partyWellKnown() => wellKnownFixture(
  api: 'https://65.109.219.246:8443/api',
  gateway: _discoveredGateway,
  media: 'https://65.109.219.246:8443/media',
  staticCdn: 'https://65.109.219.246:8443',
);

class _Discovery extends WellKnown {
  @override
  Future<WellKnownFluxerResponse> build() async => _partyWellKnown();
}

// The session snapshot the v0.1.0 alpha persisted: an empty gateway and the
// default API, without and with a stored well-known block.
String _alphaSnapshotJson({Map<String, dynamic>? wellKnown}) =>
    jsonEncode(<String, dynamic>{
      'api_base_url': InstanceConstants.defaultApiBaseUrl,
      'gateway_url': '',
      'display_domain': '65.109.219.246',
      'well_known': ?wellKnown,
    });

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
        _discoveredGateway,
      );
    },
  );

  test('a restored v0.1.0 snapshot without well-known uses the default '
      'gateway until discovery finishes', () async {
    final container = ProviderContainer(
      overrides: [wellKnownProvider.overrideWith(_LoadingDiscovery.new)],
    );
    addTearDown(container.dispose);
    await container
        .read(activeInstanceProvider.notifier)
        .restorePersistedSnapshot(
          Future<InstanceConfigSnapshot?>.value(
            InstanceConfigSnapshot.fromJson(_alphaSnapshotJson()),
          ),
        );
    expect(container.read(activeInstanceProvider).gatewayUrl, isEmpty);
    expect(
      container.read(activeInstanceGatewayUrlProvider),
      InstanceConstants.defaultGatewayUrl,
    );
  });

  test(
    'a restored v0.1.0 snapshot with well-known uses its stored gateway',
    () async {
      final container = ProviderContainer(
        overrides: [wellKnownProvider.overrideWith(_LoadingDiscovery.new)],
      );
      addTearDown(container.dispose);
      await container
          .read(activeInstanceProvider.notifier)
          .restorePersistedSnapshot(
            Future<InstanceConfigSnapshot?>.value(
              InstanceConfigSnapshot.fromJson(
                _alphaSnapshotJson(
                  wellKnown: wellKnownFluxerToJson(_partyWellKnown()),
                ),
              ),
            ),
          );
      expect(container.read(activeInstanceProvider).wellKnown, isNotNull);
      expect(
        container.read(activeInstanceGatewayUrlProvider),
        _discoveredGateway,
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

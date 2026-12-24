import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/instance/instance_discovery_service.dart';
import 'package:fluxer_app/core/instance/instance_endpoint_normalizer.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'active_instance_provider.g.dart';

// Party's builds define PARTY_BASE_URL; FLUXER_BASE_URL still works for
// upstream's tooling. The define names the instance the app starts with.
// ignore: do_not_use_environment -- compile-time override for the API base URL
const _kPartyBaseUrl = String.fromEnvironment('PARTY_BASE_URL');
// ignore: do_not_use_environment -- upstream's name for the same override
const _kLegacyFluxerBaseUrl = String.fromEnvironment('FLUXER_BASE_URL');

/// The API address compiled into this build, or an empty string for none. A
/// blank [party] value counts as not set.
@visibleForTesting
String compiledInBaseUrl({
  String party = _kPartyBaseUrl,
  String legacy = _kLegacyFluxerBaseUrl,
}) {
  final String partyUrl = party.trim();
  return partyUrl.isNotEmpty ? partyUrl : legacy.trim();
}

@Riverpod(keepAlive: true)
class ActiveInstance extends _$ActiveInstance {
  final InstanceEndpointNormalizer _normalizer =
      const InstanceEndpointNormalizer();
  final InstanceDiscoveryService _discoveryService = InstanceDiscoveryService();
  int _connectSeq = 0;

  @override
  InstanceConfigSnapshot build() {
    final String configuredBaseUrl = compiledInBaseUrl();
    if (configuredBaseUrl.isNotEmpty &&
        configuredBaseUrl != InstanceConstants.defaultApiBaseUrl) {
      return InstanceConfigSnapshot(
        apiBaseUrl: configuredBaseUrl,
        gatewayUrl: '',
        displayDomain: _normalizer.extractDisplayDomain(configuredBaseUrl),
      );
    }
    return InstanceConfigSnapshot.officialDefault();
  }

  String describeApiEndpoint() {
    return _normalizer.describeApiEndpoint(state.apiBaseUrl);
  }

  Future<InstanceConfigSnapshot> discoverEndpoint(String input) {
    return _discoveryService.connectToEndpoint(input);
  }

  Future<List<RecentInstance>> connectToEndpoint(String input) async {
    final int connectId = ++_connectSeq;
    final InstanceConfigSnapshot snapshot = await _discoveryService
        .connectToEndpoint(input);
    if (connectId != _connectSeq) {
      return await ref
          .read(fluxerDatabaseProvider)
          .recentInstancesDao
          .getRecentInstances();
    }
    _applySnapshot(snapshot);
    return await ref
        .read(fluxerDatabaseProvider)
        .recentInstancesDao
        .touchRecentInstance(
          domain: snapshot.displayDomain,
          name: snapshot.instanceDisplayName,
          url: _normalizer.describeApiEndpoint(
            _normalizer.normalizeEndpoint(input),
          ),
        );
  }

  void cancelPendingConnection() {
    ++_connectSeq;
  }

  void applySnapshot(InstanceConfigSnapshot snapshot) {
    cancelPendingConnection();
    _applySnapshot(snapshot);
  }

  Future<void> restorePersistedSnapshot(
    Future<InstanceConfigSnapshot?> snapshot,
  ) async {
    final InstanceConfigSnapshot? resolved = await snapshot;
    if (resolved == null) {
      return;
    }
    applySnapshot(resolved);
  }

  void _applySnapshot(InstanceConfigSnapshot snapshot) {
    snapshot.apply();
    state = snapshot;
  }

  void resetToOfficialDefault() {
    applySnapshot(InstanceConfigSnapshot.officialDefault());
  }
}

@Riverpod(keepAlive: true)
String fluxerBaseUrl(Ref ref) {
  return ref.watch(activeInstanceProvider).apiBaseUrl;
}

@Riverpod(keepAlive: true)
String? activeInstanceGatewayUrl(Ref ref) {
  final InstanceConfigSnapshot instance = ref.watch(activeInstanceProvider);
  final discovered = ref.watch(wellKnownProvider).asData?.value;
  // The SDK's hostname-only fallback drops custom ports and gateway paths.
  // Resolve discovery here, including sessions saved by the first Party APK
  // with an empty gateway URL. Never accept another instance's gateway.
  final candidates = <String?>[
    discovered?.endpoints.gateway,
    instance.wellKnown?.endpoints.gateway,
    instance.gatewayUrl,
    if (Uri.tryParse(instance.apiBaseUrl)?.origin ==
        Uri.parse(InstanceConstants.defaultApiBaseUrl).origin)
      InstanceConstants.defaultGatewayUrl,
  ];
  for (final candidate in candidates) {
    final gateway = candidate?.trim() ?? '';
    if (gateway.isNotEmpty &&
        isGatewayTrustedForApi(gateway, instance.apiBaseUrl)) {
      return gateway;
    }
  }
  return null;
}

@Riverpod(keepAlive: true)
String activeInstanceDisplayDomain(Ref ref) {
  final String domain = ref.watch(activeInstanceProvider).displayDomain;
  return const InstanceEndpointNormalizer().formatDisplayDomain(domain);
}

@Riverpod(keepAlive: true)
bool isActiveInstanceOfficial(Ref ref) {
  final String apiBaseUrl = ref.watch(fluxerBaseUrlProvider);
  return const InstanceEndpointNormalizer().isOfficialInstanceInput(apiBaseUrl);
}

@Riverpod(keepAlive: true)
bool activeInstanceSupportsPasskeys(Ref ref) {
  return passkeysSupportedFor(ref.watch(fluxerBaseUrlProvider));
}

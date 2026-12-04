import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/instance/instance_endpoint_normalizer.dart';

/// Upstream rewrites sessions stored for legacy official Fluxer endpoints
/// (`api.fluxer.app`, `gateway.fluxer.app`) to the build's default instance.
/// In Party the default instance is Party's own server, not Fluxer, so that
/// rewrite would move a Fluxer session, and the API base stored beside its
/// token, onto Party. Party has no legacy endpoints of its own to migrate, so
/// every rewrite here is a no-op; only the Fluxer host check remains, for the
/// telemetry policy.
class InstanceLegacyEndpointMigrator {
  const InstanceLegacyEndpointMigrator({
    this._normalizer = const InstanceEndpointNormalizer(),
  });

  final InstanceEndpointNormalizer _normalizer;

  InstanceConfigSnapshot? migrateOfficialSnapshotIfNeeded(
    InstanceConfigSnapshot snapshot,
  ) {
    return null;
  }

  bool isLegacyOfficialApiBaseUrl(String apiBaseUrl) {
    final String trimmed = apiBaseUrl.trim();
    if (trimmed.isEmpty) {
      return false;
    }
    final Uri? uri = Uri.tryParse(trimmed);
    if (uri == null) {
      return false;
    }
    final String host = uri.host.toLowerCase();
    if (!host.startsWith('api.')) {
      return false;
    }
    final String displayHost = _normalizer.formatDisplayDomain(host);
    return InstanceConstants.officialInstanceHosts.contains(displayHost);
  }

  String? migrateOfficialApiBaseUrlIfNeeded(String apiBaseUrl) {
    return null;
  }

  String? migrateOfficialRecentDomainIfNeeded(String domain) {
    return null;
  }
}

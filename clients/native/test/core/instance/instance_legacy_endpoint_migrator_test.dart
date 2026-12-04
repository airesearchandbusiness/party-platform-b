import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:fluxer_app/core/instance/instance_legacy_endpoint_migrator.dart';

// Upstream's tests expected legacy Fluxer endpoints to be rewritten to the
// build's default instance. In Party that default is Party's own server, so
// the rewrite moved Fluxer sessions and tokens onto Party. The migrator must
// now leave every stored endpoint alone.
void main() {
  const InstanceLegacyEndpointMigrator migrator =
      InstanceLegacyEndpointMigrator();

  group('migrateOfficialSnapshotIfNeeded', () {
    for (final InstanceConfigSnapshot legacy in const <InstanceConfigSnapshot>[
      InstanceConfigSnapshot(
        apiBaseUrl: 'https://api.fluxer.app/v1',
        gatewayUrl: 'wss://gateway.fluxer.app',
        displayDomain: 'fluxer.app',
      ),
      InstanceConfigSnapshot(
        apiBaseUrl: 'https://api.canary.fluxer.app/v1',
        gatewayUrl: 'wss://gateway.canary.fluxer.app',
        displayDomain: 'canary.fluxer.app',
      ),
      InstanceConfigSnapshot(
        apiBaseUrl: 'https://fluxer.com/api/v1',
        gatewayUrl: 'wss://gateway.fluxer.com',
        displayDomain: 'fluxer.com',
      ),
    ]) {
      test('does not move ${legacy.displayDomain} to Party', () {
        expect(migrator.migrateOfficialSnapshotIfNeeded(legacy), isNull);
      });
    }

    test('leaves self-hosted and default snapshots unchanged', () {
      const InstanceConfigSnapshot selfHosted = InstanceConfigSnapshot(
        apiBaseUrl: 'https://chat.example.com/v1',
        gatewayUrl: 'wss://chat.example.com/gateway',
        displayDomain: 'chat.example.com',
      );
      expect(migrator.migrateOfficialSnapshotIfNeeded(selfHosted), isNull);
      expect(
        migrator.migrateOfficialSnapshotIfNeeded(
          InstanceConfigSnapshot.officialDefault(),
        ),
        isNull,
      );
    });
  });

  test('does not rewrite a token stored for a Fluxer API', () {
    expect(
      migrator.migrateOfficialApiBaseUrlIfNeeded('https://api.fluxer.app/v1'),
      isNull,
    );
  });

  test('does not rename Fluxer recent instances to Party', () {
    expect(migrator.migrateOfficialRecentDomainIfNeeded('fluxer.app'), isNull);
    expect(
      migrator.migrateOfficialRecentDomainIfNeeded('chat.example.com'),
      isNull,
    );
  });

  test('still recognises a legacy Fluxer API host', () {
    expect(
      migrator.isLegacyOfficialApiBaseUrl('https://api.fluxer.app/v1'),
      isTrue,
    );
    expect(
      migrator.isLegacyOfficialApiBaseUrl('https://chat.example.com/v1'),
      isFalse,
    );
  });
}

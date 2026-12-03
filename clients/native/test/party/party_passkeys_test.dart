import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/instance/instance_endpoint_normalizer.dart';
import 'package:fluxer_app/features/auth/data/browser_sign_in_service.dart';
import 'package:fluxer_app/features/auth/providers/auth_instance_snapshot_provider.dart';

import '../helpers/well_known_fixture.dart';

// Party's server is reached by IP address. A WebAuthn relying party ID must
// be a domain, so passkeys there always fail; they must not be offered, and
// the browser sign-in fallback (hidden while passkeys are offered) must show.
void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  for (final TargetPlatform platform in <TargetPlatform>[
    TargetPlatform.android,
    TargetPlatform.windows,
    TargetPlatform.iOS,
  ]) {
    test('no passkeys for the IP-only Party instance on ${platform.name}', () {
      debugDefaultTargetPlatformOverride = platform;
      expect(
        passkeysSupportedFor(InstanceConstants.defaultApiBaseUrl),
        isFalse,
      );
      expect(passkeysSupportedFor('https://[2001:db8::1]:8443/api'), isFalse);
    });
  }

  test('a domain-named instance keeps upstream passkey support', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    expect(passkeysSupportedFor('https://chat.example.com/api'), isTrue);
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(passkeysSupportedFor('https://chat.example.com/api'), isFalse);
  });

  test('browser sign-in is offered for the Party instance', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final ProviderContainer container = ProviderContainer(
      overrides: [
        authInstanceSnapshotProvider.overrideWithValue(
          InstanceConfigSnapshot(
            apiBaseUrl: InstanceConstants.defaultApiBaseUrl,
            gatewayUrl: InstanceConstants.defaultGatewayUrl,
            displayDomain: InstanceConstants.defaultInstanceInputUrl,
            wellKnown: wellKnownFixture(
              api: 'https://65.109.219.246:8443/api',
              media: 'https://65.109.219.246:8443/media',
              staticCdn: 'https://65.109.219.246:8443',
            ),
          ),
        ),
      ],
    );
    addTearDown(container.dispose);

    expect(container.read(authInstanceSupportsPasskeysProvider), isFalse);
    expect(container.read(authInstanceOffersBrowserSignInProvider), isTrue);
  });
}

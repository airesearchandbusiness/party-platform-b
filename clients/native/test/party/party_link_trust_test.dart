import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/shared/external_links/external_link_utils.dart';

void main() {
  test('Fluxer-owned domains are not trusted by default in Party', () {
    for (final String host in <String>[
      'fluxerusercontent.com',
      'fluxer.app',
      'web.fluxer.app',
      'fluxer.com',
      'fluxer.gg',
      'fluxer.gift',
      'fluxerstatic.com',
      'fluxerstatus.com',
    ]) {
      expect(
        isTrustedDomain(host, trustedDomains: const <String>[]),
        isFalse,
        reason: host,
      );
    }
  });

  test('domains the user trusts are still trusted', () {
    expect(
      isTrustedDomain(
        'fluxer.app',
        trustedDomains: const <String>['fluxer.app'],
      ),
      isTrue,
    );
    expect(
      isTrustedDomain('example.com', trustedDomains: const <String>['*']),
      isTrue,
    );
  });
}

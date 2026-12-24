abstract final class InstanceConstants {
  static const int apiCodeVersion = 1;
  static const String defaultApiBaseUrl = 'https://65.109.219.246:8443/api/v1';
  static const String defaultGatewayUrl = 'wss://65.109.219.246:8443/gateway';
  static const String defaultInstanceInputUrl = '65.109.219.246:8443';
  static const String canaryApiBaseUrl = 'https://65.109.219.246:8443/api/v1';
  static const String canaryInstanceInputUrl = '65.109.219.246:8443';
  // Party's own pages, for Party's instance when its server configuration names
  // none. Other instances link only the pages they publish.
  static const String defaultTermsUrl =
      'https://github.com/amirX01/party-platform/blob/main/docs/TERMS.md';
  static const String defaultPrivacyUrl =
      'https://github.com/amirX01/party-platform/blob/main/docs/PRIVACY.md';
  static const String helpCenterUrl =
      'https://github.com/amirX01/party-platform';
  static const String appReleasesUrl =
      'https://github.com/amirX01/party-platform/releases';
  static const String defaultProductName = 'Party';
  static const String defaultPremiumProductName = 'Plutonium';
  static const int maxRecentInstances = 5;

  /// How official Fluxer hosts are shown; Party's own instance is
  /// [defaultInstanceInputUrl].
  static const String officialInstanceInputUrl = 'fluxer.com';

  static const Set<String> officialInstanceHosts = <String>{
    'fluxer.app',
    'web.fluxer.app',
    'canary.fluxer.app',
    'web.canary.fluxer.app',
    'fluxer.com',
    'web.fluxer.com',
    'canary.fluxer.com',
    'web.canary.fluxer.com',
  };
}

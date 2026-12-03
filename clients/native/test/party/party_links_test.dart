import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/deep_links/deep_link_path_policy.dart';
import 'package:fluxer_app/core/deep_links/user_settings_deep_link.dart';
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:fluxer_app/core/observability/measure_http_policy.dart';

void main() {
  test('deep links the OS delivers with the party scheme open in the app', () {
    for (final String url in <String>[
      'party://channels/@me',
      'party://invite/abc',
      'party://settings/user?tab=appearance',
    ]) {
      expect(isAllowedDeepLinkPath(Uri.parse(url)), isTrue, reason: url);
    }
    expect(
      normalizeAppProtocolDeepLinkUri(Uri.parse('party://channels/@me/123')),
      Uri(path: '/channels/@me/123'),
    );
    expect(
      normalizeIncomingDeepLinkUri(Uri.parse('party://invite/abc')).path,
      '/invite/abc',
    );
    expect(isAllowedDeepLinkPath(Uri.parse('party://login')), isFalse);
  });

  test('copied settings links use the scheme message markdown links', () {
    final String link = buildUserSettingsDeepLink('appearance', 'theme');
    final Uri? parsed = parseFluxerAppLinkUri(link);
    expect(parsed, isNotNull);
    expect(isUserSettingsDeepLinkPath(parsed!), isTrue);
    expect(parsed.queryParameters['tab'], 'appearance');
  });

  test('requests to the Party instance are not tracked as official Fluxer', () {
    final InstanceConfigSnapshot party =
        InstanceConfigSnapshot.officialDefault();
    expect(kMeasureHttpPolicy.isOfficialFluxerInstance(party), isFalse);
    expect(
      kMeasureHttpPolicy.shouldTrackHttpRequest(
        instance: party,
        requestUri: Uri.parse(party.apiBaseUrl).resolve('users/@me'),
      ),
      isFalse,
    );
  });
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/deep_links/deep_link_handler.dart';
import 'package:fluxer_app/core/deep_links/deep_link_log_sanitizer.dart';
import 'package:fluxer_app/core/deep_links/deep_link_path_policy.dart';
import 'package:fluxer_app/core/deep_links/user_settings_deep_link.dart';
import 'package:fluxer_app/core/utils/channel_jump_link.dart';
import 'package:fluxer_app/shared/external_links/first_party_site_link.dart';

import '../../helpers/core_test_provider_overrides.dart';

/// Links whose percent escapes are not valid UTF-8, or that are not a URI at
/// all. Anyone can post them.
void main() {
  test('a channel link that cannot be decoded is no channel link', () {
    expect(parseChannelJumpLink('https://fluxer.com/%ff'), isNull);
    expect(
      parseChannelJumpLink('https://web.fluxer.app/channels/@me/%ff'),
      isNull,
    );
  });

  test('an app link that cannot be read is no app link', () {
    for (final String href in <String>[
      'fluxer://a:b/',
      'fluxer:/a:b/%ff',
      'fluxer://settings/user?tab=%ff',
      'fluxer://invite/%ff',
      'fluxer:invite/%ff',
    ]) {
      expect(parseFluxerAppLinkUri(href), isNull, reason: href);
    }
    expect(
      parseFluxerAppLinkUri('fluxer://settings/user?tab=appearance')?.path,
      '/settings/user',
    );
  });

  test('a settings link with an unreadable tab opens the settings', () {
    final UserSettingsDeepLinkTarget? target = parseUserSettingsDeepLink(
      Uri.parse('/settings/user?tab=%ff'),
    );
    expect(target, isNotNull);
    expect(target!.tab, isNull);
  });

  test('a help page link with an unreadable query opens as it is', () {
    final Uri uri = Uri.parse('https://fluxer.com/help?q=%ff');
    expect(withFirstPartySiteAppView(uri), uri);
  });

  test('a link that cannot be decoded can be logged', () {
    final String logged = sanitizeDeepLinkForLog(
      Uri.parse('party://invite/%ff?token=%ff'),
    );
    expect(logged, isNot(contains('%ff')));
  });

  test('a link that cannot be decoded is ignored when it is opened', () {
    TestWidgetsFlutterBinding.ensureInitialized();
    final ProviderContainer container = ProviderContainer(
      overrides: coreTestProviderOverrides(),
    );
    addTearDown(container.dispose);
    final DeepLinkHandler handler = container.read(
      deepLinkHandlerProvider.notifier,
    );
    expect(() => handler.handlePath('/invite/%ff'), returnsNormally);
  });
}

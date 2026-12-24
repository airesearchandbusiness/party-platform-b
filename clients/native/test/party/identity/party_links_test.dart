// Root ProviderScope built inline per test; the lint only exempts a
// ProviderScope written directly in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/instance/instance_endpoint_normalizer.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_nav.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/identity/party_links.dart';

import '../../helpers/well_known_fixture.dart';

const InstanceRuntimeConfig _selfHosted = InstanceRuntimeConfig(
  productName: 'Party',
  selfHosted: true,
  stripeEnabled: false,
  emailsEnabled: false,
  voiceEnabled: true,
  presignedAttachmentUploads: false,
  gifEnabled: false,
  blueskyEnabled: false,
  gifAttributionRequired: false,
  singleCommunity: false,
  directMessagesDisabled: false,
  registrationClosed: false,
  adminRegistrationUrlsEnabled: false,
  collectDateOfBirth: false,
);

InstanceConfigSnapshot _snapshotWithLegal({
  required bool selfHosted,
  String? termsUrl,
  String? privacyUrl,
}) {
  final Map<String, dynamic> json =
      jsonDecode(
            jsonEncode(
              wellKnownFixture(
                media: 'https://chat.example/media',
                staticCdn: 'https://chat.example/static',
                selfHosted: selfHosted,
              ).toJson(),
            ),
          )
          as Map<String, dynamic>;
  (json['app_public'] as Map<String, dynamic>)['legal'] = <String, dynamic>{
    'terms_url': termsUrl,
    'privacy_url': privacyUrl,
  };
  return InstanceConfigSnapshot.fromWellKnown(
    wellKnown: InstanceConfigSnapshot.parseWellKnown(json),
    normalizer: const InstanceEndpointNormalizer(),
  );
}

void main() {
  group('partyInstanceLegalUrl', () {
    const String other = 'https://chat.example/api/v1';
    const String party = InstanceConstants.defaultApiBaseUrl;
    // The same server as older builds stored it.
    const String partyStored = 'https://65.109.219.246:8443/api';
    const String otherPort = 'https://65.109.219.246:9443/api';
    const String page = 'https://party.example/terms';
    const String own = 'https://chat.example/terms';
    const List<(String, String?, String?)> cases = <(String, String?, String?)>[
      (other, null, null),
      (other, '', null),
      (other, '   ', null),
      (other, own, own),
      (other, ' $own ', own),
      (party, null, page),
      (party, '   ', page),
      (party, ' $own ', own),
      (partyStored, null, page),
      (partyStored, own, own),
      (otherPort, null, null),
    ];
    for (final (String api, String? configured, String? expected) in cases) {
      test('"$configured" on $api gives $expected', () {
        expect(
          partyInstanceLegalUrl(configured, apiBaseUrl: api, partyPage: page),
          expected,
        );
      });
    }
  });

  group('instance legal links', () {
    test("Party's instance links Party's pages when it names none", () {
      final InstanceConfigSnapshot snapshot =
          InstanceConfigSnapshot.officialDefault();
      expect(snapshot.termsUrl, InstanceConstants.defaultTermsUrl);
      expect(snapshot.privacyUrl, InstanceConstants.defaultPrivacyUrl);
    });

    test("Party's pages exist in this repository", () {
      const String prefix = '${InstanceConstants.helpCenterUrl}/blob/main/';
      for (final String url in <String>[
        InstanceConstants.defaultTermsUrl,
        InstanceConstants.defaultPrivacyUrl,
      ]) {
        expect(url, startsWith(prefix));
        final File page = File('../../${url.substring(prefix.length)}');
        expect(page.existsSync(), isTrue, reason: url);
      }
    });

    for (final bool selfHosted in <bool>[false, true]) {
      test('an instance without pages gets none (selfHosted $selfHosted)', () {
        final InstanceConfigSnapshot snapshot = _snapshotWithLegal(
          selfHosted: selfHosted,
        );
        expect(snapshot.termsUrl, isNull);
        expect(snapshot.privacyUrl, isNull);
      });
    }

    test('an instance that publishes its pages links them', () {
      final InstanceConfigSnapshot snapshot = _snapshotWithLegal(
        selfHosted: false,
        termsUrl: 'https://chat.example/terms',
        privacyUrl: 'https://chat.example/privacy',
      );
      expect(snapshot.termsUrl, 'https://chat.example/terms');
      expect(snapshot.privacyUrl, 'https://chat.example/privacy');
    });
  });

  group('Party links', () {
    test('lead only to Party pages', () {
      expect(PartyLinks.releaseNotes, InstanceConstants.appReleasesUrl);
      expect(PartyLinks.linkPreviewExample, InstanceConstants.helpCenterUrl);
      for (final String url in <String>[
        PartyLinks.releaseNotes,
        PartyLinks.linkPreviewExample,
      ]) {
        expect(Uri.parse(url).host, isNot(contains('fluxer')), reason: url);
      }
      expect(PartyLinks.appPrivacyPolicy, isNull);
      expect(PartyLinks.feedback, isNull);
      expect(PartyLinks.hasLabsCommunity, isFalse);
    });
  });

  group('settings entries that would open upstream pages', () {
    Future<Map<String, bool>> readFlags(WidgetTester tester) async {
      final Map<String, bool> flags = <String, bool>{};
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            instanceRuntimeConfigProvider.overrideWithValue(_selfHosted),
            fluxerBaseUrlProvider.overrideWithValue(
              InstanceConstants.defaultApiBaseUrl,
            ),
          ],
          child: Consumer(
            builder: (BuildContext context, WidgetRef ref, Widget? child) {
              flags['feedback'] = userSettingsShowGiveFeedbackNav(ref);
              flags['appPrivacy'] = userSettingsShowFluxerAppPrivacyNav(ref);
              flags['labs'] = userSettingsShowJoinFluxerLabsNav(ref);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      return flags;
    }

    testWidgets("are hidden on Party's own self-hosted instance", (
      tester,
    ) async {
      final Map<String, bool> flags = await readFlags(tester);
      expect(flags, <String, bool>{
        'feedback': false,
        'appPrivacy': false,
        'labs': false,
      });
    });
  });
}

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Upstream hosts the client must not send a Party player to.
final RegExp _upstreamHost = RegExp(
  r'(?:[a-z0-9-]+\.)*(?:fluxer\.(?:com|app|gg|dev)|fluxerstatus\.com)',
  caseSensitive: false,
);

/// Files in lib/ that may still name an upstream host in code, with the
/// reason each is kept. A file that stops matching must be removed here, so
/// the list never hides a new link.
const Map<String, String> _allowedLibFiles = <String, String>{
  // (b) Protocol, recognition and refusal: never a page the player is sent to.
  'lib/core/instance/instance_constants.dart':
      'officialInstanceHosts: addresses Party refuses to connect to',
  'lib/core/instance/instance_config_snapshot.dart':
      'official api_public hosts in the well-known protocol',
  'lib/core/deep_links/deep_link_path_policy.dart':
      'recognises upstream links pasted in chat; not an App Link',
  'lib/core/utils/channel_jump_link.dart':
      'recognises upstream message links pasted in chat',
  'lib/features/guilds/utils/invites/invite_link_parser.dart':
      'recognises upstream invite links pasted in chat',
  'lib/features/gifts/utils/gift_code_utils.dart':
      'recognises upstream gift links pasted in chat',
  'lib/features/themes/utils/shared_theme_links.dart':
      'recognises upstream theme links pasted in chat',
  'lib/shared/markdown/fluxer_markdown_adapter.dart':
      'resolves the fluxer: scheme to a path before routing in the app',
  'lib/shared/external_links/first_party_site_link.dart':
      'the Fluxer-owned domains Party warns about before opening',
  'lib/features/auth/data/passkey_relying_party.dart':
      'WebAuthn relying party id for migrated passkeys',
  'lib/core/push/web_push/web_push_relay.dart':
      'Fluxer operates the push relay; its notice names the real operator',
  'lib/features/settings/utils/oauth_authorize_url.dart':
      'API documentation for the protocol Party speaks; Party has none',
  // (b) Shown only on an official Fluxer instance, which Party refuses.
  'lib/core/constants/external_urls.dart':
      'status page; the footer and poller run only on official instances',
  'lib/features/settings/presentation/widgets/privacy/privacy_age_range_unlock.dart':
      'mature-content help; offered only on official instances',
  // (c) Gated off in Party; kept so upstream merges stay small.
  'lib/features/settings/presentation/user_settings_nav.dart':
      'Labs invite; the entry is hidden by PartyLinks.hasLabsCommunity',
  'lib/features/settings/presentation/widgets/premium/store/premium_store_page.dart':
      'premium store; shown only when the instance enables premium',
  'lib/features/settings/presentation/widgets/premium/store/premium_store_marketing.dart':
      'premium store; shown only when the instance enables premium',
  'lib/features/ui/plutonium_upsell/fluxer_plutonium_upsell.dart':
      'premium upsell; shown only when premium commerce is on',
  'lib/core/constants/contact_emails.dart':
      'upstream support address in rare account-limit copy; Party has none',
  'lib/features/shell/utils/splash_quotes.dart':
      'a joke quote on the splash screen, not a link',
};

/// English messages that still say "Fluxer", with the reason. Each names
/// upstream as a third party, or is never shown in Party.
const Map<String, String> _allowedEnglishFluxer = <String, String>{
  'instanceOfficialFluxerUnsupported': 'names the upstream service it refuses',
  'notificationsPushDeliveryRelayLabel': 'the relay is operated by Fluxer',
  'notificationsPushRelaySectionDescription': 'the relay is operated by Fluxer',
  'notificationsPushRelayConsentLabel': 'the relay is operated by Fluxer',
  'pushRelayConsentDescription': 'the relay is operated by Fluxer',
  'advancedCrashReportingSectionDescription':
      'unsure: names the build-time error tracker; Party builds have no key',
  'advancedCrashReportingDescription':
      'unsure: names the build-time error tracker; Party builds have no key',
  'userSettingsNavFluxerAppPrivacyPolicy': 'entry hidden in Party',
  'userSettingsJoinFluxerLabs': 'entry hidden in Party',
  'operatorPassWallReleaseListDescription': 'premium pass; premium is off',
  'operatorPassLabsTitle': 'premium pass; premium is off',
  'operatorPassLabsDescription': 'premium pass; premium is off',
  'userSettingsNavFluxerPlutonium': 'premium; premium is off',
  'premiumCompletePaymentBody': 'premium checkout; premium is off',
  'premiumExistingSubscriptionBody': 'premium checkout; premium is off',
  'premiumClaimAccountToPurchase': 'premium checkout; premium is off',
  'premiumVerifyEmailToPurchase': 'premium checkout; premium is off',
  'storePlutoniumTagFootnote': 'premium store; premium is off',
  'storePlutoniumDonatePrompt': 'premium store; premium is off',
  'storePlutoniumHighlightsLead': 'premium store; premium is off',
  'storePlutoniumAlreadySubscribed': 'premium store; premium is off',
  'storePlutoniumOwnedByOtherAccount': 'premium store; premium is off',
  'matureContentAppLockedBody': 'iPhone and iPad only; Party ships no iOS app',
  'sensitiveContentAppLockedHint': 'iPhone and iPad only',
  'sensitiveContentInstallFromPlayHint': 'official instances only',
  'ageRangeUnderMinimumTitle': 'official instances only',
  'ageRangeUnderMinimumBody': 'official instances only',
  'ageRangeUnderMinimumBodyGoogle': 'official instances only',
  'ageRangeUnlockBody': 'official instances only',
  'ageRangeUnlockBodyGoogle': 'official instances only',
  'ageRangeUnlockUnderAdult': 'official instances only',
  'ageRangeUnlockUnderAdultGoogle': 'official instances only',
  'ageRangeUnlockFailed': 'official instances only',
  'ageRangeUnlockDateOfBirthRequired': 'official instances only',
  'observabilityReportingConsentBody':
      'unsure: names the build-time error tracker; Party builds have no key',
};

Directory _projectRoot() {
  Directory? current = Directory.current;
  while (current != null) {
    if (File('${current.path}/pubspec.yaml').existsSync()) {
      return current;
    }
    current = current.parent;
  }
  throw StateError('pubspec.yaml not found');
}

bool _isGenerated(String path) =>
    path.startsWith('lib/l10n/generated/') ||
    path.endsWith('.g.dart') ||
    path.endsWith('.freezed.dart');

/// Hosts named in a Dart file's code, ignoring whole-line comments (which
/// cite upstream bug reports and send no one anywhere).
Set<String> upstreamHostsInCode(String source) => <String>{
  for (final String line in const LineSplitter().convert(source))
    if (!line.trimLeft().startsWith('//'))
      for (final RegExpMatch match in _upstreamHost.allMatches(line))
        match.group(0)!.toLowerCase(),
};

void main() {
  final Directory root = _projectRoot();

  test('the scan sees hosts in code and skips comment lines', () {
    expect(
      upstreamHostsInCode(
        "const String a = 'https://feedback.fluxer.com';\n"
        '// https://fluxer.app/x\n'
        "  final b = 'fluxerstatus.com';",
      ),
      <String>{'feedback.fluxer.com', 'fluxerstatus.com'},
    );
  });

  test('lib/ names upstream hosts only where the allow-list says why', () {
    final Map<String, Set<String>> found = <String, Set<String>>{};
    for (final FileSystemEntity entity in Directory(
      '${root.path}/lib',
    ).listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) {
        continue;
      }
      final String path = entity.path.substring(root.path.length + 1);
      if (_isGenerated(path)) {
        continue;
      }
      final Set<String> hosts = upstreamHostsInCode(entity.readAsStringSync());
      if (hosts.isNotEmpty) {
        found[path] = hosts;
      }
    }
    final Map<String, Set<String>> unexpected = <String, Set<String>>{
      for (final MapEntry<String, Set<String>> e in found.entries)
        if (!_allowedLibFiles.containsKey(e.key)) e.key: e.value,
    };
    expect(unexpected, isEmpty, reason: 'new upstream links in lib/');
    final List<String> stale = <String>[
      for (final String path in _allowedLibFiles.keys)
        if (!found.containsKey(path)) path,
    ];
    expect(stale, isEmpty, reason: 'remove these from the allow-list');
  });

  group('English strings', () {
    final Map<String, dynamic> arb =
        jsonDecode(
              File('${root.path}/lib/l10n/fluxer_en.arb').readAsStringSync(),
            )
            as Map<String, dynamic>;
    final Map<String, String> messages = <String, String>{
      for (final MapEntry<String, dynamic> e in arb.entries)
        if (!e.key.startsWith('@') && e.value is String)
          e.key: e.value as String,
    };

    test('no message sends the player to an upstream host', () {
      final Map<String, String> withHosts = <String, String>{
        for (final MapEntry<String, String> e in messages.entries)
          if (_upstreamHost.hasMatch(e.value)) e.key: e.value,
      };
      expect(withHosts, isEmpty);
    });

    test('"Fluxer" appears only where upstream is meant or never shown', () {
      final RegExp brand = RegExp(r'\bFluxer\b');
      final Set<String> named = <String>{
        for (final MapEntry<String, String> e in messages.entries)
          if (brand.hasMatch(e.value)) e.key,
      };
      expect(
        named.difference(_allowedEnglishFluxer.keys.toSet()),
        isEmpty,
        reason: 'name the product with {productName} or reword it',
      );
      expect(
        _allowedEnglishFluxer.keys.toSet().difference(named),
        isEmpty,
        reason: 'remove these from the allow-list',
      );
    });
  });

  test('the Android manifest claims no upstream App Links', () {
    // Comments may say what was removed; only elements count.
    final String manifest = File(
      '${root.path}/android/app/src/main/AndroidManifest.xml',
    ).readAsStringSync().replaceAll(RegExp('<!--.*?-->', dotAll: true), '');
    expect(manifest, isNot(contains('autoVerify')));
    expect(_upstreamHost.hasMatch(manifest), isFalse);
    // Party's own scheme still opens the app.
    expect(manifest, contains('android:scheme="party"'));
  });
}

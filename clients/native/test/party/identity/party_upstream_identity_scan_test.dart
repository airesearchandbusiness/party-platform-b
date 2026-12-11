import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Upstream hosts the client must not send a Party player to.
final RegExp _upstreamHost = RegExp(
  r'(?:[a-z0-9-]+\.)*(?:fluxer\.(?:com|app|gg|dev)|fluxerstatus\.com)\b',
  caseSensitive: false,
);

/// An upstream reference as written in code: the host with its scheme or
/// mailbox and its path, so `https://fluxer.com/terms` and `fluxer.com` are
/// different entries.
final RegExp _upstreamReference = RegExp(
  r'(?:https?://|[\w.+-]+@)?(?:[a-z0-9-]+\.)*'
  r'(?:fluxer\.(?:com|app|gg|dev)|fluxerstatus\.com)\b(?::\d+)?(?:/[\w./-]*)?',
  caseSensitive: false,
);

/// Why a lib/ file may name upstream, and exactly which references it may
/// hold. Anything else in the file, a new URL on an allowed host included,
/// fails the scan.
class _Allowed {
  const _Allowed(this.reason, this.references);

  final String reason;
  final Set<String> references;
}

const Set<String> _officialWebHosts = <String>{
  'fluxer.com',
  'canary.fluxer.com',
  'fluxer.app',
  'canary.fluxer.app',
  'web.fluxer.app',
  'web.canary.fluxer.app',
  'web.fluxer.com',
  'web.canary.fluxer.com',
};

/// Files in lib/ that may still name an upstream host in code. A reference
/// that stops appearing must be removed here, so the list never hides a new
/// link.
const Map<String, _Allowed> _allowedLib = <String, _Allowed>{
  // (b) Protocol, recognition and refusal: never a page the player is sent to.
  'lib/core/instance/instance_constants.dart': _Allowed(
    'officialInstanceHosts: addresses Party refuses to connect to',
    _officialWebHosts,
  ),
  'lib/core/instance/instance_config_snapshot.dart': _Allowed(
    'official api_public hosts in the well-known protocol',
    <String>{'fluxer.com', 'canary.fluxer.com'},
  ),
  'lib/core/deep_links/deep_link_path_policy.dart': _Allowed(
    'recognises upstream links pasted in chat; not an App Link',
    <String>{'fluxer.gg', 'fluxer.com', 'fluxer.app', 'canary.fluxer.com'},
  ),
  'lib/core/utils/channel_jump_link.dart': _Allowed(
    'recognises upstream message links pasted in chat',
    _officialWebHosts,
  ),
  'lib/features/guilds/utils/invites/invite_link_parser.dart':
      _Allowed('recognises upstream invite links pasted in chat', <String>{
        'https://fluxer.app/invite',
        'https://canary.fluxer.app/invite',
        'https://web.fluxer.app/invite',
        'https://web.canary.fluxer.app/invite',
        'https://fluxer.gg/invite',
        'https://fluxer.gg',
        'https://fluxer.com/invite',
      }),
  'lib/features/gifts/utils/gift_code_utils.dart':
      _Allowed('recognises upstream gift links pasted in chat', <String>{
        'https://fluxer.app/gift',
        'https://canary.fluxer.app/gift',
        'https://web.fluxer.app/gift',
        'https://web.canary.fluxer.app/gift',
        'https://fluxer.com/gift',
        'https://canary.fluxer.com/gift',
      }),
  'lib/features/themes/utils/shared_theme_links.dart':
      _Allowed('recognises upstream theme links pasted in chat', <String>{
        'https://fluxer.app/theme',
        'https://canary.fluxer.app/theme',
        'https://web.fluxer.app/theme',
        'https://web.canary.fluxer.app/theme',
        'https://fluxer.com/theme',
        'https://canary.fluxer.com/theme',
      }),
  'lib/shared/markdown/fluxer_markdown_adapter.dart': _Allowed(
    'resolves the fluxer: scheme to a path before routing in the app',
    <String>{'https://fluxer.app', 'https://fluxer.app/'},
  ),
  'lib/shared/external_links/first_party_site_link.dart': _Allowed(
    'the Fluxer-owned domains Party warns about before opening',
    <String>{
      'fluxer.com',
      'canary.fluxer.com',
      'fluxer.app',
      'canary.fluxer.app',
    },
  ),
  'lib/features/auth/data/passkey_relying_party.dart': _Allowed(
    'WebAuthn relying party id for migrated passkeys',
    <String>{'fluxer.com'},
  ),
  'lib/core/push/web_push/web_push_relay.dart': _Allowed(
    'Fluxer operates the push relay; its notice names the real operator',
    <String>{'https://push.fluxer.com', 'https://fluxer.com/push-relay'},
  ),
  'lib/features/settings/utils/oauth_authorize_url.dart': _Allowed(
    'API documentation for the protocol Party speaks; Party has none',
    <String>{'https://fluxer.dev', 'fluxer.dev'},
  ),
  // (b) Shown only on an official Fluxer instance, which Party refuses.
  'lib/core/constants/external_urls.dart': _Allowed(
    'status page; the footer and poller run only on official instances',
    <String>{'https://fluxerstatus.com'},
  ),
  'lib/features/settings/presentation/widgets/privacy/privacy_age_range_unlock.dart':
      _Allowed(
        'mature-content help; offered only on official instances',
        <String>{'https://fluxer.com/help/unlock-mature-content'},
      ),
  // (c) Gated off in Party; kept so upstream merges stay small.
  'lib/features/settings/presentation/user_settings_nav.dart': _Allowed(
    'Labs invite; the entry is hidden by PartyLinks.hasLabsCommunity',
    <String>{'https://fluxer.gg/fluxer-labs'},
  ),
  'lib/features/settings/presentation/widgets/premium/store/premium_store_page.dart':
      _Allowed(
        'premium store; shown only when the instance enables premium',
        <String>{'https://fluxer.com/donate'},
      ),
  'lib/features/settings/presentation/widgets/premium/store/premium_store_marketing.dart':
      _Allowed(
        'premium store; shown only when the instance enables premium',
        <String>{'https://fluxer.app/help/visionary'},
      ),
  'lib/features/ui/plutonium_upsell/fluxer_plutonium_upsell.dart': _Allowed(
    'premium upsell; shown only when premium commerce is on',
    <String>{'https://fluxer.app/plutonium'},
  ),
  'lib/core/constants/contact_emails.dart': _Allowed(
    'upstream support address in rare account-limit copy; Party has none',
    <String>{'support@fluxer.com'},
  ),
  'lib/features/shell/utils/splash_quotes.dart': _Allowed(
    'a joke quote on the splash screen, not a link',
    <String>{'irc.fluxer.com:6667'},
  ),
};

/// English messages that still say "Fluxer", with the reason. Each names
/// upstream as a third party, or is never shown in Party.
const Map<String, String> _allowedEnglishFluxer = <String, String>{
  'instanceOfficialFluxerUnsupported': 'names the upstream service it refuses',
  'notificationsPushDeliveryRelayLabel': 'the relay is operated by Fluxer',
  'notificationsPushRelaySectionDescription': 'the relay is operated by Fluxer',
  'notificationsPushRelayConsentLabel': 'the relay is operated by Fluxer',
  'pushRelayConsentDescription': 'the relay is operated by Fluxer',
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
};

/// Keys whose English text Party reworded. No other locale file may carry
/// them: a translation of the old text would win over the new English, so
/// they fall back to English until a person retranslates them
/// (docs/decisions/0001-english-fallback-for-reworded-strings.md). Rewording
/// another key means adding it here and deleting its translations.
const Set<String> _rewordedKeys = <String>{
  'advancedCrashReportingDescription',
  'advancedCrashReportingSectionDescription',
  'appIconAndroidChangeDescription',
  'appLockBiometricReason',
  'appLockRowDescription',
  'appLockRowDescriptionEnabledImmediately',
  'appLockRowDescriptionWithBiometric',
  'appLockSettingDescription',
  'appLockTurnOffConfirmBody',
  'appLockUnlockTitle',
  'assistantFailed',
  'assistantNeedsLogin',
  'assistantNotFound',
  'assistantOkOpened',
  'audioAndVideoExternalProcessorWarning',
  'gatewayOfflineToast',
  'instanceInsecureConnection',
  'instanceOutdatedForClient',
  'instanceRequiresNewerClient',
  'instanceUrlHelper',
  'instanceUrlPlaceholder',
  'notificationsPushDeliveryBackgroundAllowAccessibility',
  'observabilityReportingConsentBody',
  'observabilityReportingConsentSubtitle',
  'resetToDefaultInstance',
};

/// Translations (file:key) that name Fluxer although their English source
/// does not, with the reason. Neither is a Party rewording.
const Map<String, String> _allowedTranslatedFluxer = <String, String>{
  'fluxer_ko.arb:premiumDisclaimerRefund': 'premium checkout; premium is off',
  'fluxer_es_419.arb:reconnectingTitle':
      'renders the upstream "We fluxed up!" pun; the English is the same joke',
};

/// The messages of an ARB file, without its @-metadata.
Map<String, String> _arbMessages(File file) => <String, String>{
  for (final MapEntry<String, dynamic> e
      in (jsonDecode(file.readAsStringSync()) as Map<String, dynamic>).entries)
    if (!e.key.startsWith('@') && e.value is String) e.key: e.value as String,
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

/// [entity]'s path under [root] with `/` separators, whatever the host uses
/// (Windows lists `lib\core\...`), so it matches the allow-list keys.
String _relativePosixPath(Directory root, FileSystemEntity entity) =>
    entity.path.substring(root.path.length + 1).replaceAll(r'\', '/');

bool _isGenerated(String path) =>
    path.startsWith('lib/l10n/generated/') ||
    path.endsWith('.g.dart') ||
    path.endsWith('.freezed.dart');

/// Upstream references in a Dart file's code, ignoring whole-line comments
/// (which cite upstream bug reports and send no one anywhere).
Set<String> upstreamReferencesInCode(String source) => <String>{
  for (final String line in const LineSplitter().convert(source))
    if (!line.trimLeft().startsWith('//'))
      for (final RegExpMatch match in _upstreamReference.allMatches(line))
        match.group(0)!.toLowerCase(),
};

void main() {
  final Directory root = _projectRoot();

  test('the scan sees each reference with its path and skips comments', () {
    expect(
      upstreamReferencesInCode(
        "const String a = 'https://feedback.fluxer.com';\n"
        '// https://fluxer.app/x\n'
        "  final b = 'fluxerstatus.com';\n"
        "const t = 'https://fluxer.com/terms', m = 'support@fluxer.com';\n"
        r"final p = 'https://fluxer.app${uri.path}';",
      ),
      <String>{
        'https://feedback.fluxer.com',
        'fluxerstatus.com',
        'https://fluxer.com/terms',
        'support@fluxer.com',
        'https://fluxer.app',
      },
    );
  });

  test('paths match the allow-list on Windows too', () {
    // The Windows release job runs this scan; Dart lists entries there with
    // backslashes, which matched no allow-list key and skipped no generated
    // file.
    final String path = _relativePosixPath(
      Directory(r'C:\party\clients\native'),
      File(r'C:\party\clients\native\lib\l10n\generated\fluxer_en.dart'),
    );
    expect(path, 'lib/l10n/generated/fluxer_en.dart');
    expect(_isGenerated(path), isTrue);
    expect(
      _relativePosixPath(
        Directory(r'C:\party\clients\native'),
        File(r'C:\party\clients\native\lib\core\instance\x.dart'),
      ),
      'lib/core/instance/x.dart',
    );
  });

  test('the removed links count as new even in an allowed file', () {
    // Each was removed by this change from a file that stays allowed for
    // another reason; putting it back must fail the scan.
    const Map<String, String> removed = <String, String>{
      'lib/core/instance/instance_constants.dart': 'https://fluxer.com/terms',
      'lib/core/constants/external_urls.dart': 'https://fluxer.app/download',
      'lib/features/settings/presentation/user_settings_nav.dart':
          'https://feedback.fluxer.com',
    };
    for (final MapEntry<String, String> e in removed.entries) {
      final Set<String> found = upstreamReferencesInCode("'${e.value}'");
      expect(
        found.difference(_allowedLib[e.key]!.references),
        isNotEmpty,
        reason: e.key,
      );
    }
  });

  test('lib/ names upstream only where the allow-list says why', () {
    final Map<String, Set<String>> found = <String, Set<String>>{};
    for (final FileSystemEntity entity in Directory(
      '${root.path}/lib',
    ).listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) {
        continue;
      }
      final String path = _relativePosixPath(root, entity);
      if (_isGenerated(path)) {
        continue;
      }
      final Set<String> references = upstreamReferencesInCode(
        entity.readAsStringSync(),
      );
      if (references.isNotEmpty) {
        found[path] = references;
      }
    }
    final Map<String, Set<String>> unexpected = <String, Set<String>>{
      for (final MapEntry<String, Set<String>> e in found.entries)
        if (e.value.difference(_allowedLib[e.key]?.references ?? <String>{})
            case final Set<String> extra when extra.isNotEmpty)
          e.key: extra,
    };
    expect(unexpected, isEmpty, reason: 'new upstream links in lib/');
    final Map<String, Set<String>> stale = <String, Set<String>>{
      for (final MapEntry<String, _Allowed> e in _allowedLib.entries)
        if (e.value.references.difference(found[e.key] ?? <String>{})
            case final Set<String> gone when gone.isNotEmpty)
          e.key: gone,
    };
    expect(stale, isEmpty, reason: 'remove these from the allow-list');
    for (final _Allowed allowed in _allowedLib.values) {
      expect(allowed.reason, isNotEmpty);
    }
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

  group('Translated and regional strings', () {
    final Map<String, String> english = _arbMessages(
      File('${root.path}/lib/l10n/fluxer_en.arb'),
    );
    final Map<String, Map<String, String>> locales =
        <String, Map<String, String>>{
          for (final FileSystemEntity entity in Directory(
            '${root.path}/lib/l10n',
          ).listSync())
            if (entity is File &&
                entity.path.endsWith('.arb') &&
                entity.uri.pathSegments.last != 'fluxer_en.arb')
              entity.uri.pathSegments.last: _arbMessages(entity),
        };

    test('the scan sees every locale file', () {
      expect(locales, contains('fluxer_en_US.arb'));
      expect(locales, contains('fluxer_en_GB.arb'));
      expect(locales, contains('fluxer_de.arb'));
    });

    // A translation is stale when its English source was reworded away from
    // Fluxer but the translation still names Fluxer or one of its hosts:
    // gen-l10n uses a translation whenever one exists, so the old text wins.
    test('no locale keeps Fluxer where the English no longer has it', () {
      final RegExp brand = RegExp('fluxer', caseSensitive: false);
      final Set<String> stale = <String>{
        for (final MapEntry<String, Map<String, String>> locale
            in locales.entries)
          for (final MapEntry<String, String> e in locale.value.entries)
            if (english[e.key] case final String source
                when !brand.hasMatch(source) && brand.hasMatch(e.value))
              '${locale.key}:${e.key}',
      };
      expect(
        stale.difference(_allowedTranslatedFluxer.keys.toSet()),
        isEmpty,
        reason:
            'delete the stale translation so the English text is used '
            'until it is retranslated',
      );
      expect(
        _allowedTranslatedFluxer.keys.toSet().difference(stale),
        isEmpty,
        reason: 'remove these from the allow-list',
      );
    });

    test('no locale keeps a translation of a reworded key', () {
      expect(english.keys, containsAll(_rewordedKeys));
      final Set<String> stale = <String>{
        for (final MapEntry<String, Map<String, String>> locale
            in locales.entries)
          for (final String key in locale.value.keys)
            if (_rewordedKeys.contains(key)) '${locale.key}:$key',
      };
      expect(
        stale,
        isEmpty,
        reason:
            'delete the stale translation so the English text is used '
            'until a person retranslates it',
      );
    });

    test('no locale hard-codes a name where the English uses productName', () {
      final Set<String> missing = <String>{
        for (final MapEntry<String, Map<String, String>> locale
            in locales.entries)
          for (final MapEntry<String, String> e in locale.value.entries)
            if (english[e.key] case final String source
                when source.contains('{productName}') &&
                    !e.value.contains('{productName}'))
              '${locale.key}:${e.key}',
      };
      expect(missing, isEmpty);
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

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/compact_header/compact_header_settings.dart';
import 'package:fluxer_app/party/narrow_shell/narrow_shell_section.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';

import '../../helpers/test_l10n.dart';

void main() {
  test('the setting is device-local, new, and on by default', () {
    expect(kPartyCompactHeader.name, 'party_compact_header');
    expect(kPartyCompactHeader.defaultValue, isTrue);
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    expect(container.read(partySettingProvider(kPartyCompactHeader)), isTrue);
  });

  test('the section sits right after the narrow window section', () {
    final int narrow = partyGamingSettingsRegistry.indexOf(
      kNarrowShellSettingsEntry,
    );
    expect(narrow, greaterThanOrEqualTo(0));
    expect(
      partyGamingSettingsRegistry.indexOf(kCompactHeaderSettingsEntry),
      narrow + 1,
    );
    expect(
      partyGamingSettingsRegistry.where(
        (PartySettingsEntry e) => e.id == 'party-compact-header',
      ),
      hasLength(1),
    );
  });

  test('desktop only, with its one setting', () {
    expect(kCompactHeaderSettingsEntry.platforms, <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
    });
    expect(kCompactHeaderSettingsEntry.settings, <PartySetting<Object?>>[
      kPartyCompactHeader,
    ]);
  });

  test('search terms find it', () {
    final List<String> terms = <String>[
      kCompactHeaderSettingsEntry.title(testL10n, 'Party'),
      kCompactHeaderSettingsEntry.description!(testL10n, 'Party'),
      for (final PartySettingsText term
          in kCompactHeaderSettingsEntry.searchTerms)
        term(testL10n, 'Party'),
    ];
    expect(terms, contains('Channel header'));
    expect(terms, contains('Fold header buttons into a menu'));
    expect(
      terms.any((String t) => t.toLowerCase().contains('more menu')),
      isTrue,
    );
  });
}

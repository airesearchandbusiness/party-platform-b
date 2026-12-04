import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search_index.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Settings-search entries for the Gaming page: one for the page itself and
/// one per section visible on this platform. A section hit scrolls to that
/// section. Empty when the page has nothing to show.
List<UserSettingsSearchDescriptor> partyGamingSettingsSearchDescriptors() {
  final List<PartySettingsEntry> entries = visiblePartyGamingSettingsEntries();
  if (entries.isEmpty) {
    return const <UserSettingsSearchDescriptor>[];
  }
  return <UserSettingsSearchDescriptor>[
    UserSettingsSearchDescriptor(
      id: 'party:page',
      section: UserSettingsSection.partyGaming,
      label: (FluxerLocalizations l10n, {required String productName}) =>
          l10n.partySettingsNavGaming,
      keywords: <UserSettingsSearchLabel>[
        (FluxerLocalizations l10n, {required String productName}) =>
            l10n.partySettingsGamingSearchKeywords,
      ],
    ),
    for (final PartySettingsEntry entry in entries)
      UserSettingsSearchDescriptor(
        id: 'party:${entry.id}',
        section: UserSettingsSection.partyGaming,
        fieldId: entry.id,
        label: _label(entry.title),
        keywords: <UserSettingsSearchLabel>[
          for (final PartySettingsText term in entry.searchTerms) _label(term),
        ],
        description: switch (entry.description) {
          final PartySettingsText description => _label(description),
          null => null,
        },
      ),
  ];
}

UserSettingsSearchLabel _label(PartySettingsText text) =>
    (FluxerLocalizations l10n, {required String productName}) =>
        text(l10n, productName);

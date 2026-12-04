import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_nav.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_nav_l10n.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';

import '../../helpers/test_l10n.dart';
import 'support/example_gaming_sections.dart';

List<UserSettingsSection?> _desktopSections() => <UserSettingsSection?>[
  for (final UserSettingsDesktopNavEntry entry in buildUserSettingsDesktopNav(
    showBilling: false,
    showGiveFeedback: false,
    showHelp: false,
    showJoinFluxerLabs: false,
    isTouchPrimary: false,
  ))
    entry.section,
];

List<FluxerSettingsNavItem> _mobileItems({
  void Function(UserSettingsSection section)? onOpenSection,
}) => <FluxerSettingsNavItem>[
  for (final FluxerSettingsNavGroup group in buildUserSettingsMobileNavGroups(
    l10n: testL10n,
    onOpenSection: onOpenSection ?? (_) {},
    onOpenAppLogs: () {},
    showAppLogs: false,
    onOpenWhatsNew: () {},
    onJoinFluxerLabs: () {},
    onGiveFeedback: () {},
    onOpenHelp: () {},
    onLogout: () {},
    showBilling: false,
    showGiveFeedback: false,
    showHelp: false,
    showJoinFluxerLabs: false,
    isTouchPrimary: true,
  ))
    ...group.items,
];

List<UserSettingsSearchHit> _search(String query) => searchVisibleUserSettings(
  l10n: testL10n,
  query: query,
  showBilling: false,
  isTouchPrimary: false,
);

Iterable<UserSettingsSearchHit> _gamingHits(String query) =>
    _search(query).where(
      (UserSettingsSearchHit hit) =>
          hit.section == UserSettingsSection.partyGaming,
    );

void main() {
  group('shipped registry', () {
    test('ids and storage names follow the Party conventions', () {
      final Set<String> ids = <String>{};
      final Set<String> names = <String>{};
      for (final PartySettingsEntry entry in partyGamingSettingsRegistry) {
        expect(entry.id, startsWith('party-'));
        expect(ids.add(entry.id), isTrue, reason: 'duplicate ${entry.id}');
        expect(entry.platforms, isNotEmpty, reason: entry.id);
        for (final String name in entry.settings.map((s) => s.name)) {
          expect(name, startsWith('party_'));
          expect(names.add(name), isTrue, reason: 'duplicate $name');
        }
      }
    });
  });

  group('with nothing registered', () {
    setUp(
      () => useExampleGamingSections(entries: const <PartySettingsEntry>[]),
    );

    test('the page is unavailable and left out of nav and search', () {
      expect(isPartyGamingSettingsAvailable, isFalse);
      expect(
        _desktopSections(),
        isNot(contains(UserSettingsSection.partyGaming)),
      );
      expect(
        _mobileItems().map((FluxerSettingsNavItem item) => item.label),
        isNot(contains(testL10n.partySettingsNavGaming)),
      );
      expect(_gamingHits('gaming'), isEmpty);
    });
  });

  group('with only a section for the other platform', () {
    setUp(
      () => useExampleGamingSections(
        entries: const <PartySettingsEntry>[kExampleMobileSection],
      ),
    );

    test('the page stays hidden on desktop', () {
      expect(isPartyGamingSettingsAvailable, isFalse);
      expect(
        _desktopSections(),
        isNot(contains(UserSettingsSection.partyGaming)),
      );
      expect(_gamingHits('gaming'), isEmpty);
    });
  });

  group('with only a section whose feature this device lacks', () {
    setUp(
      () => useExampleGamingSections(
        entries: const <PartySettingsEntry>[kExampleUnavailableSection],
      ),
    );

    test('the page is left out of nav and search', () {
      expect(isPartyGamingSettingsAvailable, isFalse);
      expect(visiblePartyGamingSettingsEntries(), isEmpty);
      expect(
        _desktopSections(),
        isNot(contains(UserSettingsSection.partyGaming)),
      );
      expect(
        _mobileItems().map((FluxerSettingsNavItem item) => item.label),
        isNot(contains(testL10n.partySettingsNavGaming)),
      );
      expect(_gamingHits('gaming'), isEmpty);
      expect(_gamingHits('missing feature'), isEmpty);
    });
  });

  group('with an unavailable section next to available ones', () {
    setUp(
      () => useExampleGamingSections(
        entries: const <PartySettingsEntry>[
          kExampleOverlaySection,
          kExampleUnavailableSection,
        ],
      ),
    );

    test('search leaves out the unavailable section', () {
      expect(visiblePartyGamingSettingsEntries(), <PartySettingsEntry>[
        kExampleOverlaySection,
      ]);
      expect(_gamingHits('overlay'), isNotEmpty);
      expect(
        _gamingHits('example').map((UserSettingsSearchHit hit) => hit.label),
        isNot(contains(kExampleUnavailableTitle)),
      );
    });
  });

  group('with example sections', () {
    setUp(useExampleGamingSections);

    test('desktop nav lists Gaming right after Audio & Video', () {
      final List<UserSettingsSection?> sections = _desktopSections();
      expect(
        sections.indexOf(UserSettingsSection.partyGaming),
        sections.indexOf(UserSettingsSection.audioAndVideo) + 1,
      );
      expect(
        iconForUserSettingsSection(
          UserSettingsSection.partyGaming,
          showBilling: false,
          showGiveFeedback: false,
          showJoinFluxerLabs: false,
          isTouchPrimary: false,
        ),
        kPartyGamingSettingsIcon,
      );
      expect(
        userSettingsSectionLabel(testL10n, UserSettingsSection.partyGaming),
        'Gaming',
      );
    });

    test('mobile nav lists Gaming after Audio & Video and opens it', () {
      final List<UserSettingsSection> opened = <UserSettingsSection>[];
      final List<FluxerSettingsNavItem> items = _mobileItems(
        onOpenSection: opened.add,
      );
      final List<String> labels = <String>[
        for (final FluxerSettingsNavItem item in items) item.label,
      ];
      final int gaming = labels.indexOf(testL10n.partySettingsNavGaming);
      expect(gaming, labels.indexOf(testL10n.userSettingsNavAudioAndVideo) + 1);
      expect(items[gaming].icon, kPartyGamingSettingsIcon);

      items[gaming].onTap();
      expect(opened, <UserSettingsSection>[UserSettingsSection.partyGaming]);
    });

    test('search finds the page by name and by gaming words', () {
      for (final String query in <String>['gaming', 'game', 'gamer']) {
        expect(
          _gamingHits(query).map((UserSettingsSearchHit hit) => hit.label),
          contains(testL10n.partySettingsNavGaming),
          reason: query,
        );
      }
    });

    test('search finds a section by title and search term and scrolls to '
        'it', () {
      for (final String query in <String>['example overlay', 'crosshair']) {
        final UserSettingsSearchHit hit = _gamingHits(query).firstWhere(
          (UserSettingsSearchHit hit) => hit.label == kExampleSectionTitle,
        );
        expect(hit.fieldId, kExampleOverlaySection.id, reason: query);
      }
    });

    test('search leaves out sections for the other platform', () {
      expect(
        _gamingHits('example').map((UserSettingsSearchHit hit) => hit.label),
        allOf(
          contains(kExampleDesktopTitle),
          isNot(contains(kExampleMobileTitle)),
        ),
      );
    });
  });

  group('on Android', () {
    setUp(
      () => useExampleGamingSections(platform: PartySettingsPlatform.mobile),
    );

    test('only shared and phone sections are visible', () {
      expect(visiblePartyGamingSettingsEntries(), <PartySettingsEntry>[
        kExampleOverlaySection,
        kExampleMobileSection,
      ]);
      expect(
        _gamingHits('example').map((UserSettingsSearchHit hit) => hit.label),
        allOf(
          contains(kExampleMobileTitle),
          isNot(contains(kExampleDesktopTitle)),
        ),
      );
    });
  });
}

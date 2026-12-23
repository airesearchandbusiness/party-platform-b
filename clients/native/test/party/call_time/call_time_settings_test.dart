import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/call_time/break_stretch.dart';
import 'package:fluxer_app/party/call_time/call_time_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';

const Size _kDesktopSize = Size(1400, 1200);

void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('registered on every platform with both settings', () {
    expect(partyGamingSettingsRegistry, contains(kCallTimeSettingsEntry));
    expect(kCallTimeSettingsEntry.id, 'party-call-time');
    expect(kCallTimeSettingsEntry.platforms, kAllPartySettingsPlatforms);
    expect(kCallTimeSettingsEntry.settings, <PartySetting<Object?>>[
      kCallTimeShown,
      kBreakReminder,
    ]);
    expect(kCallTimeShown.name, 'party_call_time_shown');
    expect(kCallTimeShown.defaultValue, isTrue);
    expect(kBreakReminder.name, 'party_break_reminder');
    expect(kBreakReminder.defaultValue, BreakReminderChoice.off);
  });

  test('a stored value this version does not know reads as Off', () {
    expect(kBreakReminder.decode('fourHours'), isNull);
    expect(kBreakReminder.decode(7), isNull);
    // The stored names; renaming one would lose a player's choice.
    expect(BreakReminderChoice.values.map(kBreakReminder.encode), <String>[
      'off',
      'oneHour',
      'ninetyMinutes',
      'twoHours',
      'threeHours',
    ]);
  });

  for (final String query in <String>[
    'timer',
    'break',
    'reminder',
    'full-screen games',
  ]) {
    test('settings search finds the section by "$query"', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      debugPartySettingsPlatformOverride = PartySettingsPlatform.desktop;
      addTearDown(() => debugPartySettingsPlatformOverride = null);
      expect(
        searchVisibleUserSettings(
          l10n: testL10n,
          query: query,
          showBilling: false,
          isTouchPrimary: false,
        ).any(
          (UserSettingsSearchHit hit) =>
              hit.section == UserSettingsSection.partyGaming &&
              hit.fieldId == kCallTimeSettingsEntry.id,
        ),
        isTrue,
      );
    });
  }

  testWidgets('both rows show, work, persist and reset', (
    WidgetTester tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    tester.view
      ..physicalSize = _kDesktopSize
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kCallTimeSettingsEntry],
    );
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          inputModalityOverride(touch: false),
        ],
        child: Builder(
          builder: (BuildContext context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(size: _kDesktopSize),
            child: const Scaffold(body: PartyGamingSettingsPage()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final ProviderContainer c = ProviderScope.containerOf(
      tester.element(find.byType(PartyGamingSettingsPage)),
    );
    final Finder toggle = find.byType(FluxerSettingsSwitchItem);
    final Finder select = find.byType(
      FluxerSettingsCompactSelectRow<BreakReminderChoice>,
    );

    expect(find.text(testL10n.partyCallTimeSectionTitle), findsWidgets);
    expect(
      tester.widget<FluxerSettingsSwitchItem>(toggle).label,
      "Show how long I've been in the call",
    );
    expect(tester.widget<FluxerSettingsSwitchItem>(toggle).value, isTrue);
    final FluxerSettingsCompactSelectRow<BreakReminderChoice> row = tester
        .widget(select);
    expect(row.label, 'Suggest a break after');
    expect(row.value, BreakReminderChoice.off);
    // It explains the break row only, so it must not head the section.
    expect(row.description, startsWith('Counts time in calls'));
    expect(kCallTimeSettingsEntry.description, isNull);
    expect(find.text(row.description!), findsOneWidget);
    expect(
      <String>[
        for (final FluxerSelectItem<BreakReminderChoice> item in row.items)
          item.label,
      ],
      <String>['Off', '1 hour', '1.5 hours', '2 hours', '3 hours'],
    );

    await tester.tap(toggle);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Off'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2 hours').last);
    await tester.pumpAndSettle();
    expect(
      kCallTimeShown.readFrom(c.read(localSettingsStoreProvider)),
      isFalse,
    );
    expect(
      kBreakReminder.readFrom(c.read(localSettingsStoreProvider)),
      BreakReminderChoice.twoHours,
    );

    resetPartySettings(c.read, kCallTimeSettingsEntry.settings);
    await tester.pumpAndSettle();
    expect(tester.widget<FluxerSettingsSwitchItem>(toggle).value, isTrue);
    expect(
      c.read(partySettingProvider(kBreakReminder)),
      BreakReminderChoice.off,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    debugDefaultTargetPlatformOverride = null;
  });
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/narrow_shell/channel_panel_state.dart';
import 'package:fluxer_app/party/narrow_shell/narrow_shell_section.dart';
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
import 'support/narrow_shell_fakes.dart';

const Size _kDesktopSize = Size(1400, 1200);

void main() {
  test('the section is registered for the desktop only', () {
    expect(partyGamingSettingsRegistry, contains(kNarrowShellSettingsEntry));
    expect(kNarrowShellSettingsEntry.id, 'party-side-window');
    expect(kNarrowShellSettingsEntry.platforms, <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
    });
    expect(kNarrowShellSettingsEntry.settings, <PartySetting<Object?>>[
      kPartyChannelPanelHidden,
    ]);
    expect(kNarrowShellSettingsEntry.title(testL10n, 'Party'), 'Narrow window');
    expect(
      kNarrowShellSettingsEntry.description?.call(testL10n, 'Party'),
      testL10n.partySideWindowSectionDescription,
    );

    debugPartySettingsPlatformOverride = PartySettingsPlatform.mobile;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    expect(
      visiblePartyGamingSettingsEntries(),
      isNot(contains(kNarrowShellSettingsEntry)),
    );
  });

  test('the help text names the bound shortcut, or the button', () {
    expect(
      partySideWindowHideHint(testL10n, r'Ctrl+\'),
      r'Folds communities and channels into a drawer. Ctrl+\ shows them.',
    );
    expect(
      partySideWindowHideHint(testL10n, null),
      testL10n.partySideWindowHideHintNoKey,
    );
  });

  testWidgets('the switch hides the channel list', (WidgetTester tester) async {
    tester.view
      ..physicalSize = _kDesktopSize
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kNarrowShellSettingsEntry],
    );
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          inputModalityOverride(touch: false),
          ...narrowShellOverrides(),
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

    expect(find.text(testL10n.partySideWindowHideLabel), findsOneWidget);
    expect(
      find.text(testL10n.partySideWindowHideHint(r'Ctrl+\')),
      findsOneWidget,
    );
    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kPartyChannelPanelHidden)), isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}

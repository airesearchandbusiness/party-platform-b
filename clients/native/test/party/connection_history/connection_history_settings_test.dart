import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/connection_history/connection_history_dialog.dart';
import 'package:fluxer_app/party/connection_history/connection_history_setting.dart';
import 'package:fluxer_app/party/connection_history/connection_history_settings.dart';
import 'package:fluxer_app/party/link_quality/link_quality_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';

const Size _kDesktopSize = Size(1400, 1200);

void main() {
  test('is registered on every platform after the connection quality', () {
    final int index = partyGamingSettingsRegistry.indexOf(
      kConnectionHistorySettingsEntry,
    );
    expect(
      partyGamingSettingsRegistry[index - 1],
      same(kLinkQualitySettingsEntry),
    );
    expect(kConnectionHistorySettingsEntry.id, 'party-connection-history');
    expect(
      kConnectionHistorySettingsEntry.platforms,
      kAllPartySettingsPlatforms,
    );
    expect(kConnectionHistorySettingsEntry.settings, <PartySetting<Object?>>[
      kPartyConnectionHistory,
    ]);
    expect(kPartyConnectionHistory.name, 'party_connection_history');
    expect(kPartyConnectionHistory.defaultValue, isTrue);
    expect(
      <String>[
        for (final PartySettingsText term
            in kConnectionHistorySettingsEntry.searchTerms)
          term(testL10n, 'Party'),
      ],
      containsAll(<String>[
        'History',
        'Lag',
        'Ping',
        'Packet loss',
        'Breaking up',
      ]),
    );
  });

  test('the switch tells its cost and that switching off erases', () {
    final String text = testL10n.partyConnectionHistorySwitchDescription;
    expect(text, contains('every 2 seconds'));
    expect(text, contains('whole call'));
    expect(text, contains('erases'));
  });

  testWidgets('switches off, and its button opens the history', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kConnectionHistorySettingsEntry],
    );
    tester.view
      ..physicalSize = _kDesktopSize
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: <Override>[inputModalityOverride(touch: false)],
        child: Builder(
          builder: (BuildContext context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(size: _kDesktopSize),
            child: const Scaffold(body: PartyGamingSettingsPage()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(PartyGamingSettingsPage)),
    );
    final Finder row = find.widgetWithText(
      FluxerSettingsSwitchItem,
      testL10n.partyConnectionHistorySwitchLabel,
    );
    expect(tester.widget<FluxerSettingsSwitchItem>(row).value, isTrue);
    await tester.tap(row);
    await tester.pumpAndSettle();
    expect(
      container.read(partySettingProvider(kPartyConnectionHistory)),
      false,
    );

    // Off, the button is still there and the dialog says why it is empty.
    await tester.tap(find.text(testL10n.partyConnectionHistoryOpen));
    await tester.pumpAndSettle();
    expect(find.byType(ConnectionHistoryView), findsOneWidget);
    expect(find.text(testL10n.partyConnectionHistoryOff), findsOneWidget);
  });
}

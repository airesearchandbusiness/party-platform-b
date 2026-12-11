import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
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
  test('the section is registered on every platform with its one setting', () {
    expect(partyGamingSettingsRegistry, contains(kLinkQualitySettingsEntry));
    expect(kLinkQualitySettingsEntry.id, 'party-link-quality');
    expect(kLinkQualitySettingsEntry.platforms, kAllPartySettingsPlatforms);
    expect(kLinkQualitySettingsEntry.settings, <PartySetting<Object?>>[
      kPartyMeasuredLinkQuality,
    ]);
    expect(kPartyMeasuredLinkQuality.name, 'party_measured_link_quality');
    expect(kPartyMeasuredLinkQuality.defaultValue, isTrue);
    final List<String> terms = <String>[
      for (final PartySettingsText term
          in kLinkQualitySettingsEntry.searchTerms)
        term(testL10n, 'Party'),
    ];
    expect(
      terms,
      containsAll(<String>[
        'Connection',
        'Ping',
        'Latency',
        'Packet loss',
        'Jitter',
      ]),
    );
  });

  testWidgets('appears on the Gaming page and switches off', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kLinkQualitySettingsEntry],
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
    final ProviderContainer c = ProviderScope.containerOf(
      tester.element(find.byType(PartyGamingSettingsPage)),
    );

    expect(find.text(testL10n.partyLinkQualitySectionTitle), findsWidgets);
    final Finder row = find.widgetWithText(
      FluxerSettingsSwitchItem,
      testL10n.partyLinkQualitySwitchLabel,
    );
    expect(row, findsOneWidget);
    expect(tester.widget<FluxerSettingsSwitchItem>(row).value, isTrue);

    await tester.tap(row);
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kPartyMeasuredLinkQuality)), isFalse);
  });
}

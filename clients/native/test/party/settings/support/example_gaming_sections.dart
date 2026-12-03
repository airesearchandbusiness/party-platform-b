import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

// Test-only sections for the Gaming page. Real sections use ARB strings;
// these use literals so nothing test-only reaches the shipped catalogue.

enum ExampleOverlayCorner { topLeft, topRight, bottomRight }

const PartyBoolSetting kExampleOverlayEnabled = PartyBoolSetting(
  'party_example_overlay_enabled',
  defaultValue: true,
);
const PartyEnumSetting<ExampleOverlayCorner> kExampleOverlayCorner =
    PartyEnumSetting<ExampleOverlayCorner>(
      'party_example_overlay_corner',
      values: ExampleOverlayCorner.values,
      defaultValue: ExampleOverlayCorner.topRight,
    );
const PartyIntSetting kExampleOverlayOpacity = PartyIntSetting(
  'party_example_overlay_opacity',
  defaultValue: 80,
  min: 50,
  max: 100,
);
const PartyBoolSetting kExampleDesktopOnly = PartyBoolSetting(
  'party_example_desktop_only',
  defaultValue: false,
);
const PartyBoolSetting kExampleMobileOnly = PartyBoolSetting(
  'party_example_mobile_only',
  defaultValue: false,
);
const PartyBoolSetting kExampleEmptyOwned = PartyBoolSetting(
  'party_example_empty_owned',
  defaultValue: false,
);
const PartyBoolSetting kExampleUnavailableOwned = PartyBoolSetting(
  'party_example_unavailable_owned',
  defaultValue: false,
);

const String kExampleSectionTitle = 'Example overlay';
const String kExampleSectionDescription = 'Shown on top of your game.';
const String kExampleSwitchLabel = 'Show the overlay';
const String kExampleChoiceLabel = 'Overlay corner';
const String kExampleSliderLabel = 'Overlay opacity';
const String kExampleSearchTerm = 'crosshair';
const String kExampleDesktopTitle = 'Example desktop only';
const String kExampleMobileTitle = 'Example phone only';
const String kExampleUnavailableTitle = 'Example missing feature';
const String kExampleUnlistedTitle = 'Example unlisted setting';

String _title(FluxerLocalizations l10n, String productName) =>
    kExampleSectionTitle;
String _description(FluxerLocalizations l10n, String productName) =>
    kExampleSectionDescription;
String _searchTerm(FluxerLocalizations l10n, String productName) =>
    kExampleSearchTerm;
String _desktopTitle(FluxerLocalizations l10n, String productName) =>
    kExampleDesktopTitle;
String _mobileTitle(FluxerLocalizations l10n, String productName) =>
    kExampleMobileTitle;
String _unavailableTitle(FluxerLocalizations l10n, String productName) =>
    kExampleUnavailableTitle;
String _unlistedTitle(FluxerLocalizations l10n, String productName) =>
    kExampleUnlistedTitle;

bool _never() => false;

String _percent(int value) => '$value%';

List<Widget> _overlayRows(BuildContext context, WidgetRef ref) => <Widget>[
  const PartySwitchSetting(
    setting: kExampleOverlayEnabled,
    label: kExampleSwitchLabel,
  ),
  const PartyChoiceSetting<ExampleOverlayCorner>(
    setting: kExampleOverlayCorner,
    label: kExampleChoiceLabel,
    options: <FluxerRadioItem<ExampleOverlayCorner>>[
      FluxerRadioItem<ExampleOverlayCorner>(
        value: ExampleOverlayCorner.topLeft,
        label: 'Top left',
      ),
      FluxerRadioItem<ExampleOverlayCorner>(
        value: ExampleOverlayCorner.topRight,
        label: 'Top right',
      ),
      FluxerRadioItem<ExampleOverlayCorner>(
        value: ExampleOverlayCorner.bottomRight,
        label: 'Bottom right',
      ),
    ],
  ),
  const PartySliderSetting<int>(
    setting: kExampleOverlayOpacity,
    label: kExampleSliderLabel,
    formatValue: _percent,
    step: 10,
  ),
];

List<Widget> _desktopRows(BuildContext context, WidgetRef ref) => <Widget>[
  const PartySwitchSetting(
    setting: kExampleDesktopOnly,
    label: 'Desktop switch',
  ),
];

List<Widget> _mobileRows(BuildContext context, WidgetRef ref) => <Widget>[
  const PartySwitchSetting(setting: kExampleMobileOnly, label: 'Phone switch'),
];

List<Widget> _noRows(BuildContext context, WidgetRef ref) => const <Widget>[];

List<Widget> _unavailableRows(BuildContext context, WidgetRef ref) => <Widget>[
  const PartySwitchSetting(
    setting: kExampleUnavailableOwned,
    label: 'Unavailable switch',
  ),
];

List<Widget> _unlistedRows(BuildContext context, WidgetRef ref) => <Widget>[
  const PartySwitchSetting(setting: kExampleDesktopOnly, label: 'Unlisted'),
];

const PartySettingsEntry kExampleOverlaySection = PartySettingsEntry(
  id: 'party-example-overlay',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[_searchTerm],
  settings: <PartySetting<Object?>>[
    kExampleOverlayEnabled,
    kExampleOverlayCorner,
    kExampleOverlayOpacity,
  ],
  builder: _overlayRows,
);

const PartySettingsEntry kExampleDesktopSection = PartySettingsEntry(
  id: 'party-example-desktop',
  title: _desktopTitle,
  settings: <PartySetting<Object?>>[kExampleDesktopOnly],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  builder: _desktopRows,
);

const PartySettingsEntry kExampleMobileSection = PartySettingsEntry(
  id: 'party-example-mobile',
  title: _mobileTitle,
  settings: <PartySetting<Object?>>[kExampleMobileOnly],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.mobile},
  builder: _mobileRows,
);

/// A section whose builder returns no rows this build, and which owns a
/// setting (for the reset tests).
const PartySettingsEntry kExampleEmptySection = PartySettingsEntry(
  id: 'party-example-empty',
  title: _title,
  settings: <PartySetting<Object?>>[kExampleEmptyOwned],
  builder: _noRows,
);

/// A section whose feature this device lacks, hidden through isAvailable.
const PartySettingsEntry kExampleUnavailableSection = PartySettingsEntry(
  id: 'party-example-unavailable',
  title: _unavailableTitle,
  settings: <PartySetting<Object?>>[kExampleUnavailableOwned],
  isAvailable: _never,
  builder: _unavailableRows,
);

/// A section that shows a setting without listing it, which the rows' debug
/// check must catch.
const PartySettingsEntry kExampleUnlistedSection = PartySettingsEntry(
  id: 'party-example-unlisted',
  title: _unlistedTitle,
  settings: <PartySetting<Object?>>[],
  builder: _unlistedRows,
);

const List<PartySettingsEntry> kExampleGamingSections = <PartySettingsEntry>[
  kExampleOverlaySection,
  kExampleDesktopSection,
  kExampleMobileSection,
];

/// Uses [entries] as the Gaming registry and [platform] as the platform for
/// the rest of the current test.
void useExampleGamingSections({
  List<PartySettingsEntry> entries = kExampleGamingSections,
  PartySettingsPlatform platform = PartySettingsPlatform.desktop,
}) {
  debugPartyGamingSettingsOverride = entries;
  debugPartySettingsPlatformOverride = platform;
  addTearDown(() {
    debugPartyGamingSettingsOverride = null;
    debugPartySettingsPlatformOverride = null;
  });
}

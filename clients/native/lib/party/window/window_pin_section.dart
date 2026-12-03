import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/window/always_on_top.dart';

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyWindowPinSectionTitle;
String _switchLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyWindowPinSwitchLabel(productName);
String _switchDescription(FluxerLocalizations l10n, String productName) =>
    l10n.partyWindowPinSwitchDescription;

/// The rows of the Window section: one switch, the same setting as the
/// title bar's pin button (which is absent with the system title bar).
List<Widget> windowPinSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String productName = ref.watch(
    instanceRuntimeConfigProvider.select((config) => config.productName),
  );
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyAlwaysOnTop,
      label: l10n.partyWindowPinSwitchLabel(productName),
      description: l10n.partyWindowPinSwitchDescription,
    ),
  ];
}

/// The Window section of the Gaming settings page (desktop: Windows, Linux
/// and macOS).
const PartySettingsEntry kWindowPinSettingsEntry = PartySettingsEntry(
  id: 'party-window-pin',
  title: _title,
  searchTerms: <PartySettingsText>[_switchLabel, _switchDescription],
  settings: <PartySetting<Object?>>[kPartyAlwaysOnTop],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  builder: windowPinSettingsRows,
);

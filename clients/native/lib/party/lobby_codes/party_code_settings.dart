import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Device-local: show a copy chip under messages with a lobby code or a
/// server address. The key that copies the latest code does not depend on
/// it: a key does nothing until it is pressed.
const PartyBoolSetting kPartyCodeChips = PartyBoolSetting(
  'party_lobby_codes',
  defaultValue: true,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyLobbyCodesSectionTitle;
String _switchLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyLobbyCodesSwitchLabel;
String _switchDescription(FluxerLocalizations l10n, String productName) =>
    l10n.partyLobbyCodesSwitchDescription(productName);
String _keywords(FluxerLocalizations l10n, String productName) =>
    l10n.partyLobbyCodesKeywords;

/// The rows of the "Lobby codes and server addresses" section: one switch.
List<Widget> partyCodeSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String productName = ref.watch(
    instanceRuntimeConfigProvider.select((config) => config.productName),
  );
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyCodeChips,
      label: l10n.partyLobbyCodesSwitchLabel,
      description: l10n.partyLobbyCodesSwitchDescription(productName),
    ),
  ];
}

/// The "Lobby codes and server addresses" section of the Gaming settings
/// page (every platform).
const PartySettingsEntry kPartyCodeSettingsEntry = PartySettingsEntry(
  id: 'party-lobby-codes',
  title: _title,
  searchTerms: <PartySettingsText>[_switchLabel, _switchDescription, _keywords],
  settings: <PartySetting<Object?>>[kPartyCodeChips],
  builder: partyCodeSettingsRows,
);

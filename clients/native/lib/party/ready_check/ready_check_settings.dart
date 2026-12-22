import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Show the bar for ready checks started by other people in the call. On by
/// default; a new key, so nothing to migrate. Starting one works either way.
const PartyBoolSetting kPartyReadyChecks = PartyBoolSetting(
  'party_ready_checks',
  defaultValue: true,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyReadyCheckSettingsTitle;
String _label(FluxerLocalizations l10n, String productName) =>
    l10n.partyReadyCheckSettingsLabel;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyReadyCheckSettingsDescription;
String _searchWords(FluxerLocalizations l10n, String productName) =>
    l10n.partyReadyCheckSearchKeywords;

List<Widget> _rows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyReadyChecks,
      label: l10n.partyReadyCheckSettingsLabel,
      description: l10n.partyReadyCheckSettingsDescription,
    ),
  ];
}

/// The "Ready check" section of the Gaming settings page.
const PartySettingsEntry kReadyCheckSettingsEntry = PartySettingsEntry(
  id: 'party-ready-check',
  title: _title,
  searchTerms: <PartySettingsText>[_label, _description, _searchWords],
  settings: <PartySetting<Object?>>[kPartyReadyChecks],
  builder: _rows,
);

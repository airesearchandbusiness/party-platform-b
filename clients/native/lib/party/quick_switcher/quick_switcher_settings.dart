import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Whether the quick switcher puts mentions, busy voice channels and the
/// player's recent voice channels first. On by default (a Party choice);
/// off gives upstream's exact results. Ctrl+Enter, the row labels and the
/// people count are not behind it.
const PartyBoolSetting kPartySwitcherRanking = PartyBoolSetting(
  'party_quick_switcher_player_ranking',
  defaultValue: true,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyQuickSwitcherRankingSectionTitle;
String _label(FluxerLocalizations l10n, String productName) =>
    l10n.partyQuickSwitcherRankingLabel;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyQuickSwitcherRankingDescription;

/// The rows of the Quick switcher section: one switch.
List<Widget> partyQuickSwitcherSettingsRows(
  BuildContext context,
  WidgetRef ref,
) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySwitchSetting(
      setting: kPartySwitcherRanking,
      label: l10n.partyQuickSwitcherRankingLabel,
      description: l10n.partyQuickSwitcherRankingDescription,
    ),
  ];
}

/// The Quick switcher section of the Gaming settings page. On both
/// platforms: the ranking also reaches the phone's switcher sheet.
const PartySettingsEntry kPartyQuickSwitcherSettingsEntry = PartySettingsEntry(
  id: 'party-quick-switcher',
  title: _title,
  searchTerms: <PartySettingsText>[_label, _description],
  settings: <PartySetting<Object?>>[kPartySwitcherRanking],
  builder: partyQuickSwitcherSettingsRows,
);

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quiet_status/game_mode_summary.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyGameModeSummaryTitle;
String _switchTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyGameModeSummarySwitchLabel;

/// The rows of the "After Game mode" section.
List<Widget> gameModeSummarySettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySwitchSetting(
      setting: kGameModeSummary,
      label: l10n.partyGameModeSummarySwitchLabel,
      description: l10n.partyGameModeSummarySwitchDescription,
    ),
  ];
}

/// The "After Game mode" section of the Gaming settings page. Desktop
/// only, like Game mode itself: the summary follows a Game mode session,
/// and Game mode never turns on elsewhere.
const PartySettingsEntry kGameModeSummarySettingsEntry = PartySettingsEntry(
  id: 'party-game-mode-summary',
  title: _title,
  searchTerms: <PartySettingsText>[_switchTerm],
  settings: <PartySetting<Object?>>[kGameModeSummary],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  builder: gameModeSummarySettingsRows,
);

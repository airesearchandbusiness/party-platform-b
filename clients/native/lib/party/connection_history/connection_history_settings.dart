import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/connection_history/connection_history_dialog.dart';
import 'package:fluxer_app/party/connection_history/connection_history_setting.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyConnectionHistoryTitle;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyConnectionHistorySectionDescription;
String _switchTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyConnectionHistorySwitchLabel;
String _historyTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyConnectionHistorySearchHistory;
String _lagTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyConnectionHistorySearchLag;
String _pingTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyLinkQualitySearchPing;
String _lossTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyLinkQualityLossLabel;
String _breakingUpTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyConnectionHistorySearchBreakingUp;

/// The rows of the Connection history section. Both always show: with the
/// history off, the dialog says so.
List<Widget> connectionHistorySettingsRows(
  BuildContext context,
  WidgetRef ref,
) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyConnectionHistory,
      label: l10n.partyConnectionHistorySwitchLabel,
      description: l10n.partyConnectionHistorySwitchDescription,
    ),
    FluxerSettingsConfigureRow(
      title: l10n.partyConnectionHistoryOpenRowTitle,
      description: l10n.partyConnectionHistoryOpenRowDescription,
      configureLabel: l10n.partyConnectionHistoryOpen,
      onConfigure: () => unawaited(showConnectionHistory(context)),
    ),
  ];
}

/// The Connection history section of the Gaming settings page.
const PartySettingsEntry kConnectionHistorySettingsEntry = PartySettingsEntry(
  id: 'party-connection-history',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[
    _switchTerm,
    _historyTerm,
    _lagTerm,
    _pingTerm,
    _lossTerm,
    _breakingUpTerm,
  ],
  settings: <PartySetting<Object?>>[kPartyConnectionHistory],
  builder: connectionHistorySettingsRows,
);

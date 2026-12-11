import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Whether the call bar and the connection details show the measured
/// quality of the player's own voice link. On by default: it adds one stats
/// read every 2 seconds while Party is in view in a call, and off gives
/// exactly the upstream ping estimate.
const PartyBoolSetting kPartyMeasuredLinkQuality = PartyBoolSetting(
  'party_measured_link_quality',
  defaultValue: true,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyLinkQualitySectionTitle;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyLinkQualitySectionDescription;
String _switchTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyLinkQualitySwitchLabel;
String _connectionTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyLinkQualitySearchConnection;
String _pingTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyLinkQualitySearchPing;
String _latencyTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyLinkQualitySearchLatency;
String _lossTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyLinkQualityLossLabel;
String _jitterTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyLinkQualityJitterLabel;

/// The rows of the Voice connection quality section.
List<Widget> linkQualitySettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyMeasuredLinkQuality,
      label: l10n.partyLinkQualitySwitchLabel,
    ),
  ];
}

/// The Voice connection quality section of the Gaming settings page.
const PartySettingsEntry kLinkQualitySettingsEntry = PartySettingsEntry(
  id: 'party-link-quality',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[
    _switchTerm,
    _connectionTerm,
    _pingTerm,
    _latencyTerm,
    _lossTerm,
    _jitterTerm,
  ],
  settings: <PartySetting<Object?>>[kPartyMeasuredLinkQuality],
  builder: linkQualitySettingsRows,
);

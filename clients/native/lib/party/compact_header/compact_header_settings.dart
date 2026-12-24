import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Whether the channel header folds its buttons when the window is too
/// narrow for them: the search field becomes a button first, then the least
/// used buttons move into a More menu. Device-local; on by default. It acts
/// only with the desktop pointer UI and only where upstream's toolbar would
/// overflow or squeeze the channel name below 96 px; off restores upstream's
/// header exactly.
const PartyBoolSetting kPartyCompactHeader = PartyBoolSetting(
  'party_compact_header',
  defaultValue: true,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyCompactHeaderSectionTitle;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyCompactHeaderSectionDescription;
String _label(FluxerLocalizations l10n, String productName) =>
    l10n.partyCompactHeaderLabel;
String _hint(FluxerLocalizations l10n, String productName) =>
    l10n.partyCompactHeaderHint;

/// The rows of the Channel header section.
List<Widget> compactHeaderSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyCompactHeader,
      label: l10n.partyCompactHeaderLabel,
      description: l10n.partyCompactHeaderHint,
    ),
  ];
}

/// The Channel header section of the Gaming settings page (desktop).
const PartySettingsEntry kCompactHeaderSettingsEntry = PartySettingsEntry(
  id: 'party-compact-header',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[_label, _hint],
  settings: <PartySetting<Object?>>[kPartyCompactHeader],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  builder: compactHeaderSettingsRows,
);

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Device-local: show the person's name, with their mute and deafen badges,
/// on the small floating call video (the in-app picture-in-picture and the
/// Android system one).
///
/// Screen readers get the name in the picture-in-picture label whatever
/// this says.
const PartyBoolSetting kPartyPipNames = PartyBoolSetting(
  'party_pip_names',
  defaultValue: true,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyPipNamesSectionTitle;
String _switchLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyPipNamesSwitchLabel;
String _switchDescription(FluxerLocalizations l10n, String productName) =>
    l10n.partyPipNamesSwitchDescription;

/// The rows of the "Picture-in-picture" section: one switch.
List<Widget> voiceBadgesSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyPipNames,
      label: l10n.partyPipNamesSwitchLabel,
      description: l10n.partyPipNamesSwitchDescription,
    ),
  ];
}

/// The "Picture-in-picture" section of the Gaming settings page (every
/// platform: the in-app picture-in-picture shows on desktop and phones).
const PartySettingsEntry kVoiceBadgesSettingsEntry = PartySettingsEntry(
  id: 'party-voice-badges',
  title: _title,
  searchTerms: <PartySettingsText>[_switchLabel, _switchDescription],
  settings: <PartySetting<Object?>>[kPartyPipNames],
  builder: voiceBadgesSettingsRows,
);

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Device-local: show a ring around the avatar of each person talking in the
/// connected voice channel, in the channel list (expanded and collapsed).
///
/// The player's own transmit ring in the user area is not affected: it tells
/// the player their microphone is sending, which must not be hidden by a
/// display preference.
const PartyBoolSetting kPartySidebarSpeakingRings = PartyBoolSetting(
  'party_sidebar_speaking_rings',
  defaultValue: true,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partySpeakingRingsSectionTitle;
String _switchLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partySpeakingRingsSwitchLabel;
String _switchDescription(FluxerLocalizations l10n, String productName) =>
    l10n.partySpeakingRingsSwitchDescription;

/// The rows of the "Who is talking" section: one switch.
List<Widget> voiceSpeakingSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySwitchSetting(
      setting: kPartySidebarSpeakingRings,
      label: l10n.partySpeakingRingsSwitchLabel,
      description: l10n.partySpeakingRingsSwitchDescription,
    ),
  ];
}

/// The "Who is talking" section of the Gaming settings page (every
/// platform: the channel list shows the rings on phones too).
const PartySettingsEntry kVoiceSpeakingSettingsEntry = PartySettingsEntry(
  id: 'party-voice-speaking',
  title: _title,
  searchTerms: <PartySettingsText>[_switchLabel, _switchDescription],
  settings: <PartySetting<Object?>>[kPartySidebarSpeakingRings],
  builder: voiceSpeakingSettingsRows,
);

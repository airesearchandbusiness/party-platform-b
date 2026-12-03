import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Volume, in percent, of the player's own cues (the feedback lane: mute,
/// deafen, push-to-talk, camera, stream and connection cues), applied on top
/// of each sound's own volume.
const PartyIntSetting kPartySelfCueVolume = PartyIntSetting(
  'party_self_cue_volume',
  defaultValue: 100,
  min: 0,
  max: 100,
);

/// [percent] as the 0 to 1 scale FluxerSFX applies to feedback clips.
double partySelfCueVolumeScale(int percent) => percent.clamp(0, 100) / 100;

/// The "Your own sounds" section of the Gaming settings page.
const PartySettingsEntry kPartyOwnCuesSettingsEntry = PartySettingsEntry(
  id: 'party-own-cues',
  title: _title,
  searchTerms: <PartySettingsText>[_label, _description],
  settings: <PartySetting<Object?>>[kPartySelfCueVolume],
  builder: partyOwnCuesRows,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partySelfCueVolumeTitle;
String _label(FluxerLocalizations l10n, String productName) =>
    l10n.partySelfCueVolumeLabel;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partySelfCueVolumeDescription;

/// The rows of [kPartyOwnCuesSettingsEntry].
List<Widget> partyOwnCuesRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySliderSetting<int>(
      setting: kPartySelfCueVolume,
      label: l10n.partySelfCueVolumeLabel,
      description: l10n.partySelfCueVolumeDescription,
      formatValue: l10n.partySelfCueVolumeValue,
      step: 10,
    ),
  ];
}

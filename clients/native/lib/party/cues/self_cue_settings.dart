import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Volume, in percent, of the player's own action cues ([kPartySelfCueClips]:
/// mute, deafen and push-to-talk), applied on top of each sound's own volume.
///
/// The connection warnings (voice lost, voice back, disconnected) are not
/// affected: turning the mute blips down must never hide that the voice
/// connection dropped.
const PartyIntSetting kPartySelfCueVolume = PartyIntSetting(
  'party_self_cue_volume',
  defaultValue: 100,
  min: 0,
  max: 100,
);

/// The clips the own-cue volume turns up or down: the confirmations of the
/// player's mute, deafen and push-to-talk actions, as the setting's label
/// says.
const Set<FluxerSfxClip> kPartySelfCueClips = <FluxerSfxClip>{
  FluxerSfxClip.mute,
  FluxerSfxClip.unmute,
  FluxerSfxClip.unmutePending,
  FluxerSfxClip.deaf,
  FluxerSfxClip.undeaf,
  FluxerSfxClip.pttActive,
  FluxerSfxClip.pttInactive,
};

/// [percent] as the 0 to 1 scale FluxerSFX applies to feedback clips.
double partySelfCueVolumeScale(int percent) => percent.clamp(0, 100) / 100;

/// The scale for [clip] at [percent]: [partySelfCueVolumeScale] for the
/// clips in [kPartySelfCueClips], 1 (unchanged) for every other clip.
double partySelfCueVolumeScaleFor(FluxerSfxClip clip, {required int percent}) =>
    kPartySelfCueClips.contains(clip) ? partySelfCueVolumeScale(percent) : 1;

/// The "Your own sounds" section of the Gaming settings page.
const PartySettingsEntry kPartyOwnCuesSettingsEntry = PartySettingsEntry(
  id: 'party-own-cues',
  title: _title,
  description: _description,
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
      // The section shows the description once, above the slider.
      formatValue: l10n.partySelfCueVolumeValue,
      step: 10,
    ),
  ];
}

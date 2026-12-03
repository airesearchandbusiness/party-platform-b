import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Whether a microphone or output that was unplugged during a call is used
/// again as soon as it is plugged back in.
const PartyBoolSetting kReturnToPreferredAudioDevice = PartyBoolSetting(
  'party_return_to_preferred_audio_device',
  defaultValue: true,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyAudioDevicesTitle;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyAudioDevicesDescription(productName);
String _returnTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyAudioDevicesReturnLabel;

/// The rows of the Audio devices section.
List<Widget> audioDevicesSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySwitchSetting(
      setting: kReturnToPreferredAudioDevice,
      label: l10n.partyAudioDevicesReturnLabel,
    ),
  ];
}

/// The Audio devices section of the Gaming settings page. Desktop only: on
/// Android the system already moves the call to a headset when it is
/// plugged in, so the switch would change nothing there.
const PartySettingsEntry kAudioDevicesSettingsEntry = PartySettingsEntry(
  id: 'party-audio-devices',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[_returnTerm],
  settings: <PartySetting<Object?>>[kReturnToPreferredAudioDevice],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  builder: audioDevicesSettingsRows,
);

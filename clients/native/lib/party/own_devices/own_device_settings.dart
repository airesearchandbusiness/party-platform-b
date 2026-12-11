import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Don't play the player's own other devices in a call on this device, so
/// a PC and a phone in the same call don't play each other back. On by
/// default; a new key, so nothing to migrate.
const PartyBoolSetting kPartyMuteOwnOtherDevices = PartyBoolSetting(
  'party_mute_own_other_devices',
  defaultValue: true,
);

String _sectionTitle(FluxerLocalizations l10n, String productName) =>
    l10n.partyOwnDevicesSectionTitle;
String _switchLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyOwnDevicesMuteSwitchLabel;
String _switchDescription(FluxerLocalizations l10n, String productName) =>
    l10n.partyOwnDevicesMuteSwitchDescription;
String _searchWords(FluxerLocalizations l10n, String productName) =>
    l10n.partyOwnDevicesSearchKeywords;

List<Widget> _rows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyMuteOwnOtherDevices,
      label: l10n.partyOwnDevicesMuteSwitchLabel,
      description: l10n.partyOwnDevicesMuteSwitchDescription,
    ),
  ];
}

/// The "Your other devices" section of the Gaming settings page. On both
/// platforms: the phone can be the device that was in the call first.
const PartySettingsEntry kPartyOwnDevicesSettingsEntry = PartySettingsEntry(
  id: 'party-own-devices',
  title: _sectionTitle,
  searchTerms: <PartySettingsText>[
    _switchLabel,
    _switchDescription,
    _searchWords,
  ],
  settings: <PartySetting<Object?>>[kPartyMuteOwnOtherDevices],
  builder: _rows,
);

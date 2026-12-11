import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Whether Android phone notifications use Party's DM and mention sounds on
/// Party's own channels. Off posts every notification on upstream's
/// channels exactly as without Party.
const PartyBoolSetting kPartyPhonePushSounds = PartyBoolSetting(
  'party_phone_push_sounds',
  defaultValue: true,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyPhonePushSoundsTitle;
String _label(FluxerLocalizations l10n, String productName) =>
    l10n.partyPhonePushSoundsLabel(productName);
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyPhonePushSoundsDescription(productName);

/// The "Phone notification sounds" section of the Gaming settings page
/// (Android: push notifications are posted by the app only there).
const PartySettingsEntry kPartyPhonePushSoundsSettingsEntry =
    PartySettingsEntry(
      id: 'party-phone-push-sounds',
      title: _title,
      searchTerms: <PartySettingsText>[_title, _label, _description],
      settings: <PartySetting<Object?>>[kPartyPhonePushSounds],
      platforms: <PartySettingsPlatform>{PartySettingsPlatform.mobile},
      builder: partyPhonePushSoundsRows,
    );

/// The rows of [kPartyPhonePushSoundsSettingsEntry]: one switch with its
/// explanation.
List<Widget> partyPhonePushSoundsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String productName = ref.watch(
    instanceRuntimeConfigProvider.select((config) => config.productName),
  );
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyPhonePushSounds,
      label: l10n.partyPhonePushSoundsLabel(productName),
      description: l10n.partyPhonePushSoundsDescription(productName),
    ),
  ];
}

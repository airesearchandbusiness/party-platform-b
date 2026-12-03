import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/read_hold/read_hold.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyReadHoldSectionTitle;
String _switchLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyReadHoldSwitchLabel;
String _switchDescription(FluxerLocalizations l10n, String productName) =>
    l10n.partyReadHoldSwitchDescription(productName);

/// The rows of the Unread messages section: one switch for the optional
/// hold while another window has focus. The hold while minimised or in the
/// tray has no switch; it is always on.
List<Widget> readHoldSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String productName = ref.watch(
    instanceRuntimeConfigProvider.select((config) => config.productName),
  );
  return <Widget>[
    PartySwitchSetting(
      setting: kHoldReadWhileUnfocused,
      label: l10n.partyReadHoldSwitchLabel,
      description: l10n.partyReadHoldSwitchDescription(productName),
    ),
  ];
}

/// The Unread messages section of the Gaming settings page (desktop only:
/// on a phone the app in the foreground is the one being read).
const PartySettingsEntry kReadHoldSettingsEntry = PartySettingsEntry(
  id: 'party-read-hold',
  title: _title,
  searchTerms: <PartySettingsText>[_switchLabel, _switchDescription],
  settings: <PartySetting<Object?>>[kHoldReadWhileUnfocused],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  builder: readHoldSettingsRows,
);

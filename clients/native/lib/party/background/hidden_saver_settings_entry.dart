import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/background/hidden_budget_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyHiddenSaverSectionTitle;
String _switchLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyHiddenSaverSwitchLabel(productName);
String _switchDescription(FluxerLocalizations l10n, String productName) =>
    l10n.partyHiddenSaverSwitchDescription(productName);

/// The rows of the "In the background" section: one switch for
/// [kPartySaveResourcesWhenHidden].
List<Widget> hiddenSaverSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String productName = ref.watch(
    instanceRuntimeConfigProvider.select((config) => config.productName),
  );
  return <Widget>[
    PartySwitchSetting(
      setting: kPartySaveResourcesWhenHidden,
      label: l10n.partyHiddenSaverSwitchLabel(productName),
      description: l10n.partyHiddenSaverSwitchDescription(productName),
    ),
  ];
}

/// The "In the background" section of the Gaming settings page (desktop,
/// where Party can sit in the tray or minimised behind a game).
const PartySettingsEntry kHiddenSaverSettingsEntry = PartySettingsEntry(
  id: 'party-hidden-saver',
  title: _title,
  searchTerms: <PartySettingsText>[_switchLabel, _switchDescription],
  settings: <PartySetting<Object?>>[kPartySaveResourcesWhenHidden],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  builder: hiddenSaverSettingsRows,
);

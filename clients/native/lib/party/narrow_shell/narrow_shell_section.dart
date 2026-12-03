import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/narrow_shell/channel_panel_state.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partySideWindowSectionTitle;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partySideWindowSectionDescription;
String _switchLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partySideWindowHideLabel;
String _switchHint(FluxerLocalizations l10n, String productName) =>
    l10n.partySideWindowHideHintNoKey;

/// The help text under the switch, naming the shortcut the player actually
/// has bound, or the button when they removed it.
String partySideWindowHideHint(FluxerLocalizations l10n, String? binding) =>
    binding == null
    ? l10n.partySideWindowHideHintNoKey
    : l10n.partySideWindowHideHint(binding);

/// The rows of the Narrow window section: one switch, the same setting as
/// the channel-panel shortcut in a wide window.
List<Widget> narrowShellSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String? binding = ref.watch(partyChannelPanelBindingLabelProvider);
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyChannelPanelHidden,
      label: l10n.partySideWindowHideLabel,
      description: partySideWindowHideHint(l10n, binding),
    ),
  ];
}

/// The Narrow window section of the Gaming settings page (desktop).
const PartySettingsEntry kNarrowShellSettingsEntry = PartySettingsEntry(
  id: 'party-side-window',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[_switchLabel, _switchHint],
  settings: <PartySetting<Object?>>[kPartyChannelPanelHidden],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  builder: narrowShellSettingsRows,
);

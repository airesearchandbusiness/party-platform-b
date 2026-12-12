import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/compact_user_area/compact_user_area_settings.dart';
import 'package:fluxer_app/party/narrow_shell/channel_panel_state.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_settings.dart';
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
String _narrowVoiceLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyNarrowVoiceLabel;
String _narrowVoiceHint(FluxerLocalizations l10n, String productName) =>
    l10n.partyNarrowVoiceHint;
String _compactUserAreaLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyCompactUserAreaLabel;
String _compactUserAreaHint(FluxerLocalizations l10n, String productName) =>
    l10n.partyCompactUserAreaHint;

/// The help text under the switch, naming the shortcut the player actually
/// has bound, or the button when they removed it.
String partySideWindowHideHint(FluxerLocalizations l10n, String? binding) =>
    binding == null
    ? l10n.partySideWindowHideHintNoKey
    : l10n.partySideWindowHideHint(binding);

/// The rows of the Narrow window section: the channel-list switch (the same
/// setting as the channel-panel shortcut in a wide window), the compact
/// voice page switch and the compact voice panel switch.
List<Widget> narrowShellSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String? binding = ref.watch(partyChannelPanelBindingLabelProvider);
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyChannelPanelHidden,
      label: l10n.partySideWindowHideLabel,
      description: partySideWindowHideHint(l10n, binding),
    ),
    PartySwitchSetting(
      setting: kPartyNarrowVoicePage,
      label: l10n.partyNarrowVoiceLabel,
      description: l10n.partyNarrowVoiceHint,
    ),
    PartySwitchSetting(
      setting: kPartyCompactUserArea,
      label: l10n.partyCompactUserAreaLabel,
      description: l10n.partyCompactUserAreaHint,
    ),
  ];
}

/// The Narrow window section of the Gaming settings page (desktop).
const PartySettingsEntry kNarrowShellSettingsEntry = PartySettingsEntry(
  id: 'party-side-window',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[
    _switchLabel,
    _switchHint,
    _narrowVoiceLabel,
    _narrowVoiceHint,
    _compactUserAreaLabel,
    _compactUserAreaHint,
  ],
  settings: <PartySetting<Object?>>[
    kPartyChannelPanelHidden,
    kPartyNarrowVoicePage,
    kPartyCompactUserArea,
  ],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  builder: narrowShellSettingsRows,
);

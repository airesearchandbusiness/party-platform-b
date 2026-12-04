import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Show voice state (and its corner mark) on the taskbar button, the tray
/// icon, its tooltip and the window title. On by default; streamers who
/// capture the taskbar turn it off. Game mode stays in the tooltip, title
/// and tray menu either way.
const PartyBoolSetting kDesktopVoiceIndicators = PartyBoolSetting(
  'party_desktop_voice_indicators',
  defaultValue: true,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyVoiceGlanceSectionTitle;
String _switchLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyVoiceGlanceSwitchLabel;
String _switchDescription(FluxerLocalizations l10n, String productName) =>
    l10n.partyVoiceGlanceSwitchDescription;

/// The rows of the Taskbar and tray section: one switch.
List<Widget> desktopVoiceIndicatorSettingsRows(
  BuildContext context,
  WidgetRef ref,
) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySwitchSetting(
      setting: kDesktopVoiceIndicators,
      label: l10n.partyVoiceGlanceSwitchLabel,
      description: l10n.partyVoiceGlanceSwitchDescription,
    ),
  ];
}

/// The Taskbar and tray section of the Gaming settings page (desktop).
const PartySettingsEntry kDesktopVoiceIndicatorsSettingsEntry =
    PartySettingsEntry(
      id: 'party-desktop-voice-indicators',
      title: _title,
      searchTerms: <PartySettingsText>[_switchLabel, _switchDescription],
      settings: <PartySetting<Object?>>[kDesktopVoiceIndicators],
      platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
      builder: desktopVoiceIndicatorSettingsRows,
    );

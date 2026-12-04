import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/desktop_toasts/incoming_call_policy.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyDesktopAlertsTitle;
String _callToastTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyDesktopAlertsCallToastLabel;
String _flashTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyDesktopAlertsFlashLabel;
String _collapseTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyDesktopAlertsCollapseLabel;
String _ringTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyDesktopAlertsRingLabel;

/// Windows only: the call notification, the taskbar flash and the silent
/// notification updates all use Windows features.
bool _isWindows() => defaultTargetPlatform == TargetPlatform.windows;

/// The rows of the "Calls and notifications" section, top to bottom.
List<Widget> desktopAlertsSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyCallToastEnabled,
      label: l10n.partyDesktopAlertsCallToastLabel,
    ),
    PartySwitchSetting(
      setting: kPartyCallFlashEnabled,
      label: l10n.partyDesktopAlertsFlashLabel,
    ),
    PartySwitchSetting(
      setting: kPartyChannelToastCollapse,
      label: l10n.partyDesktopAlertsCollapseLabel,
      description: l10n.partyDesktopAlertsCollapseDescription,
    ),
    PartySwitchSetting(
      setting: kPartyRingInStreamerMode,
      label: l10n.partyDesktopAlertsRingLabel,
      description: l10n.partyDesktopAlertsRingDescription,
    ),
  ];
}

/// The "Calls and notifications" section of the Gaming settings page
/// (Windows).
const PartySettingsEntry kDesktopAlertsSettingsEntry = PartySettingsEntry(
  id: 'party-desktop-alerts',
  title: _title,
  searchTerms: <PartySettingsText>[
    _callToastTerm,
    _flashTerm,
    _collapseTerm,
    _ringTerm,
  ],
  settings: <PartySetting<Object?>>[
    kPartyCallToastEnabled,
    kPartyCallFlashEnabled,
    kPartyChannelToastCollapse,
    kPartyRingInStreamerMode,
  ],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  isAvailable: _isWindows,
  builder: desktopAlertsSettingsRows,
);

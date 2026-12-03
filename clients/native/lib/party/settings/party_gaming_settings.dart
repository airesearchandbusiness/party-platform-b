import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Icon of the Gaming page in the settings navigation and search results.
const IconData kPartyGamingSettingsIcon = PhosphorIconsFill.gameController;

/// Replaces [partyGamingSettingsRegistry] in tests, so example sections never
/// ship. Reset it in a tear-down.
@visibleForTesting
List<PartySettingsEntry>? debugPartyGamingSettingsOverride;

/// Replaces the detected platform in tests. Reset it in a tear-down.
@visibleForTesting
PartySettingsPlatform? debugPartySettingsPlatformOverride;

/// The platform family this build runs as. Matches the upstream Desktop
/// settings page: a desktop OS is [PartySettingsPlatform.desktop],
/// everything else is [PartySettingsPlatform.mobile].
PartySettingsPlatform get currentPartySettingsPlatform =>
    debugPartySettingsPlatformOverride ??
    (isFluxerDesktopOs
        ? PartySettingsPlatform.desktop
        : PartySettingsPlatform.mobile);

/// Every registered section, whatever the platform.
List<PartySettingsEntry> get partyGamingSettingsEntries =>
    debugPartyGamingSettingsOverride ?? partyGamingSettingsRegistry;

/// The sections shown on this device (platform and [PartySettingsEntry.isAvailable]),
/// in registry order. Navigation, search and the page all use this list, so
/// they agree on what exists.
List<PartySettingsEntry> visiblePartyGamingSettingsEntries() {
  final PartySettingsPlatform platform = currentPartySettingsPlatform;
  return <PartySettingsEntry>[
    for (final PartySettingsEntry entry in partyGamingSettingsEntries)
      if (entry.isAvailableOn(platform)) entry,
  ];
}

/// Whether the Gaming page has anything to show here. When false the page is
/// left out of the settings navigation and search, so nobody lands on an
/// empty page.
bool get isPartyGamingSettingsAvailable =>
    visiblePartyGamingSettingsEntries().isNotEmpty;

/// Every setting of every registered section, on any platform. The reset
/// action covers all of them, so "reset" never leaves a Gaming setting
/// changed because its section is hidden or empty right now.
List<PartySetting<Object?>> get allPartyGamingSettings =>
    <PartySetting<Object?>>[
      for (final PartySettingsEntry entry in partyGamingSettingsEntries)
        ...entry.settings,
    ];

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Pause call video while a full-screen game covers Party's window. On by
/// default: like the minimised saver, it only touches video the player
/// cannot see.
const PartyBoolSetting kPauseVideoUnderGame = PartyBoolSetting(
  'party_pause_video_under_game',
  defaultValue: true,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyStreamSaverSectionTitle;
String _label(FluxerLocalizations l10n, String productName) =>
    l10n.partyStreamSaverSwitchLabel(productName);
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyStreamSaverSwitchDescription(productName);
String _keywords(FluxerLocalizations l10n, String productName) =>
    l10n.partyStreamSaverKeywords;

/// Only Windows detects a full-screen game. A top-level function because
/// `isAvailable` cannot read providers.
bool _streamSaverAvailable() => defaultTargetPlatform == TargetPlatform.windows;

/// The rows of the "Video under a game" section: one switch, disabled with
/// a hint while full-screen game detection is off. The stored choice is
/// kept, so turning detection back on restores it.
List<Widget> streamSaverSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String productName = ref.watch(
    instanceRuntimeConfigProvider.select((config) => config.productName),
  );
  final bool detectionOn = ref.watch(
    partySettingProvider(kGameModeAutoFullScreen),
  );
  return <Widget>[
    PartySwitchSetting(
      setting: kPauseVideoUnderGame,
      label: l10n.partyStreamSaverSwitchLabel(productName),
      description: detectionOn
          ? l10n.partyStreamSaverSwitchDescription(productName)
          : l10n.partyStreamSaverNeedsDetectionHint,
      enabled: detectionOn,
    ),
  ];
}

/// The "Video under a game" section of the Gaming settings page (Windows).
const PartySettingsEntry kStreamSaverSettingsEntry = PartySettingsEntry(
  id: 'party-stream-saver',
  title: _title,
  searchTerms: <PartySettingsText>[_label, _description, _keywords],
  settings: <PartySetting<Object?>>[kPauseVideoUnderGame],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  isAvailable: _streamSaverAvailable,
  builder: streamSaverSettingsRows,
);

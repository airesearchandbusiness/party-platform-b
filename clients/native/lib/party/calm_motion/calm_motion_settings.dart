import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/calm_motion/calm_motion.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Reduce motion while a full-screen game is running. Off by default, so
/// nothing changes until the player opts in.
const PartyBoolSetting kPartyCalmMotionDuringGame = PartyBoolSetting(
  'party_calm_motion_during_game',
  defaultValue: false,
);

/// Whether calm motion applies now. Reads the game state only while the
/// setting is on, and then only its "full-screen game" flag, so the app
/// root rebuilds only when that flips. [partyOsQuietProvider] is already
/// gated by full-screen game detection, so this never starts sampling on its
/// own.
final Provider<bool> partyCalmMotionDuringGameProvider = Provider<bool>((
  Ref ref,
) {
  if (!ref.watch(partySettingProvider(kPartyCalmMotionDuringGame))) {
    return false;
  }
  return calmMotionDuringGame(
    settingOn: true,
    quiet: ref.watch(
      partyOsQuietProvider.select(
        (OsQuietState s) => OsQuietState(fullScreenGame: s.fullScreenGame),
      ),
    ),
  );
}, name: 'partyCalmMotionDuringGame');

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyCalmMotionSectionTitle;
String _label(FluxerLocalizations l10n, String productName) =>
    l10n.partyCalmMotionDuringGameLabel;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyCalmMotionDuringGameDescription;
String _keywords(FluxerLocalizations l10n, String productName) =>
    l10n.partyCalmMotionSearchKeywords;

/// Only Windows detects a full-screen game, like the Game mode row it
/// depends on. A top-level function because `isAvailable` cannot read
/// providers.
bool _calmMotionAvailable() => defaultTargetPlatform == TargetPlatform.windows;

/// The rows of the Calm motion section: one switch, disabled with a hint
/// while full-screen game detection is off. The stored choice is kept, so
/// turning detection back on restores it.
List<Widget> calmMotionSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final CalmMotionRowState rowState = calmMotionRowState(
    detectionOn: ref.watch(partySettingProvider(kGameModeAutoFullScreen)),
  );
  final bool available = rowState == CalmMotionRowState.available;
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyCalmMotionDuringGame,
      label: l10n.partyCalmMotionDuringGameLabel,
      description: available
          ? l10n.partyCalmMotionDuringGameDescription
          : l10n.partyCalmMotionNeedsDetectionHint,
      enabled: available,
    ),
  ];
}

/// The Calm motion section of the Gaming settings page (Windows).
const PartySettingsEntry kCalmMotionSettingsEntry = PartySettingsEntry(
  id: 'party-calm-motion',
  title: _title,
  searchTerms: <PartySettingsText>[_label, _description, _keywords],
  settings: <PartySetting<Object?>>[kPartyCalmMotionDuringGame],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  isAvailable: _calmMotionAvailable,
  builder: calmMotionSettingsRows,
);

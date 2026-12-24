import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/game_mode_controller.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyGameModeTitle;
String _letThroughTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyGameModeLetThroughLabel;
String _autoInVoiceTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyGameModeAutoInVoiceLabel;
String _autoFullScreenTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyGameModeAutoFullScreenLabel;
String _breakthroughTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyGameModeStreamerBreakthroughLabel;

/// The rows of the Game mode section, top to bottom. Wave 2 appends rows
/// here.
List<Widget> gameModeSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    GameModeSwitchRow(
      label: l10n.partyGameModeTitle,
      description: switch (ref.watch(
        partySettingProvider(kGameModeLetThrough),
      )) {
        GameModeLetThrough.callsDmsMentions =>
          l10n.partyGameModeSwitchDescription,
        GameModeLetThrough.callsOnly =>
          l10n.partyGameModeSwitchDescriptionCallsOnly,
      },
    ),
    PartyChoiceSetting<GameModeLetThrough>(
      setting: kGameModeLetThrough,
      label: l10n.partyGameModeLetThroughLabel,
      options: <FluxerRadioItem<GameModeLetThrough>>[
        FluxerRadioItem<GameModeLetThrough>(
          value: GameModeLetThrough.callsDmsMentions,
          label: l10n.partyGameModeLetThroughCallsDmsMentions,
        ),
        FluxerRadioItem<GameModeLetThrough>(
          value: GameModeLetThrough.callsOnly,
          label: l10n.partyGameModeLetThroughCallsOnly,
        ),
      ],
    ),
    PartySwitchSetting(
      setting: kGameModeAutoInVoice,
      label: l10n.partyGameModeAutoInVoiceLabel,
    ),
    // Only Windows can tell that a game is full screen.
    if (defaultTargetPlatform == TargetPlatform.windows)
      PartySwitchSetting(
        setting: kGameModeAutoFullScreen,
        label: l10n.partyGameModeAutoFullScreenLabel,
        description: l10n.partyGameModeAutoFullScreenDescription,
      ),
    PartySwitchSetting(
      setting: kStreamerBreakthrough,
      label: l10n.partyGameModeStreamerBreakthroughLabel,
      description: l10n.partyGameModeStreamerBreakthroughDescription,
    ),
  ];
}

/// The main Game mode switch. It shows whether Game mode is on for any
/// reason (by hand, in voice, full screen), not only the manual setting, and
/// changes it through the same controller as the indicator and the keybind,
/// so switching it off in voice really turns Game mode off.
class GameModeSwitchRow extends ConsumerWidget
    implements PartySettingsGroupableRow {
  const GameModeSwitchRow({required this.label, this.description, super.key});

  final String label;
  final String? description;

  @override
  bool get groupsAsMenuRow => true;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool active = ref.watch(
      gameModeStateProvider.select((GameModeState s) => s.active),
    );
    return FluxerSettingsSwitchItem(
      label: label,
      description: description,
      value: active,
      onChanged: (bool next) {
        final GameModeController controller = ref.read(
          gameModeControllerProvider,
        );
        if (next) {
          controller.turnOn();
        } else {
          controller.turnOffForNow();
        }
      },
    );
  }
}

/// The Game mode section of the Gaming settings page.
///
/// Desktop only: on a phone the game runs in front of Party, so Party is in
/// the background and every alert is a push notification, which never sees
/// Game mode (iOS shows it without running the app at all). See
/// [gameModeStateProvider].
const PartySettingsEntry kGameModeSettingsEntry = PartySettingsEntry(
  id: 'party-game-mode',
  title: _title,
  searchTerms: <PartySettingsText>[
    _letThroughTerm,
    _autoInVoiceTerm,
    _autoFullScreenTerm,
    _breakthroughTerm,
  ],
  settings: <PartySetting<Object?>>[
    kGameModeManual,
    kGameModeLetThrough,
    kGameModeAutoInVoice,
    kGameModeAutoFullScreen,
    kStreamerBreakthrough,
  ],
  builder: gameModeSettingsRows,
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
);

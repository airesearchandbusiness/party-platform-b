import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyGameModeTitle;
String _letThroughTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyGameModeLetThroughLabel;
String _autoInVoiceTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyGameModeAutoInVoiceLabel;
String _breakthroughTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyGameModeStreamerBreakthroughLabel;

/// The rows of the Game mode section, top to bottom. Wave 2 appends rows
/// here.
List<Widget> gameModeSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySwitchSetting(
      setting: kGameModeManual,
      label: l10n.partyGameModeTitle,
      description: l10n.partyGameModeSwitchDescription,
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
    PartySwitchSetting(
      setting: kStreamerBreakthrough,
      label: l10n.partyGameModeStreamerBreakthroughLabel,
      description: l10n.partyGameModeStreamerBreakthroughDescription,
    ),
  ];
}

/// The Game mode section of the Gaming settings page.
const PartySettingsEntry kGameModeSettingsEntry = PartySettingsEntry(
  id: 'party-game-mode',
  title: _title,
  searchTerms: <PartySettingsText>[
    _letThroughTerm,
    _autoInVoiceTerm,
    _breakthroughTerm,
  ],
  settings: <PartySetting<Object?>>[
    kGameModeManual,
    kGameModeLetThrough,
    kGameModeAutoInVoice,
    kStreamerBreakthrough,
  ],
  builder: gameModeSettingsRows,
);

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/now_playing/now_playing_names.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_mentions.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// How the preview names one setting and its values. Uses the strings of the
/// setting's own row where it has one, so the player recognises it.
@immutable
final class PartyBackupLabel {
  const PartyBackupLabel(
    this.label, {
    this.values = const <String, PartySettingsText>{},
    this.formatNumber,
    this.formatEntry,
    this.listsAllEntries = false,
  });

  /// The setting's name.
  final PartySettingsText label;

  /// Names of an enum's values, by `value.name`.
  final Map<String, PartySettingsText> values;

  /// Writes a number with its unit; needed for number settings.
  final String Function(FluxerLocalizations l10n, num value)? formatNumber;

  /// Writes one entry of a list. Entries show as they are without it.
  final String Function(FluxerLocalizations l10n, String entry)? formatEntry;

  /// Lists every entry, however many: for a short list of texts that go to
  /// other people, none of which may hide behind "and 5 more".
  final bool listsAllEntries;
}

/// The label of every setting that may go into a settings file, by storage
/// name. The coverage test fails when one is missing.
final Map<String, PartyBackupLabel> kPartyBackupLabels =
    <String, PartyBackupLabel>{
      'party_contrast_level': PartyBackupLabel(
        (l10n, _) => l10n.partyReadabilityContrastLabel,
        values: <String, PartySettingsText>{
          'asDesigned': (l10n, _) => l10n.partyReadabilityContrastAsDesigned,
          'standard': (l10n, _) => l10n.partyReadabilityContrastStandard,
          'high': (l10n, _) => l10n.partyReadabilityContrastHigh,
        },
      ),
      'party_softer_text': PartyBackupLabel(
        (l10n, _) => l10n.partyReadabilitySofterTextLabel,
      ),
      'party_legible_name_colours': PartyBackupLabel(
        (l10n, _) => l10n.partyReadabilityLegibleNamesLabel,
      ),
      'party_shape_cues': PartyBackupLabel(
        (l10n, _) => l10n.partyReadabilityShapeCuesLabel,
      ),
      'party_game_mode_let_through': PartyBackupLabel(
        (l10n, _) => l10n.partyGameModeLetThroughLabel,
        values: <String, PartySettingsText>{
          'callsDmsMentions': (l10n, _) =>
              l10n.partyGameModeLetThroughCallsDmsMentions,
          'callsOnly': (l10n, _) => l10n.partyGameModeLetThroughCallsOnly,
        },
      ),
      'party_game_mode_auto_in_voice': PartyBackupLabel(
        (l10n, _) => l10n.partyGameModeAutoInVoiceLabel,
      ),
      'party_game_mode_auto_fullscreen': PartyBackupLabel(
        (l10n, _) => l10n.partyGameModeAutoFullScreenLabel,
      ),
      'party_streamer_dm_mention_alerts': PartyBackupLabel(
        (l10n, _) => l10n.partyGameModeStreamerBreakthroughLabel,
      ),
      'party_game_mode_summary': PartyBackupLabel(
        (l10n, _) => l10n.partyGameModeSummarySwitchLabel,
      ),
      'party_match_quiet_let_mentions': PartyBackupLabel(
        (l10n, _) => l10n.partyMatchQuietLetMentionsLabel,
      ),
      'party_highlight_words': PartyBackupLabel(
        (l10n, _) => l10n.partyHighlightWordsTitle,
      ),
      'party_global_voice_keys': PartyBackupLabel(
        (l10n, _) => l10n.partyGlobalVoiceKeysLabel,
      ),
      'party_global_default_keys_confirmed': PartyBackupLabel(
        (l10n, _) => l10n.partyGlobalDefaultKeysLabel,
      ),
      'party_global_mouse_buttons': PartyBackupLabel(
        (l10n, _) => l10n.partyGlobalMouseButtonsLabel,
      ),
      'party_rejoin_voice_on_launch': PartyBackupLabel(
        (l10n, productName) => l10n.partyRejoinVoiceOnLaunchLabel(productName),
      ),
      'party_mute_own_other_devices': PartyBackupLabel(
        (l10n, _) => l10n.partyOwnDevicesMuteSwitchLabel,
      ),
      'party_return_to_preferred_audio_device': PartyBackupLabel(
        (l10n, _) => l10n.partyAudioDevicesReturnLabel,
      ),
      'party_self_cue_volume': PartyBackupLabel(
        (l10n, _) => l10n.partySelfCueVolumeLabel,
        formatNumber: (l10n, value) =>
            l10n.partySelfCueVolumeValue(value.round()),
      ),
      'party_phone_push_sounds': PartyBackupLabel(
        (l10n, productName) => l10n.partyPhonePushSoundsLabel(productName),
      ),
      'party_window_always_on_top': PartyBackupLabel(
        (l10n, productName) => l10n.partyWindowPinSwitchLabel(productName),
      ),
      'party_call_toast_enabled': PartyBackupLabel(
        (l10n, _) => l10n.partyDesktopAlertsCallToastLabel,
      ),
      'party_call_flash_enabled': PartyBackupLabel(
        (l10n, _) => l10n.partyDesktopAlertsFlashLabel,
      ),
      'party_channel_toast_collapse': PartyBackupLabel(
        (l10n, _) => l10n.partyDesktopAlertsCollapseLabel,
      ),
      'party_ring_in_streamer_mode': PartyBackupLabel(
        (l10n, _) => l10n.partyDesktopAlertsRingLabel,
      ),
      'party_sidebar_speaking_rings': PartyBackupLabel(
        (l10n, _) => l10n.partySpeakingRingsSwitchLabel,
      ),
      'party_lobby_codes': PartyBackupLabel(
        (l10n, _) => l10n.partyLobbyCodesSwitchLabel,
      ),
      'party_pip_names': PartyBackupLabel(
        (l10n, _) => l10n.partyPipNamesSwitchLabel,
      ),
      'party_desktop_voice_indicators': PartyBackupLabel(
        (l10n, _) => l10n.partyVoiceGlanceSwitchLabel,
      ),
      'party_save_resources_when_hidden': PartyBackupLabel(
        (l10n, productName) => l10n.partyHiddenSaverSwitchLabel(productName),
      ),
      'party_calm_motion_during_game': PartyBackupLabel(
        (l10n, _) => l10n.partyCalmMotionDuringGameLabel,
      ),
      'party_hold_read_visible_unfocused': PartyBackupLabel(
        (l10n, _) => l10n.partyReadHoldSwitchLabel,
      ),
      'party_channel_panel_hidden': PartyBackupLabel(
        (l10n, _) => l10n.partySideWindowHideLabel,
      ),
      'party_narrow_voice_page': PartyBackupLabel(
        (l10n, _) => l10n.partyNarrowVoiceLabel,
      ),
      'party_compact_user_area': PartyBackupLabel(
        (l10n, _) => l10n.partyCompactUserAreaLabel,
      ),
      'party_compact_header': PartyBackupLabel(
        (l10n, _) => l10n.partyCompactHeaderLabel,
      ),
      'party_quick_switcher_player_ranking': PartyBackupLabel(
        (l10n, _) => l10n.partyQuickSwitcherRankingLabel,
      ),
      'party_chat_send_blip_retry': PartyBackupLabel(
        (l10n, _) => l10n.partyChatSendBlipSwitchLabel,
      ),
      'party_measured_link_quality': PartyBackupLabel(
        (l10n, _) => l10n.partyLinkQualitySwitchLabel,
      ),
      'party_call_time_shown': PartyBackupLabel(
        (l10n, _) => l10n.partyCallTimeShownLabel,
      ),
      'party_break_reminder': PartyBackupLabel(
        (l10n, _) => l10n.partyBreakSettingLabel,
        values: <String, PartySettingsText>{
          'off': (l10n, _) => l10n.partyBreakOptionOff,
          'oneHour': (l10n, _) => l10n.partyBreakOptionOneHour,
          'ninetyMinutes': (l10n, _) => l10n.partyBreakOptionNinetyMinutes,
          'twoHours': (l10n, _) => l10n.partyBreakOptionTwoHours,
          'threeHours': (l10n, _) => l10n.partyBreakOptionThreeHours,
        },
      ),
      'party_connection_history': PartyBackupLabel(
        (l10n, _) => l10n.partyConnectionHistorySwitchLabel,
      ),
      'party_now_playing_enabled': PartyBackupLabel(
        (l10n, _) => l10n.partyNowPlayingSwitch,
      ),
      'party_now_playing_existing_status': PartyBackupLabel(
        (l10n, _) => l10n.partyNowPlayingExistingLabel,
        values: <String, PartySettingsText>{
          'keepMine': (l10n, _) => l10n.partyNowPlayingExistingKeepMine,
          'showThenRestore': (l10n, _) => l10n.partyNowPlayingExistingRestore,
        },
      ),
      'party_now_playing_ignored': PartyBackupLabel(
        (l10n, _) => l10n.partySettingsBackupSettingIgnoredApps,
      ),
      'party_now_playing_renames': PartyBackupLabel(
        (l10n, _) => l10n.partySettingsBackupSettingRenamedApps,
        formatEntry: _renameEntry,
      ),
      'party_pause_animations_when_unfocused': PartyBackupLabel(
        (l10n, productName) =>
            l10n.partyPauseAnimationsWhenUnfocusedLabel(productName),
      ),
      'party_pause_video_under_game': PartyBackupLabel(
        (l10n, productName) => l10n.partyStreamSaverSwitchLabel(productName),
      ),
      'party_recent_squad_enabled': PartyBackupLabel(
        (l10n, _) => l10n.partyRecentSquadSwitchLabel,
      ),
      'party_upload_fit_offer': PartyBackupLabel(
        (l10n, _) => l10n.partyUploadFitOfferLabel,
      ),
      'party_play_time_suggestions': PartyBackupLabel(
        (l10n, _) => l10n.partyPlayTimeSuggestionsLabel,
      ),
      'party_quick_messages': PartyBackupLabel(
        (l10n, _) => l10n.partyQuickMessageTitle,
        formatEntry: _quickMessageEntry,
        listsAllEntries: true,
      ),
      'party_quick_message_picker_action': PartyBackupLabel(
        (l10n, _) => l10n.partyQuickMessagePickerActionLabel,
        values: <String, PartySettingsText>{
          'insert': (l10n, _) => l10n.partyQuickMessagePickerActionInsert,
          'send': (l10n, _) => l10n.partyQuickMessagePickerActionSend,
        },
      ),
      'party_quick_message_destination': PartyBackupLabel(
        (l10n, _) => l10n.partyQuickMessageDestinationLabel,
        values: <String, PartySettingsText>{
          'none': (l10n, _) => l10n.partyQuickMessageDestinationNone,
          'currentCall': (l10n, _) => l10n.partyQuickMessageDestinationCall,
          'pinnedChannel': (l10n, _) => l10n.partyQuickMessageDestinationPinned,
        },
      ),
      'party_ready_checks': PartyBackupLabel(
        (l10n, _) => l10n.partyReadyCheckSettingsLabel,
      ),
      'party_shot_caller': PartyBackupLabel(
        (l10n, _) => l10n.partyShotCallerSwitchLabel,
      ),
      'party_shot_caller_others_percent': PartyBackupLabel(
        (l10n, _) => l10n.partyShotCallerOthersLabel,
        formatNumber: (l10n, value) =>
            l10n.partyShotCallerPercent(value.round()),
      ),
      'party_shot_caller_return': PartyBackupLabel(
        (l10n, _) => l10n.partyShotCallerReturnLabel,
        values: <String, PartySettingsText>{
          'quick': (l10n, _) => l10n.partyShotCallerReturnQuick,
          'normal': (l10n, _) => l10n.partyShotCallerReturnNormal,
          'slow': (l10n, _) => l10n.partyShotCallerReturnSlow,
        },
      ),
      'party_spoken_roster': PartyBackupLabel(
        (l10n, _) => l10n.partySpokenRosterSwitchLabel,
      ),
      'party_spoken_roster_volume': PartyBackupLabel(
        (l10n, _) => l10n.partySpokenRosterVolumeLabel,
        formatNumber: (l10n, value) =>
            l10n.partySpokenRosterVolumeValue(value.round()),
      ),
      'party_squad_alerts_enabled': PartyBackupLabel(
        (l10n, _) => l10n.partySquadAlertSwitchLabel,
      ),
      'party_squad_alerts_in_game_mode': PartyBackupLabel(
        (l10n, _) => l10n.partySquadAlertGameModeLabel,
      ),
    };

/// The text, with the warning its editor shows for a ping of everyone.
String _quickMessageEntry(FluxerLocalizations l10n, String entry) =>
    hasMassMention(entry)
    ? '$entry\n${l10n.partyQuickMessagePingWarning}'
    : entry;

String _renameEntry(FluxerLocalizations l10n, String entry) {
  final Map<String, String> rename = parseRenames(<String>[entry]);
  return rename.isEmpty
      ? entry
      : l10n.partySettingsBackupRenamedApp(
          rename.keys.first,
          rename.values.first,
        );
}

/// The name of setting [name] in the preview. Never the storage name.
String partyBackupSettingLabel(
  FluxerLocalizations l10n,
  String productName,
  String name,
) =>
    kPartyBackupLabels[name]?.label(l10n, productName) ??
    l10n.partySettingsBackupSettingUnknown;

/// A single value (not a list) of setting [name] in the preview.
String partyBackupValueLabel(
  FluxerLocalizations l10n,
  String productName,
  String name,
  Object? json,
) {
  final PartyBackupLabel? label = kPartyBackupLabels[name];
  return switch (json) {
        true => l10n.partySettingsBackupValueOn,
        false => l10n.partySettingsBackupValueOff,
        final num value => label?.formatNumber?.call(l10n, value) ?? '$value',
        final String value => label?.values[value]?.call(l10n, productName),
        _ => null,
      } ??
      l10n.partySettingsBackupValueUnknown;
}

/// One entry of the list setting [name] in the preview.
String partyBackupEntryLabel(
  FluxerLocalizations l10n,
  String name,
  String entry,
) => kPartyBackupLabels[name]?.formatEntry?.call(l10n, entry) ?? entry;

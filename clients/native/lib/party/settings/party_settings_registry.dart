// The one file every Party package edits to put a section on the Gaming
// settings page. Add one import and one list line; nothing else lives here,
// so parallel additions merge cleanly (see .gitattributes in this folder).
// How to write a section: lib/party/README.md.

import 'package:fluxer_app/party/audio_devices/audio_devices_settings_entry.dart';
import 'package:fluxer_app/party/background/hidden_saver_settings_entry.dart';
import 'package:fluxer_app/party/call_time/call_time_settings.dart';
import 'package:fluxer_app/party/calm_motion/calm_motion_settings.dart';
import 'package:fluxer_app/party/chat_send/chat_send_blip_settings.dart';
import 'package:fluxer_app/party/compact_header/compact_header_settings.dart';
import 'package:fluxer_app/party/connection_history/connection_history_settings.dart';
import 'package:fluxer_app/party/cues/self_cue_settings.dart';
import 'package:fluxer_app/party/desktop_toasts/desktop_alerts_settings_section.dart';
import 'package:fluxer_app/party/desktop_voice_indicator/desktop_voice_indicator_settings.dart';
import 'package:fluxer_app/party/global_keys/global_keys_settings.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words_settings.dart';
import 'package:fluxer_app/party/link_quality/link_quality_settings.dart';
import 'package:fluxer_app/party/lobby_codes/party_code_settings.dart';
import 'package:fluxer_app/party/match_check/match_check_settings_entry.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_settings.dart';
import 'package:fluxer_app/party/message_reminders/message_reminders_settings.dart';
import 'package:fluxer_app/party/narrow_shell/narrow_shell_section.dart';
import 'package:fluxer_app/party/now_playing/now_playing_settings.dart';
import 'package:fluxer_app/party/own_devices/own_device_settings.dart';
import 'package:fluxer_app/party/play_times/play_times_settings.dart';
import 'package:fluxer_app/party/push_sounds/party_push_sounds_settings.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_settings.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_settings.dart';
import 'package:fluxer_app/party/quiet_status/game_mode_summary_settings_section.dart';
import 'package:fluxer_app/party/read_hold/read_hold_settings_section.dart';
import 'package:fluxer_app/party/ready_check/ready_check_settings.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings_backup/backup_settings_entry.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_settings.dart';
import 'package:fluxer_app/party/spoken_roster/spoken_roster_settings.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_settings.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_settings.dart';
import 'package:fluxer_app/party/theme/party_comfort_section.dart';
import 'package:fluxer_app/party/triage/game_mode_settings_section.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_settings.dart';
import 'package:fluxer_app/party/voice_badges/voice_badges_settings.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_settings.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_settings.dart';
import 'package:fluxer_app/party/window/window_pin_section.dart';

/// The sections of the Gaming settings page, top to bottom.
const List<PartySettingsEntry> partyGamingSettingsRegistry =
    <PartySettingsEntry>[
      // One const PartySettingsEntry per line, with a trailing comma.
      kMatchCheckSettingsEntry,
      kPartyReadabilitySettingsEntry,
      kGameModeSettingsEntry,
      kGameModeSummarySettingsEntry,
      kHighlightWordsSettingsEntry,
      kQuickMessagesSettingsEntry,
      kSquadAlertsSettingsEntry,
      kMatchQuietSettingsEntry,
      kGlobalVoiceKeysSettingsEntry,
      kPartyRejoinVoiceSettingsEntry,
      kPartyOwnDevicesSettingsEntry,
      kReadyCheckSettingsEntry,
      kAudioDevicesSettingsEntry,
      kPartyOwnCuesSettingsEntry,
      kPartyPhonePushSoundsSettingsEntry,
      kSpokenRosterSettingsEntry,
      kWindowPinSettingsEntry,
      kDesktopAlertsSettingsEntry,
      kVoiceSpeakingSettingsEntry,
      kPartyShotCallerSettingsEntry,
      kVoiceBadgesSettingsEntry,
      kDesktopVoiceIndicatorsSettingsEntry,
      kHiddenSaverSettingsEntry,
      kStreamSaverSettingsEntry,
      kCalmMotionSettingsEntry,
      kReadHoldSettingsEntry,
      kNarrowShellSettingsEntry,
      kCompactHeaderSettingsEntry,
      kPartyQuickSwitcherSettingsEntry,
      kPartyChatSendBlipSettingsEntry,
      kPartyUploadFitSettingsEntry,
      kPartyCodeSettingsEntry,
      kLinkQualitySettingsEntry,
      kCallTimeSettingsEntry,
      kConnectionHistorySettingsEntry,
      kNowPlayingSettingsEntry,
      kPartyRecentSquadSettingsEntry,
      kPlayTimesSettingsEntry,
      kMessageRemindersSettingsEntry,
      kPartySettingsBackupEntry,
    ];

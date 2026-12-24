// The one file every Party package edits to keep a background listener alive
// while the signed-in shell is on screen. Add one import and one list line;
// nothing else lives here, so parallel additions merge cleanly (see
// .gitattributes in this folder). Guide: lib/party/README.md, "Background
// bindings".

import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:fluxer_app/party/audio_devices/audio_device_binding.dart';
import 'package:fluxer_app/party/audio_devices/default_output_binding.dart';
import 'package:fluxer_app/party/background/hidden_shell_start.dart';
import 'package:fluxer_app/party/background/hidden_video_suspend_binding.dart';
import 'package:fluxer_app/party/background/livekit_stats_monitors.dart';
import 'package:fluxer_app/party/call_time/break_reminder_controller.dart';
import 'package:fluxer_app/party/call_time/call_clock_provider.dart';
import 'package:fluxer_app/party/connection_history/connection_history_binding.dart';
import 'package:fluxer_app/party/desktop_toasts/incoming_call_binding.dart';
import 'package:fluxer_app/party/desktop_voice_indicator/desktop_voice_indicator_binding.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice.dart';
import 'package:fluxer_app/party/global_keys/global_keys_first_join_prompt.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_binding.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_binding.dart';
import 'package:fluxer_app/party/now_playing/now_playing_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/own_devices/own_device_notice_binding.dart';
import 'package:fluxer_app/party/play_times/play_reminder_binding.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_binding.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_binding.dart';
import 'package:fluxer_app/party/quick_switcher/recent_voice_recorder.dart';
import 'package:fluxer_app/party/quiet_status/game_mode_summary.dart';
import 'package:fluxer_app/party/ready_check/ready_check_controller.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_binding.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_binding.dart';
import 'package:fluxer_app/party/spoken_roster/spoken_roster_binding.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_binding.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_binding.dart';
import 'package:fluxer_app/party/triage/speech_quiet_binding.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_cue_controller.dart';
import 'package:fluxer_app/party/voice_rejoin/last_voice_recorder.dart';
import 'package:fluxer_app/party/voice_rejoin/pending_join_notice.dart';
import 'package:fluxer_app/party/voice_status_chip/self_transmit_announcer.dart';
import 'package:fluxer_app/party/voice_transmit/ptt_cue_controller.dart';
import 'package:fluxer_app/party/window/always_on_top.dart';

/// Subscribed, in this order, when the shell's route listeners mount, so
/// each provider stays alive and active while the shell is mounted, also
/// while Party is hidden. The subscriptions are manual listens, not
/// ref.watch: the hidden-window saver's TickerMode would pause a watch and
/// stop the binding. A change in a binding's value rebuilds nothing.
final List<ProviderListenable<Object?>> partyShellBindings =
    <ProviderListenable<Object?>>[
      // One provider per line, with a trailing comma.
      partyPttCueControllerProvider,
      voiceConnectionCueControllerProvider,
      globalKeysFirstJoinPromptProvider,
      gameModeSummaryBindingProvider,
      partyLastVoiceRecorderProvider,
      partyPendingJoinNoticeProvider,
      audioDeviceBindingProvider,
      partyAlwaysOnTopBindingProvider,
      partyCallAlertsShellBindingProvider,
      desktopVoiceIndicatorBindingProvider,
      hiddenVideoSuspendBindingProvider,
      partyRemoteAudioStatsMonitorBindingProvider,
      elevatedNoticeWatcherProvider,
      selfTransmitAnnouncerBindingProvider,
      defaultOutputBindingProvider,
      partyPushCueBindingProvider,
      partyRecentVoiceRecorderProvider,
      partyOwnDeviceNoticeBindingProvider,
      readyCheckBindingProvider,
      nowPlayingBindingProvider,
      partyOsQuietBindingProvider,
      partySpeechQuietBindingProvider,
      partyStreamSaverBindingProvider,
      partyRecentSquadBindingProvider,
      playReminderBindingProvider,
      quickMessageBindingProvider,
      shotCallerBindingProvider,
      spokenRosterBindingProvider,
      squadAlertBindingProvider,
      matchQuietBindingProvider,
      messageReminderBindingProvider,
      partyCallClockProvider,
      breakReminderProvider,
      connectionHistoryBindingProvider,
      partyShellMountedBindingProvider,
    ];

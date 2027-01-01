import 'dart:collection';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/notifications/desktop_message_notification_content.dart';
import 'package:fluxer_app/core/desktop/window/desktop_main_window.dart';
import 'package:fluxer_app/core/desktop/window/desktop_window_focus_provider.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/chat/services/message_notification_sfx_gate.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/profile/domain/presence_notification_policy.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/domain/tts_notification_mode.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words_provider.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_triage.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/triage/conversation_alert_window.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';
import 'package:fluxer_app/party/triage/message_urgency_sdk.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';
import 'package:fluxer_app/party/triage/triage_stats.dart';
import 'package:fluxer_dart/export.dart';

/// One alert output that asks the triage whether it may fire.
enum TriageOutput { toast, sound, tts }

/// Decisions remembered per message, so the toast, the sound and speech
/// agree and the conversation window counts each message once.
const int _kDecisionCacheCapacity = 200;

/// Reads the triage context at the moment a message arrives.
TriageContext readTriageContext(Ref ref) {
  final StreamerModeState streamer = ref.read(streamerModeProvider);
  return TriageContext(
    gameMode: ref.read(gameModeStateProvider).active,
    letThrough: ref.read(partySettingProvider(kGameModeLetThrough)),
    selfDnd: isPresenceDoNotDisturb(
      ref.read(userSettingsStatusProvider)?.status,
    ),
    streamerDisablesNotifications: streamer.shouldDisableNotifications,
    streamerDisablesSounds: streamer.shouldDisableSounds,
    streamerBreakthrough: ref.read(partySettingProvider(kStreamerBreakthrough)),
    osQuiet: readPartyOsQuietForTriage(ref),
  );
}

/// Decides, once per message, which alerts Game mode and streamer mode let
/// through, and keeps the counters.
class PartyTriageEngine {
  PartyTriageEngine(this._ref, {DateTime Function()? clock})
    : window = ConversationAlertWindow(clock: clock);

  final Ref _ref;

  /// Pacing of direct messages per conversation during Game mode.
  final ConversationAlertWindow window;

  final LinkedHashMap<String, TriageDecision> _decided =
      LinkedHashMap<String, TriageDecision>();

  /// The decision for [evt], for the signed-in user [uid].
  ///
  /// Never throws: if anything goes wrong the message is allowed, so a bug
  /// here can only cost a held alert, never a missed one.
  TriageDecision decide({required MessageCreated evt, required String uid}) {
    final String messageId = evt.event.message.id;
    final TriageDecision? known = _decided[messageId];
    if (known != null) {
      return known;
    }
    TriageDecision decision;
    try {
      decision = _decideFresh(evt, uid);
    } on Object catch (error, stackTrace) {
      talker.error('[GameMode] triage failed; allowing', error, stackTrace);
      return TriageDecision.allowAll;
    }
    _decided[messageId] = decision;
    while (_decided.length > _kDecisionCacheCapacity) {
      _decided.remove(_decided.keys.first);
    }
    return decision;
  }

  TriageDecision _decideFresh(MessageCreated evt, String uid) {
    final MessageResponseSchema message = evt.event.message;
    final TriageContext ctx = readTriageContext(_ref);
    final bool isDm = evt.snapshot.isDm;
    final bool direct = mentionsUserDirectly(message, uid);
    // A highlight word counts as a direct mention on this device
    // (lib/party/highlight_words): it gets through, counts as a mention in
    // "what waited" and alerts like one.
    final bool highlighted =
        !direct && partyHighlightMatchesSdk(_ref, message, uid);
    final bool mentionsMe = direct || highlighted;
    final String? activeChannelId = _ref.read(activeChannelIdProvider);
    final bool viewing =
        activeChannelId != null &&
        activeChannelId == message.channelId &&
        (!isFluxerDesktopOs || isDesktopMainWindowFocused());
    // Team only changes anything while Game mode is on; reading voice state
    // otherwise is wasted work.
    final bool inTeamChannel =
        ctx.gameMode &&
        !isDm &&
        !viewing &&
        _isTeamChannel(message.channelId, activeChannelId);
    final PartyUrgency urgency = classifyMessageUrgency(
      isDm: isDm,
      mentionsMeDirectly: mentionsMe,
      viewingChannel: viewing,
      isTeamChannel: inTeamChannel,
    );
    // The player wrote here or is looking at it: the next direct message in
    // this conversation is an answer they wait for, not part of an old burst.
    if (message.author.id == uid || viewing) {
      window.forget(message.channelId);
    }
    // Messages that would not alert anyway (own, blocked, muted, below the
    // notification level, system messages such as call or pin notices)
    // neither use up a conversation's alert nor count. The type filter
    // matches the desktop toast's.
    final bool wouldAlert =
        (message.type == MessageType.valueDefault ||
            message.type == MessageType.reply) &&
        isNotifiableMessageAuthor(
          message: message,
          currentUserId: uid,
          blockedUserIds: _ref.read(blockedUserIdsProvider),
        ) &&
        passesMessageNotificationRules(
          message: message,
          snapshot: evt.snapshot,
          selfIsDnd: false,
          highlighted: highlighted,
        );
    // A chat the player quieted on this device (lib/party/match_quiet).
    final MatchQuiet? quiet = partyMatchQuietFor(
      _ref,
      evt: evt,
      urgency: urgency,
      mentionsMe: mentionsMe,
    );
    AlertWindowVerdict verdict = AlertWindowVerdict.alert;
    // Nor does a message Do Not Disturb silences: the next one after it ends
    // is the conversation's first alert. The same for one a quiet holds.
    if (wouldAlert &&
        quiet == null &&
        !ctx.selfDnd &&
        ctx.gameMode &&
        urgency == PartyUrgency.direct &&
        ctx.letThrough == GameModeLetThrough.callsDmsMentions) {
      verdict = window.register(message.channelId, isMention: mentionsMe);
    }
    final TriageDecision decision = quiet != null
        ? kMatchQuietHeldDecision
        : decideTriage(
            urgency,
            ctx,
            window: verdict,
            inTeamChannel: inTeamChannel,
          );
    if (wouldAlert) {
      if (!ctx.selfDnd) {
        _ref.read(triageStatsProvider).record(urgency, decision);
      }
      // Do Not Disturb silences a message the triage lets through, so it
      // waited too. What a quiet holds is counted there and nowhere else.
      if (quiet != null) {
        partyMatchQuietRecordHeld(
          _ref,
          quiet: quiet,
          evt: evt,
          mentionsMe: mentionsMe,
        );
      } else if (ctx.gameMode &&
          (ctx.selfDnd ||
              TriageStats.outcomeOf(decision) == TriageOutcome.held) &&
          urgency != PartyUrgency.ambient) {
        _ref
            .read(heldSinceGameModeOnProvider.notifier)
            .recordHeld(
              channelId: message.channelId,
              isDm: isDm,
              isMention: mentionsMe,
              isHighlight: highlighted,
              guildId: evt.event.guildId,
              messageId: message.id,
            );
      }
    }
    return decision;
  }

  bool _isTeamChannel(String channelId, String? activeChannelId) {
    final VoiceSessionState voice = _ref.read(voiceSessionProvider);
    if (voice.isInVoice && voice.channelId == channelId) {
      return true;
    }
    return _ref.read(notificationPreferencesProvider).ttsNotificationMode ==
            TtsNotificationMode.forCurrentChannel &&
        activeChannelId == channelId;
  }
}

/// Starts [engine]'s conversation pacing afresh when it should: every time
/// Game mode turns on, and for a conversation the player opens (selects it,
/// or brings the window to the front with it open).
void _resetPacingOnUserIntent(Ref ref, PartyTriageEngine engine) {
  void forgetActive() {
    final String? channelId = ref.read(activeChannelIdProvider);
    if (channelId != null) {
      engine.window.forget(channelId);
    }
  }

  ref
    ..listen<bool>(
      gameModeStateProvider.select((GameModeState s) => s.active),
      (bool? previous, bool next) {
        if (next && !(previous ?? false)) {
          engine.window.clear();
        }
      },
    )
    ..listen<String?>(activeChannelIdProvider, (String? _, String? _) {
      forgetActive();
    })
    ..listen<bool>(desktopWindowFocusedProvider, (bool? _, bool focused) {
      if (focused) {
        forgetActive();
      }
    });
}

/// The triage engine for this session.
final Provider<PartyTriageEngine> partyTriageEngineProvider =
    Provider<PartyTriageEngine>((Ref ref) {
      final PartyTriageEngine engine = PartyTriageEngine(ref);
      _resetPacingOnUserIntent(ref, engine);
      return engine;
    }, name: 'partyTriageEngine');

/// The triage decision for [evt]; hook for alert outputs that need more
/// than a yes or no (the desktop toast needs [TriageDecision.redactToast]).
TriageDecision partyTriageDecide(
  Ref ref, {
  required MessageCreated evt,
  required String uid,
}) => ref.read(partyTriageEngineProvider).decide(evt: evt, uid: uid);

/// Whether [output] may alert for [evt]. Upstream alert code calls this
/// after its own checks; it can only hold an alert back.
bool partyTriageAllows(
  Ref ref, {
  required MessageCreated evt,
  required String uid,
  required TriageOutput output,
}) {
  final TriageDecision decision = partyTriageDecide(ref, evt: evt, uid: uid);
  return switch (output) {
    TriageOutput.toast => decision.toast,
    TriageOutput.sound => decision.sound,
    TriageOutput.tts => decision.tts,
  };
}

/// Whether the desktop toast may show: notifications on, streamer mode not
/// hiding it (unless the breakthrough applies), and the triage allowing it.
bool partyDesktopPopupsEnabled({
  required bool notificationsEnabled,
  required bool streamerDisablesNotifications,
  required TriageDecision triage,
}) =>
    notificationsEnabled &&
    (!streamerDisablesNotifications || triage.redactToast) &&
    triage.toast;

/// The toast shown in streamer mode for a DM or a mention: the app's name
/// and a generic line, with no sender, message, server text or avatar. The
/// guild stays so a click still opens the right conversation.
DesktopMessageNotificationContent partyRedactedToastContent(
  DesktopMessageNotificationContent original, {
  required FluxerLocalizations l10n,
  required String productName,
  required bool isDm,
}) => DesktopMessageNotificationContent(
  title: productName,
  body: isDm ? l10n.partyStreamerDmAlert : l10n.partyStreamerMentionAlert,
  guildId: original.guildId,
);

/// [partyRedactedToastContent] with the strings read from [ref].
DesktopMessageNotificationContent partyRedactedToastContentFor(
  Ref ref,
  DesktopMessageNotificationContent original, {
  required bool isDm,
}) => partyRedactedToastContent(
  original,
  l10n: ref.read(appLocalizationsProvider),
  productName: ref.read(instanceRuntimeConfigProvider).productName,
  isDm: isDm,
);

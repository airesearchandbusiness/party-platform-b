import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_pip_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_call.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_controller.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_relationships.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_settings.dart';
import 'package:fluxer_app/shared/utils/display_name.dart';

typedef _CallTarget = ({String? guildId, String channelId, bool accruing});

/// Who is in the player's call now; null without a call or an account. It is
/// compared by value, so muting or speaking changes nothing here.
final Provider<RecentSquadRoster?> recentSquadRosterProvider =
    Provider.autoDispose<RecentSquadRoster?>((Ref ref) {
      final String? accountId = accountUserIdOrNull(ref, watch: true);
      if (accountId == null) {
        return null;
      }
      final String? callKey = ref.watch(
        voiceSessionProvider.select(voiceSessionParticipantsKey),
      );
      if (callKey == null) {
        return null;
      }
      final _CallTarget target = ref.watch(
        voiceSessionProvider.select(
          (VoiceSessionState s) => (
            guildId: s.guildId == null || s.guildId!.isEmpty ? null : s.guildId,
            channelId: s.channelId ?? '',
            accruing: s.isConnected && !s.isReconnecting,
          ),
        ),
      );
      return RecentSquadRoster(
        accountId: accountId,
        callKey: callKey,
        guildId: target.guildId,
        channelId: target.channelId,
        accruing: target.accruing,
        people: <String, RecentSquadRosterPerson>{
          for (final VoiceChannelParticipantData row in ref.watch(
            voiceChannelParticipantsProvider(callKey),
          ))
            if (row.userId.isNotEmpty && row.userId != accountId)
              row.userId: (
                name: resolveDisplayName(
                  globalName: row.user?.globalName,
                  username: row.user?.username ?? '',
                ),
                bot: (row.user?.bot ?? false) || (row.user?.system ?? false),
              ),
        },
      );
    }, name: 'recentSquadRoster');

/// The roster while the player wants the list; null when it is switched
/// off, which also drops the roster subscription.
final Provider<RecentSquadRoster?> _recordedRosterProvider =
    Provider.autoDispose<RecentSquadRoster?>(
      (Ref ref) => ref.watch(partySettingProvider(kPartyRecentSquadEnabled))
          ? ref.watch(recentSquadRosterProvider)
          : null,
      name: 'recentSquadRecordedRoster',
    );

/// Feeds the controller with the running call and the blocked people, and
/// writes the call down every few minutes in case the app is killed.
/// Registered in `partyShellBindings`.
final Provider<void> partyRecentSquadBindingProvider = Provider<void>((
  Ref ref,
) {
  Timer? checkpointTimer;
  void stopTimer() {
    checkpointTimer?.cancel();
    checkpointTimer = null;
  }

  ref.onDispose(stopTimer);

  void logError(Object error, StackTrace stackTrace) =>
      talker.error('[RecentSquad] binding failed', error, stackTrace);

  void guarded(void Function() body) {
    if (!ref.mounted) {
      return;
    }
    try {
      body();
    } on Object catch (error, stackTrace) {
      logError(error, stackTrace);
    }
  }

  void deliverBlocked(AsyncValue<Map<String, Friend>> relationships) {
    final Set<String>? blockedIds = recentSquadBlockedIds(relationships);
    if (blockedIds != null) {
      ref.read(partyRecentSquadProvider.notifier).setBlocked(blockedIds);
    }
  }

  void deliverRoster(RecentSquadRoster? roster) {
    ref.read(partyRecentSquadProvider.notifier).observe(roster);
    if (roster == null) {
      stopTimer();
    } else {
      checkpointTimer ??= Timer.periodic(
        kRecentSquadCheckpoint,
        (_) => guarded(
          () => ref.read(partyRecentSquadProvider.notifier).checkpoint(),
        ),
      );
    }
  }

  // Nothing is delivered while this provider builds: Riverpod forbids
  // writing another provider then. The microtask delivers what is current.
  bool started = false;
  try {
    ref
      // Keeps the controller listened to, so that its own account listener
      // runs on time instead of being paused.
      ..listen<RecentSquadState>(
        partyRecentSquadProvider,
        (_, _) {},
        onError: logError,
      )
      ..listen<AsyncValue<Map<String, Friend>>>(
        recentSquadRelationshipsProvider,
        (_, AsyncValue<Map<String, Friend>> next) {
          if (started) {
            guarded(() => deliverBlocked(next));
          }
        },
        onError: logError,
      )
      ..listen<RecentSquadRoster?>(_recordedRosterProvider, (
        _,
        RecentSquadRoster? next,
      ) {
        if (started) {
          guarded(() => deliverRoster(next));
        }
      }, onError: logError);
  } on Object catch (error, stackTrace) {
    logError(error, stackTrace);
  }
  scheduleMicrotask(() {
    started = true;
    // Blocked people first, so that none is written down.
    guarded(() => deliverBlocked(ref.read(recentSquadRelationshipsProvider)));
    guarded(() => deliverRoster(ref.read(_recordedRosterProvider)));
  });
}, name: 'partyRecentSquadBinding');

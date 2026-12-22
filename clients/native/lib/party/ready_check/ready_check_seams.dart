// Everything a ready check reads from and does to the rest of the app, one
// provider each, so the controller can be tested without a server.
//
// None of these may throw while signed out, and each one looks at the voice
// session first: outside a call nothing here touches the account, the
// database or the gateway.

import 'dart:async';

import 'package:clock/clock.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as database;
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/providers/guild/guild_composer_access_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_immunity_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_tracker.dart';
import 'package:fluxer_app/features/chat/utils/composer/slowmode_utils.dart';
import 'package:fluxer_app/features/chat/utils/messages/client_nonce.dart';
import 'package:fluxer_app/features/dm/domain/dm_channel_types.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/providers/guild_sync_provider.dart';
import 'package:fluxer_app/features/guilds/services/guild_verification.dart';
import 'package:fluxer_app/features/profile/domain/presence_notification_policy.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_announcer_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/ready_check/ready_check_decision.dart';
import 'package:fluxer_app/party/ready_check/ready_check_message.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';
import 'package:fluxer_app/party/ready_check/ready_check_reactions.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

/// How long a start waits to learn whether the chat accepts messages before
/// it lets the server decide.
const Duration kReadyCheckComposerAccessWait = Duration(seconds: 2);

/// People asked for per emoji and page, and how many pages.
const int kReadyCheckReactorPageSize = 100;
const int kReadyCheckReactorPages = 2;

/// The gateway's events in wire order, null without a session to have them.
final Provider<Stream<GatewayEvent>?> readyCheckEventsProvider =
    Provider<Stream<GatewayEvent>?>(
      (Ref ref) => ref.watch(gatewayHasAuthTokenProvider)
          ? ref.watch(gatewayConnectionProvider).events
          : null,
      name: 'readyCheckEventsProvider',
    );

/// The call this device is in, null outside one. A drop that is being
/// reconnected is still the same call.
final Provider<ReadyCheckCall?> readyCheckCallProvider =
    Provider<ReadyCheckCall?>((Ref ref) {
      final (bool inCall, String? guildId, String? channelId) = ref.watch(
        voiceSessionProvider.select(
          (VoiceSessionState s) =>
              (s.isConnected || s.isReconnecting, s.guildId, s.channelId),
        ),
      );
      if (!inCall || channelId == null || channelId.isEmpty) {
        return null;
      }
      final String? accountId = accountUserIdOrNull(ref, watch: true);
      if (accountId == null) {
        return null;
      }
      return ReadyCheckCall(
        accountId: accountId,
        guildId: guildId,
        channelId: channelId,
      );
    }, name: 'readyCheckCallProvider');

/// Connected to the call and not reconnecting to it.
final Provider<bool> readyCheckConnectedProvider = Provider<bool>(
  (Ref ref) => ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) =>
          s.isConnected &&
          !s.isReconnecting &&
          (s.channelId?.isNotEmpty ?? false),
    ),
  ),
  name: 'readyCheckConnectedProvider',
);

/// How many others are in the call, for the start controls. Reads only the
/// voice states: a button must not make the app load profiles, so a bot
/// whose membership is not known is counted here. A start asks the full
/// [readyCheckRosterProvider] and says so in a toast.
final Provider<int> readyCheckOthersInCallProvider = Provider.autoDispose<int>((
  Ref ref,
) {
  final ReadyCheckCall? call = ref.watch(readyCheckCallProvider);
  if (call == null) {
    return 0;
  }
  return <String>{
    for (final VoiceState s in _watchVoiceStates(ref, call))
      if (s.userId != call.accountId && !(s.member?.user.bot ?? false))
        s.userId,
  }.length;
}, name: 'readyCheckOthersInCallProvider');

List<VoiceState> _watchVoiceStates(Ref ref, ReadyCheckCall call) =>
    switch (call.guildId) {
      final String guildId => ref.watch(
        voiceStatesInChannelProvider(guildId, call.channelId),
      ),
      null => ref.watch(voiceStatesInPrivateChannelProvider(call.channelId)),
    };

/// The people in the call, without bots. Someone whose profile has not
/// loaded is listed without a name.
final Provider<ReadyCheckRoster> readyCheckRosterProvider =
    Provider.autoDispose<ReadyCheckRoster>((Ref ref) {
      final ReadyCheckCall? call = ref.watch(readyCheckCallProvider);
      if (call == null) {
        return const ReadyCheckRoster();
      }
      final String? guildId = call.guildId;
      final String key = guildId == null
          ? voiceDmChannelParticipantsFamilyKey(call.channelId)
          : voiceChannelParticipantsFamilyKey(guildId, call.channelId);
      final List<VoiceState> states = _watchVoiceStates(ref, call);
      if (states.isEmpty) {
        return const ReadyCheckRoster();
      }
      final Map<String, database.User> rows = <String, database.User>{
        for (final VoiceChannelParticipantData p in ref.watch(
          voiceChannelParticipantsProvider(key),
        ))
          p.userId: ?p.user,
      };
      final Map<String, String> guildNames = <String, String>{
        if (guildId != null)
          for (final VoiceSidebarParticipant p in ref.watch(
            voiceChannelSidebarParticipantsProvider(key),
          ))
            p.userId: p.displayName,
      };
      final Set<String> bots = <String>{
        for (final VoiceState s in states)
          if (s.member?.user.bot ?? false) s.userId,
        for (final database.User row in rows.values)
          if (row.bot) row.id,
      };
      String? nameOf(String id) {
        final database.User? row = rows[id];
        final String name =
            guildNames[id] ?? row?.globalName ?? row?.username ?? '';
        return name.trim().isEmpty ? null : name;
      }

      final Set<String> ids = <String>{
        // Names first, in the order the call shows them.
        ...guildNames.keys,
        ...rows.keys,
        for (final VoiceState s in states) s.userId,
      };
      final Set<String> present = <String>{
        for (final VoiceState s in states) s.userId,
      };
      return ReadyCheckRoster(<ReadyCheckPerson>[
        for (final String id in ids)
          if (present.contains(id) && !bots.contains(id))
            ReadyCheckPerson(id: id, name: nameOf(id)),
      ]);
    }, name: 'readyCheckRosterProvider');

/// Whether the gateway session is up right now, so that what it reports
/// about the call is complete.
final Provider<bool Function()> readyCheckOnlineProvider =
    Provider<bool Function()>(
      (Ref ref) =>
          () =>
              ref.read(gatewayHasAuthTokenProvider) &&
              ref.read(gatewayReadyProvider) &&
              ref.read(gatewayConnectionProvider).state ==
                  GatewayState.connected,
      name: 'readyCheckOnlineProvider',
    );

/// Asks the gateway to send this device everything of the call's community.
///
/// In a community of more than 250 members the server sends a session other
/// people's messages and reactions only for the community on its screen, so
/// a check in the call would never arrive while another one is open. Never
/// asked while offline: the request would take the single waiting slot from
/// the community the player is looking at.
final Provider<void Function(ReadyCheckCall call)> readyCheckGuildSyncProvider =
    Provider<void Function(ReadyCheckCall call)>(
      (Ref ref) => (ReadyCheckCall call) {
        final String? guildId = call.guildId;
        if (guildId == null || !ref.read(readyCheckOnlineProvider)()) {
          return;
        }
        ref
            .read(guildSyncProvider(call.accountId).notifier)
            .syncIfNeeded(guildId);
      },
      name: 'readyCheckGuildSyncProvider',
    );

/// The requests a ready check makes.
abstract interface class ReadyCheckApi {
  /// Posts the message once, silently, and returns its id.
  Future<String> send({
    required String channelId,
    required String content,
    required String nonce,
  });

  Future<void> react({
    required String channelId,
    required String messageId,
    required ReadyAnswer answer,
  });

  Future<void> unreact({
    required String channelId,
    required String messageId,
    required ReadyAnswer answer,
  });

  Future<void> delete({required String channelId, required String messageId});

  /// The ids of everyone who reacted with [answer].
  Future<List<String>> reactors({
    required String channelId,
    required String messageId,
    required ReadyAnswer answer,
  });

  /// The id of an own message that was posted although [send] failed.
  Future<String?> findSent({
    required String channelId,
    required String content,
    required String nonce,
  });
}

final Provider<ReadyCheckApi> readyCheckApiProvider = Provider<ReadyCheckApi>(
  _LiveReadyCheckApi.new,
  name: 'readyCheckApiProvider',
);

class _LiveReadyCheckApi implements ReadyCheckApi {
  const _LiveReadyCheckApi(this._ref);

  final Ref _ref;

  @override
  Future<String> send({
    required String channelId,
    required String content,
    required String nonce,
  }) async {
    final SlowmodeTracker tracker = _ref.read(slowmodeTrackerProvider.notifier);
    final DateTime startedAt = DateTime.now();
    final Message sent;
    try {
      sent = await _ref
          .read(messageRepositoryProvider)
          .sendMessage(
            channelId: channelId,
            content: content,
            clientNonce: nonce,
            messageFlags: messageFlagSuppressNotifications,
          );
    } on Object catch (error) {
      applySlowmodeRateLimitError(
        tracker: tracker,
        channelId: channelId,
        error: error,
      );
      rethrow;
    }
    try {
      if (!await _isSlowmodeImmune(_ref, channelId)) {
        tracker.updateSendTimestamp(
          channelId,
          sent.timestamp.isAfter(startedAt) ? sent.timestamp : startedAt,
        );
      }
    } on Object catch (error) {
      // The message is out; a missed composer countdown must not undo it.
      talker.warning(
        '[Party][ReadyCheck] slow mode note failed: ${error.runtimeType}',
      );
    }
    return sent.id;
  }

  // Reactions go straight to the API, without the session id that the
  // message repository adds: the gateway leaves the session it names out of
  // the event, and then neither this check nor the open chat would hear of
  // the player's own answer.
  @override
  Future<void> react({
    required String channelId,
    required String messageId,
    required ReadyAnswer answer,
  }) => _ref
      .read(fluxerClientProvider)
      .channels
      .addReaction(
        channelId: channelId,
        messageId: messageId,
        emoji: readyCheckEmoji(answer),
      );

  @override
  Future<void> unreact({
    required String channelId,
    required String messageId,
    required ReadyAnswer answer,
  }) => _ref
      .read(fluxerClientProvider)
      .channels
      .removeOwnReaction(
        channelId: channelId,
        messageId: messageId,
        emoji: readyCheckEmoji(answer),
      );

  @override
  Future<void> delete({required String channelId, required String messageId}) =>
      _ref
          .read(messageRepositoryProvider)
          .deleteMessage(channelId: channelId, messageId: messageId);

  @override
  Future<List<String>> reactors({
    required String channelId,
    required String messageId,
    required ReadyAnswer answer,
  }) async {
    final List<String> ids = <String>[];
    String? after;
    for (int page = 0; page < kReadyCheckReactorPages; page++) {
      final ReactionUsersPageResponse response = await _ref
          .read(fluxerClientProvider)
          .channels
          .listReactionUsersV2(
            channelId: channelId,
            messageId: messageId,
            emoji: readyCheckEmoji(answer),
            limit: kReadyCheckReactorPageSize,
            after: after,
          );
      ids.addAll(response.items.map((UserPartialResponse u) => u.id));
      after = response.nextAfter;
      if (!response.hasMore || after == null) {
        break;
      }
    }
    return ids;
  }

  @override
  Future<String?> findSent({
    required String channelId,
    required String content,
    required String nonce,
  }) => _ref
      .read(messageRepositoryProvider)
      .findUnseenOwnSend(
        channelId: channelId,
        clientNonce: nonce,
        content: content,
        attachmentFilenames: const <String>[],
      );
}

/// Whether a failed request says that the message no longer exists.
bool readyCheckMessageIsGone(Object error) =>
    error is DioException && error.response?.statusCode == 404;

/// Whether the server certainly refused the request. Without an answer, or
/// with a gateway error in its place, the message may still have been posted.
bool readyCheckSendWasRefused(Object error) {
  final int? status = error is DioException ? error.response?.statusCode : null;
  return status != null && status < 500;
}

/// How long slow mode still blocks, if [error] says it does.
Duration? readyCheckSlowModeFrom(Object error) =>
    isSlowmodeRateLimitedError(error)
    ? Duration(milliseconds: slowmodeRetryAfterMsFromError(error) ?? 0)
    : null;

/// The player's own two reactions on a message, as its row in the database
/// changes. Only for answers given by clicking a reaction in the chat: that
/// path tells the gateway to leave this session out, so no event comes.
/// Silent while the row is missing.
final Provider<
  Stream<ReadyCheckOwnReactions> Function(ReadyCheckCall call, String messageId)
>
readyCheckOwnReactionsProvider =
    Provider<
      Stream<ReadyCheckOwnReactions> Function(
        ReadyCheckCall call,
        String messageId,
      )
    >(
      (Ref ref) =>
          (ReadyCheckCall call, String messageId) => ref
              .read(fluxerDatabaseProvider)
              .messageDao
              .watchMessage(call.channelId, messageId)
              .where((database.Message? row) => row != null)
              .map(
                (database.Message? row) =>
                    readyCheckOwnReactions(row!.reactionsJson),
              )
              .distinct(),
      name: 'readyCheckOwnReactionsProvider',
    );

/// The player's two reactions in a stored reaction list.
ReadyCheckOwnReactions readyCheckOwnReactions(String reactionsJson) {
  final List<Reaction> reactions = Message.reactionsFromStorageJson(
    reactionsJson,
  );
  bool held(String emoji) => reactions.any(
    (Reaction r) => !r.isCustom && r.emoji == emoji && r.hasReacted,
  );
  return (ready: held(kReadyEmoji), notReady: held(kNotReadyEmoji));
}

/// What a start needs to know about the chat, read fresh for each start.
typedef ReadyCheckStartContext = ({
  int? permissionBits,
  bool composerAllowed,
  bool recipientIsBotOrSystem,
  Duration slowModeRemaining,
});

final Provider<Future<ReadyCheckStartContext> Function(ReadyCheckCall call)>
readyCheckStartContextProvider =
    Provider<Future<ReadyCheckStartContext> Function(ReadyCheckCall call)>(
      (Ref ref) =>
          (ReadyCheckCall call) => _readStartContext(ref, call),
      name: 'readyCheckStartContextProvider',
    );

Future<ReadyCheckStartContext> _readStartContext(
  Ref ref,
  ReadyCheckCall call,
) async {
  final String channelId = call.channelId;
  final bool isGuild = call.guildId != null;
  final int? bits = isGuild
      ? await _permissionBits(ref, call.accountId, channelId)
      : null;
  final GuildComposerAccess? access = await _composerAccess(ref, channelId);
  final DmConversation? dm = isGuild
      ? null
      : findDmById(ref.read(dmViewModelProvider).conversations, channelId);
  return (
    permissionBits: bits,
    composerAllowed: access?.canAccess ?? true,
    recipientIsBotOrSystem: dm != null && isBotOrSystemDmRecipient(dm),
    slowModeRemaining: isGuild
        ? await _slowModeRemaining(ref, channelId)
        : Duration.zero,
  );
}

Future<int?> _permissionBits(
  Ref ref,
  String accountId,
  String channelId,
) async {
  // Not readEffectiveGuildChannelPermissionBits: it answers 0, "nothing
  // allowed", when the permissions are simply not known yet.
  final ChannelPermissionCache cache = ref.read(
    channelPermissionCacheProvider(accountId).notifier,
  );
  final int? known = cache.getChannelBits(channelId);
  if (known != null) {
    return known;
  }
  await cache.rebuildChannel(channelId);
  return cache.getChannelBits(channelId);
}

/// Null when there is no answer in time; the server then decides.
Future<GuildComposerAccess?> _composerAccess(Ref ref, String channelId) async {
  final Completer<GuildComposerAccess?> answered =
      Completer<GuildComposerAccess?>();
  void take(AsyncValue<GuildComposerAccess> value) {
    if (!answered.isCompleted && (value.hasValue || value.hasError)) {
      answered.complete(value.value);
    }
  }

  // Held while waiting: the provider disposes itself without a listener.
  final ProviderSubscription<AsyncValue<GuildComposerAccess>> sub = ref.listen(
    guildComposerAccessProvider(channelId),
    (_, AsyncValue<GuildComposerAccess> next) => take(next),
  );
  try {
    take(sub.read());
    return await answered.future.timeout(
      kReadyCheckComposerAccessWait,
      onTimeout: () => null,
    );
  } finally {
    sub.close();
  }
}

Future<bool> _isSlowmodeImmune(Ref ref, String channelId) =>
    ref.read(isSlowmodeImmuneProvider(channelId).future);

Future<Duration> _slowModeRemaining(Ref ref, String channelId) async {
  final database.Channel? row = await ref
      .read(fluxerDatabaseProvider)
      .channelDao
      .getChannelById(channelId);
  final int rateLimit = row?.rateLimitPerUser ?? 0;
  if (rateLimit <= 0 || await _isSlowmodeImmune(ref, channelId)) {
    return Duration.zero;
  }
  return ref
      .read(slowmodeTrackerProvider.notifier)
      .remainingFor(channelId, rateLimit);
}

/// Whether someone else's check may be spoken now.
final Provider<bool Function()> readyCheckMayAnnounceProvider =
    Provider<bool Function()>(
      (Ref ref) =>
          () => readyCheckAnnouncementAllowed(
            selfDnd: isPresenceDoNotDisturb(
              ref.read(userSettingsStatusProvider)?.status,
            ),
            streamerDisablesNotifications: ref
                .read(streamerModeProvider)
                .shouldDisableNotifications,
          ),
      name: 'readyCheckMayAnnounceProvider',
    );

/// Speaks to a screen reader, through upstream's call announcer.
final Provider<void Function(String message)> readyCheckAnnouncerProvider =
    Provider<void Function(String message)>(
      (Ref ref) =>
          (String message) =>
              ref.read(voiceCallAnnouncerProvider.notifier).announce(message),
      name: 'readyCheckAnnouncerProvider',
    );

final Provider<DateTime Function()> readyCheckClockProvider =
    Provider<DateTime Function()>(
      (Ref ref) => clock.now,
      name: 'readyCheckClockProvider',
    );

final Provider<Timer Function(Duration delay, void Function() run)>
readyCheckTimerProvider =
    Provider<Timer Function(Duration delay, void Function() run)>(
      (Ref ref) => Timer.new,
      name: 'readyCheckTimerProvider',
    );

final Provider<String Function()> readyCheckNonceProvider =
    Provider<String Function()>(
      (Ref ref) => clientNonceGenerator.next,
      name: 'readyCheckNonceProvider',
    );

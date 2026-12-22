import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show KeepAliveLink;
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/channel_permission_reads.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/data/message_repository.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/dm/data/dm_repository.dart';
import 'package:fluxer_app/features/dm/providers/dm_providers.dart';
import 'package:fluxer_app/features/friends/data/friend_repository.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/guilds/utils/invites/invite_code.dart';
import 'package:fluxer_app/features/settings/utils/guild/guild_invites_utils.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/providers/voice_pip_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_view.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_dart/export.dart';

/// The invitation sent to one person: an hour, one use. `unique` matters:
/// without it the server hands out the same single-use code again, and the
/// second person could not join with it.
const ChannelInviteCreateRequest kRecentSquadInviteRequest =
    ChannelInviteCreateRequest(maxAge: 3600, maxUses: 1, unique: true);

/// The network steps of an invitation, in the order they run.
abstract interface class RecentSquadInviteSender {
  /// Opens, or finds, the direct message channel with [userId].
  Future<String> openDm(String userId);

  /// Creates an invitation to [channelId] and answers with its link.
  Future<String> createInviteLink(String channelId);

  Future<void> sendLink({required String dmChannelId, required String link});
}

class _ApiInviteSender implements RecentSquadInviteSender {
  const _ApiInviteSender({
    required this.client,
    required this.dms,
    required this.messages,
    required this.inviteBaseUrl,
  });

  final FluxerClient client;
  final DmRepository dms;
  final MessageRepository messages;
  final String inviteBaseUrl;

  @override
  Future<String> openDm(String userId) => dms.ensureDmChannel(userId);

  @override
  Future<String> createInviteLink(String channelId) async {
    final String code = inviteCodeOf(
      await client.invites.createChannelInvite(
        channelId: channelId,
        body: kRecentSquadInviteRequest,
      ),
    );
    if (code.isEmpty) {
      throw StateError('The invitation has no code');
    }
    return GuildInvitesUtils.buildInviteUrl(
      inviteBaseUrl: inviteBaseUrl,
      code: code,
    );
  }

  @override
  Future<void> sendLink({
    required String dmChannelId,
    required String link,
  }) async {
    await messages.sendMessage(channelId: dmChannelId, content: link);
  }
}

/// Tests replace it, so that nothing reaches the network.
final Provider<RecentSquadInviteSender> recentSquadInviteSenderProvider =
    Provider.autoDispose<RecentSquadInviteSender>(
      (Ref ref) => _ApiInviteSender(
        client: ref.watch(fluxerClientProvider),
        dms: ref.watch(dmRepositoryProvider),
        messages: ref.watch(messageRepositoryProvider),
        inviteBaseUrl: ref.watch(instanceInviteBaseUrlProvider),
      ),
      name: 'recentSquadInviteSender',
    );

typedef _Connection = ({bool connected, String? guildId, String? channelId});

_Connection _connectionOf(VoiceSessionState s) =>
    (connected: s.isConnected, guildId: s.guildId, channelId: s.channelId);

/// The guild voice channel the player is connected to, if they may invite
/// people to exactly that channel and direct messages are on.
final FutureProvider<RecentSquadInviteTarget?> recentSquadInviteTargetProvider =
    FutureProvider.autoDispose<RecentSquadInviteTarget?>((Ref ref) async {
      final String? accountId = accountUserIdOrNull(ref, watch: true);
      final bool dmsDisabled = ref.watch(
        instanceRuntimeConfigProvider.select(
          (config) => config.directMessagesDisabled,
        ),
      );
      final (:bool connected, :String? guildId, :String? channelId) = ref.watch(
        voiceSessionProvider.select(_connectionOf),
      );
      if (accountId == null ||
          dmsDisabled ||
          !connected ||
          guildId == null ||
          guildId.isEmpty ||
          channelId == null ||
          channelId.isEmpty) {
        return null;
      }
      // Asks again when the channel's permissions change.
      ref.watch(
        channelPermissionCacheProvider(
          accountId,
        ).select((ChannelPermissionCaches c) => c.effective[channelId]),
      );
      final int bits = await readEffectiveGuildChannelPermissionBitsRef(
        ref: ref,
        channelId: channelId,
      );
      return hasPermission(bits, Permission.createInstantInvite)
          ? (guildId: guildId, channelId: channelId)
          : null;
    }, name: 'recentSquadInviteTarget');

typedef RecentSquadRequest = (String userId, RecentSquadAction action);

/// What is running, and who was already invited to the current call.
@immutable
final class RecentSquadActionsState {
  const RecentSquadActionsState({
    this.inFlight = const <RecentSquadRequest>{},
    this.invitedIds = const <String>{},
  });

  final Set<RecentSquadRequest> inFlight;
  final Set<String> invitedIds;

  bool isRunning(String userId, RecentSquadAction action) =>
      inFlight.contains((userId, action));

  RecentSquadInviteState inviteStateOf(String userId) {
    if (invitedIds.contains(userId)) {
      return RecentSquadInviteState.sent;
    }
    return isRunning(userId, RecentSquadAction.invite)
        ? RecentSquadInviteState.sending
        : RecentSquadInviteState.none;
  }

  @override
  bool operator ==(Object other) =>
      other is RecentSquadActionsState &&
      setEquals(other.inFlight, inFlight) &&
      setEquals(other.invitedIds, invitedIds);

  @override
  int get hashCode => Object.hash(
    Object.hashAllUnordered(inFlight),
    Object.hashAllUnordered(invitedIds),
  );
}

/// The list's requests. They use this provider's own ref and keep it alive
/// while they run, so closing the list neither cancels them nor hides how
/// they ended. A request stops reporting when the account changes.
class RecentSquadActions extends Notifier<RecentSquadActionsState> {
  @override
  RecentSquadActionsState build() {
    // An invitation counts for one call.
    ref.listen<String?>(
      voiceSessionProvider.select(voiceSessionParticipantsKey),
      (_, _) => state = RecentSquadActionsState(inFlight: state.inFlight),
    );
    return const RecentSquadActionsState();
  }

  Future<void> addFriend(String userId) =>
      _run(userId, RecentSquadAction.addFriend, (_Request request) async {
        final FriendRepository friends = ref.read(friendRepositoryProvider);
        try {
          await friends.sendFriendRequest(userId);
          if (request.isCurrent) {
            request.toasts.show(
              FluxerToast(
                message: request.l10n.dmFriendRequestSentToast,
                variant: FluxerToastVariant.success,
              ),
            );
          }
        } on Object catch (error, stackTrace) {
          talker.error('[RecentSquad] add friend failed', error, stackTrace);
          if (request.isCurrent) {
            await showApiErrorFromRoot(ApiErrorAction.sendFriendRequest, error);
          }
        }
      });

  Future<void> acceptRequest(String userId) => _run(
    userId,
    RecentSquadAction.acceptRequest,
    (_Request request) async {
      final FriendRepository friends = ref.read(friendRepositoryProvider);
      try {
        // The row changes with the stored relationship; no toast needed.
        await friends.acceptFriendRequest(userId);
      } on Object catch (error, stackTrace) {
        talker.error('[RecentSquad] accept failed', error, stackTrace);
        if (request.isCurrent) {
          await showApiErrorFromRoot(ApiErrorAction.acceptFriendRequest, error);
        }
      }
    },
  );

  /// Sends [userId] a link to the call in [target] as a direct message.
  /// [name] is for the toast.
  Future<void> invite({
    required String userId,
    required String name,
    required RecentSquadInviteTarget target,
  }) {
    if (state.invitedIds.contains(userId)) {
      return Future<void>.value();
    }
    return _run(userId, RecentSquadAction.invite, (_Request request) async {
      final RecentSquadInviteSender sender = ref.read(
        recentSquadInviteSenderProvider,
      );
      bool stopped() {
        if (request.isCurrent && _mayInvite(userId, target)) {
          return false;
        }
        request.toasts.show(
          FluxerToast(message: request.l10n.partyRecentSquadInviteNotSent),
        );
        return true;
      }

      try {
        // The direct message first: when it is refused, no unused
        // invitation is left behind.
        final String dmChannelId = await sender.openDm(userId);
        if (stopped()) {
          return;
        }
        final String link = await sender.createInviteLink(target.channelId);
        if (stopped()) {
          return;
        }
        await sender.sendLink(dmChannelId: dmChannelId, link: link);
        if (!request.isCurrent) {
          return;
        }
        if (_isConnectedTo(target)) {
          state = RecentSquadActionsState(
            inFlight: state.inFlight,
            invitedIds: <String>{...state.invitedIds, userId},
          );
        }
        request.toasts.show(
          FluxerToast(
            message: request.l10n.partyRecentSquadInviteSent(name),
            variant: FluxerToastVariant.success,
          ),
        );
      } on Object catch (error, stackTrace) {
        talker.error('[RecentSquad] invite failed', error, stackTrace);
        if (request.isCurrent) {
          request.toasts.show(
            FluxerToast(
              message: request.l10n.dmInviteSendFailed,
              variant: FluxerToastVariant.danger,
            ),
          );
        }
      }
    });
  }

  bool _isConnectedTo(RecentSquadInviteTarget target) =>
      _connectionOf(ref.read(voiceSessionProvider)) ==
      (connected: true, guildId: target.guildId, channelId: target.channelId);

  bool _mayInvite(String userId, RecentSquadInviteTarget target) =>
      _isConnectedTo(target) &&
      !(ref.read(friendsListProvider).value ?? const <Friend>[]).any(
        (Friend f) => f.id == userId && f.friendStatus == FriendStatus.blocked,
      );

  /// Runs [body] once at a time per person and action.
  Future<void> _run(
    String userId,
    RecentSquadAction action,
    Future<void> Function(_Request request) body,
  ) async {
    if (state.isRunning(userId, action)) {
      return;
    }
    final KeepAliveLink link = ref.keepAlive();
    state = RecentSquadActionsState(
      inFlight: <RecentSquadRequest>{...state.inFlight, (userId, action)},
      invitedIds: state.invitedIds,
    );
    try {
      await body(_Request(ref));
    } finally {
      if (ref.mounted) {
        state = RecentSquadActionsState(
          inFlight: state.inFlight.difference(<RecentSquadRequest>{
            (userId, action),
          }),
          invitedIds: state.invitedIds,
        );
      }
      link.close();
    }
  }
}

/// What a request needs after its first await, read before it.
class _Request {
  _Request(this._ref)
    : _accountId = accountUserIdOrNull(_ref),
      toasts = _ref.read(toastProvider.notifier),
      l10n = _ref.read(appLocalizationsProvider);

  final Ref _ref;
  final String? _accountId;
  final Toast toasts;
  final FluxerLocalizations l10n;

  /// Whether the answer still concerns the account that asked.
  bool get isCurrent => _ref.mounted && accountUserIdOrNull(_ref) == _accountId;
}

final NotifierProvider<RecentSquadActions, RecentSquadActionsState>
recentSquadActionsProvider =
    NotifierProvider.autoDispose<RecentSquadActions, RecentSquadActionsState>(
      RecentSquadActions.new,
      name: 'recentSquadActions',
    );

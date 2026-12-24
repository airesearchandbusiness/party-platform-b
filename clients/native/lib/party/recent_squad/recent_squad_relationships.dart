import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';

/// The account's friends, requests and blocks by user id, once they are
/// known.
///
/// Right after an account switch the local table is empty until the gateway
/// is ready, so an empty list before READY means "unknown", not "nobody is
/// blocked", and stays loading here. `blockedUserIdsProvider` answers with an
/// empty set in that case and on an error, which would show blocked people.
final Provider<AsyncValue<Map<String, Friend>>>
recentSquadRelationshipsProvider =
    Provider.autoDispose<AsyncValue<Map<String, Friend>>>((Ref ref) {
      final AsyncValue<List<Friend>> friends = ref.watch(friendsListProvider);
      if (friends.hasError) {
        return AsyncValue<Map<String, Friend>>.error(
          friends.error!,
          friends.stackTrace ?? StackTrace.empty,
        );
      }
      final List<Friend>? list = friends.isLoading ? null : friends.value;
      if (list == null || (list.isEmpty && !ref.watch(gatewayReadyProvider))) {
        return const AsyncValue<Map<String, Friend>>.loading();
      }
      return AsyncValue<Map<String, Friend>>.data(<String, Friend>{
        for (final Friend friend in list) friend.id: friend,
      });
    }, name: 'recentSquadRelationships');

/// The people the account has blocked; null while that is not known.
Set<String>? recentSquadBlockedIds(
  AsyncValue<Map<String, Friend>> relationships,
) => switch (relationships) {
  AsyncData<Map<String, Friend>>(:final Map<String, Friend> value) => <String>{
    for (final Friend friend in value.values)
      if (friend.friendStatus == FriendStatus.blocked) friend.id,
  },
  _ => null,
};

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/members/data/member_repository.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/settings/data/guild_audit_log_member_repository.dart';
import 'package:fluxer_app/features/settings/data/guild_settings_repository.dart';
import 'package:fluxer_app/features/settings/domain/guild/guild_audit_log_entry.dart';
import 'package:fluxer_app/features/settings/domain/guild/guild_audit_log_state.dart';
import 'package:fluxer_app/features/settings/providers/guild/guild_audit_log_member_repository_provider.dart';
import 'package:fluxer_app/features/settings/providers/guild/guild_audit_log_provider.dart';
import 'package:fluxer_app/features/settings/providers/guild/guild_settings_repository_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/export.dart';

const String _guildId = 'g1';

typedef _Request = ({
  String? before,
  String? userId,
  AuditLogActionType? actionType,
  Completer<GuildAuditLogPage> answer,
});

class _HeldAuditLogRepository implements GuildSettingsRepository {
  final List<_Request> requests = <_Request>[];

  @override
  Future<GuildAuditLogPage> listAuditLogs({
    required String guildId,
    int limit = 50,
    String? before,
    String? after,
    String? userId,
    AuditLogActionType? actionType,
  }) {
    final Completer<GuildAuditLogPage> answer = Completer<GuildAuditLogPage>();
    requests.add((
      before: before,
      userId: userId,
      actionType: actionType,
      answer: answer,
    ));
    return answer.future;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoMembers implements MemberRepository {
  @override
  Future<List<Member>> getMembers(String serverId, {int limit = 50}) async =>
      const <Member>[];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoDisplays implements GuildAuditLogMemberRepository {
  @override
  Future<Map<String, GuildUserDisplay>> resolveUserDisplays({
    required String guildId,
    required Iterable<String> userIds,
    required Iterable<GuildAuditLogUser> auditLogUsers,
    void Function(String userId)? onMemberFetched,
  }) async => const <String, GuildUserDisplay>{};
}

GuildAuditLogPage _page(int first, {int count = 50}) => GuildAuditLogPage(
  entries: <GuildAuditLogEntry>[
    for (int id = first; id < first + count; id++)
      GuildAuditLogEntry(id: '$id', actionType: AuditLogActionType.roleCreate),
  ],
  users: const <String, GuildAuditLogUser>{},
);

void main() {
  late _HeldAuditLogRepository repository;
  late ProviderContainer container;
  late ProviderSubscription<AsyncValue<GuildAuditLogState>> subscription;

  GuildAuditLog notifier() =>
      container.read(guildAuditLogProvider(_guildId).notifier);
  AsyncValue<GuildAuditLogState> log() => subscription.read();

  Future<void> answer(int index, GuildAuditLogPage page) async {
    repository.requests[index].answer.complete(page);
    await pumpEventQueue();
  }

  Future<void> fail(int index) async {
    repository.requests[index].answer.completeError(Exception('offline'));
    await pumpEventQueue();
  }

  setUp(() async {
    repository = _HeldAuditLogRepository();
    container = ProviderContainer(
      overrides: [
        guildSettingsRepositoryProvider.overrideWithValue(repository),
        memberRepositoryProvider.overrideWithValue(_NoMembers()),
        guildAuditLogMemberRepositoryProvider.overrideWithValue(_NoDisplays()),
      ],
    );
    addTearDown(container.dispose);
    subscription = container.listen(guildAuditLogProvider(_guildId), (_, _) {});
    await pumpEventQueue();
    await answer(0, _page(100));
  });

  test('a filter that fails to load brings the shown page back', () async {
    final Future<void> filter = notifier().setUserFilter('u1');
    expect(log().isLoading, isTrue);
    await fail(1);
    await expectLater(filter, completes);

    expect(log().isLoading, isFalse);
    expect(log().requireValue.entries, hasLength(50));
    expect(log().requireValue.selectedUserId, isNull);
    expect(log().requireValue.filterFailed, isTrue);

    unawaited(notifier().setActionFilter(AuditLogActionType.roleCreate));
    expect(repository.requests[2].userId, isNull);
    await answer(2, _page(200, count: 1));
    expect(log().requireValue.entries.single.id, '200');
    expect(log().requireValue.filterFailed, isFalse);
  });

  test('a slow earlier filter does not replace a later one', () async {
    unawaited(notifier().setUserFilter('u1'));
    unawaited(notifier().setUserFilter('u2'));
    await answer(2, _page(200, count: 1));
    await answer(1, _page(300, count: 1));

    expect(log().requireValue.selectedUserId, 'u2');
    expect(log().requireValue.entries.single.id, '200');
  });

  test('an earlier filter that fails leaves the later one loading', () async {
    unawaited(notifier().setUserFilter('u1'));
    unawaited(notifier().setUserFilter('u2'));
    await fail(1);
    expect(log().isLoading, isTrue);
    await answer(2, _page(200, count: 1));
    expect(log().requireValue.selectedUserId, 'u2');
  });

  test('older entries can be loaded again after a failure', () async {
    final Future<void> first = notifier().loadMore();
    await fail(1);
    await expectLater(first, completes);
    expect(log().requireValue.isLoadingMore, isFalse);
    expect(log().requireValue.loadMoreFailed, isTrue);

    unawaited(notifier().loadMore());
    await answer(2, _page(200));
    expect(repository.requests[2].before, '149');
    expect(log().requireValue.entries, hasLength(100));
    expect(log().requireValue.loadMoreFailed, isFalse);
    expect(log().requireValue.isLoadingMore, isFalse);
  });

  test('older entries of the previous filter are dropped', () async {
    unawaited(notifier().loadMore());
    unawaited(notifier().setUserFilter('u1'));
    await answer(1, _page(200));
    expect(log().isLoading, isTrue);
    await fail(2);
    expect(log().requireValue.entries, hasLength(50));
    expect(log().requireValue.isLoadingMore, isFalse);
  });

  test('closing the page during a load throws nothing', () async {
    final Future<void> filter = notifier().setUserFilter('u1');
    subscription.close();
    await pumpEventQueue();
    await answer(1, _page(200));
    await expectLater(filter, completes);
  });
}

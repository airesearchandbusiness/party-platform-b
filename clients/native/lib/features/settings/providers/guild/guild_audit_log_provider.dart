import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart' show Channel;
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/settings/domain/guild/guild_audit_log_entry.dart';
import 'package:fluxer_app/features/settings/domain/guild/guild_audit_log_state.dart';
import 'package:fluxer_app/features/settings/providers/guild/guild_audit_log_member_repository_provider.dart';
import 'package:fluxer_app/features/settings/providers/guild/guild_settings_repository_provider.dart';
import 'package:fluxer_app/features/settings/utils/guild/guild_audit_log_utils.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'guild_audit_log_provider.g.dart';

const int _kAuditLogPageSize = 50;
const int _kAuditLogFilterMemberLimit = 200;

@riverpod
class GuildAuditLog extends _$GuildAuditLog {
  String? _selectedUserId;
  AuditLogActionType? _selectedActionType;
  int _filterGeneration = 0;

  @override
  Future<GuildAuditLogState> build(String guildId) {
    return _loadState();
  }

  Future<void> setUserFilter(String? userId) {
    _selectedUserId = (userId == null || userId.isEmpty) ? null : userId;
    return _loadFiltered();
  }

  Future<void> setActionFilter(AuditLogActionType? actionType) {
    _selectedActionType = actionType;
    return _loadFiltered();
  }

  Future<void> _loadFiltered() async {
    final int generation = ++_filterGeneration;
    final GuildAuditLogState? shown = state.value;
    state = const AsyncLoading<GuildAuditLogState>();
    try {
      final GuildAuditLogState loaded = await _loadState();
      if (!ref.mounted || generation != _filterGeneration) {
        return;
      }
      state = AsyncData<GuildAuditLogState>(loaded);
    } on Object catch (error, stackTrace) {
      if (!ref.mounted || generation != _filterGeneration) {
        return;
      }
      talker.warning('[GuildAuditLog] filter failed: $error');
      if (shown == null) {
        state = AsyncError<GuildAuditLogState>(error, stackTrace);
        return;
      }
      _selectedUserId = shown.selectedUserId;
      _selectedActionType = shown.selectedActionType;
      state = AsyncData<GuildAuditLogState>(
        shown.copyWith(isLoadingMore: false, filterFailed: true),
      );
    }
  }

  Future<void> loadMore() async {
    final GuildAuditLogState? current = state.value;
    if (state.isLoading ||
        current == null ||
        !current.hasMore ||
        current.isLoadingMore) {
      return;
    }
    final int generation = _filterGeneration;
    state = AsyncData<GuildAuditLogState>(
      current.copyWith(
        isLoadingMore: true,
        filterFailed: false,
        loadMoreFailed: false,
      ),
    );
    try {
      final GuildAuditLogState loaded = await _loadOlder(current);
      if (!ref.mounted || generation != _filterGeneration) {
        return;
      }
      state = AsyncData<GuildAuditLogState>(loaded);
    } on Object catch (error) {
      if (!ref.mounted || generation != _filterGeneration) {
        return;
      }
      talker.warning('[GuildAuditLog] older entries failed: $error');
      state = AsyncData<GuildAuditLogState>(
        current.copyWith(
          isLoadingMore: false,
          filterFailed: false,
          loadMoreFailed: true,
        ),
      );
    }
  }

  Future<GuildAuditLogState> _loadOlder(GuildAuditLogState current) async {
    final String? before = current.entries.isEmpty
        ? null
        : current.entries.last.id;
    final GuildAuditLogPage page = await _fetchPage(before: before);
    final Set<String> newUserIds = GuildAuditLogUtils.collectUserIdsFromEntries(
      page.entries,
    )..removeWhere(current.userDisplays.containsKey);
    final Map<String, GuildUserDisplay> newDisplays = newUserIds.isEmpty
        ? const <String, GuildUserDisplay>{}
        : await _resolveUserDisplays(
            userIds: newUserIds,
            auditLogUsers: page.users.values,
          );
    return current.copyWith(
      entries: <GuildAuditLogEntry>[...current.entries, ...page.entries],
      users: <String, GuildAuditLogUser>{...current.users, ...page.users},
      threads: <String, Channel>{...current.threads, ...page.threads},
      userDisplays: <String, GuildUserDisplay>{
        ...current.userDisplays,
        ...newDisplays,
      },
      hasMore: page.entries.length >= _kAuditLogPageSize,
      isLoadingMore: false,
      filterFailed: false,
      loadMoreFailed: false,
      hasResolvedProfiles: true,
    );
  }

  Future<GuildAuditLogState> _loadState() async {
    final GuildAuditLogPage page = await _fetchPage();
    final List<Member> filterMembers = await ref
        .read(memberRepositoryProvider)
        .getMembers(guildId, limit: _kAuditLogFilterMemberLimit);
    final Set<String> userIds = _collectProfileUserIds(
      page: page,
      filterMembers: filterMembers,
    );
    final Map<String, GuildUserDisplay> userDisplays =
        await _resolveUserDisplays(
          userIds: userIds,
          auditLogUsers: page.users.values,
        );
    return GuildAuditLogState(
      entries: page.entries,
      users: page.users,
      userDisplays: userDisplays,
      filterMembers: filterMembers,
      hasMore: page.entries.length >= _kAuditLogPageSize,
      threads: page.threads,
      selectedUserId: _selectedUserId,
      selectedActionType: _selectedActionType,
      hasSuccessfulEmptyLoad: page.entries.isEmpty,
      hasResolvedProfiles: true,
    );
  }

  Future<GuildAuditLogPage> _fetchPage({String? before}) {
    return ref
        .read(guildSettingsRepositoryProvider)
        .listAuditLogs(
          guildId: guildId,
          before: before,
          userId: _selectedUserId,
          actionType: _selectedActionType,
        );
  }

  Set<String> _collectProfileUserIds({
    required GuildAuditLogPage page,
    required List<Member> filterMembers,
  }) {
    return GuildAuditLogUtils.collectUserIdsFromEntries(page.entries)
      ..addAll(page.users.keys)
      ..addAll(filterMembers.map((Member member) => member.id));
  }

  Future<Map<String, GuildUserDisplay>> _resolveUserDisplays({
    required Set<String> userIds,
    required Iterable<GuildAuditLogUser> auditLogUsers,
  }) {
    return ref
        .read(guildAuditLogMemberRepositoryProvider)
        .resolveUserDisplays(
          guildId: guildId,
          userIds: userIds,
          auditLogUsers: auditLogUsers,
        );
  }
}

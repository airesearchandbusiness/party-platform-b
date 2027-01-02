// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/guilds/providers/guild_sync_provider.dart';
import 'package:fluxer_app/features/members/providers/guild_roles_provider.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/settings/data/guild_role_settings_repository.dart';
import 'package:fluxer_app/features/settings/domain/guild/roles/guild_role_icon_field_update.dart';
import 'package:fluxer_app/features/settings/domain/guild/roles/guild_role_order.dart';
import 'package:fluxer_app/features/settings/providers/guild/guild_role_settings_repository_provider.dart';
import 'package:fluxer_app/features/settings/providers/guild/guild_settings_tab_providers.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../helpers/core_test_provider_overrides.dart';
import '../../../../../../helpers/test_account_user_id.dart';
import '../../../../../../helpers/test_l10n.dart';

const String kRolesTestGuildId = '1000';
const String kRolesTestPushedPath = '/pushed';

db.Role roleRow(
  String id, {
  required String name,
  required int position,
  bool hoist = false,
}) {
  return db.Role(
    id: id,
    guildId: kRolesTestGuildId,
    name: name,
    color: 0,
    position: position,
    hoist: hoist,
    mentionable: false,
    permissions: '0',
  );
}

Map<String, db.Role> rolesMap(List<db.Role> rows) => <String, db.Role>{
  for (final db.Role row in rows) row.id: row,
};

class RolesTestUserSettings extends UserSettingsViewModel {
  @override
  UserSettingsViewState build() => const UserSettingsViewState(
    userId: kTestAccountUserId,
    username: 'member',
    displayName: 'member',
    discriminator: '0001',
    avatar: null,
    avatarColor: null,
    memberSince: null,
    status: 'online',
    messageDisplayCompact: false,
    developerMode: false,
    trustedDomains: <String>[],
  );
}

class _NoGuildSync extends GuildSync {
  @override
  void syncIfNeeded(String guildId, {bool force = false}) {}
}

/// Answers like the server: a request that names a role the community does not
/// have, or moves one above the member, fails as a whole.
class FakeRoleServer implements GuildRoleSettingsRepository {
  FakeRoleServer(this.roles, {this.lockedRoleIds = const <String>{}});

  Map<String, db.Role> roles;
  final Set<String> lockedRoleIds;
  final List<List<GuildRolePositionPayloadItem>> positions =
      <List<GuildRolePositionPayloadItem>>[];
  final List<List<GuildRoleHoistPositionPayloadItem>> hoistPositions =
      <List<GuildRoleHoistPositionPayloadItem>>[];
  final List<({String roleId, String? name})> updates =
      <({String roleId, String? name})>[];

  void _checkKnown(Iterable<String> ids) {
    for (final String id in ids) {
      if (!roles.containsKey(id)) {
        throw Exception('INVALID_ROLE_ID $id');
      }
    }
  }

  @override
  Future<void> updateRolePositions({
    required String guildId,
    required List<GuildRolePositionPayloadItem> items,
  }) async {
    _checkKnown(items.map((GuildRolePositionPayloadItem item) => item.id));
    for (final GuildRolePositionPayloadItem item in items) {
      if (lockedRoleIds.contains(item.id) &&
          roles[item.id]!.position != item.position) {
        throw Exception('MISSING_PERMISSIONS');
      }
    }
    positions.add(items);
  }

  @override
  Future<void> updateRoleHoistPositions({
    required String guildId,
    required List<GuildRoleHoistPositionPayloadItem> items,
  }) async {
    _checkKnown(items.map((GuildRoleHoistPositionPayloadItem item) => item.id));
    if (items.any(
      (GuildRoleHoistPositionPayloadItem item) =>
          lockedRoleIds.contains(item.id),
    )) {
      throw Exception('MISSING_PERMISSIONS');
    }
    hoistPositions.add(items);
  }

  @override
  Future<GuildRoleResponse> updateRole({
    required String guildId,
    required String roleId,
    String? name,
    int? color,
    bool? hoist,
    bool? mentionable,
    int? permissions,
    GuildRoleIconFieldUpdate? iconField,
  }) async {
    _checkKnown(<String>[roleId]);
    updates.add((roleId: roleId, name: name));
    return GuildRoleResponse(
      id: roleId,
      name: name ?? roles[roleId]!.name,
      color: 0,
      position: roles[roleId]!.position,
      permissions: '0',
      hoist: false,
      mentionable: false,
      icon: null,
      unicodeEmoji: null,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget rolesTestApp({
  required Widget child,
  required FakeRoleServer server,
  required Stream<Map<String, db.Role>> roles,
  String ownerId = kTestAccountUserId,
  List<String> memberRoleIds = const <String>[],
  Widget? pushedPage,
}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: coreTestProviderOverrides(
      extra: [
        userSettingsViewModelProvider.overrideWith(RolesTestUserSettings.new),
        guildSyncProvider(kTestAccountUserId).overrideWith(_NoGuildSync.new),
        guildByIdProvider(kRolesTestGuildId).overrideWith(
          (Ref ref) =>
              Guild(id: kRolesTestGuildId, name: 'Guild', ownerId: ownerId),
        ),
        guildSettingsPermissionsProvider(
          kRolesTestGuildId,
        ).overrideWithValue(allPermissions),
        guildRolesByIdProvider(
          kRolesTestGuildId,
        ).overrideWith((Ref ref) => roles),
        currentUserMemberIdentityProvider(kRolesTestGuildId).overrideWith(
          (Ref ref) => Stream<CurrentUserMemberIdentity?>.value((
            roleIdsJson: jsonEncode(memberRoleIds),
          )),
        ),
        guildRoleSettingsRepositoryProvider.overrideWithValue(server),
      ],
    ),
    child: MaterialApp.router(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      routerConfig: GoRouter(
        routes: <RouteBase>[
          GoRoute(path: '/', builder: (_, _) => child),
          if (pushedPage != null)
            GoRoute(path: kRolesTestPushedPath, builder: (_, _) => pushedPage),
        ],
      ),
    ),
  );
}

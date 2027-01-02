import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/settings/domain/guild/roles/guild_role_order.dart';

void main() {
  const String guildId = '1';

  List<String> reconcile(List<String> pending, List<String> current) =>
      reconcileGuildRoleOrderIds(
        guildId: guildId,
        pendingRoleIds: pending,
        currentRoleIds: current,
      );

  test('drops roles that are gone and repeated ones', () {
    expect(
      reconcile(
        <String>['4', '2', '3', '2', guildId],
        <String>['2', '4', guildId],
      ),
      <String>['4', '2', guildId],
    );
  });

  test(
    'puts new roles at the top, after their neighbour and at the bottom',
    () {
      expect(
        reconcile(
          <String>['3', '2', guildId],
          <String>['9', '2', '8', '7', '3', '6', '5', guildId],
        ),
        <String>['9', '3', '2', '8', '7', '6', '5', guildId],
      );
    },
  );

  test('keeps the everyone role last and out when it is unknown', () {
    expect(
      reconcile(<String>[guildId, '2'], <String>['2', guildId, '3']),
      <String>['2', '3', guildId],
    );
    expect(reconcile(<String>['2', guildId], <String>['2']), <String>['2']);
    expect(reconcile(<String>['2'], <String>['3', '4']), <String>['3', '4']);
  });

  test('numbers the whole order but sends only roles that can be moved', () {
    bool isLocked(String id) => id == '4';
    expect(
      createGuildRoleOrderPayload(
        guildId: guildId,
        orderedRoleIds: <String>['4', '3', '2', guildId],
        isRoleLocked: isLocked,
      ).map((GuildRolePositionPayloadItem i) => (i.id, i.position)),
      <(String, int)>[('3', 2), ('2', 1)],
    );
    expect(
      createGuildRoleHoistOrderPayload(
        guildId: guildId,
        orderedRoleIds: <String>['4', '3', '2'],
        isRoleLocked: isLocked,
      ).map((GuildRoleHoistPositionPayloadItem i) => (i.id, i.hoistPosition)),
      <(String, int)>[('3', 2), ('2', 1)],
    );
  });

  test('a pending hoist order follows the roles that are shown apart now', () {
    MemberRole role(String id, int position, {bool hoist = true}) => MemberRole(
      id: id,
      name: id,
      color: 0,
      position: position,
      hoist: hoist,
    );
    expect(
      resolveHoistedRoles(
        guildId: guildId,
        roles: <MemberRole>[
          role('5', 4),
          role('4', 3, hoist: false),
          role('3', 2),
          role('2', 1),
          role(guildId, 0),
        ],
        pendingHoistOrder: <String>['3', '9', '4', '5'],
      ).map((MemberRole role) => role.id),
      <String>['3', '5', '2'],
    );
  });
}

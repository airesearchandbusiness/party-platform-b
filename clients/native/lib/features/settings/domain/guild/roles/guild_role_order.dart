import 'package:fluxer_app/features/members/domain/member.dart';

class GuildRolePositionPayloadItem {
  const GuildRolePositionPayloadItem({
    required this.id,
    required this.position,
  });

  final String id;
  final int position;
}

class GuildRoleHoistPositionPayloadItem {
  const GuildRoleHoistPositionPayloadItem({
    required this.id,
    required this.hoistPosition,
  });

  final String id;
  final int hoistPosition;
}

List<String> normalizeGuildRoleOrderIds({
  required String guildId,
  required List<String> orderedRoleIds,
}) {
  final Set<String> seen = <String>{};
  final List<String> normalizedIds = <String>[];
  for (final String roleId in orderedRoleIds) {
    if (roleId == guildId || seen.contains(roleId)) {
      continue;
    }
    seen.add(roleId);
    normalizedIds.add(roleId);
  }
  return normalizedIds;
}

bool isValidGuildRoleHierarchyOrder({
  required String guildId,
  required List<String> orderedRoleIds,
}) {
  final int everyoneIndex = orderedRoleIds.indexOf(guildId);
  if (everyoneIndex == -1) {
    return true;
  }
  return everyoneIndex == orderedRoleIds.length - 1;
}

/// Fits a pending order to the roles that exist now: drops roles that are gone
/// and puts new ones after the role they follow in [currentRoleIds]. New roles
/// at the bottom stay at the bottom, and the everyone role stays last.
List<String> reconcileGuildRoleOrderIds({
  required String guildId,
  required List<String> pendingRoleIds,
  required List<String> currentRoleIds,
}) {
  final List<String> current = normalizeGuildRoleOrderIds(
    guildId: guildId,
    orderedRoleIds: currentRoleIds,
  );
  final Set<String> currentIds = current.toSet();
  final List<String> order = normalizeGuildRoleOrderIds(
    guildId: guildId,
    orderedRoleIds: pendingRoleIds,
  )..retainWhere(currentIds.contains);
  final Set<String> placed = order.toSet();
  final int firstBottomIndex = current.lastIndexWhere(placed.contains) + 1;
  for (final (int index, String roleId) in current.indexed) {
    if (!placed.add(roleId)) {
      continue;
    }
    if (index >= firstBottomIndex) {
      order.add(roleId);
    } else if (index == 0) {
      order.insert(0, roleId);
    } else {
      order.insert(order.indexOf(current[index - 1]) + 1, roleId);
    }
  }
  return <String>[...order, if (currentRoleIds.contains(guildId)) guildId];
}

/// Leaves out locked roles. The server refuses the whole request when it names
/// a role above the member with a number other than its stored one.
List<GuildRolePositionPayloadItem> createGuildRoleOrderPayload({
  required String guildId,
  required List<String> orderedRoleIds,
  required bool Function(String roleId) isRoleLocked,
}) {
  final List<String> orderedIds = normalizeGuildRoleOrderIds(
    guildId: guildId,
    orderedRoleIds: orderedRoleIds,
  );
  return <GuildRolePositionPayloadItem>[
    for (final (int index, String roleId) in orderedIds.indexed)
      if (!isRoleLocked(roleId))
        GuildRolePositionPayloadItem(
          id: roleId,
          position: orderedIds.length - index,
        ),
  ];
}

List<GuildRoleHoistPositionPayloadItem> createGuildRoleHoistOrderPayload({
  required String guildId,
  required List<String> orderedRoleIds,
  required bool Function(String roleId) isRoleLocked,
}) {
  final List<String> orderedIds = normalizeGuildRoleOrderIds(
    guildId: guildId,
    orderedRoleIds: orderedRoleIds,
  );
  return <GuildRoleHoistPositionPayloadItem>[
    for (final (int index, String roleId) in orderedIds.indexed)
      if (!isRoleLocked(roleId))
        GuildRoleHoistPositionPayloadItem(
          id: roleId,
          hoistPosition: orderedIds.length - index,
        ),
  ];
}

List<MemberRole> resolveHoistedRoles({
  required String guildId,
  required List<MemberRole> roles,
  required List<String>? pendingHoistOrder,
}) {
  final List<MemberRole> hoisted =
      roles
          .where(
            (MemberRole role) => role.hoist && !role.isEveryoneRole(guildId),
          )
          .toList()
        ..sort((MemberRole a, MemberRole b) {
          final int aPos = a.effectiveHoistPosition(guildId);
          final int bPos = b.effectiveHoistPosition(guildId);
          if (bPos != aPos) {
            return bPos.compareTo(aPos);
          }
          return BigInt.parse(a.id) < BigInt.parse(b.id) ? -1 : 1;
        });
  if (pendingHoistOrder == null) {
    return hoisted;
  }
  final Map<String, MemberRole> hoistedById = <String, MemberRole>{
    for (final MemberRole role in hoisted) role.id: role,
  };
  return reconcileGuildRoleOrderIds(
    guildId: guildId,
    pendingRoleIds: pendingHoistOrder,
    currentRoleIds: hoistedById.keys.toList(),
  ).map((String id) => hoistedById[id]!).toList();
}

List<MemberRole> resolveDisplayRoles({
  required String guildId,
  required List<MemberRole> roles,
  required List<String>? pendingRoleOrder,
}) {
  final List<MemberRole> sorted = sortRolesByPosition(roles);
  if (pendingRoleOrder == null) {
    return sorted;
  }
  final Map<String, MemberRole> rolesById = <String, MemberRole>{
    for (final MemberRole role in sorted) role.id: role,
  };
  return reconcileGuildRoleOrderIds(
    guildId: guildId,
    pendingRoleIds: pendingRoleOrder,
    currentRoleIds: rolesById.keys.toList(),
  ).map((String id) => rolesById[id]!).toList();
}

bool guildHasCustomHoistOrder(List<MemberRole> roles) {
  return roles.any((MemberRole role) => role.hoistPosition != null);
}

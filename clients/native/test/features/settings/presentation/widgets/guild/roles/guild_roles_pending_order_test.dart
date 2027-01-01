import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/features/settings/domain/guild/roles/guild_role_order.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/roles/guild_role_reorderable_list.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/roles/guild_roles_settings_widget.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_save_bar.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../../helpers/test_account_user_id.dart';
import 'guild_roles_settings_harness.dart';

class _Page {
  _Page(this.tester, this.server, this._roles);

  final WidgetTester tester;
  final FakeRoleServer server;
  final StreamController<Map<String, db.Role>> _roles;

  Future<void> settle() async {
    for (int i = 0; i < 6; i++) {
      await pumpFluxerFramesQuick(tester);
    }
  }

  Future<void> emit(List<db.Role> rows) async {
    server.roles = rolesMap(rows);
    _roles.add(server.roles);
    await settle();
  }

  GuildRoleReorderableList get _list => tester.widget<GuildRoleReorderableList>(
    find.byType(GuildRoleReorderableList),
  );

  List<String> get shownIds => _list.items.map((role) => role.id).toList();

  Future<void> move(int from, int to) async {
    _list.onReorder(from, to);
    await settle();
  }

  Future<void> rename(String current, String next) async {
    await tester.tap(
      find.descendant(
        of: find.byType(GuildRoleReorderableList),
        matching: find.text(current),
      ),
    );
    await settle();
    await tester.enterText(find.byType(EditableText).first, next);
    await settle();
  }

  FluxerSaveBar get saveBar =>
      tester.widget<FluxerSaveBar>(find.byType(FluxerSaveBar));

  Future<void> save() async {
    saveBar.onSave();
    await settle();
  }

  List<String> get savedOrder => server.positions.single
      .map((GuildRolePositionPayloadItem item) => item.id)
      .toList();
}

final db.Role _everyone = roleRow(
  kRolesTestGuildId,
  name: '@everyone',
  position: 0,
);
final db.Role _tank = roleRow('2004', name: 'Tank', position: 4);
final db.Role _healer = roleRow('2003', name: 'Healer', position: 3);
final db.Role _damage = roleRow('2002', name: 'Damage', position: 2);
final db.Role _bench = roleRow('2001', name: 'Bench', position: 1);

Future<_Page> _pump(
  WidgetTester tester, {
  String ownerId = kTestAccountUserId,
  Set<String> lockedRoleIds = const <String>{},
  List<String> memberRoleIds = const <String>[],
}) async {
  tester.view.physicalSize = const Size(1400, 1800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final StreamController<Map<String, db.Role>> roles =
      StreamController<Map<String, db.Role>>();
  addTearDown(roles.close);
  final FakeRoleServer server = FakeRoleServer(
    <String, db.Role>{},
    lockedRoleIds: lockedRoleIds,
  );
  await tester.pumpWidget(
    rolesTestApp(
      server: server,
      roles: roles.stream,
      ownerId: ownerId,
      memberRoleIds: memberRoleIds,
      child: const Scaffold(
        body: GuildRolesSettingsWidget(guildId: kRolesTestGuildId),
      ),
    ),
  );
  final _Page page = _Page(tester, server, roles);
  await page.emit(<db.Role>[_tank, _healer, _damage, _bench, _everyone]);
  return page;
}

void main() {
  testWidgets('a new order still saves after one of its roles is deleted', (
    WidgetTester tester,
  ) async {
    final _Page page = await _pump(tester);
    await page.move(3, 0);
    await page.rename('Healer', 'Medic');
    await page.emit(<db.Role>[_tank, _healer, _bench, _everyone]);
    expect(page.shownIds, <String>['2001', '2004', '2003', kRolesTestGuildId]);

    await page.save();

    expect(page.savedOrder, <String>['2001', '2004', '2003']);
    expect(page.server.updates, <({String roleId, String? name})>[
      (roleId: '2003', name: 'Medic'),
    ]);
    expect(page.saveBar.visible, isFalse);
  });

  testWidgets('a role created while an order is pending is listed and saved', (
    WidgetTester tester,
  ) async {
    final _Page page = await _pump(tester);
    await page.move(1, 0);
    await page.emit(<db.Role>[
      _tank,
      _healer,
      _damage,
      _bench,
      roleRow('2005', name: 'New role', position: 1),
      _everyone,
    ]);
    expect(page.shownIds, <String>[
      '2003',
      '2004',
      '2002',
      '2001',
      '2005',
      kRolesTestGuildId,
    ]);

    await page.save();
    expect(page.savedOrder, <String>['2003', '2004', '2002', '2001', '2005']);
  });

  testWidgets('a moderator can save after a delete left a gap under a role '
      'above them', (WidgetTester tester) async {
    final _Page page = await _pump(
      tester,
      ownerId: 'someone-else',
      memberRoleIds: <String>['2003'],
      lockedRoleIds: <String>{'2004', '2003'},
    );
    await page.emit(<db.Role>[
      _tank,
      _healer,
      _damage,
      _bench,
      roleRow('2000', name: 'Guest', position: 1),
      _everyone,
    ]);
    await page.move(3, 2);
    await page.emit(<db.Role>[
      roleRow('2004', name: 'Tank', position: 9),
      _healer,
      _bench,
      roleRow('2000', name: 'Guest', position: 1),
      _everyone,
    ]);

    await page.save();

    expect(page.savedOrder, hasLength(2));
    expect(page.savedOrder, unorderedEquals(<String>['2001', '2000']));
    expect(page.saveBar.visible, isFalse);
  });

  testWidgets('edits of a role that was deleted do not ask to be saved', (
    WidgetTester tester,
  ) async {
    final _Page page = await _pump(tester);
    await page.rename('Healer', '');
    expect(page.saveBar.visible, isTrue);
    await page.emit(<db.Role>[_tank, _damage, _bench, _everyone]);
    expect(page.saveBar.visible, isFalse);

    await page.rename('Damage', 'Ranged');
    await page.save();
    expect(page.server.updates, <({String roleId, String? name})>[
      (roleId: '2002', name: 'Ranged'),
    ]);
  });
}

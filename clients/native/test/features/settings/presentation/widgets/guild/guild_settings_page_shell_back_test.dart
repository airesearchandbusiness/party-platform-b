import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/features/settings/domain/guild/guild_settings_tab.dart';
import 'package:fluxer_app/features/settings/presentation/pages/guild/settings_roles_page.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/guild_settings_page_shell.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_save_bar.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_settings_sheet.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:go_router/go_router.dart';

import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';
import 'roles/guild_roles_settings_harness.dart';

const Size _phone = Size(390, 844);

Future<void> _openPage(WidgetTester tester, Widget page) async {
  tester.view.physicalSize = _phone;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final Map<String, db.Role> roles = rolesMap(<db.Role>[
    roleRow(kRolesTestGuildId, name: '@everyone', position: 0),
    roleRow('2001', name: 'Moderator', position: 1),
  ]);
  await tester.pumpWidget(
    rolesTestApp(
      server: FakeRoleServer(roles),
      roles: Stream<Map<String, db.Role>>.value(roles),
      pushedPage: page,
      child: Builder(
        builder: (BuildContext context) => Scaffold(
          body: TextButton(
            onPressed: () =>
                unawaited(context.push<void>(kRolesTestPushedPath)),
            child: const Text('open page'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open page'));
  await _settle(tester);
}

Future<void> _settle(WidgetTester tester) async {
  for (int i = 0; i < 10; i++) {
    await pumpFluxerFramesQuick(tester);
  }
}

Future<void> _systemBack(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await _settle(tester);
}

Future<void> _arrowBack(WidgetTester tester) async {
  await tester.tap(find.byIcon(PhosphorIconsBold.arrowLeft));
  await _settle(tester);
}

Future<void> _renameModerator(WidgetTester tester) async {
  await tester.tap(find.text('Moderator'));
  await _settle(tester);
  await tester.enterText(find.byType(EditableText).first, 'Raid lead');
  await _settle(tester);
}

FluxerSaveBar _saveBar(WidgetTester tester) =>
    tester.widget<FluxerSaveBar>(find.byType(FluxerSaveBar));

class _EditedPage extends StatefulWidget {
  const _EditedPage();

  @override
  State<_EditedPage> createState() => _EditedPageState();
}

class _EditedPageState extends State<_EditedPage> {
  bool _dirty = true;

  @override
  Widget build(BuildContext context) => GuildSettingsPageShell(
    guildId: kRolesTestGuildId,
    tab: GuildSettingsTab.overview,
    body: FluxerSettingsSheet(
      hasUnsavedChanges: _dirty,
      onReset: () => setState(() => _dirty = false),
      onSave: () => setState(() => _dirty = false),
      child: const Text('edited settings'),
    ),
  );
}

void main() {
  for (final (String name, Future<void> Function(WidgetTester) goBack)
      in <(String, Future<void> Function(WidgetTester))>[
        ('system back', _systemBack),
        ('the back arrow', _arrowBack),
      ]) {
    testWidgets('$name keeps an unsaved role edit on a phone', (
      WidgetTester tester,
    ) async {
      await _openPage(
        tester,
        const SettingsRolesPage(guildId: kRolesTestGuildId),
      );
      await _renameModerator(tester);
      expect(_saveBar(tester).visible, isTrue);

      await goBack(tester);
      expect(find.byType(SettingsRolesPage), findsOneWidget);
      expect(
        find.text(testL10n.guildSettingsRolesListTitle),
        findsOneWidget,
        reason: 'back leaves the role editor first',
      );
      expect(_saveBar(tester).visible, isTrue);

      await goBack(tester);
      expect(find.byType(SettingsRolesPage), findsOneWidget);
      await tester.tap(find.text('Moderator'));
      await _settle(tester);
      expect(find.text('Raid lead'), findsOneWidget);

      _saveBar(tester).onReset();
      await _settle(tester);
      await goBack(tester);
      expect(find.byType(SettingsRolesPage), findsOneWidget);
      await goBack(tester);
      expect(find.byType(SettingsRolesPage), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('$name stays on a page with unsaved changes', (
      WidgetTester tester,
    ) async {
      await _openPage(tester, const _EditedPage());
      await goBack(tester);
      expect(find.text('edited settings'), findsOneWidget);

      _saveBar(tester).onSave();
      await _settle(tester);
      await goBack(tester);
      expect(find.text('edited settings'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('a role that is saved no longer keeps the page open', (
    WidgetTester tester,
  ) async {
    await _openPage(
      tester,
      const SettingsRolesPage(guildId: kRolesTestGuildId),
    );
    await _renameModerator(tester);
    _saveBar(tester).onSave();
    await _settle(tester);
    expect(_saveBar(tester).visible, isFalse);
    await _systemBack(tester);
    await _systemBack(tester);
    expect(find.byType(SettingsRolesPage), findsNothing);
  });
}

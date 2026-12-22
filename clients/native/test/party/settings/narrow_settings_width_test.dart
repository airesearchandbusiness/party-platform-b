import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/settings/domain/guild/guild_settings_tab.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_modal.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/guild_settings_desktop_sidebar.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/roles/guild_role_sidebar.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/roles/guild_roles_settings_bridge.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/settings_sidebar.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/wide_settings_content_layout.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/narrow_shell/narrow_shell_section.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

import '../../helpers/fake_well_known.dart';
import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../narrow_shell/support/user_area_fakes.dart';
import 'support/example_gaming_sections.dart';

const double _kHeight = 800;

Future<void> _pump(
  WidgetTester tester, {
  required double width,
  required double textScale,
  required WidgetBuilder builder,
}) async {
  debugDefaultTargetPlatformOverride = TargetPlatform.windows;
  addTearDown(() => debugDefaultTargetPlatformOverride = null);
  tester.view
    ..physicalSize = Size(width, _kHeight)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [
        ...userAreaOverrides(),
        inputModalityOverride(touch: false),
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        wellKnownProvider.overrideWith(FakeWellKnown.new),
      ],
      child: MediaQuery(
        data: MediaQueryData(
          size: Size(width, _kHeight),
          textScaler: TextScaler.linear(textScale),
          disableAnimations: true,
        ),
        child: Scaffold(body: Builder(builder: builder)),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

Future<void> _end(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 1));
  debugDefaultTargetPlatformOverride = null;
}

void main() {
  for (final double textScale in const <double>[1, 1.5]) {
    // From 640 px up the sidebar is upstream's.
    for (final (double width, double sidebar) in const <(double, double)>[
      (400, 160),
      (640, 252),
      (720, 252),
      (1200, 288),
    ]) {
      testWidgets('user settings at $width px, text x$textScale', (
        WidgetTester tester,
      ) async {
        useExampleGamingSections(
          entries: const <PartySettingsEntry>[kNarrowShellSettingsEntry],
        );
        await _pump(
          tester,
          width: width,
          textScale: textScale,
          builder: (BuildContext context) => Padding(
            padding: wideSettingsDesktopModalInsets(context),
            child: const UserSettingsModal(
              initialSection: UserSettingsSection.partyGaming,
            ),
          ),
        );
        expect(tester.takeException(), isNull);
        expect(tester.getSize(find.byType(SettingsSidebar)).width, sidebar);
        expect(
          tester.getSize(find.byType(PartyGamingSettingsPage)).width,
          greaterThanOrEqualTo(180),
        );
        await _end(tester);
      });

      for (final bool roles in const <bool>[false, true]) {
        testWidgets('community settings sidebar at $width px, text '
            'x$textScale, roles $roles', (WidgetTester tester) async {
          final GuildRolesSettingsBridge bridge = GuildRolesSettingsBridge();
          addTearDown(bridge.dispose);
          bridge.publish(
            GuildRoleSidebar(
              guildId: 'g1',
              roles: const <MemberRole>[],
              hoistedRoles: const <MemberRole>[],
              selectedRoleId: null,
              canManageRoles: true,
              hoistOrderMode: false,
              hasCustomHoistOrder: false,
              isRoleLocked: (_) => false,
              onSelectRole: (_) {},
              onCreateRole: () {},
              isCreatingRole: false,
              onExitHoistOrderMode: () {},
              onResetHoistOrder: () {},
              onReorder: (_, _) {},
            ),
          );
          await _pump(
            tester,
            width: width,
            textScale: textScale,
            builder: (BuildContext context) => Align(
              alignment: Alignment.topLeft,
              child: GuildSettingsDesktopSidebar(
                guild: const Guild(id: 'g1', name: 'Friday night raiders'),
                sidebarItems: buildGuildSettingsSidebarItems(
                  testL10n,
                  GuildSettingsTab.values,
                  canDelete: true,
                ),
                selectedIndex: 1,
                showRolesSidebar: roles,
                rolesBridge: bridge,
                onItemSelected: (_) {},
                onBackToSettings: () {},
              ),
            ),
          );
          expect(tester.takeException(), isNull);
          expect(
            tester.getSize(find.byType(GuildSettingsDesktopSidebar)).width,
            sidebar,
          );
          await _end(tester);
        });
      }
    }
  }
}

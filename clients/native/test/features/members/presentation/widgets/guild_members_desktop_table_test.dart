import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/coal.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/members/domain/guild_members_search_models.dart';
import 'package:fluxer_app/features/members/presentation/widgets/guild_members_desktop_table.dart';
import 'package:fluxer_app/features/members/providers/guild_members_search_provider.dart';
import 'package:fluxer_app/features/members/providers/guild_roles_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_dart/export.dart' show JoinSourceType;

import '../../../../helpers/core_test_provider_overrides.dart';
import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/test_l10n.dart';

class _Search extends GuildMembersSearch {
  _Search([this.onJoinMethodFilter]);

  final void Function(GuildMembersJoinMethodFilter filter)? onJoinMethodFilter;

  @override
  void setJoinMethodFilter(GuildMembersJoinMethodFilter filter) =>
      onJoinMethodFilter?.call(filter);

  @override
  GuildMembersSearchState build(String guildId) =>
      GuildMembersSearchState.initial().copyWith(
        initialLoadDone: true,
        totalCount: 1,
        members: <GuildMemberDisplayData>[
          GuildMemberDisplayData(
            userId: '1',
            username: 'navy',
            discriminator: '0',
            nickname: 'Navy Name',
            globalName: null,
            avatar: null,
            avatarColor: null,
            roleIds: const <String>['r1'],
            joinedAt: DateTime(2026),
            isBot: false,
            joinSourceType: JoinSourceType.instantInvite,
            sourceInviteCode: 'sEcReT42',
            inviterId: null,
            userCreatedAt: null,
            communicationDisabledUntil: null,
          ),
        ],
      );
}

void main() {
  testWidgets('a dark role colour is lifted to a readable name colour', (
    WidgetTester tester,
  ) async {
    tester.view
      ..physicalSize = const Size(1400, 800)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    const int navy = 0xFF1F2A6B;
    final List<GuildMembersJoinMethodFilter> filters =
        <GuildMembersJoinMethodFilter>[];
    final FluxerColorTheme coal = buildCoalColorTheme();
    expect(
      contrastRatio(const Color(navy), coal.chatBackground),
      lessThan(4.5),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: mergeProviderOverrides([
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          guildMembersSearchProvider(
            'g1',
          ).overrideWith(() => _Search(filters.add)),
          guildByIdProvider('g1').overrideWith(
            (Ref ref) =>
                Future<Guild?>.value(const Guild(id: 'g1', name: 'Guild')),
          ),
          guildRolesByIdProvider('g1').overrideWith(
            (Ref ref) =>
                Stream<Map<String, db.Role>>.value(const <String, db.Role>{
                  'r1': db.Role(
                    id: 'r1',
                    guildId: 'g1',
                    name: 'Navy',
                    color: navy,
                    position: 1,
                    permissions: '0',
                    hoist: false,
                    mentionable: false,
                  ),
                }),
          ),
        ]),
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: coal,
            textTheme: FluxerTextTheme.fromColors(coal),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: const Scaffold(body: GuildMembersDesktopTable(guildId: 'g1')),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    final widgets.Text name = tester.widget(find.text('Navy Name'));
    expect(
      contrastRatio(name.style!.color!, coal.chatBackground),
      greaterThanOrEqualTo(4.5),
    );

    // Streamer mode hides the invite the member joined with.
    final String joinedWith = testL10n.guildMembersJoinSourceInviteCode(
      'sEcReT42',
    );
    expect(find.text(joinedWith), findsOneWidget);
    await ProviderScope.containerOf(
      tester.element(find.byType(GuildMembersDesktopTable)),
    ).read(streamerModeProvider.notifier).setManualEnabled(value: true);
    await tester.pump();
    expect(find.text(joinedWith), findsNothing);
    expect(find.text(testL10n.guildMembersJoinSourceInvite), findsOneWidget);

    // The join method menu lists the same invites and still filters by them.
    await tester.tap(
      find.bySemanticsLabel(testL10n.guildMembersFilterJoinMethod),
    );
    await tester.pumpAndSettle();
    expect(find.text(testL10n.guildMembersFilterAll), findsOneWidget);
    expect(find.textContaining('sEcReT42'), findsNothing);
    await tester.tap(find.text(testL10n.inviteLinkHidden));
    await tester.pumpAndSettle();
    expect(filters.single.inviteCodes, <String>['sEcReT42']);
  });
}

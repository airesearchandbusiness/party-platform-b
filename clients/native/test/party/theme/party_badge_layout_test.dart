// FluxerBadge now follows the text scale up to 1.3 and grows from its 20 px
// minimum height (fluxer_badge.dart), for every count pill in the app. These
// tests put the two tightest hosts, a guild rail item and a channel row, at
// text scale 1.0 and 1.3 and check that nothing overflows or is clipped.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/experiments/experiments_provider.dart';
import 'package:fluxer_app/core/permissions/channel_effective_permissions.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_kind.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/guild_sidebar.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/channel_mute_provider.dart';
import 'package:fluxer_app/features/channels/providers/channel_settings_providers.dart';
import 'package:fluxer_app/features/channels/providers/guild_collapsed_categories_provider.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/guild_navbar.dart';
import 'package:fluxer_app/features/guilds/providers/guild_drag_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/guilds/providers/guild_mute_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_permissions_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_read_state_provider.dart';
import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_content_agreements_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/sensitive_content_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/ui/badge/fluxer_badge.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/fluxer_localizations_delegates.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart' hide SensitiveContent;
import 'package:go_router/go_router.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';

const String _guildId = 'g1';
const List<double> _scales = <double>[1, 1.3];

/// The badge lies inside [host] and the test saw no layout error.
void _expectBadgeInside(WidgetTester tester, Finder host) {
  expect(tester.takeException(), isNull);
  final Rect badge = tester.getRect(find.byType(FluxerBadge));
  final Rect bounds = tester.getRect(host);
  expect(badge.left, greaterThanOrEqualTo(bounds.left - 0.01));
  expect(badge.right, lessThanOrEqualTo(bounds.right + 0.01));
  expect(badge.top, greaterThanOrEqualTo(bounds.top - 0.01));
  expect(badge.bottom, lessThanOrEqualTo(bounds.bottom + 0.01));
  // The count itself is not cut by the pill.
  final Rect text = tester.getRect(
    find.descendant(of: find.byType(FluxerBadge), matching: find.byType(Text)),
  );
  expect(badge.left, lessThanOrEqualTo(text.left));
  expect(badge.right, greaterThanOrEqualTo(text.right));
  expect(badge.top, lessThanOrEqualTo(text.top));
  expect(badge.bottom, greaterThanOrEqualTo(text.bottom));
}

void main() {
  for (final double scale in _scales) {
    testWidgets('guild rail item with a 99+ badge at text scale $scale', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        pumpFluxerApp(
          child: Builder(
            builder: (BuildContext context) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(scale)),
              child: Scaffold(
                body: Align(
                  alignment: Alignment.topLeft,
                  child: SizedBox(
                    key: const ValueKey<String>('rail'),
                    width: kGuildNavbarWidth,
                    child: guildListItemForTest(
                      label: 'Sim Lab',
                      mentionCount: 150,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await pumpFluxerFramesQuick(tester);

      expect(find.text('99+'), findsOneWidget);
      _expectBadgeInside(tester, find.byKey(const ValueKey<String>('rail')));
    });

    for (final Size surface in <Size>[
      const Size(390, 844),
      const Size(1400, 800),
    ]) {
      testWidgets('channel row with a 99+ count at text scale $scale, '
          '${surface.width.toInt()} px wide', (WidgetTester tester) async {
        tester.view
          ..physicalSize = surface
          ..devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_sidebarApp(textScale: scale));
        await pumpFluxerFrames(tester);

        expect(find.text('99+'), findsOneWidget);
        final Finder row = find.ancestor(
          of: find.byType(FluxerBadge),
          matching: find.byType(GuildSidebar),
        );
        _expectBadgeInside(tester, row);
        // The badge sits on the row of its channel.
        final Rect name = tester.getRect(
          find.text('general-chat-for-the-whole-squad-tonight'),
        );
        final Rect badge = tester.getRect(find.byType(FluxerBadge));
        expect(badge.center.dy, closeTo(name.center.dy, 4));
        expect(badge.left, greaterThanOrEqualTo(name.right));
        await releaseTestWidgetTree(tester);
      });
    }
  }
}

// A trimmed copy of the GuildSidebar harness in
// test/features/channels/presentation/widgets/guild_sidebar_test.dart.

const ChannelListState _channelList = ChannelListState(
  guild: Guild(id: _guildId, name: 'Squad'),
  categories: <ChannelCategory>[
    ChannelCategory(
      id: 'cat1',
      name: 'Text',
      channels: <Channel>[
        Channel(
          id: 'c1',
          guildId: _guildId,
          name: 'general-chat-for-the-whole-squad-tonight',
          parentId: 'cat1',
        ),
        Channel(id: 'c2', guildId: _guildId, name: 'random', parentId: 'cat1'),
      ],
    ),
  ],
  selectedChannelId: 'c2',
  hasReceivedInitialChannelList: true,
);

List<Override> _overrides() {
  const String location = '/channels/$_guildId/c2';
  return <Override>[
    fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
    currentUserIdProvider.overrideWithValue('me'),
    experimentsProvider.overrideWithValue(null),
    routeStateProvider.overrideWithValue(
      RouteState(
        location: location,
        activeBranchLocation: location,
        activeBranchIndex: 0,
        kind: classifyRoute(location),
        guildId: _guildId,
        channelId: 'c2',
      ),
    ),
    guildListViewModelProvider.overrideWithValue(
      const GuildListViewState(
        guilds: <Guild>[Guild(id: _guildId, name: 'Squad')],
      ),
    ),
    activeGuildIdProvider.overrideWithValue(_guildId),
    activeChannelIdProvider.overrideWithValue('c2'),
    channelListViewModelProvider.overrideWith(_FakeChannelListViewModel.new),
    appearancePreferencesProvider.overrideWith(_FakeAppearancePreferences.new),
    voiceSessionProvider.overrideWith(_FakeVoiceSession.new),
    userSettingsViewModelProvider.overrideWith(_FakeUserSettings.new),
    sensitiveContentProvider.overrideWith(_FakeSensitiveContent.new),
    matureContentAgreementsProvider.overrideWith(_FakeMatureAgreements.new),
    guildMuteProvider(
      _guildId,
    ).overrideWithValue(const AsyncData<GuildMuteState>(GuildMuteState())),
    mutedChannelIdsProvider(
      _guildId,
    ).overrideWithValue(const AsyncData<Set<String>>(<String>{})),
    guildCollapsedCategoriesProvider(
      _guildId,
    ).overrideWithValue(const AsyncData<Set<String>>(<String>{})),
    for (final String id in <String>['c1', 'c2']) ...<Override>[
      effectiveGuildChannelPermissionBitsProvider(id).overrideWith((ref) => 0),
      channelSettingsPermissionBitsProvider(id).overrideWith((ref) => 0),
    ],
    channelUnreadProvider('c1').overrideWith(
      (ref) => Stream<UnreadState>.value(
        const UnreadState(
          hasUnread: true,
          hasUnreadMessages: true,
          mentionCount: 150,
        ),
      ),
    ),
    channelUnreadProvider(
      'c2',
    ).overrideWith((ref) => Stream<UnreadState>.value(const UnreadState())),
    guildReadStateProvider.overrideWithValue(
      const <String, GuildReadStateEntry>{},
    ),
    guildPermissionsProvider('me').overrideWith(_FakeGuildPermissions.new),
  ];
}

Widget _sidebarApp({required double textScale}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: _overrides(),
    child: MaterialApp.router(
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      builder: (BuildContext context, Widget? child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      routerConfig: GoRouter(
        initialLocation: '/channels/$_guildId/c2',
        routes: <RouteBase>[
          GoRoute(
            path: '/channels/$_guildId/:channelId',
            builder: (context, state) => const Scaffold(body: GuildSidebar()),
          ),
        ],
      ),
    ),
  );
}

class _FakeChannelListViewModel extends ChannelListViewModel {
  @override
  ChannelListState build() => _channelList;
}

class _FakeAppearancePreferences extends AppearancePreferences {
  @override
  AppearancePreferencesState build() => const AppearancePreferencesState();
}

class _FakeVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

class _FakeUserSettings extends UserSettingsViewModel {
  @override
  UserSettingsViewState build() => const UserSettingsViewState(
    userId: 'me',
    username: '',
    displayName: '',
    discriminator: '0',
    avatar: null,
    avatarColor: null,
    memberSince: null,
    status: 'offline',
    messageDisplayCompact: false,
    developerMode: false,
    trustedDomains: <String>[],
  );
}

class _FakeSensitiveContent extends SensitiveContent {
  @override
  SensitiveContentState build() => const SensitiveContentState(
    isLoading: false,
    access: MatureAccess.allowed,
    showLocked: false,
  );
}

class _FakeMatureAgreements extends MatureContentAgreements {
  @override
  MatureContentAgreementsState build() =>
      const MatureContentAgreementsState(isLoaded: true);
}

class _FakeGuildPermissions extends GuildPermissions {
  @override
  Map<String, int> build(String accountUserId) => const <String, int>{
    _guildId: 0,
  };

  @override
  Future<void> refreshPermissions(String guildId) async {}
}

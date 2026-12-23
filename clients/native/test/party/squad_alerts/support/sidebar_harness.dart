// The guild sidebar with one text and one voice channel, set up like
// test/features/channels/presentation/widgets/guild_sidebar_test.dart.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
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
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/guilds/providers/guild_mute_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_permissions_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_read_state_provider.dart';
import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_content_agreements_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/sensitive_content_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/material_ui.dart' hide SensitiveContent;
import 'package:go_router/go_router.dart';

import '../../../helpers/input_modality_override.dart';
import '../../../helpers/open_test_database.dart';
import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/test_l10n.dart';
import '../../../helpers/wide_layout_test_sizes.dart';
import '../../voice_rejoin/support/rejoin_fakes.dart' show FakeVoiceSession;
import 'squad_alert_fakes.dart';

const String kSidebarText = 'general';
const String kSidebarVoice = 'voice-room';
const String kSidebarVoiceId = 'voice-1';

const Guild _guild = Guild(id: kGuildId, name: 'Night Raid');
const List<Channel> _channels = <Channel>[
  Channel(id: 'c1', guildId: kGuildId, name: kSidebarText, parentId: 'cat1'),
  Channel(
    id: kSidebarVoiceId,
    guildId: kGuildId,
    name: kSidebarVoice,
    type: ChannelType.guildVoice,
    parentId: 'cat1',
  ),
];

List<Override> _overrides() => <Override>[
  fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
  currentUserIdProvider.overrideWithValue(kSelf),
  experimentsProvider.overrideWithValue(null),
  routeStateProvider.overrideWithValue(
    RouteState(
      location: '/channels/$kGuildId',
      activeBranchLocation: '/channels/$kGuildId',
      activeBranchIndex: 0,
      kind: classifyRoute('/channels/$kGuildId'),
      guildId: kGuildId,
      channelId: null,
    ),
  ),
  guildListViewModelProvider.overrideWithValue(
    const GuildListViewState(guilds: <Guild>[_guild]),
  ),
  activeGuildIdProvider.overrideWithValue(kGuildId),
  activeChannelIdProvider.overrideWithValue(null),
  channelListViewModelProvider.overrideWith(_ChannelList.new),
  appearancePreferencesProvider.overrideWith(_Appearance.new),
  voiceSessionProvider.overrideWith(FakeVoiceSession.new),
  userSettingsViewModelProvider.overrideWith(_UserSettings.new),
  sensitiveContentProvider.overrideWith(_Sensitive.new),
  matureContentAgreementsProvider.overrideWith(_Agreements.new),
  guildMuteProvider(
    kGuildId,
  ).overrideWithValue(const AsyncData<GuildMuteState>(GuildMuteState())),
  mutedChannelIdsProvider(
    kGuildId,
  ).overrideWithValue(const AsyncData<Set<String>>(<String>{})),
  guildCollapsedCategoriesProvider(
    kGuildId,
  ).overrideWithValue(const AsyncData<Set<String>>(<String>{})),
  for (final Channel channel in _channels) ...<Override>[
    effectiveGuildChannelPermissionBitsProvider(
      channel.id,
    ).overrideWith((Ref ref) => 0),
    channelSettingsPermissionBitsProvider(
      channel.id,
    ).overrideWith((Ref ref) => 0),
    channelUnreadProvider(
      channel.id,
    ).overrideWith((Ref ref) => Stream<UnreadState>.value(const UnreadState())),
  ],
  guildReadStateProvider.overrideWithValue(
    const <String, GuildReadStateEntry>{},
  ),
  guildPermissionsProvider(kSelf).overrideWith(_Permissions.new),
  inputModalityOverride(touch: false),
];

/// Pumps the sidebar at desktop size with a mouse.
Future<ProviderContainer> pumpSquadSidebar(WidgetTester tester) async {
  tester.view
    ..physicalSize = kWideTestViewportSize
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final colorTheme = buildDarkColorTheme();
  final GoRouter router = GoRouter(
    initialLocation: '/channels/$kGuildId',
    routes: <RouteBase>[
      GoRoute(
        path: '/channels/$kGuildId',
        builder: (_, _) => const Scaffold(body: GuildSidebar()),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: _overrides(),
      child: MaterialApp.router(
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        routerConfig: router,
      ),
    ),
  );
  await pumpFluxerFrames(tester);
  return ProviderScope.containerOf(tester.element(find.byType(GuildSidebar)));
}

class _ChannelList extends ChannelListViewModel {
  @override
  ChannelListState build() => const ChannelListState(
    guild: _guild,
    selectedChannelId: null,
    hasReceivedInitialChannelList: true,
    categories: <ChannelCategory>[
      ChannelCategory(id: 'cat1', name: 'My Category', channels: _channels),
    ],
  );
}

class _Appearance extends AppearancePreferences {
  @override
  AppearancePreferencesState build() =>
      const AppearancePreferencesState(showFavorites: false);
}

class _UserSettings extends UserSettingsViewModel {
  @override
  UserSettingsViewState build() => const UserSettingsViewState(
    userId: kSelf,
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

class _Sensitive extends SensitiveContent {
  @override
  SensitiveContentState build() => const SensitiveContentState(
    isLoading: false,
    access: MatureAccess.allowed,
    showLocked: false,
  );
}

class _Agreements extends MatureContentAgreements {
  @override
  MatureContentAgreementsState build() =>
      const MatureContentAgreementsState(isLoaded: true);
}

class _Permissions extends GuildPermissions {
  @override
  Map<String, int> build(String accountUserId) => const <String, int>{
    kGuildId: 0,
  };

  @override
  Future<void> refreshPermissions(String guildId) async {}
}

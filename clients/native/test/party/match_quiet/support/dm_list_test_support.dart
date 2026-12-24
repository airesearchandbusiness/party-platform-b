// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/gateway/presence_store.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/providers/theme_preference_provider.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/presentation/widgets/dm_list.dart';
import 'package:fluxer_app/features/dm/providers/dm_mute_provider.dart';
import 'package:fluxer_app/features/dm/providers/dm_pinned_provider.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/dm/providers/unread_dm_provider.dart';
import 'package:fluxer_app/features/favorites/providers/favorite_channels_provider.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/l10n/fluxer_localizations_delegates.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/open_test_database.dart';

/// The harness of test/features/dm/presentation/widgets/dm_list_test.dart,
/// for the menu of a DM.
List<Override> dmListTestOverrides({
  required List<DmConversation> conversations,
  List<Friend> friendsList = const [],
  Set<String> pinnedIds = const <String>{},
  List<String> pinnedOrder = const <String>[],
  Map<String, UserPresence> presences = const <String, UserPresence>{},
  DmMessagePreviewMode dmMessagePreviewMode = DmMessagePreviewMode.all,
  bool hasReceivedInitialConversations = true,
  String? selectedChannelId,
  Set<String> mutedIds = const <String>{},
  FluxerDatabase? database,
  UnreadDmState unreadDms = const UnreadDmState(),
  int pendingFriendRequests = 0,
}) {
  final db = database ?? openTestDatabase();
  presenceStoreFor(db).applyAll(<PresenceUpdateRecord>[
    for (final MapEntry<String, UserPresence> entry in presences.entries)
      (
        userId: entry.key,
        status: entry.value.status,
        customStatus: entry.value.customStatus,
        mobile: entry.value.mobile,
      ),
  ]);
  return [
    unreadDmChannelsProvider.overrideWith(
      () => _FakeUnreadDmChannels(unreadDms),
    ),
    fluxerDatabaseProvider.overrideWithValue(db),
    blockedUserIdsProvider.overrideWithValue(const <String>{}),
    themePreferenceProvider.overrideWithValue(ThemePreferenceState()),
    userSettingsStatusProvider.overrideWithValue(null),
    appearancePreferencesProvider.overrideWith(
      () => _TestAppearancePreferences(dmMessagePreviewMode),
    ),
    currentUserIdProvider.overrideWithValue('1'),
    dmViewModelProvider.overrideWithValue(
      DmViewState(
        conversations: conversations,
        friendsList: friendsList,
        activeTab: FriendsTab.online,
        searchQuery: '',
        hasReceivedInitialConversations: hasReceivedInitialConversations,
      ),
    ),
    pinnedDmChannelIdsProvider.overrideWith((ref) => Stream.value(pinnedIds)),
    pinnedDmChannelOrderProvider.overrideWith(
      (ref) => Stream.value(pinnedOrder),
    ),
    mutedDmChannelIdsProvider.overrideWith((ref) => Stream.value(mutedIds)),
    if (selectedChannelId != null)
      activeChannelIdProvider.overrideWithValue(selectedChannelId),
    pendingFriendRequestCountProvider.overrideWith(
      (ref) => Stream.value(pendingFriendRequests),
    ),
    friendsListProvider.overrideWith((ref) => Stream.value(friendsList)),
    friendNicknameProvider.overrideWith((ref, userId) => Stream.value(null)),
    allChannelsProvider.overrideWith(
      (ref) => Stream<List<Channel>>.value(const <Channel>[]),
    ),
    guildListViewModelProvider.overrideWith(_EmptyGuildListViewModel.new),
    favoriteChannelsProvider.overrideWith((ref) => Stream.value(const [])),
    userSettingsViewModelProvider.overrideWith(
      _VerifiedUserSettingsViewModel.new,
    ),
  ];
}

class _FakeUnreadDmChannels extends UnreadDmChannels {
  _FakeUnreadDmChannels(this._state);

  final UnreadDmState _state;

  @override
  UnreadDmState build() => _state;
}

class _TestAppearancePreferences extends AppearancePreferences {
  _TestAppearancePreferences(this._dmMessagePreviewMode);

  final DmMessagePreviewMode _dmMessagePreviewMode;

  @override
  AppearancePreferencesState build() {
    return AppearancePreferencesState(
      dmMessagePreviewMode: _dmMessagePreviewMode,
    );
  }
}

class _EmptyGuildListViewModel extends GuildListViewModel {
  @override
  GuildListViewState build() => const GuildListViewState(guilds: <Guild>[]);
}

class _VerifiedUserSettingsViewModel extends UserSettingsViewModel {
  @override
  UserSettingsViewState build() {
    return const UserSettingsViewState(
      userId: '1',
      username: 'user',
      displayName: 'user',
      discriminator: '0001',
      avatar: null,
      avatarColor: null,
      memberSince: null,
      status: 'online',
      messageDisplayCompact: false,
      developerMode: false,
      trustedDomains: <String>[],
      email: 'user@example.com',
      verified: true,
      isProfileLoaded: true,
    );
  }
}

GoRouter _dmListRouter() => GoRouter(
  initialLocation: '/channels/@me',
  routes: <RouteBase>[
    GoRoute(
      path: '/channels/@me',
      builder: (BuildContext context, GoRouterState state) {
        return const Scaffold(body: DMList());
      },
    ),
    GoRoute(
      path: '/channels/@me/:channelId',
      builder: (BuildContext context, GoRouterState state) {
        return const Scaffold(body: DMList());
      },
    ),
  ],
);

Widget dmListTestApp({
  required List<Override> overrides,
  GoRouter? routerConfig,
}) {
  final colorTheme = buildDarkColorTheme();
  final GoRouter router = routerConfig ?? _dmListRouter();

  return ProviderScope(
    overrides: <Override>[
      fluxerRouterProvider.overrideWithValue(router),
      ...overrides,
    ],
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
  );
}

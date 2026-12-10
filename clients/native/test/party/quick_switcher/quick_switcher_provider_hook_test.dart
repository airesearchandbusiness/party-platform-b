import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_switcher_order_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/favorites/providers/favorite_channels_provider.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/quick_switcher/data/quick_switcher_channel_resolver.dart';
import 'package:fluxer_app/features/quick_switcher/data/quick_switcher_default_input.dart';
import 'package:fluxer_app/features/quick_switcher/data/quick_switcher_repository.dart';
import 'package:fluxer_app/features/quick_switcher/data/quick_switcher_result_generators.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_unread_channel.dart';
import 'package:fluxer_app/features/quick_switcher/domain/recent_channel_visit.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_settings.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;

import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/test_account_user_id.dart';
import '../../helpers/test_l10n.dart';
import '../voice_rejoin/support/rejoin_fakes.dart' show FakeVoiceSession;
import 'support/describe_results.dart';

// Snowflake ids, so upstream's weights (creation times) are fixed:
// general is newer than raid, squad newer than lobby.
const String _general = '220000000000000000';
const String _raid = '210000000000000000';
const String _squad = '300000000000000000';
const String _lobby = '290000000000000000';

const List<Channel> _channels = <Channel>[
  Channel(id: _general, guildId: 'g', name: 'general'),
  Channel(id: _raid, guildId: 'g', name: 'raid-plans'),
  Channel(
    id: _squad,
    guildId: 'g',
    name: 'Squad',
    type: ChannelType.guildVoice,
  ),
  Channel(
    id: _lobby,
    guildId: 'g',
    name: 'Lobby',
    type: ChannelType.guildVoice,
  ),
];
const List<Guild> _guilds = <Guild>[Guild(id: 'g', name: 'Night Raid')];
final List<QuickSwitcherUnreadChannel> _unread = <QuickSwitcherUnreadChannel>[
  QuickSwitcherUnreadChannel(
    channelId: _general,
    guildId: 'g',
    lastMessageTime: DateTime.utc(2026, 1, 1, 11),
  ),
  QuickSwitcherUnreadChannel(
    channelId: _raid,
    guildId: 'g',
    mentionCount: 2,
    lastMessageTime: DateTime.utc(2026, 1, 1, 10),
  ),
];

class _Repo implements QuickSwitcherRepository {
  @override
  Future<List<Channel>> getGuildChannels() async => _channels;

  @override
  Future<String?> getChannelParentId(String channelId) async => null;

  @override
  Future<List<QuickSwitcherUnreadChannel>> getUnreadChannels({
    required String? currentUserId,
    required List<DmConversation> conversations,
    bool unreadBadgeCustomizationEnabled = false,
  }) async => _unread;
}

class _Dms extends DmViewModel {
  @override
  DmViewState build() => const DmViewState(
    conversations: <DmConversation>[],
    friendsList: <Friend>[],
    activeTab: FriendsTab.all,
    searchQuery: '',
  );
}

class _Guilds extends GuildListViewModel {
  @override
  GuildListViewState build() => const GuildListViewState(guilds: _guilds);
}

class _NoAccounts extends AccountManager {
  @override
  AccountManagerState build() => const AccountManagerState(
    accounts: <StoredAccount>[],
    isSwitching: false,
  );

  @override
  Future<void> loadAccounts() async {}
}

class _ThrowingVoiceStates extends VoiceStatesMap {
  @override
  Map<String, VoiceState> build(String accountUserId) =>
      throw StateError('voice states unavailable');
}

Future<ProviderContainer> _open({
  required bool ranking,
  bool throwingVoiceStates = false,
  String query = '',
}) async {
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
      instanceRuntimeConfigOverride(),
      quickSwitcherRepositoryProvider.overrideWithValue(_Repo()),
      dmViewModelProvider.overrideWith(_Dms.new),
      guildListViewModelProvider.overrideWith(_Guilds.new),
      favoriteChannelsProvider.overrideWith((Ref ref) => Stream.value([])),
      activeChannelIdProvider.overrideWithValue(null),
      activeGuildIdProvider.overrideWithValue(null),
      currentUserIdProvider.overrideWithValue(kTestAccountUserId),
      accountManagerProvider.overrideWith(_NoAccounts.new),
      switcherAccountsProvider.overrideWithValue(const <StoredAccount>[]),
      voiceSessionProvider.overrideWith(FakeVoiceSession.new),
      if (throwingVoiceStates)
        voiceStatesMapProvider(
          kTestAccountUserId,
        ).overrideWith(_ThrowingVoiceStates.new),
    ],
  );
  addTearDown(container.dispose);
  container
      .read(partySettingProvider(kPartySwitcherRanking).notifier)
      .set(ranking);
  if (!throwingVoiceStates) {
    container
        .read(voiceStatesMapProvider(kTestAccountUserId).notifier)
        .updateBulk(const <VoiceState>[
          VoiceState(userId: 'u1', channelId: _lobby, guildId: 'g'),
          VoiceState(userId: 'u2', channelId: _lobby, guildId: 'g'),
        ]);
  }
  container.listen(quickSwitcherProvider, (_, _) {});
  container.read(quickSwitcherProvider.notifier).open(testL10n);
  for (int i = 0; i < 20; i++) {
    await Future<void>.delayed(Duration.zero);
  }
  expect(container.read(quickSwitcherProvider).candidateSets, isNotNull);
  if (query.isNotEmpty) {
    container.read(quickSwitcherProvider.notifier).setQuery(query);
  }
  return container;
}

List<String> _upstreamDefault() => describeResults(
  generateQuickSwitcherDefaultResults(
    QuickSwitcherDefaultInput(
      resolver: QuickSwitcherChannelResolver(
        l10n: testL10n,
        guildChannelsById: <String, Channel>{
          for (final Channel c in _channels) c.id: c,
        },
        conversationsById: const <String, DmConversation>{},
        guildsById: <String, Guild>{for (final Guild g in _guilds) g.id: g},
      ),
      recentVisits: const <RecentChannelVisit>[],
      unreadChannels: _unread,
      excludedChannelIds: const <String>{},
    ),
  ),
);

List<String> _results(ProviderContainer c) =>
    describeResults(c.read(quickSwitcherProvider).results);

void main() {
  test('setting off: the empty list is exactly upstream', () async {
    final ProviderContainer c = await _open(ranking: false);
    expect(_upstreamDefault(), <String>['text:$_general', 'text:$_raid']);
    expect(_results(c), _upstreamDefault());
  });

  test('setting on: mentions and busy voice come first', () async {
    final ProviderContainer c = await _open(ranking: true);
    expect(_results(c), <String>[
      'header:${testL10n.partyQuickSwitcherSectionMentions}',
      'text:$_raid',
      'header:${testL10n.partyQuickSwitcherSectionVoiceActive}',
      'voice:$_lobby',
      'header:${testL10n.partyQuickSwitcherSectionRecent}',
      'text:$_general',
    ]);
    expect(c.read(quickSwitcherProvider).selectedIndex, -1);
  });

  test('typed search ranks the busy voice channel and the mention', () async {
    final ProviderContainer off = await _open(ranking: false, query: '!');
    expect(_results(off).skip(1), <String>['voice:$_squad', 'voice:$_lobby']);
    final ProviderContainer on = await _open(ranking: true, query: '!');
    expect(_results(on).skip(1), <String>['voice:$_lobby', 'voice:$_squad']);

    final ProviderContainer textOff = await _open(ranking: false, query: '#');
    expect(_results(textOff).skip(1).first, 'text:$_raid');
    final ProviderContainer general = await _open(ranking: true, query: 'a');
    expect(
      _results(general).where((String r) => r.startsWith('voice:')),
      <String>['voice:$_lobby', 'voice:$_squad'],
    );
  });

  test('signals that throw leave upstream results', () async {
    final ProviderContainer c = await _open(
      ranking: true,
      throwingVoiceStates: true,
    );
    expect(_results(c), _upstreamDefault());
    final ProviderContainer off = await _open(ranking: false, query: '!');
    final ProviderContainer broken = await _open(
      ranking: true,
      throwingVoiceStates: true,
      query: '!',
    );
    expect(_results(broken), _results(off));
  });
}

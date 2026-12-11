import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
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
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_settings.dart';
import 'package:fluxer_app/party/quick_switcher/recent_voice_channels.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;

import '../../helpers/instance_runtime_config_override.dart';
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
  _Repo([this.extraChannels = const <Channel>[]]);

  final List<Channel> extraChannels;

  @override
  Future<List<Channel>> getGuildChannels() async => <Channel>[
    ..._channels,
    ...extraChannels,
  ];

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

/// Runs one switcher scenario in its own container and in-memory database,
/// and closes both before returning. Scenarios run one after another: the
/// test config fails a test when two FluxerDatabase instances are open at
/// once (drift's "created multiple times" warning).
Future<T> _scenario<T>({
  required bool ranking,
  required T Function(QuickSwitcherState state) read,
  bool throwingVoiceStates = false,
  String query = '',
  List<Channel> extraChannels = const <Channel>[],
  List<VoiceState> extraVoiceStates = const <VoiceState>[],
  List<RecentVoiceEntry> recentVoice = const <RecentVoiceEntry>[],
  VoiceSessionState session = const VoiceSessionState(),
}) async {
  final FluxerDatabase database = FluxerDatabase.forTesting(
    NativeDatabase.memory(),
  );
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(database),
      instanceRuntimeConfigOverride(),
      quickSwitcherRepositoryProvider.overrideWithValue(_Repo(extraChannels)),
      dmViewModelProvider.overrideWith(_Dms.new),
      guildListViewModelProvider.overrideWith(_Guilds.new),
      favoriteChannelsProvider.overrideWith((Ref ref) => Stream.value([])),
      activeChannelIdProvider.overrideWithValue(null),
      activeGuildIdProvider.overrideWithValue(null),
      currentUserIdProvider.overrideWithValue(kTestAccountUserId),
      accountManagerProvider.overrideWith(_NoAccounts.new),
      switcherAccountsProvider.overrideWithValue(const <StoredAccount>[]),
      voiceSessionProvider.overrideWith(() => FakeVoiceSession(session)),
      if (throwingVoiceStates)
        voiceStatesMapProvider(
          kTestAccountUserId,
        ).overrideWith(_ThrowingVoiceStates.new),
    ],
  );
  try {
    container
        .read(partySettingProvider(kPartySwitcherRanking).notifier)
        .set(ranking);
    if (!throwingVoiceStates) {
      container
          .read(voiceStatesMapProvider(kTestAccountUserId).notifier)
          .updateBulk(<VoiceState>[
            const VoiceState(userId: 'u1', channelId: _lobby, guildId: 'g'),
            const VoiceState(userId: 'u2', channelId: _lobby, guildId: 'g'),
            ...extraVoiceStates,
          ]);
    }
    // Oldest first: each record puts the entry at the front.
    for (final RecentVoiceEntry entry in recentVoice.reversed) {
      container.read(partyRecentVoiceChannelsProvider.notifier).record(entry);
    }
    expect(container.read(partyRecentVoiceChannelsProvider), recentVoice);
    container.listen(quickSwitcherProvider, (_, _) {});
    container.read(quickSwitcherProvider.notifier).open(testL10n);
    for (int i = 0; i < 20; i++) {
      await Future<void>.delayed(Duration.zero);
    }
    expect(container.read(quickSwitcherProvider).candidateSets, isNotNull);
    if (query.isNotEmpty) {
      container.read(quickSwitcherProvider.notifier).setQuery(query);
    }
    return read(container.read(quickSwitcherProvider));
  } finally {
    container.dispose();
    await database.close();
  }
}

Future<List<String>> _results({
  required bool ranking,
  bool throwingVoiceStates = false,
  String query = '',
  List<Channel> extraChannels = const <Channel>[],
  List<VoiceState> extraVoiceStates = const <VoiceState>[],
  List<RecentVoiceEntry> recentVoice = const <RecentVoiceEntry>[],
  VoiceSessionState session = const VoiceSessionState(),
}) => _scenario(
  ranking: ranking,
  throwingVoiceStates: throwingVoiceStates,
  query: query,
  extraChannels: extraChannels,
  extraVoiceStates: extraVoiceStates,
  recentVoice: recentVoice,
  session: session,
  read: (QuickSwitcherState s) => describeResults(s.results),
);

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

void main() {
  test('setting off: the empty list is exactly upstream', () async {
    expect(_upstreamDefault(), <String>['text:$_general', 'text:$_raid']);
    expect(await _results(ranking: false), _upstreamDefault());
  });

  test('setting on: mentions and busy voice come first', () async {
    final (List<String>, int) on = await _scenario(
      ranking: true,
      read: (QuickSwitcherState s) =>
          (describeResults(s.results), s.selectedIndex),
    );
    expect(on.$1, <String>[
      'header:${testL10n.partyQuickSwitcherSectionMentions}',
      'text:$_raid',
      'header:${testL10n.partyQuickSwitcherSectionVoiceActive}',
      'voice:$_lobby',
      'header:${testL10n.partyQuickSwitcherSectionRecent}',
      'text:$_general',
    ]);
    expect(on.$2, -1);
  });

  test('typed search ranks the busy voice channel and the mention', () async {
    final List<String> voiceOff = await _results(ranking: false, query: '!');
    expect(voiceOff.skip(1), <String>['voice:$_squad', 'voice:$_lobby']);
    final List<String> voiceOn = await _results(ranking: true, query: '!');
    expect(voiceOn.skip(1), <String>['voice:$_lobby', 'voice:$_squad']);

    // Upstream puts the newer channel first; the ranking lifts the mention.
    final List<String> textOff = await _results(ranking: false, query: '#');
    expect(textOff.skip(1), <String>['text:$_general', 'text:$_raid']);
    final List<String> textOn = await _results(ranking: true, query: '#');
    expect(textOn.skip(1), <String>['text:$_raid', 'text:$_general']);

    final List<String> general = await _results(ranking: true, query: 'a');
    expect(general.where((String r) => r.startsWith('voice:')), <String>[
      'voice:$_lobby',
      'voice:$_squad',
    ]);
  });

  test('recent voice and the connected channel reach the switcher', () async {
    // den: used recently, empty. attic: newer than den, empty, never used.
    // squad: the player is in it with one other person.
    const String den = '280000000000000000';
    const String attic = '295000000000000000';
    const List<Channel> extra = <Channel>[
      Channel(id: den, guildId: 'g', name: 'Den', type: ChannelType.guildVoice),
      Channel(
        id: attic,
        guildId: 'g',
        name: 'Attic',
        type: ChannelType.guildVoice,
      ),
    ];
    const List<VoiceState> inSquad = <VoiceState>[
      VoiceState(userId: kTestAccountUserId, channelId: _squad, guildId: 'g'),
      VoiceState(userId: 'u3', channelId: _squad, guildId: 'g'),
    ];
    const List<RecentVoiceEntry> recent = <RecentVoiceEntry>[
      RecentVoiceEntry(guildId: 'g', channelId: _squad, connectedAtMs: 2),
      RecentVoiceEntry(guildId: 'g', channelId: den, connectedAtMs: 1),
    ];
    const VoiceSessionState inSquadSession = VoiceSessionState(
      isConnected: true,
      guildId: 'g',
      channelId: _squad,
    );
    Future<List<String>> run({required bool ranking, String query = ''}) =>
        _results(
          ranking: ranking,
          query: query,
          extraChannels: extra,
          extraVoiceStates: inSquad,
          recentVoice: recent,
          session: inSquadSession,
        );

    // The channel the player is in is in neither voice section.
    expect(await run(ranking: true), <String>[
      'header:${testL10n.partyQuickSwitcherSectionMentions}',
      'text:$_raid',
      'header:${testL10n.partyQuickSwitcherSectionVoiceActive}',
      'voice:$_lobby',
      'header:${testL10n.partyQuickSwitcherSectionRecentVoice}',
      'voice:$den',
      'header:${testL10n.partyQuickSwitcherSectionRecent}',
      'text:$_general',
    ]);

    // Upstream: newest first. Ranked: most people, then recent above the
    // newer channel nobody used.
    expect((await run(ranking: false, query: '!')).skip(1), <String>[
      'voice:$_squad',
      'voice:$attic',
      'voice:$_lobby',
      'voice:$den',
    ]);
    expect((await run(ranking: true, query: '!')).skip(1), <String>[
      'voice:$_lobby',
      'voice:$_squad',
      'voice:$den',
      'voice:$attic',
    ]);
  });

  test('signals that throw leave upstream results', () async {
    expect(
      await _results(ranking: true, throwingVoiceStates: true),
      _upstreamDefault(),
    );
    final List<String> off = await _results(ranking: false, query: '!');
    final List<String> broken = await _results(
      ranking: true,
      throwingVoiceStates: true,
      query: '!',
    );
    expect(off.skip(1), <String>['voice:$_squad', 'voice:$_lobby']);
    expect(broken, off);
  });
}

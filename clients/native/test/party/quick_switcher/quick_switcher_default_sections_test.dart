import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/quick_switcher/data/quick_switcher_channel_resolver.dart';
import 'package:fluxer_app/features/quick_switcher/data/quick_switcher_default_input.dart';
import 'package:fluxer_app/features/quick_switcher/data/quick_switcher_result_generators.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_unread_channel.dart';
import 'package:fluxer_app/features/quick_switcher/domain/recent_channel_visit.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_default_sections.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_ranking.dart';

import '../../helpers/test_l10n.dart';
import 'support/describe_results.dart';

final QuickSwitcherChannelResolver _resolver = QuickSwitcherChannelResolver(
  l10n: testL10n,
  guildChannelsById: <String, Channel>{
    for (final Channel c in const <Channel>[
      Channel(id: 'general', guildId: 'g', name: 'general'),
      Channel(id: 'raid', guildId: 'g', name: 'raid-plans'),
      Channel(
        id: 'squad',
        guildId: 'g',
        name: 'Squad',
        type: ChannelType.guildVoice,
      ),
      Channel(
        id: 'lobby',
        guildId: 'g',
        name: 'Lobby',
        type: ChannelType.guildVoice,
      ),
    ])
      c.id: c,
  },
  conversationsById: <String, DmConversation>{
    'dm': DmConversation(
      id: 'dm',
      type: 1,
      recipientId: 'friend',
      recipientName: 'Monty',
      lastMessage: 'gg',
      lastMessageTime: DateTime.utc(2026, 1, 2),
    ),
  },
  guildsById: const <String, Guild>{'g': Guild(id: 'g', name: 'Night Raid')},
);

QuickSwitcherDefaultInput _input({
  List<RecentChannelVisit> recent = const <RecentChannelVisit>[],
  List<QuickSwitcherUnreadChannel> unread =
      const <QuickSwitcherUnreadChannel>[],
  Set<String> excluded = const <String>{},
}) => QuickSwitcherDefaultInput(
  resolver: _resolver,
  recentVisits: recent,
  unreadChannels: unread,
  excludedChannelIds: excluded,
);

void main() {
  const List<RecentChannelVisit> recent = <RecentChannelVisit>[
    RecentChannelVisit(channelId: 'general', guildId: 'g'),
    RecentChannelVisit(channelId: 'raid', guildId: 'g'),
  ];
  final List<QuickSwitcherUnreadChannel> unread = <QuickSwitcherUnreadChannel>[
    QuickSwitcherUnreadChannel(
      channelId: 'raid',
      guildId: 'g',
      mentionCount: 1,
      lastMessageTime: DateTime.utc(2026, 1, 1, 10),
    ),
    QuickSwitcherUnreadChannel(
      channelId: 'dm',
      mentionCount: 2,
      lastMessageTime: DateTime.utc(2026, 1, 1, 9),
    ),
  ];

  test('empty signals give exactly the upstream list', () {
    final QuickSwitcherDefaultInput input = _input(
      recent: recent,
      unread: unread,
    );
    final List<String> upstream = describeResults(
      generateQuickSwitcherDefaultResults(input),
    );
    expect(upstream, isNotEmpty);
    expect(
      describeResults(
        partyQuickSwitcherDefaultResults(
          input,
          const PartySwitcherSignals.empty(),
          testL10n,
        ),
      ),
      upstream,
    );
  });

  test('picks that do not resolve fall back to the upstream list', () {
    final QuickSwitcherDefaultInput input = _input(recent: recent);
    expect(
      describeResults(
        partyQuickSwitcherDefaultResults(
          input,
          const PartySwitcherSignals(
            voiceOccupancy: <String, int>{'gone': 3},
            recentVoiceChannelIds: <String>['also-gone'],
            mentionsByChannelId: <String, int>{},
          ),
          testL10n,
        ),
      ),
      describeResults(generateQuickSwitcherDefaultResults(input)),
    );
  });

  test('sections in order, voice rows, no duplicate in the remainder', () {
    final List<QuickSwitcherResult> results = partyQuickSwitcherDefaultResults(
      _input(recent: recent, unread: unread),
      const PartySwitcherSignals(
        voiceOccupancy: <String, int>{'squad': 2, 'gone': 4},
        recentVoiceChannelIds: <String>['lobby', 'squad'],
        mentionsByChannelId: <String, int>{'raid': 1, 'dm': 2},
      ),
      testL10n,
    );
    expect(describeResults(results), <String>[
      'header:${testL10n.partyQuickSwitcherSectionMentions}',
      'user:dm',
      'text:raid',
      'header:${testL10n.partyQuickSwitcherSectionVoiceActive}',
      'voice:squad',
      'header:${testL10n.partyQuickSwitcherSectionRecentVoice}',
      'voice:lobby',
      'header:${testL10n.partyQuickSwitcherSectionRecent}',
      'text:general',
    ]);
    expect(results[4], isA<QuickSwitcherVoiceChannelResult>());
    expect(results[6], isA<QuickSwitcherVoiceChannelResult>());
  });

  test('no remainder header when the remainder is empty', () {
    final List<QuickSwitcherResult> results = partyQuickSwitcherDefaultResults(
      _input(
        recent: const <RecentChannelVisit>[
          RecentChannelVisit(channelId: 'raid', guildId: 'g'),
        ],
        unread: unread,
      ),
      const PartySwitcherSignals(
        voiceOccupancy: <String, int>{},
        recentVoiceChannelIds: <String>[],
        mentionsByChannelId: <String, int>{'raid': 1, 'dm': 2},
      ),
      testL10n,
    );
    expect(describeResults(results), <String>[
      'header:${testL10n.partyQuickSwitcherSectionMentions}',
      'user:dm',
      'text:raid',
    ]);
  });

  test('the excluded channel never appears', () {
    final List<QuickSwitcherResult> results = partyQuickSwitcherDefaultResults(
      _input(recent: recent, unread: unread, excluded: const <String>{'raid'}),
      const PartySwitcherSignals(
        voiceOccupancy: <String, int>{},
        recentVoiceChannelIds: <String>[],
        mentionsByChannelId: <String, int>{'raid': 1, 'dm': 2},
      ),
      testL10n,
    );
    expect(describeResults(results), isNot(contains('text:raid')));
    expect(describeResults(results).first, startsWith('header:'));
  });
}

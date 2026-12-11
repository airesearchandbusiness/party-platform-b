import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart'
    show ChannelType;
import 'package:fluxer_app/features/quick_switcher/data/quick_switcher_result_generators.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_matcher.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_unread_channel.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_ranking.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;

import '../../helpers/test_l10n.dart';

// Upstream weights are snowflake times in milliseconds.
const int _old = 1600000000000;
const int _new = 1700000000000;

QuickSwitcherChannelCandidate _channel(
  String id, {
  bool voice = false,
  int weight = _old,
  ChannelType type = ChannelType.guildText,
}) => QuickSwitcherChannelCandidate(
  id: id,
  title: 'chan $id',
  subtitle: 'Guild',
  searchValues: <String>['chan $id', 'Guild', id],
  sortWeight: weight,
  channelId: id,
  guildId: 'g',
  isVoice: voice,
  channelType: voice ? ChannelType.guildVoice : type,
);

QuickSwitcherCandidateSets _sets({
  List<QuickSwitcherChannelCandidate> text =
      const <QuickSwitcherChannelCandidate>[],
  List<QuickSwitcherChannelCandidate> threads =
      const <QuickSwitcherChannelCandidate>[],
  List<QuickSwitcherChannelCandidate> voice =
      const <QuickSwitcherChannelCandidate>[],
}) => QuickSwitcherCandidateSets(
  users: const <QuickSwitcherUserCandidate>[
    QuickSwitcherUserCandidate(
      id: 'u',
      title: 'chan friend',
      searchValues: <String>['chan friend'],
      sortWeight: 1,
      userId: 'u',
    ),
  ],
  groupDms: const <QuickSwitcherGroupDmCandidate>[],
  textChannels: text,
  threads: threads,
  voiceChannels: voice,
  guilds: const <QuickSwitcherGuildCandidate>[],
  virtualGuilds: const <QuickSwitcherVirtualGuildCandidate>[],
  settings: const <QuickSwitcherSettingsCandidate>[],
  guildMemberIds: const <String>{'u'},
);

PartySwitcherSignals _signals({
  Map<String, int> occupancy = const <String, int>{},
  List<String> recent = const <String>[],
  Map<String, int> mentions = const <String, int>{},
  String? connected,
}) => PartySwitcherSignals(
  voiceOccupancy: occupancy,
  recentVoiceChannelIds: recent,
  mentionsByChannelId: mentions,
  connectedVoiceChannelId: connected,
);

List<String> _order(List<QuickSwitcherChannelCandidate> list) => <String>[
  for (final QuickSwitcherChannelCandidate c in matchQuickSwitcherCandidates(
    list,
    '',
    100,
  ))
    c.id,
];

VoiceState _vs(String user, String? channel, {String? guild = 'g'}) =>
    VoiceState(userId: user, channelId: channel, guildId: guild);

void main() {
  group('partyVoiceOccupancy', () {
    final List<
      ({String name, List<VoiceState> states, Map<String, int> expected})
    >
    cases =
        <({String name, List<VoiceState> states, Map<String, int> expected})>[
          (name: 'empty', states: <VoiceState>[], expected: <String, int>{}),
          (
            name: 'self only gives no entry',
            states: <VoiceState>[_vs('me', 'a')],
            expected: <String, int>{},
          ),
          (
            name: 'two connections of one user count once',
            states: <VoiceState>[
              _vs('u1', 'a'),
              const VoiceState(
                userId: 'u1',
                channelId: 'a',
                guildId: 'g',
                connectionId: 'c2',
              ),
            ],
            expected: <String, int>{'a': 1},
          ),
          (
            name: 'a direct call is ignored',
            states: <VoiceState>[
              _vs('u1', 'dm', guild: null),
              _vs('u2', 'dm', guild: ''),
            ],
            expected: <String, int>{},
          ),
          (
            name: 'a disconnected state is ignored',
            states: <VoiceState>[_vs('u1', null)],
            expected: <String, int>{},
          ),
          (
            name: 'two channels, self excluded',
            states: <VoiceState>[
              _vs('u1', 'a'),
              _vs('u2', 'a'),
              _vs('me', 'a'),
              _vs('u3', 'b'),
            ],
            expected: <String, int>{'a': 2, 'b': 1},
          ),
        ];
    for (final c in cases) {
      test(c.name, () {
        expect(partyVoiceOccupancy(c.states, selfUserId: 'me'), c.expected);
      });
    }
  });

  group('partyRankCandidateSets', () {
    test('empty signals return the same instance', () {
      final QuickSwitcherCandidateSets sets = _sets(
        voice: <QuickSwitcherChannelCandidate>[_channel('v', voice: true)],
      );
      expect(
        identical(
          partyRankCandidateSets(sets, const PartySwitcherSignals.empty()),
          sets,
        ),
        isTrue,
      );
    });

    test('occupied above empty, more people above fewer', () {
      final QuickSwitcherCandidateSets sets = _sets(
        voice: <QuickSwitcherChannelCandidate>[
          _channel('empty-new', voice: true, weight: _new),
          _channel('two', voice: true),
          _channel('five', voice: true),
        ],
      );
      final QuickSwitcherCandidateSets ranked = partyRankCandidateSets(
        sets,
        _signals(occupancy: <String, int>{'two': 2, 'five': 5}),
      );
      expect(_order(sets.voiceChannels), <String>['empty-new', 'five', 'two']);
      expect(_order(ranked.voiceChannels), <String>[
        'five',
        'two',
        'empty-new',
      ]);
    });

    test(
      'occupied above recent, recent above unknown, newest recent first',
      () {
        final QuickSwitcherCandidateSets sets = _sets(
          voice: <QuickSwitcherChannelCandidate>[
            _channel('unknown', voice: true, weight: _new),
            _channel('recent-old', voice: true, weight: _new),
            _channel('recent-new', voice: true),
            _channel('busy', voice: true),
          ],
        );
        final QuickSwitcherCandidateSets ranked = partyRankCandidateSets(
          sets,
          _signals(
            occupancy: <String, int>{'busy': 1},
            recent: <String>['recent-new', 'recent-old'],
          ),
        );
        expect(_order(ranked.voiceChannels), <String>[
          'busy',
          'recent-new',
          'recent-old',
          'unknown',
        ]);
      },
    );

    test('mentioned text and threads above plain ones, more first', () {
      final QuickSwitcherCandidateSets sets = _sets(
        text: <QuickSwitcherChannelCandidate>[
          _channel('plain', weight: _new),
          _channel('one'),
          _channel('three'),
        ],
        threads: <QuickSwitcherChannelCandidate>[
          _channel('t-plain', weight: _new, type: ChannelType.publicThread),
          _channel('t-mention', type: ChannelType.publicThread),
        ],
      );
      final QuickSwitcherCandidateSets ranked = partyRankCandidateSets(
        sets,
        _signals(mentions: <String, int>{'one': 1, 'three': 3, 't-mention': 1}),
      );
      expect(_order(ranked.textChannels), <String>['three', 'one', 'plain']);
      expect(_order(ranked.threads), <String>['t-mention', 't-plain']);
    });

    test('a huge count is capped and every weight stays below 2^53', () {
      final QuickSwitcherCandidateSets ranked = partyRankCandidateSets(
        _sets(
          voice: <QuickSwitcherChannelCandidate>[
            _channel('v', voice: true, weight: _new),
          ],
          text: <QuickSwitcherChannelCandidate>[_channel('t', weight: _new)],
        ),
        _signals(
          occupancy: <String, int>{'v': 100000},
          mentions: <String, int>{'t': 100000},
        ),
      );
      const int maxSafe = 9007199254740991;
      expect(ranked.voiceChannels.single.sortWeight, lessThan(maxSafe));
      expect(ranked.textChannels.single.sortWeight, lessThan(maxSafe));
      expect(
        ranked.voiceChannels.single.sortWeight,
        greaterThan(ranked.textChannels.single.sortWeight),
      );
    });

    test('keeps every list, its length, ids and fields', () {
      final QuickSwitcherCandidateSets sets = _sets(
        text: <QuickSwitcherChannelCandidate>[_channel('a'), _channel('b')],
        threads: <QuickSwitcherChannelCandidate>[
          _channel('t', type: ChannelType.publicThread),
        ],
        voice: <QuickSwitcherChannelCandidate>[
          _channel('v1', voice: true),
          _channel('v2', voice: true),
        ],
      );
      final QuickSwitcherCandidateSets ranked = partyRankCandidateSets(
        sets,
        _signals(
          occupancy: <String, int>{'v2': 1},
          mentions: <String, int>{'b': 1, 't': 2},
        ),
      );
      for (final (
            List<QuickSwitcherChannelCandidate> before,
            List<QuickSwitcherChannelCandidate> after,
          )
          in <
            (
              List<QuickSwitcherChannelCandidate>,
              List<QuickSwitcherChannelCandidate>,
            )
          >[
            (sets.textChannels, ranked.textChannels),
            (sets.threads, ranked.threads),
            (sets.voiceChannels, ranked.voiceChannels),
          ]) {
        expect(after.map((c) => c.id), before.map((c) => c.id));
        for (int i = 0; i < before.length; i++) {
          expect(after[i].title, before[i].title);
          expect(after[i].subtitle, before[i].subtitle);
          expect(after[i].searchValues, before[i].searchValues);
          expect(after[i].guildId, before[i].guildId);
          expect(after[i].isVoice, before[i].isVoice);
          expect(after[i].channelType, before[i].channelType);
        }
      }
      expect(identical(ranked.users, sets.users), isTrue);
      expect(identical(ranked.groupDms, sets.groupDms), isTrue);
      expect(identical(ranked.guilds, sets.guilds), isTrue);
      expect(identical(ranked.virtualGuilds, sets.virtualGuilds), isTrue);
      expect(identical(ranked.settings, sets.settings), isTrue);
      expect(identical(ranked.guildMemberIds, sets.guildMemberIds), isTrue);
    });

    test('the real generators keep their limits and order the result', () {
      final List<QuickSwitcherChannelCandidate> voice =
          <QuickSwitcherChannelCandidate>[
            for (int i = 0; i < 30; i++)
              _channel('v$i', voice: true, weight: _new + i),
          ];
      final QuickSwitcherCandidateSets sets = _sets(voice: voice);
      final PartySwitcherSignals s = _signals(
        occupancy: <String, int>{'v0': 4, 'v1': 2},
        recent: <String>['v2'],
      );

      List<String> titles(List<QuickSwitcherResult> results) => <String>[
        for (final QuickSwitcherResult r in results)
          if (r is QuickSwitcherVoiceChannelResult) r.channelId,
      ];

      // General search: five voice results at most; upstream would show
      // only the five newest channels.
      final List<QuickSwitcherResult> upstream =
          generateQuickSwitcherGeneralResults(
            search: 'chan v',
            sets: sets,
            l10n: testL10n,
          );
      expect(titles(upstream), <String>['v29', 'v28', 'v27', 'v26', 'v25']);
      final List<QuickSwitcherResult> general =
          generateQuickSwitcherGeneralResults(
            search: 'chan v',
            sets: partyRankCandidateSets(sets, s),
            l10n: testL10n,
          );
      expect(titles(general), <String>['v0', 'v1', 'v2', 'v29', 'v28']);

      // "!" mode: twenty at most.
      final List<QuickSwitcherResult> bang =
          generateQuickSwitcherQueryModeResults(
            queryMode: QuickSwitcherQueryMode.voiceChannel,
            search: '',
            sets: partyRankCandidateSets(sets, s),
            l10n: testL10n,
            memberSearchResults: const [],
            currentUserId: 'me',
            excludedChannelIds: const <String>{},
          );
      expect(titles(bang), hasLength(kQuickSwitcherMaxQueryModeResults));
      expect(titles(bang).take(4), <String>['v0', 'v1', 'v2', 'v29']);
    });
  });

  group('partyDefaultPicks', () {
    List<String> ids(List<PartySwitcherPick> picks) => <String>[
      for (final PartySwitcherPick p in picks)
        '${p.section.name}:${p.channelId}',
    ];

    QuickSwitcherUnreadChannel unread(
      String id,
      int mentions, {
      int minute = 0,
      String? guildId = 'g',
    }) => QuickSwitcherUnreadChannel(
      channelId: id,
      guildId: guildId,
      mentionCount: mentions,
      lastMessageTime: DateTime.utc(2026, 1, 1, 12, minute),
    );

    test('all inputs empty gives nothing', () {
      expect(
        partyDefaultPicks(
          unread: const <QuickSwitcherUnreadChannel>[],
          s: const PartySwitcherSignals.empty(),
          excluded: const <String>{},
        ),
        isEmpty,
      );
    });

    test(
      'mention order: count, then newest, DMs included, no plain unread',
      () {
        final List<PartySwitcherPick> picks = partyDefaultPicks(
          unread: <QuickSwitcherUnreadChannel>[
            unread('plain', 0, minute: 59),
            unread('one-old', 1, minute: 1),
            unread('dm', 3, guildId: null),
            unread('one-new', 1, minute: 30),
          ],
          s: const PartySwitcherSignals.empty(),
          excluded: const <String>{},
        );
        expect(ids(picks), <String>[
          'mentions:dm',
          'mentions:one-new',
          'mentions:one-old',
        ]);
        expect(picks.first.guildId, isNull);
        expect(picks[1].guildId, 'g');
      },
    );

    test('dedupe across sections, excluded and connected channels', () {
      final List<PartySwitcherPick> picks = partyDefaultPicks(
        unread: <QuickSwitcherUnreadChannel>[unread('busy', 2)],
        s: _signals(
          occupancy: <String, int>{'busy': 3, 'here': 1, 'active': 2},
          recent: <String>['here', 'busy', 'mine', 'active', 'old'],
          connected: 'mine',
        ),
        excluded: const <String>{'active'},
      );
      expect(ids(picks), <String>[
        'mentions:busy',
        'voiceActive:here',
        'recentVoice:old',
      ]);
    });

    test('the channel the player is in is not offered as busy voice', () {
      final List<PartySwitcherPick> picks = partyDefaultPicks(
        unread: const <QuickSwitcherUnreadChannel>[],
        s: _signals(
          occupancy: <String, int>{'mine': 4, 'other': 1},
          recent: <String>['mine', 'old'],
          connected: 'mine',
        ),
        excluded: const <String>{},
      );
      expect(ids(picks), <String>['voiceActive:other', 'recentVoice:old']);
    });

    test('caps: 5 mentions, 5 busy voice channels, 3 recent', () {
      final List<PartySwitcherPick> picks = partyDefaultPicks(
        unread: <QuickSwitcherUnreadChannel>[
          for (int i = 0; i < 8; i++) unread('m$i', 10 - i),
        ],
        s: _signals(
          occupancy: <String, int>{for (int i = 0; i < 8; i++) 'v$i': 10 - i},
          recent: <String>[for (int i = 0; i < 8; i++) 'r$i'],
        ),
        excluded: const <String>{},
      );
      expect(ids(picks), <String>[
        for (int i = 0; i < 5; i++) 'mentions:m$i',
        for (int i = 0; i < 5; i++) 'voiceActive:v$i',
        for (int i = 0; i < 3; i++) 'recentVoice:r$i',
      ]);
    });

    test('busy voice ties break by channel id', () {
      final List<PartySwitcherPick> picks = partyDefaultPicks(
        unread: const <QuickSwitcherUnreadChannel>[],
        s: _signals(occupancy: <String, int>{'b': 2, 'a': 2, 'c': 5}),
        excluded: const <String>{},
      );
      expect(ids(picks), <String>[
        'voiceActive:c',
        'voiceActive:a',
        'voiceActive:b',
      ]);
    });
  });
}

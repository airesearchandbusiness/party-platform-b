import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/quick_switcher/recent_voice_channels.dart';
import 'package:fluxer_app/party/quick_switcher/recent_voice_recorder.dart';
import 'package:fluxer_app/party/voice_rejoin/last_voice_channel.dart'
    show partyRejoinClockProvider;

import '../../helpers/open_test_database.dart';
import '../../helpers/test_account_user_id.dart';
import '../voice_rejoin/support/rejoin_fakes.dart' show FakeVoiceSession;

RecentVoiceEntry _e(String channelId, [int at = 1]) =>
    RecentVoiceEntry(guildId: 'g', channelId: channelId, connectedAtMs: at);

List<String> _ids(List<RecentVoiceEntry> list) => <String>[
  for (final RecentVoiceEntry e in list) e.channelId,
];

void main() {
  group('pushRecentVoice', () {
    final List<
      ({
        String name,
        List<RecentVoiceEntry> list,
        RecentVoiceEntry next,
        int max,
        List<String> expected,
      })
    >
    cases =
        <
          ({
            String name,
            List<RecentVoiceEntry> list,
            RecentVoiceEntry next,
            int max,
            List<String> expected,
          })
        >[
          (
            name: 'empty list',
            list: const <RecentVoiceEntry>[],
            next: _e('a'),
            max: kPartyRecentVoiceMax,
            expected: <String>['a'],
          ),
          (
            name: 'newest first',
            list: <RecentVoiceEntry>[_e('a')],
            next: _e('b'),
            max: kPartyRecentVoiceMax,
            expected: <String>['b', 'a'],
          ),
          (
            name: 'dedupe moves the entry to the front',
            list: <RecentVoiceEntry>[_e('a'), _e('b'), _e('c')],
            next: _e('c', 9),
            max: kPartyRecentVoiceMax,
            expected: <String>['c', 'a', 'b'],
          ),
          (
            name: 'cap',
            list: <RecentVoiceEntry>[
              _e('a'),
              _e('b'),
              _e('c'),
              _e('d'),
              _e('e'),
            ],
            next: _e('f'),
            max: kPartyRecentVoiceMax,
            expected: <String>['f', 'a', 'b', 'c', 'd'],
          ),
          (
            name: 'custom cap',
            list: <RecentVoiceEntry>[_e('a'), _e('b')],
            next: _e('c'),
            max: 2,
            expected: <String>['c', 'a'],
          ),
        ];
    for (final c in cases) {
      test(c.name, () {
        expect(_ids(pushRecentVoice(c.list, c.next, max: c.max)), c.expected);
      });
    }

    test('keeps the new timestamp', () {
      final List<RecentVoiceEntry> out = pushRecentVoice(<RecentVoiceEntry>[
        _e('a'),
      ], _e('a', 42));
      expect(out, <RecentVoiceEntry>[_e('a', 42)]);
    });
  });

  group('decodeRecentVoice', () {
    final Map<String, Object?> good = _e('a', 5).toJson();
    final List<({String name, Object? json, List<String> expected})> cases =
        <({String name, Object? json, List<String> expected})>[
          (name: 'null', json: null, expected: <String>[]),
          (name: 'a list', json: <Object?>[good], expected: <String>[]),
          (name: 'a string', json: 'x', expected: <String>[]),
          (name: 'empty map', json: <String, Object?>{}, expected: <String>[]),
          (
            name: 'entries not a list',
            json: <String, Object?>{'entries': good},
            expected: <String>[],
          ),
          (
            name: 'good and bad entries mixed',
            json: <String, Object?>{
              'entries': <Object?>[
                good,
                null,
                'x',
                <String, Object?>{'guildId': 'g', 'channelId': 'b'},
                <String, Object?>{
                  'guildId': '',
                  'channelId': 'c',
                  'connectedAtMs': 1,
                },
                <String, Object?>{
                  'guildId': 'g',
                  'channelId': 7,
                  'connectedAtMs': 1,
                },
                _e('d', 2).toJson(),
                _e('a', 3).toJson(),
              ],
            },
            expected: <String>['a', 'd'],
          ),
        ];
    for (final c in cases) {
      test(c.name, () {
        expect(_ids(decodeRecentVoice(c.json)), c.expected);
      });
    }

    test('round-trips through encode', () {
      final List<RecentVoiceEntry> list = <RecentVoiceEntry>[
        _e('a', 3),
        _e('b', 2),
      ];
      expect(decodeRecentVoice(encodeRecentVoice(list)), list);
    });
  });

  group('notifier', () {
    test('with no signed-in user, reads empty and writes nothing', () {
      final String? fallback = accountUserIdTestFallback;
      accountUserIdTestFallback = null;
      addTearDown(() => accountUserIdTestFallback = fallback);
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          currentUserIdProvider.overrideWithValue(null),
        ],
      );
      addTearDown(container.dispose);

      container.read(partyRecentVoiceChannelsProvider.notifier).record(_e('a'));

      expect(container.read(partyRecentVoiceChannelsProvider), isEmpty);
      expect(
        container
            .read(localSettingsStoreProvider)
            .readAccount(kPartyRecentVoiceChannelsKey, userId: 'anyone'),
        isEmpty,
      );
      expect(
        container
            .read(localSettingsStoreProvider)
            .readAccount(
              kPartyRecentVoiceChannelsKey,
              userId: kTestAccountUserId,
            ),
        isEmpty,
      );
    });

    test('two accounts keep separate lists', () {
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        ],
      );
      addTearDown(container.dispose);
      container.read(currentUserIdProvider.notifier).set('alice');
      container.read(partyRecentVoiceChannelsProvider.notifier).record(_e('a'));

      container.read(currentUserIdProvider.notifier).set('bob');
      expect(container.read(partyRecentVoiceChannelsProvider), isEmpty);
      container.read(partyRecentVoiceChannelsProvider.notifier).record(_e('b'));
      expect(_ids(container.read(partyRecentVoiceChannelsProvider)), <String>[
        'b',
      ]);

      container.read(currentUserIdProvider.notifier).set('alice');
      expect(_ids(container.read(partyRecentVoiceChannelsProvider)), <String>[
        'a',
      ]);
    });
  });

  group('recorder', () {
    late FakeVoiceSession session;
    late ProviderContainer container;

    setUp(() {
      session = FakeVoiceSession();
      container = ProviderContainer(
        overrides: <Override>[
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          currentUserIdProvider.overrideWithValue(kTestAccountUserId),
          voiceSessionProvider.overrideWith(() => session),
          partyRejoinClockProvider.overrideWithValue(() => 1234),
        ],
      );
      addTearDown(container.dispose);
      container.listen<void>(partyRecentVoiceRecorderProvider, (_, _) {});
    });

    List<RecentVoiceEntry> stored() => decodeRecentVoice(
      container
          .read(localSettingsStoreProvider)
          .readAccount(
            kPartyRecentVoiceChannelsKey,
            userId: kTestAccountUserId,
          ),
    );

    test('is a shell binding', () {
      expect(partyShellBindings, contains(partyRecentVoiceRecorderProvider));
    });

    test('a guild connection is recorded with the clock value', () {
      session.sessionState = const VoiceSessionState(
        isConnecting: true,
        guildId: 'g',
        channelId: 'vc',
      );
      expect(stored(), isEmpty);
      session.sessionState = const VoiceSessionState(
        isConnected: true,
        guildId: 'g',
        channelId: 'vc',
      );
      expect(stored(), <RecentVoiceEntry>[
        const RecentVoiceEntry(
          guildId: 'g',
          channelId: 'vc',
          connectedAtMs: 1234,
        ),
      ]);
      expect(container.read(partyRecentVoiceChannelsProvider), stored());
    });

    test('a direct call is ignored', () {
      session
        ..sessionState = const VoiceSessionState(
          isConnected: true,
          channelId: 'dm',
        )
        ..sessionState = const VoiceSessionState(
          isConnected: true,
          guildId: '',
          channelId: 'dm',
        );
      expect(stored(), isEmpty);
    });

    test('reconnecting to the same channel does not duplicate it', () {
      const VoiceSessionState connected = VoiceSessionState(
        isConnected: true,
        guildId: 'g',
        channelId: 'vc',
      );
      session
        ..sessionState = connected
        ..sessionState = const VoiceSessionState()
        ..sessionState = connected
        ..sessionState = const VoiceSessionState(
          isConnected: true,
          guildId: 'g',
          channelId: 'other',
        );
      expect(_ids(stored()), <String>['other', 'vc']);
    });
  });

  test('a recorder that starts while connected records the channel', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        currentUserIdProvider.overrideWithValue(kTestAccountUserId),
        voiceSessionProvider.overrideWith(
          () => FakeVoiceSession(
            const VoiceSessionState(
              isConnected: true,
              guildId: 'g',
              channelId: 'vc',
            ),
          ),
        ),
        partyRejoinClockProvider.overrideWithValue(() => 99),
      ],
    );
    addTearDown(container.dispose);
    // Riverpod asserts if a provider writes another one while it builds.
    container.listen<void>(partyRecentVoiceRecorderProvider, (_, _) {});
    await Future<void>.delayed(Duration.zero);
    expect(container.read(partyRecentVoiceChannelsProvider), <RecentVoiceEntry>[
      const RecentVoiceEntry(guildId: 'g', channelId: 'vc', connectedAtMs: 99),
    ]);
  });
}

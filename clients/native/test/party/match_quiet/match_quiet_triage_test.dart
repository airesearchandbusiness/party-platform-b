import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/window/desktop_main_window.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/guilds/data/guild_user_settings_repository.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/threads/providers/thread_ui_providers.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_policy.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_provider.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_settings.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_triage.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';
import 'package:fluxer_app/party/triage/triage_binding.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';
import 'package:fluxer_app/party/triage/triage_stats.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:fluxer_dart/gateway.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../quiet_status/quiet_status_test_support.dart';
import '../triage/support/triage_test_support.dart';
import 'support/match_quiet_test_support.dart';

const MatchQuietChoice _hour = MatchQuietChoice.lasting(3600);

Channel _thread(String id) => Channel(
  id: id,
  guildId: 'g1',
  name: id,
  parentId: 'c1',
  type: ChannelType.publicThread,
);

/// A server message that says [content].
MessageCreated _says(String id, String content) {
  final MessageCreated base = quietMessage(id);
  final Map<String, Object?> json =
      jsonDecode(jsonEncode(base.event.message.toJson()))
            as Map<String, Object?>
        ..['content'] = content;
  return MessageCreated(
    event: MessageCreateEvent(
      message: MessageResponseSchema.fromJson(json),
      guildId: 'g1',
    ),
    snapshot: base.snapshot,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  TriageDecision decide(ProviderContainer c, MessageCreated evt) =>
      c.read(partyTriageEngineProvider).decide(evt: evt, uid: kTriageTestUid);

  Future<ProviderContainer> start({
    List<MatchQuietTarget> quiet = const <MatchQuietTarget>[],
    Map<String, List<Channel>> threads = const <String, List<Channel>>{},
    List<Override> overrides = const <Override>[],
    DateTime Function()? clock,
  }) async {
    final ProviderContainer c = await startTriageContainer(
      overrides: <Override>[
        matchQuietClockProvider.overrideWithValue(
          clock ?? () => kQuietTestStart,
        ),
        parentThreadsProvider.overrideWith(
          (Ref ref, (String, String) args) => Stream<List<Channel>>.value(
            threads[args.$2] ?? const <Channel>[],
          ),
        ),
        ...overrides,
      ],
    );
    c
      ..read(heldSinceGameModeOnProvider)
      // The shell binding does this in the app.
      ..listen<Map<String, String>>(matchQuietThreadParentsProvider, (_, _) {});
    for (final MatchQuietTarget target in quiet) {
      expect(
        c.read(matchQuietProvider.notifier).quiet(target, _hour),
        MatchQuietResult.started,
      );
    }
    await pumpEventQueue();
    return c;
  }

  test('a quiet channel holds toast, sound and speech; others alert', () async {
    final ProviderContainer c = await start(
      quiet: <MatchQuietTarget>[kGeneral],
    );
    expect(decide(c, quietMessage('1')), kMatchQuietHeldDecision);
    // The three outputs each ask; it counts once.
    decide(c, quietMessage('1'));
    expect(
      heldOf(c, kGeneral),
      const MatchQuietHeld(messages: 1, firstPath: '/channels/g1/c1/1'),
    );
    expect(
      decide(c, quietMessage('2', channelId: 'c2')),
      TriageDecision.allowAll,
    );
    expect(heldOf(c, kGeneral).messages, 1);
  });

  test('the opened message is the first one', () async {
    final ProviderContainer c = await start(
      quiet: <MatchQuietTarget>[kGeneral],
    );
    decide(c, quietMessage('1'));
    decide(c, quietMessage('2'));
    expect(heldOf(c, kGeneral).messages, 2);
    expect(heldOf(c, kGeneral).firstPath, '/channels/g1/c1/1');
  });

  test('a server message without a server id has nothing to open', () async {
    final ProviderContainer c = await start(
      quiet: <MatchQuietTarget>[kGeneral],
    );
    decide(c, quietMessage('1', guildId: null));
    expect(heldOf(c, kGeneral), const MatchQuietHeld(messages: 1));
  });

  test('own messages are not counted', () async {
    final ProviderContainer c = await start(
      quiet: <MatchQuietTarget>[kGeneral],
    );
    decide(c, triageMessage('1', authorId: kTriageTestUid));
    expect(heldOf(c, kGeneral), MatchQuietHeld.none);
  });

  test('a quiet server holds every channel of it', () async {
    final ProviderContainer c = await start(quiet: <MatchQuietTarget>[kGuild]);
    expect(
      decide(c, quietMessage('1', channelId: 'c7')),
      kMatchQuietHeldDecision,
    );
    expect(
      decide(c, quietMessage('2', channelId: 'x', guildId: 'g2')),
      TriageDecision.allowAll,
    );
  });

  test('in Game mode a held message counts here and only here', () async {
    final ProviderContainer c = await start(
      quiet: <MatchQuietTarget>[kGeneral],
    );
    setPartySetting(c, kGameModeManual, true);
    decide(c, quietMessage('1'));
    expect(c.read(heldSinceGameModeOnProvider).total, 0);
    expect(heldOf(c, kGeneral).messages, 1);
    expect(
      c
          .read(triageStatsProvider)
          .count(PartyUrgency.normal, TriageOutcome.held),
      1,
    );
    decide(c, quietMessage('2', channelId: 'c2'));
    expect(c.read(heldSinceGameModeOnProvider).total, 1);
    expect(heldOf(c, kGeneral).messages, 1);
  });

  test('threads of a quiet channel are held, unknown ones alert', () async {
    final ProviderContainer c = await start(
      quiet: <MatchQuietTarget>[kGeneral],
      threads: <String, List<Channel>>{
        'c1': <Channel>[_thread('t1')],
      },
    );
    expect(
      decide(c, quietMessage('1', channelId: 't1')),
      kMatchQuietHeldDecision,
    );
    expect(heldOf(c, kGeneral).messages, 1);
    expect(
      decide(c, quietMessage('2', channelId: 't2')),
      TriageDecision.allowAll,
    );
  });

  test('unreadable threads alert, without breaking the channel', () async {
    final ProviderContainer c = await start(
      quiet: <MatchQuietTarget>[kGeneral],
      overrides: <Override>[
        parentThreadsProvider('g1', 'c1').overrideWith(
          (Ref ref) => Stream<List<Channel>>.error(StateError('no table')),
        ),
      ],
    );
    expect(
      decide(c, quietMessage('1', channelId: 't1')),
      TriageDecision.allowAll,
    );
    expect(decide(c, quietMessage('2')), kMatchQuietHeldDecision);
  });

  test('the threads are looked up once, not for every message', () async {
    int queries = 0;
    final ProviderContainer c = await start(
      overrides: <Override>[
        parentThreadsProvider('g1', 'c1').overrideWith((Ref ref) {
          queries++;
          return Stream<List<Channel>>.value(<Channel>[_thread('t1')]);
        }),
      ],
    );
    decide(c, quietMessage('0'));
    expect(queries, 0, reason: 'nothing is quiet');
    c.read(matchQuietProvider.notifier).quiet(kGeneral, _hour);
    await pumpEventQueue();
    decide(c, quietMessage('1'));
    decide(c, quietMessage('2', channelId: 't1'));
    await pumpEventQueue();
    expect(heldOf(c, kGeneral).messages, 2);
    expect(queries, 1);
  });

  test(
    'mentions and highlight words get through, unless told not to',
    () async {
      final ProviderContainer c = await start(
        quiet: <MatchQuietTarget>[kGeneral],
      );
      setPartySetting(c, kHighlightWords, <String>['tank']);
      expect(
        decide(c, quietMessage('1', mentions: <String>['me'])),
        TriageDecision.allowAll,
      );
      expect(decide(c, _says('2', 'tank?')), TriageDecision.allowAll);
      expect(heldOf(c, kGeneral), MatchQuietHeld.none);

      setPartySetting(c, kMatchQuietLetMentions, false);
      expect(
        decide(c, quietMessage('3', mentions: <String>['me'])),
        kMatchQuietHeldDecision,
      );
      expect(decide(c, _says('4', 'tank?')), kMatchQuietHeldDecision);
      expect(heldOf(c, kGeneral).messages, 2);
      expect(heldOf(c, kGeneral).mentions, 2);
    },
  );

  test('Game mode "calls only" still holds a mention let through', () async {
    final ProviderContainer c = await start(
      quiet: <MatchQuietTarget>[kGeneral],
    );
    setPartySetting(c, kGameModeManual, true);
    setPartySetting(c, kGameModeLetThrough, GameModeLetThrough.callsOnly);
    expect(
      decide(c, quietMessage('1', mentions: <String>['me'])).holdsEverything,
      isTrue,
    );
    expect(heldOf(c, kGeneral), MatchQuietHeld.none);
    expect(c.read(heldSinceGameModeOnProvider).mentions, 1);
  });

  test('a quiet DM holds everything, mentions of the player too', () async {
    final ProviderContainer c = await start(quiet: <MatchQuietTarget>[kBob]);
    expect(
      decide(c, quietMessage('1', channelId: 'd1', isDm: true)),
      kMatchQuietHeldDecision,
    );
    expect(
      decide(
        c,
        quietMessage(
          '2',
          channelId: 'd1',
          isDm: true,
          mentions: <String>['me'],
        ),
      ),
      kMatchQuietHeldDecision,
    );
    expect(
      heldOf(c, kBob),
      const MatchQuietHeld(messages: 2, firstPath: '/channels/@me/d1/1'),
    );
  });

  test('a held DM does not use up the pacing window', () async {
    final ProviderContainer c = await start(quiet: <MatchQuietTarget>[kBob]);
    setPartySetting(c, kGameModeManual, true);
    for (int i = 0; i < 3; i++) {
      decide(c, quietMessage('$i', channelId: 'd1', isDm: true));
    }
    c.read(matchQuietProvider.notifier).stop(kBob.key);
    // The first after it alerts like the first of a conversation.
    expect(
      decide(c, quietMessage('9', channelId: 'd1', isDm: true)),
      TriageDecision.allowAll,
    );
  });

  test('the channel the player is looking at is left as it was', () async {
    desktopMainWindow.onWindowFocus();
    addTearDown(desktopMainWindow.onWindowBlur);
    final ProviderContainer c = await start(
      quiet: <MatchQuietTarget>[kGeneral],
      overrides: <Override>[activeChannelIdProvider.overrideWithValue('c1')],
    );
    expect(decide(c, quietMessage('1')), TriageDecision.allowAll);
    expect(heldOf(c, kGeneral), MatchQuietHeld.none);
  });

  test('counted while Do Not Disturb is on, but not in the stats', () async {
    final ProviderContainer c = await start(
      quiet: <MatchQuietTarget>[kGeneral],
      overrides: <Override>[
        userSettingsStatusProvider.overrideWithValue(
          quietTestSettings(status: 'dnd'),
        ),
      ],
    );
    decide(c, quietMessage('1'));
    expect(heldOf(c, kGeneral).messages, 1);
    expect(
      c
          .read(triageStatsProvider)
          .count(PartyUrgency.normal, TriageOutcome.held),
      0,
    );
  });

  test('an error in the check lets the message alert', () async {
    final ProviderContainer c = await start(
      quiet: <MatchQuietTarget>[kGeneral],
      overrides: <Override>[
        matchQuietThreadParentsProvider.overrideWith(
          (Ref ref) => throw StateError('broken'),
        ),
      ],
    );
    expect(decide(c, quietMessage('1')), TriageDecision.allowAll);
  });

  test('over: the message alerts though nothing looked yet', () async {
    DateTime now = kQuietTestStart;
    final ProviderContainer c = await start(
      quiet: <MatchQuietTarget>[kGeneral],
      clock: () => now,
    );
    now = now.add(const Duration(hours: 1));
    expect(decide(c, quietMessage('1')), TriageDecision.allowAll);
  });

  test('an account switch lets it alert again', () async {
    final ProviderContainer c = await start(
      quiet: <MatchQuietTarget>[kGeneral],
    );
    c.read(currentUserIdProvider.notifier).set('someone-else');
    expect(decide(c, quietMessage('1')), TriageDecision.allowAll);
  });

  test('nothing is saved or sent: no settings call, no write', () async {
    bool repositoryUsed = false;
    final ProviderContainer c = await start(
      overrides: <Override>[
        guildUserSettingsRepositoryProvider.overrideWith((Ref ref) {
          repositoryUsed = true;
          return GuildUserSettingsRepository(ref);
        }),
      ],
    );
    final List<Object> writes = <Object>[];
    final StreamSubscription<Object> updates = c
        .read(fluxerDatabaseProvider)
        .tableUpdates()
        .listen(writes.add);
    addTearDown(updates.cancel);
    final MatchQuietNotifier n = c.read(matchQuietProvider.notifier)
      ..quiet(kGeneral, _hour)
      ..quiet(kGuild, _hour)
      ..quiet(kBob, _hour);
    decide(c, quietMessage('1'));
    n.stopAll();
    await pumpEventQueue();
    expect(repositoryUsed, isFalse);
    expect(writes, isEmpty);
    expect(
      (await SharedPreferences.getInstance()).getKeys().where(
        (String key) => key.contains('match_quiet'),
      ),
      isEmpty,
    );
  });
}

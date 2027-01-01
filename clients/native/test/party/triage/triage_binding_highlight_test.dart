import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';
import 'package:fluxer_app/party/triage/triage_binding.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';
import 'package:fluxer_app/party/triage/triage_stats.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/triage_test_support.dart';

const TriageDecision _held = TriageDecision(
  toast: false,
  sound: false,
  tts: false,
);

/// [triageMessage] with [content] instead of "hello".
MessageCreated _says(
  String id,
  String content, {
  String channelId = 'g',
  String authorId = 'other',
  String? guildId = 'guild1',
}) {
  final MessageCreated base = triageMessage(
    id,
    channelId: channelId,
    authorId: authorId,
  );
  // Round trip through JSON text so nested objects become maps too.
  final Map<String, Object?> json =
      jsonDecode(jsonEncode(base.event.message.toJson()))
            as Map<String, Object?>
        ..['content'] = content;
  return MessageCreated(
    event: MessageCreateEvent(
      message: MessageResponseSchema.fromJson(json),
      guildId: guildId,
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
    List<String> words = const <String>[],
  }) async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kHighlightWords, words);
    setPartySetting(c, kGameModeManual, true);
    c.read(heldSinceGameModeOnProvider);
    return c;
  }

  test('a highlight word from someone else gets through Game mode', () async {
    final ProviderContainer c = await start(words: <String>['tank']);
    expect(decide(c, _says('1', 'tank?')), TriageDecision.allowAll);
    expect(
      c
          .read(triageStatsProvider)
          .count(PartyUrgency.direct, TriageOutcome.alerted),
      1,
    );
  });

  test('with calls only it is held and counted as a mention', () async {
    final ProviderContainer c = await start(words: <String>['tank']);
    setPartySetting(c, kGameModeLetThrough, GameModeLetThrough.callsOnly);
    expect(decide(c, _says('1', 'need a TANK', channelId: 'ranked')), _held);
    // Counted as a mention, and remembered as a highlight with where it is,
    // since the server's Mentions inbox will not list it.
    expect(
      c.read(heldSinceGameModeOnProvider),
      const GameModeHeldCounts(
        mentions: 1,
        firstHeldChannelId: 'ranked',
        highlights: 1,
        firstHighlightPath: '/channels/guild1/ranked/1',
      ),
    );
  });

  test('with calls only it still sounds in my voice channel', () async {
    final ProviderContainer c = await start(words: <String>['tank']);
    setPartySetting(c, kGameModeLetThrough, GameModeLetThrough.callsOnly);
    fakeVoice(c).connect('squad');
    expect(
      decide(c, _says('1', 'tank!', channelId: 'squad')),
      const TriageDecision(toast: false, sound: true, tts: true),
    );
    expect(c.read(heldSinceGameModeOnProvider), GameModeHeldCounts.empty);
  });

  test('a real mention with the word is not counted as a highlight', () async {
    final ProviderContainer c = await start(words: <String>['tank']);
    setPartySetting(c, kGameModeLetThrough, GameModeLetThrough.callsOnly);
    expect(
      decide(
        c,
        triageMessage('2', channelId: 'g', mentions: <String>[kTriageTestUid]),
      ),
      _held,
    );
    final GameModeHeldCounts held = c.read(heldSinceGameModeOnProvider);
    expect(held.mentions, 1);
    expect(held.highlights, 0);
    expect(held.serverMentions, 1);
    expect(held.firstHighlightPath, isNull);
  });

  test('my own message with the word stays a normal message', () async {
    final ProviderContainer c = await start(words: <String>['tank']);
    // Classified as normal (held), not direct: my own words are not a
    // highlight. Own messages never alert, so nothing is counted.
    expect(decide(c, _says('1', 'tank here', authorId: kTriageTestUid)), _held);
    expect(c.read(heldSinceGameModeOnProvider).mentions, 0);
    expect(
      c
          .read(triageStatsProvider)
          .count(PartyUrgency.direct, TriageOutcome.alerted),
      0,
    );
  });

  test('a longer word is not a match and is held as chatter', () async {
    final ProviderContainer c = await start(words: <String>['tank']);
    expect(decide(c, _says('1', 'tanks are fun', channelId: 'busy')), _held);
    expect(
      c.read(heldSinceGameModeOnProvider),
      const GameModeHeldCounts(others: 1, firstHeldChannelId: 'busy'),
    );
  });

  test('an empty list decides as without the feature', () async {
    // The decisions triage_binding_test.dart expects without highlight
    // words: chatter held, a direct mention and a DM let through.
    final ProviderContainer c = await start();
    expect(decide(c, _says('1', 'tank?')), _held);
    expect(
      decide(c, triageMessage('2', channelId: 'g', mentions: <String>['me'])),
      TriageDecision.allowAll,
    );
    expect(
      decide(c, triageMessage('3', channelId: 'dm1', isDm: true)),
      TriageDecision.allowAll,
    );
    expect(c.read(heldSinceGameModeOnProvider).mentions, 0);
  });
}

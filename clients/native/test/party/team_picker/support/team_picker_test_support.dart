import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart' show addTearDown;
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_poster.dart';
import 'package:fluxer_app/party/team_picker/team_picker_random.dart';
import 'package:fluxer_app/party/team_picker/team_picker_roster.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../helpers/test_account_user_id.dart';

const String kPickerGuildId = 'guild-1';
const String kPickerChannelId = 'voice-1';

final TeamPickerCall kPickerCall = TeamPickerCall(
  accountUserId: kTestAccountUserId,
  guildId: kPickerGuildId,
  channelId: kPickerChannelId,
);

TeamPickerPerson pickerPerson(String id, [String? name]) => TeamPickerPerson(
  id: 'user:$id',
  name: name ?? id,
  isGuest: false,
  isBot: false,
  hasName: true,
);

/// People "p0", "p1", ...
List<TeamPickerPerson> pickerPeople(int count) => <TeamPickerPerson>[
  for (int i = 0; i < count; i++) pickerPerson('p$i'),
];

List<String> pickerIds(Iterable<TeamPickerPerson> people) => <String>[
  for (final TeamPickerPerson person in people)
    person.id.substring('user:'.length),
];

PairRule pickerRule(PairRuleKind kind, int a, int b) =>
    PairRule(kind: kind, firstId: 'user:p$a', secondId: 'user:p$b');

/// Always the last choice, so every shuffle returns its input unchanged.
int identityRandom(int maxExclusive) => maxExclusive - 1;

/// Answers with [values] in turn and records what it was asked.
class ScriptedRandom {
  ScriptedRandom(this.values);

  final List<int> values;
  final List<int> asked = <int>[];

  int call(int maxExclusive) {
    asked.add(maxExclusive);
    final int value = values[asked.length - 1];
    if (value >= maxExclusive) {
      throw StateError('$value is not below $maxExclusive');
    }
    return value;
  }
}

/// A repeatable source for tests where the values themselves do not matter.
TeamPickerRandom countingRandom([int seed = 1]) {
  int state = seed;
  return (int maxExclusive) {
    state = (state * 1103515245 + 12345) & 0x7FFFFFFF;
    return (state >> 8) % maxExclusive;
  };
}

/// Records posts; each waits for [answer].
class FakePoster implements TeamPickerPoster {
  final List<({String channelId, String text, String nonce, CancelToken token})>
  posts =
      <({String channelId, String text, String nonce, CancelToken token})>[];
  final List<Completer<TeamPickerPostOutcome>> _pending =
      <Completer<TeamPickerPostOutcome>>[];

  @override
  Future<TeamPickerPostOutcome> post({
    required String channelId,
    required String text,
    required String nonce,
    required CancelToken cancelToken,
  }) {
    posts.add((
      channelId: channelId,
      text: text,
      nonce: nonce,
      token: cancelToken,
    ));
    final Completer<TeamPickerPostOutcome> answer =
        Completer<TeamPickerPostOutcome>();
    _pending.add(answer);
    unawaited(
      cancelToken.whenCancel.then((_) {
        if (!answer.isCompleted) {
          answer.complete(const PostCancelled());
        }
      }),
    );
    return answer.future;
  }

  /// Ends the newest post with [outcome].
  void answer(TeamPickerPostOutcome outcome) => _pending.last.complete(outcome);
}

/// Names the tests can change while the picker is open.
class FakeNames {
  final StreamController<Map<String, TeamPickerName>> _changes =
      StreamController<Map<String, TeamPickerName>>.broadcast();
  final Map<String, TeamPickerName> names = <String, TeamPickerName>{};

  void put(String userId, String name, {bool bot = false}) {
    names[userId] = (name: name, avatarUrl: null, isBot: bot);
    _changes.add(Map<String, TeamPickerName>.of(names));
  }

  Stream<Map<String, TeamPickerName>> watch(TeamPickerNamesKey key) async* {
    yield Map<String, TeamPickerName>.of(names);
    yield* _changes.stream;
  }
}

VoiceState pickerVoice(
  String userId, {
  String? guildId = kPickerGuildId,
  String channelId = kPickerChannelId,
  String? connectionId,
  bool selfMute = false,
}) => VoiceState(
  userId: userId,
  guildId: guildId,
  channelId: channelId,
  connectionId: connectionId ?? 'conn-$userId',
  selfMute: selfMute,
);

extension PickerTestContainer on ProviderContainer {
  VoiceStatesMap get voiceStates =>
      read(voiceStatesMapProvider(kTestAccountUserId).notifier);

  void joinCall(Iterable<String> userIds) => voiceStates.updateBulk(
    <VoiceState>[for (final String id in userIds) pickerVoice(id)],
  );

  void leaveCall(String userId) => voiceStates.update(
    VoiceState(
      userId: userId,
      guildId: kPickerGuildId,
      connectionId: 'conn-$userId',
    ),
  );

  void switchAccount(String userId) =>
      read(currentUserIdProvider.notifier).set(userId);

  /// Signs out; the test-only fallback account goes too, until the test ends.
  void signOut() {
    accountUserIdTestFallback = null;
    addTearDown(() => accountUserIdTestFallback = kTestAccountUserId);
    read(currentUserIdProvider.notifier).set('');
  }
}

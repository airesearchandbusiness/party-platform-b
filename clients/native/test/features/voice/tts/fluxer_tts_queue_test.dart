import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Message;
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/settings/domain/tts_notification_mode.dart';
import 'package:fluxer_app/features/voice/tts/fluxer_tts.dart';
import 'package:fluxer_app/features/voice/tts/tts_incoming_message_handler.dart';
import 'package:speak/speak.dart';

import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_l10n.dart';

/// An engine that says one text at a time until the test finishes it.
class _Engine implements Speak {
  final List<String> started = <String>[];
  final List<String> completed = <String>[];
  Completer<SpeakOutcome>? _current;

  void finish([SpeakOutcome outcome = SpeakOutcome.completed]) {
    final Completer<SpeakOutcome>? current = _current;
    _current = null;
    if (current == null) {
      return;
    }
    if (outcome == SpeakOutcome.completed) {
      completed.add(started.last);
    }
    current.complete(outcome);
  }

  @override
  Future<SpeakOutcome> call(
    String text, {
    Voice? voice,
    String? language,
    double? rate,
    double? pitch,
    double? volume,
    SpeakQueue queue = SpeakQueue.append,
    Duration? expireAfter,
    void Function(SpeechProgress progress)? onProgress,
  }) {
    finish(SpeakOutcome.interrupted);
    started.add(text);
    return (_current = Completer<SpeakOutcome>()).future;
  }

  @override
  Future<void> stop() async => finish(SpeakOutcome.interrupted);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _Engine engine;
  late FluxerTts tts;
  late bool blockedByCall;

  setUp(() {
    engine = _Engine();
    blockedByCall = false;
    tts = FluxerTts(engine: engine, isBlockedByCall: () => blockedByCall);
  });

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  void queue(String id, {String channelId = 'dm-1'}) => unawaited(
    tts.speak(
      text: id,
      interrupt: false,
      target: FluxerTtsSpeakingTarget(messageId: id, channelId: channelId),
    ),
  );

  Future<List<String>> finishAll() async {
    for (int i = 0; i < 20; i++) {
      engine.finish();
      await settle();
    }
    return engine.completed;
  }

  group('incoming direct messages', () {
    late FluxerDatabase database;

    setUp(() async {
      database = openTestDatabase();
      await database.dmChannelDao.upsertDmChannels(<DmChannelsCompanion>[
        DmChannelsCompanion.insert(
          id: 'dm-1',
          recipientId: 'other',
          name: const Value<String?>(null),
        ),
      ]);
    });

    Future<void> receive(String id, TtsNotificationMode mode) async {
      unawaited(
        handleIncomingTtsMessage(
          database: database,
          tts: tts,
          context: TtsIncomingMessageContext(
            message: Message(
              id: id,
              channelId: 'dm-1',
              authorId: 'other',
              authorName: 'Other',
              content: 'text $id',
              timestamp: DateTime.utc(2026),
            ),
            currentUserId: 'me',
            blockedUserIds: const <String>{},
            activeChannelId: 'channel-2',
            enableTtsCommand: true,
            ttsRate: 1,
            ttsNotificationMode: mode,
            locale: null,
            l10n: testL10n,
            deduper: TtsRecentMessageDeduper(),
            isDm: true,
          ),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }

    test('are read one after the other in "DMs and mentions only"', () async {
      const TtsNotificationMode mode =
          TtsNotificationMode.directMessagesAndMentions;
      await receive('1', mode);
      await receive('2', mode);
      expect(engine.started, hasLength(1));
      final List<String> heard = await finishAll();
      expect(heard, hasLength(2));
      expect(heard.first, contains('text 1'));
      expect(heard.last, contains('text 2'));
    });

    test('still cut in when every channel is read', () async {
      await receive('1', TtsNotificationMode.forAllChannels);
      await receive('2', TtsNotificationMode.forAllChannels);
      expect(engine.started, hasLength(2));
    });

    test(
      'a message still being prepared when speech stops stays silent',
      () async {
        const TtsNotificationMode mode =
            TtsNotificationMode.directMessagesAndMentions;
        final Future<void> receiving = receive('1', mode);
        unawaited(tts.stop());
        await receiving;
        expect(engine.started, isEmpty);
      },
    );
  });

  test('a burst keeps the newest waiting messages only', () async {
    for (int i = 0; i < 50; i++) {
      queue('$i');
    }
    expect(await finishAll(), <String>['0', '47', '48', '49']);
  });

  test('stop drops the backlog and later messages are read again', () async {
    queue('1');
    queue('2');
    unawaited(tts.stop());
    queue('3');
    await settle();
    expect(await finishAll(), <String>['3']);
  });

  test('clearing the backlog lets the message being read finish', () async {
    queue('1');
    queue('2');
    tts.clearWaiting();
    expect(await finishAll(), <String>['1']);
  });

  test('dropping one channel goes on with the others', () async {
    queue('1', channelId: 'a');
    queue('2');
    queue('3', channelId: 'a');
    await tts.dropWhere(
      (FluxerTtsSpeakingTarget target) => target.channelId == 'a',
    );
    await settle();
    expect(tts.isSpeakingMessage('2'), isTrue);
    expect(await finishAll(), <String>['2']);
  });

  test(
    'the speaking message is the one being read, not the last queued',
    () async {
      queue('1');
      queue('2');
      expect(tts.isSpeakingMessage('1'), isTrue);
      engine.finish();
      await settle();
      expect(tts.isSpeakingMessage('2'), isTrue);
    },
  );

  test('the system taking the audio drops the backlog', () async {
    queue('1');
    queue('2');
    engine.finish(SpeakOutcome.interrupted);
    await settle();
    expect(engine.started, <String>['1']);
  });

  test('a call that begins while messages wait drops the backlog', () async {
    queue('1');
    queue('2');
    queue('3');
    blockedByCall = true;
    engine.finish();
    await settle();
    expect(engine.started, <String>['1']);

    blockedByCall = false;
    queue('4');
    await settle();
    expect(await finishAll(), <String>['1', '4']);
  });

  test('a spoken-on-request message cuts in and drops the backlog', () async {
    queue('1');
    queue('2');
    unawaited(
      tts.speakMessage(messageId: '9', channelId: 'c', content: 'asked'),
    );
    await settle();
    expect(await finishAll(), <String>['asked']);
  });
}

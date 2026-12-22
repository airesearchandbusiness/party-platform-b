import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/party/ready_check/ready_check_decision.dart';
import 'package:fluxer_app/party/ready_check/ready_check_message.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';
import 'package:fluxer_app/party/ready_check/ready_check_reactions.dart';

import 'support/ready_check_test_support.dart';

final int _all =
    Permission.viewChannel.value |
    Permission.sendMessages.value |
    Permission.readMessageHistory.value |
    Permission.addReactions.value;

/// Every reason applies at once unless switched off.
ReadyCheckStartInput _start({
  bool connected = true,
  bool online = true,
  bool running = false,
  bool starting = false,
  int others = 1,
  bool isGuild = true,
  int? bits = -1,
  bool composer = true,
  bool bot = false,
  Duration slow = Duration.zero,
  Duration cooldown = Duration.zero,
}) => ReadyCheckStartInput(
  connected: connected,
  online: online,
  checkRunning: running,
  starting: starting,
  othersInCall: others,
  isGuild: isGuild,
  permissionBits: bits,
  composerAllowed: composer,
  recipientIsBotOrSystem: bot,
  slowModeRemaining: slow,
  cooldownRemaining: cooldown,
);

ReadyCheckMessageInput _message({
  bool settingOn = true,
  ReadyCheckCall? call = squadCall,
  String? guildId = squadGuild,
  String channelId = squadChannel,
  String? messageId,
  bool isDefaultType = true,
  String? webhookId,
  String authorId = ana,
  bool authorIsBotOrSystem = false,
  String content = '${kReadyCheckMarker}Ready?',
  String? nonce,
  bool inCall = true,
  bool blocked = false,
  DateTime? hiddenUntil,
  DateTime? lastSurfacedAt,
  ReadyCheck? current,
  bool starting = false,
  Set<String> ownNonces = const <String>{'mine'},
}) => ReadyCheckMessageInput(
  settingOn: settingOn,
  call: call,
  guildId: guildId,
  channelId: channelId,
  messageId: messageId ?? messageIdAt(testStart),
  isDefaultType: isDefaultType,
  webhookId: webhookId,
  authorId: authorId,
  authorIsBotOrSystem: authorIsBotOrSystem,
  content: content,
  nonce: nonce,
  inCall: inCall,
  blocked: blocked,
  hiddenUntil: hiddenUntil,
  lastSurfacedAt: lastSurfacedAt,
  current: current,
  starting: starting,
  ownNonces: ownNonces,
  now: testStart,
);

ReadyCheck _check({
  String initiator = me,
  Map<String, ReadyAnswer> answers = const <String, ReadyAnswer>{},
  String messageId = 'm1',
}) => ReadyCheck(
  call: squadCall,
  messageId: messageId,
  initiatorId: initiator,
  startedByThisDevice: initiator == me,
  startedAt: testStart,
  votes: applyReadyCheckDeltas(const ReadyCheckVotes(), <ReadyCheckDelta>[
    for (final MapEntry<String, ReadyAnswer> e in answers.entries)
      ReadyCheckAdd(e.key, e.value),
  ]),
);

ReadyCheck _finished(ReadyCheck check, {List<String> roster = const []}) =>
    check.finished(
      phase: ReadyCheckPhase.timedOut,
      at: testStart,
      roster: roster,
    );

void main() {
  group('start', () {
    const Duration ten = Duration(seconds: 10);

    test('reasons come in a fixed order', () {
      // Everything is wrong; one after another is put right.
      ReadyCheckStartBlockKind? kind({
        bool connected = false,
        bool online = false,
        bool running = true,
        bool starting = true,
        int others = 0,
        int? bits,
        bool composer = false,
        Duration slow = ten,
        Duration cooldown = ten,
      }) => decideReadyCheckStart(
        _start(
          connected: connected,
          online: online,
          running: running,
          starting: starting,
          others: others,
          bits: bits,
          composer: composer,
          slow: slow,
          cooldown: cooldown,
        ),
      )?.kind;
      expect(kind(), ReadyCheckStartBlockKind.notInCall);
      expect(kind(connected: true), ReadyCheckStartBlockKind.offline);
      expect(
        kind(connected: true, online: true),
        ReadyCheckStartBlockKind.alreadyRunning,
      );
      expect(
        kind(connected: true, online: true, running: false),
        ReadyCheckStartBlockKind.starting,
      );
      expect(
        kind(connected: true, online: true, running: false, starting: false),
        ReadyCheckStartBlockKind.alone,
      );
      ReadyCheckStartBlockKind? inCall({
        int? bits,
        bool composer = false,
        Duration slow = ten,
        Duration cooldown = ten,
      }) => kind(
        connected: true,
        online: true,
        running: false,
        starting: false,
        others: 1,
        bits: bits,
        composer: composer,
        slow: slow,
        cooldown: cooldown,
      );
      expect(inCall(), ReadyCheckStartBlockKind.permissionsUnknown);
      expect(inCall(bits: 0), ReadyCheckStartBlockKind.cannotSend);
      expect(
        inCall(bits: _all & ~Permission.addReactions.value, composer: true),
        ReadyCheckStartBlockKind.cannotReact,
      );
      expect(
        inCall(bits: _all, composer: true),
        ReadyCheckStartBlockKind.slowMode,
      );
      expect(
        inCall(bits: _all, composer: true, slow: Duration.zero),
        ReadyCheckStartBlockKind.cooldown,
      );
      expect(
        inCall(
          bits: _all,
          composer: true,
          slow: Duration.zero,
          cooldown: Duration.zero,
        ),
        isNull,
      );
    });

    test('each permission is needed', () {
      expect(decideReadyCheckStart(_start(bits: _all)), isNull);
      for (final Permission p in <Permission>[
        Permission.viewChannel,
        Permission.sendMessages,
        Permission.readMessageHistory,
      ]) {
        expect(
          decideReadyCheckStart(_start(bits: _all & ~p.value))?.kind,
          ReadyCheckStartBlockKind.cannotSend,
          reason: p.name,
        );
      }
    });

    test('a refused composer and a bot cannot be written to', () {
      expect(
        decideReadyCheckStart(_start(composer: false))?.kind,
        ReadyCheckStartBlockKind.cannotSend,
      );
      expect(
        decideReadyCheckStart(
          _start(isGuild: false, bits: null, bot: true),
        )?.kind,
        ReadyCheckStartBlockKind.cannotSend,
      );
    });

    test('a direct call needs no permission bits', () {
      expect(decideReadyCheckStart(_start(isGuild: false, bits: null)), isNull);
    });

    test('waits are told in whole seconds, rounded up', () {
      final ReadyCheckStartBlock? block = decideReadyCheckStart(
        _start(slow: const Duration(milliseconds: 4100)),
      );
      expect(block?.seconds, 5);
      expect(
        const ReadyCheckStartBlock(ReadyCheckStartBlockKind.cooldown).seconds,
        1,
      );
    });

    test('a cooldown runs out and never outlasts its length', () {
      Duration left(Duration ago) => readyCheckRemaining(
        since: testStart.subtract(ago),
        length: ten,
        now: testStart,
      );
      expect(left(const Duration(seconds: 4)), const Duration(seconds: 6));
      expect(left(ten), Duration.zero);
      expect(left(const Duration(hours: 1)), Duration.zero);
      expect(left(const Duration(hours: -1)), ten, reason: 'clock set back');
    });
  });

  group('accept', () {
    test('a plain check from someone in the call', () {
      expect(acceptReadyCheckMessage(_message()), isTrue);
      expect(
        acceptReadyCheckMessage(
          _message(
            call: const ReadyCheckCall(accountId: me, channelId: 'dm'),
            channelId: 'dm',
            guildId: null,
          ),
        ),
        isTrue,
      );
    });

    final DateTime past = testStart.subtract(const Duration(seconds: 5));
    final Map<String, ReadyCheckMessageInput> refused =
        <String, ReadyCheckMessageInput>{
          'setting off': _message(settingOn: false),
          'no call': _message(call: null),
          'other channel': _message(channelId: 'c2'),
          'other guild': _message(guildId: 'g2'),
          'no guild': _message(guildId: null),
          'not a normal message': _message(isDefaultType: false),
          'webhook': _message(webhookId: 'w'),
          'bot or system': _message(authorIsBotOrSystem: true),
          'other text': _message(content: 'Ready?'),
          'author not in the call': _message(inCall: false),
          'blocked author': _message(blocked: true),
          'hidden author': _message(
            hiddenUntil: testStart.add(const Duration(seconds: 1)),
          ),
          'author again too soon': _message(lastSurfacedAt: past),
          'the check on screen': _message(
            current: _check(initiator: ana, messageId: messageIdAt(testStart)),
          ),
          'someone else is asking': _message(current: _check(initiator: ben)),
          'own check running': _message(current: _check()),
          'device starting': _message(starting: true),
          'own nonce': _message(authorId: me, nonce: 'mine'),
          'too old': _message(
            messageId: messageIdAt(testStart.subtract(kReadyCheckTimeout)),
          ),
          'unreadable id': _message(messageId: 'abc'),
        };
    for (final MapEntry<String, ReadyCheckMessageInput>(
          key: String name,
          value: ReadyCheckMessageInput input,
        )
        in refused.entries) {
      test('not: $name', () {
        expect(acceptReadyCheckMessage(input), isFalse);
      });
    }

    test('the limits end', () {
      expect(acceptReadyCheckMessage(_message(hiddenUntil: testStart)), isTrue);
      expect(
        acceptReadyCheckMessage(
          _message(
            lastSurfacedAt: testStart.subtract(
              kReadyCheckAuthorSurfaceCooldown,
            ),
          ),
        ),
        isTrue,
      );
    });

    test("an author's newer check replaces their own", () {
      expect(
        acceptReadyCheckMessage(_message(current: _check(initiator: ana))),
        isTrue,
      );
    });

    test('a finished check is replaced', () {
      expect(
        acceptReadyCheckMessage(_message(current: _finished(_check()))),
        isTrue,
      );
    });

    test('own account on another device', () {
      expect(
        acceptReadyCheckMessage(_message(authorId: me, nonce: 'other')),
        isTrue,
      );
    });

    test('a server clock ahead of this one counts as now', () {
      final DateTime ahead = testStart.add(const Duration(minutes: 9));
      expect(
        acceptReadyCheckMessage(_message(messageId: messageIdAt(ahead))),
        isTrue,
      );
      expect(readyCheckSentAt(messageIdAt(ahead), now: testStart), testStart);
      expect(readyCheckSentAt('x', now: testStart), isNull);
    });
  });

  test('a second check from the same leader is never dropped by others', () {
    expect(
      kReadyCheckAuthorSurfaceCooldown,
      lessThan(kReadyCheckStartCooldown),
    );
  });

  group('tally', () {
    test('counts people in the call, the starter as ready', () {
      final ReadyCheckTally t = tallyReadyCheck(
        _check(
          answers: const <String, ReadyAnswer>{
            ana: ReadyAnswer.notReady,
            'outsider': ReadyAnswer.ready,
            me: ReadyAnswer.notReady,
          },
        ),
        const <String>[me, ana, ben, ana],
      );
      expect(t.ready, <String>[me]);
      expect(t.notReady, <String>[ana]);
      expect(t.waiting, <String>[ben]);
      expect(t.total, 3);
      expect(t.everyoneReady, isFalse);
    });

    test('leavers drop out and count again when they return', () {
      final ReadyCheck check = _check(
        answers: const <String, ReadyAnswer>{ana: ReadyAnswer.ready},
      );
      expect(tallyReadyCheck(check, const <String>[me, ben]).total, 2);
      expect(tallyReadyCheck(check, const <String>[me, ben, ana]).ready, [
        me,
        ana,
      ]);
    });

    test('a finished check keeps the people it was about', () {
      final ReadyCheck check = _finished(
        _check(answers: const <String, ReadyAnswer>{ana: ReadyAnswer.ready}),
        roster: const <String>[me, ana],
      );
      expect(
        tallyReadyCheck(check, const <String>[me, ben]).everyoneReady,
        isTrue,
      );
    });

    test('the leader alone is not everyone', () {
      expect(
        tallyReadyCheck(_check(), const <String>[me]).everyoneReady,
        isFalse,
      );
    });
  });

  group('phase', () {
    ReadyCheckPhase phase(
      ReadyCheck check,
      List<String> roster, [
      Duration after = Duration.zero,
    ]) => decideReadyCheckPhase(check, roster, now: testStart.add(after));

    test('its timer ends it whatever the clock says', () {
      const List<String> two = <String>[me, ana];
      ReadyCheckPhase fired(ReadyCheck check) =>
          decideReadyCheckPhase(check, two, now: testStart, timeIsUp: true);
      expect(fired(_check()), ReadyCheckPhase.timedOut);
      expect(
        fired(
          _check(answers: const <String, ReadyAnswer>{ana: ReadyAnswer.ready}),
        ),
        ReadyCheckPhase.complete,
      );
    });

    test('live until everyone answered, whatever they said', () {
      const List<String> two = <String>[me, ana];
      expect(phase(_check(), two), ReadyCheckPhase.live);
      expect(
        phase(
          _check(
            answers: const <String, ReadyAnswer>{ana: ReadyAnswer.notReady},
          ),
          two,
        ),
        ReadyCheckPhase.complete,
      );
    });

    test('a leader left alone keeps waiting', () {
      expect(phase(_check(), const <String>[me]), ReadyCheckPhase.live);
      expect(phase(_check(), const <String>[]), ReadyCheckPhase.live);
    });

    test('times out exactly at the limit', () {
      const List<String> two = <String>[me, ana];
      expect(
        phase(
          _check(),
          two,
          kReadyCheckTimeout - const Duration(milliseconds: 1),
        ),
        ReadyCheckPhase.live,
      );
      expect(
        phase(_check(), two, kReadyCheckTimeout),
        ReadyCheckPhase.timedOut,
      );
    });

    test('a finished check never opens again', () {
      expect(
        phase(_finished(_check()), const <String>[me, ana]),
        ReadyCheckPhase.timedOut,
      );
    });

    test('all ready goes sooner than anything the leader has to read', () {
      const ReadyCheckTally all = ReadyCheckTally(
        ready: <String>[me, ana],
        notReady: <String>[],
        waiting: <String>[],
      );
      const ReadyCheckTally some = ReadyCheckTally(
        ready: <String>[me],
        notReady: <String>[ana],
        waiting: <String>[],
      );
      expect(
        readyCheckLinger(all, ReadyCheckPhase.complete),
        kReadyCheckAllReadyLinger,
      );
      expect(
        readyCheckLinger(some, ReadyCheckPhase.complete),
        kReadyCheckResultLinger,
      );
      expect(
        readyCheckLinger(some, ReadyCheckPhase.timedOut),
        kReadyCheckResultLinger,
      );
    });
  });

  group('key', () {
    ReadyCheckKeyAction key(ReadyCheck? check, {bool hidden = false}) =>
        readyCheckKeyAction(
          ReadyCheckState(check: check),
          me,
          hiddenRunning: hidden,
        );

    test('never starts one while a hidden check may run, and still answers '
        'another', () {
      expect(key(null, hidden: true), ReadyCheckKeyAction.explainHidden);
      expect(
        key(_check(initiator: ana), hidden: true),
        ReadyCheckKeyAction.answerReady,
      );
    });

    test('starts, answers Ready, or does nothing', () {
      expect(key(null), ReadyCheckKeyAction.start);
      expect(key(_check()), ReadyCheckKeyAction.none);
      expect(key(_check(initiator: ana)), ReadyCheckKeyAction.answerReady);
      expect(
        key(
          _check(
            initiator: ana,
            answers: const <String, ReadyAnswer>{me: ReadyAnswer.notReady},
          ),
        ),
        ReadyCheckKeyAction.answerReady,
      );
      expect(
        key(
          _check(
            initiator: ana,
            answers: const <String, ReadyAnswer>{me: ReadyAnswer.ready},
          ),
        ),
        ReadyCheckKeyAction.none,
      );
    });

    test('a press just too late starts nothing', () {
      expect(key(_finished(_check(initiator: ana))), ReadyCheckKeyAction.none);
    });
  });

  test('announcements respect Do Not Disturb and streamer mode', () {
    bool allowed({bool dnd = false, bool streamer = false}) =>
        readyCheckAnnouncementAllowed(
          selfDnd: dnd,
          streamerDisablesNotifications: streamer,
        );
    expect(allowed(), isTrue);
    expect(allowed(dnd: true), isFalse);
    expect(allowed(streamer: true), isFalse);
  });

  test('an empty guild id is a direct call', () {
    expect(
      const ReadyCheckCall(accountId: me, guildId: '', channelId: 'c'),
      const ReadyCheckCall(accountId: me, channelId: 'c'),
    );
  });
}

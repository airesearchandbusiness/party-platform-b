import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/ready_check/ready_check_controller.dart';
import 'package:fluxer_app/party/ready_check/ready_check_message.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';
import 'package:fluxer_app/party/ready_check/ready_check_seams.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/test_l10n.dart';
import 'support/ready_check_test_support.dart';

const ReadyAnswer _yes = ReadyAnswer.ready;
const ReadyAnswer _no = ReadyAnswer.notReady;

Future<ReadyCheckHarness> _boot({
  ReadyCheckCall? call = squadCall,
  List<String> people = const <String>[me, ana, ben],
  bool streaming = false,
}) async {
  final ReadyCheckHarness h = ReadyCheckHarness(
    call: call,
    people: people,
    streaming: streaming,
  );
  await h.boot();
  return h;
}

void main() {
  test('is one of the shell bindings', () {
    expect(partyShellBindings, contains(readyCheckBindingProvider));
  });

  group('starting', () {
    test('posts once, adds both reactions, then reads who reacted', () async {
      final ReadyCheckHarness h = await _boot();
      await h.controller.start();
      expect(h.api.calls, <String>[
        'send $squadChannel',
        'react ready',
        'react notReady',
        'reactors ready',
        'reactors notReady',
      ]);
      expect(h.api.sentContents.single, readyCheckMessageContent(testL10n));
      expect(h.check?.messageId, h.ownMessageId);
      expect(h.check?.startedByThisDevice, isTrue);
      expect(h.state.starting, isFalse);
      expect(h.toasts.messages, isEmpty);
      expect(h.announcements, isEmpty);
    });

    test('a double click sends once', () async {
      final ReadyCheckHarness h = await _boot();
      final Future<void> first = h.controller.start();
      expect(h.state.starting, isTrue);
      await h.controller.start();
      await first;
      expect(h.api.count('send'), 1);
      expect(h.toasts.messages, <String>[
        testL10n.partyReadyCheckBlockedStarting,
      ]);
    });

    test('a blocked start says why and leaves nothing running', () async {
      final ReadyCheckHarness h = await _boot();
      h.context = (
        permissionBits: 0,
        composerAllowed: true,
        recipientIsBotOrSystem: false,
        slowModeRemaining: Duration.zero,
      );
      await h.controller.start();
      expect(h.api.calls, isEmpty);
      expect(h.state, const ReadyCheckState());
      expect(h.toasts.messages, <String>[
        testL10n.partyReadyCheckBlockedCannotSend,
      ]);
    });

    test('a failing permission lookup ends in a toast', () async {
      final ReadyCheckHarness h = await _boot();
      h.onContext = () async => throw StateError('gone');
      await h.controller.start();
      expect(h.state, const ReadyCheckState());
      expect(h.toasts.messages, <String>[testL10n.partyReadyCheckErrorSend]);
    });

    test('the own message arriving before the answer opens no second check, '
        'and an answer to it is not lost', () async {
      final ReadyCheckHarness h = await _boot();
      final Completer<String> sent = Completer<String>();
      h.api.onSend = (_) => sent.future;
      final Future<void> starting = h.controller.start();
      await h.settle();
      h.events
        ..add(messageCreate(h.ownMessageId, author: me, nonce: 'nonce-1'))
        ..add(reactionAdd(h.ownMessageId, ana, _yes));
      expect(h.check, isNull);
      // The lists fail, so only the event can have counted.
      h.api.onReactors = (_) async => throw httpError(500);
      sent.complete(h.ownMessageId);
      await starting;
      expect(h.answerOf(ana), _yes);
      expect(h.check?.startedByThisDevice, isTrue);
    });

    test('grouped answers before the send returns are not lost', () async {
      final ReadyCheckHarness h = await _boot();
      final Completer<String> sent = Completer<String>();
      h.api
        ..onSend = ((_) => sent.future)
        ..onReactors = (_) async => throw httpError(500);
      final Future<void> starting = h.controller.start();
      await h.settle();
      h.events
        ..add(messageCreate(h.ownMessageId, author: me, nonce: 'nonce-1'))
        ..add(
          reactionAddMany(h.ownMessageId, <String, ReadyAnswer>{
            ana: _yes,
            ben: _no,
          }),
        );
      sent.complete(h.ownMessageId);
      await starting;
      expect(h.answerOf(ana), _yes);
      expect(h.answerOf(ben), _no);
      expect(h.check?.phase, ReadyCheckPhase.complete);
    });

    test('a timed-out send is adopted from the gateway', () async {
      final ReadyCheckHarness h = await _boot();
      final Completer<String> sent = Completer<String>();
      h.api.onSend = (_) => sent.future;
      final Future<void> starting = h.controller.start();
      await h.settle();
      h.events.add(messageCreate(h.ownMessageId, author: me, nonce: 'nonce-1'));
      sent.completeError(httpError(null));
      await starting;
      expect(h.check?.messageId, h.ownMessageId);
      expect(h.api.count('send'), 1);
      expect(h.api.count('findSent'), 0);
      expect(h.toasts.messages, isEmpty);
    });

    test('a timed-out send is looked up once', () async {
      final ReadyCheckHarness h = await _boot();
      h.api
        ..onSend = ((_) async => throw httpError(502))
        ..onFindSent = (() async => h.ownMessageId);
      await h.controller.start();
      expect(h.check?.messageId, h.ownMessageId);
      expect(h.api.count('send'), 1);
      expect(h.api.count('findSent'), 1);
    });

    test('a send that is not found is not repeated, and the wait stays, in '
        'case it did arrive', () async {
      final ReadyCheckHarness h = await _boot();
      h.api.onSend = (_) async => throw httpError(null);
      await h.controller.start();
      expect(h.api.calls, <String>['send $squadChannel', 'findSent']);
      expect(h.state, const ReadyCheckState());
      expect(h.toasts.messages, <String>[testL10n.partyReadyCheckErrorSend]);
      await h.controller.start();
      expect(h.api.count('send'), 1);
      expect(
        h.toasts.messages.last,
        testL10n.partyReadyCheckBlockedCooldown(30),
      );
      // It arrives after all: still this device's, so no bar as if someone
      // else had started it.
      h.events.add(messageCreate(h.ownMessageId, author: me, nonce: 'nonce-1'));
      expect(h.check, isNull);
    });

    test('a refused send is not looked up and can be tried again', () async {
      final ReadyCheckHarness h = await _boot();
      h.api.onSend = (_) async => throw httpError(403);
      await h.controller.start();
      expect(h.api.calls, <String>['send $squadChannel']);
      expect(h.toasts.messages, <String>[testL10n.partyReadyCheckErrorSend]);
      h.api.onSend = (_) async => h.ownMessageId;
      await h.controller.start();
      expect(h.check, isNotNull);
    });

    test('one failed reaction is tried again', () async {
      final ReadyCheckHarness h = await _boot();
      int tries = 0;
      h.api.onReact = (_) async {
        if (++tries == 1) {
          throw httpError(500);
        }
      };
      await h.controller.start();
      expect(h.api.count('react '), 3);
      expect(h.check?.isLive, isTrue);
      expect(h.toasts.messages, isEmpty);
    });

    test('without both reactions the message is deleted again', () async {
      final ReadyCheckHarness h = await _boot();
      h.api.onReact = (ReadyAnswer a) async {
        if (a == _no) {
          throw httpError(500);
        }
      };
      await h.controller.start();
      expect(h.api.calls.last, 'delete ${h.ownMessageId}');
      expect(h.api.count('react '), 3);
      expect(h.state, const ReadyCheckState());
      expect(h.toasts.messages, <String>[
        testL10n.partyReadyCheckErrorReactions,
      ]);
      expect(h.active, isEmpty);
    });

    test('the lists count people no event told about, and events during the '
        'fetch win', () async {
      final ReadyCheckHarness h = await _boot();
      final Completer<List<String>> ready = Completer<List<String>>();
      h.api.onReactors = (ReadyAnswer a) =>
          a == _yes ? ready.future : Future<List<String>>.value(<String>[]);
      final Future<void> starting = h.controller.start();
      await h.settle();
      expect(h.state.starting, isFalse);
      h.events.add(reactionAdd(h.ownMessageId, ben, _no));
      ready.complete(<String>[me, ana]);
      await starting;
      expect(h.answerOf(ana), _yes);
      expect(h.answerOf(ben), _no);
      expect(h.check?.phase, ReadyCheckPhase.complete);
    });

    test('a second check waits, also after leaving and coming back', () async {
      final ReadyCheckHarness h = await _boot();
      await h.controller.start();
      await h.controller.cancel();
      h.now = h.now.add(const Duration(seconds: 10));
      h.setCall(null);
      await h.settle();
      h.setCall(squadCall);
      await h.settle();
      await h.controller.start();
      expect(h.toasts.messages, <String>[
        testL10n.partyReadyCheckBlockedCooldown(20),
      ]);
      h.now = h.now.add(const Duration(seconds: 20));
      await h.controller.start();
      expect(h.api.count('send'), 2);
    });

    test('works with the setting off', () async {
      final ReadyCheckHarness h = await _boot();
      h.setSetting(on: false);
      await h.settle();
      expect(h.events.hasListener, isFalse);
      h.receive();
      expect(h.check, isNull);
      await h.controller.start();
      expect(h.events.hasListener, isTrue);
      h.events.add(reactionAdd(h.ownMessageId, ana, _yes));
      expect(h.answerOf(ana), _yes);
      await h.controller.cancel();
      expect(h.events.hasListener, isFalse);
    });

    // Leaves the call while the given step waits: nothing may happen after.
    final Map<String, (void Function(ReadyCheckHarness, Future<void>), int)>
    steps = <String, (void Function(ReadyCheckHarness, Future<void>), int)>{
      'the lookup': (
        (ReadyCheckHarness h, Future<void> gate) {
          h.onContext = () async {
            await gate;
            return h.context;
          };
        },
        0,
      ),
      'the send': (
        (ReadyCheckHarness h, Future<void> gate) {
          h.api.onSend = (_) async {
            await gate;
            return h.ownMessageId;
          };
        },
        1,
      ),
      'a failing send': (
        (ReadyCheckHarness h, Future<void> gate) {
          h.api.onSend = (_) async {
            await gate;
            throw httpError(null);
          };
        },
        1,
      ),
      'the lookup of a lost send': (
        (ReadyCheckHarness h, Future<void> gate) {
          h.api
            ..onSend = ((_) async => throw httpError(null))
            ..onFindSent = () async {
              await gate;
              return h.ownMessageId;
            };
        },
        2,
      ),
      'a reaction': (
        (ReadyCheckHarness h, Future<void> gate) {
          h.api.onReact = (_) => gate;
        },
        2,
      ),
      'the lists': (
        (ReadyCheckHarness h, Future<void> gate) {
          h.api.onReactors = (_) async {
            await gate;
            return <String>[ana];
          };
        },
        5,
      ),
    };
    for (final MapEntry<
          String,
          (void Function(ReadyCheckHarness, Future<void>), int)
        >
        step
        in steps.entries) {
      for (final (String change, ReadyCheckCall? next)
          in <(String, ReadyCheckCall?)>[
            ('leaving', null),
            (
              'moving',
              const ReadyCheckCall(
                accountId: me,
                guildId: squadGuild,
                channelId: 'vc-2',
              ),
            ),
            (
              'switching the account',
              const ReadyCheckCall(
                accountId: 'other',
                guildId: squadGuild,
                channelId: squadChannel,
              ),
            ),
          ]) {
        test('$change during ${step.key} stops there', () async {
          final ReadyCheckHarness h = await _boot();
          final Completer<void> gate = Completer<void>();
          step.value.$1(h, gate.future);
          final Future<void> starting = h.controller.start();
          await h.settle();
          h.setCall(next);
          await h.settle();
          expect(h.state, const ReadyCheckState());
          gate.complete();
          await starting;
          await h.settle();
          expect(h.state, const ReadyCheckState());
          expect(h.api.calls, hasLength(step.value.$2));
          expect(h.toasts.messages, isEmpty);
          expect(h.active, isEmpty);
        });
      }
    }
  });

  group("someone else's check", () {
    test('shows, is spoken once, and shows no toast', () async {
      final ReadyCheckHarness h = await _boot();
      final String id = h.receive();
      expect(h.check?.messageId, id);
      expect(h.check?.initiatorId, ana);
      expect(h.check?.startedByThisDevice, isFalse);
      expect(h.announcements, <String>[
        testL10n.partyReadyCheckAnnounceFrom('Name-ana'),
      ]);
      h.events.add(reactionAdd(id, ben, _yes));
      expect(h.announcements, hasLength(1), reason: 'votes are not spoken');
      expect(h.toasts.messages, isEmpty);
      expect(h.api.calls, isEmpty);
    });

    test('answers sent as one group all count', () async {
      final ReadyCheckHarness h = await _boot();
      final String id = h.receive();
      h.events.add(
        reactionAddMany(id, <String, ReadyAnswer>{me: _yes, ben: _no}),
      );
      expect(h.answerOf(me), _yes);
      expect(h.answerOf(ben), _no);
      expect(h.check?.phase, ReadyCheckPhase.complete);
    });

    test('clearing one or all reactions takes the answers back', () async {
      final ReadyCheckHarness h = await _boot(
        people: <String>[me, ana, ben, 'cat'],
      );
      final String id = h.receive();
      void vote() => h.events.add(
        reactionAddMany(id, <String, ReadyAnswer>{ben: _yes, 'cat': _no}),
      );
      vote();
      h.events.add(
        MessageReactionRemoveEmojiEvent(
          channelId: squadChannel,
          messageId: id,
          emoji: ReactionEmoji(name: readyCheckEmoji(_yes)),
        ),
      );
      expect(h.answerOf(ben), isNull);
      expect(h.answerOf('cat'), _no);
      vote();
      expect(h.answerOf(ben), _yes);
      h.events.add(
        MessageReactionRemoveAllEvent(channelId: squadChannel, messageId: id),
      );
      expect(h.answerOf(ben), isNull);
      expect(h.answerOf('cat'), isNull);
    });

    test('its time counts from the server, not from its arrival', () async {
      final ReadyCheckHarness h = await _boot();
      h.receive(age: const Duration(seconds: 90));
      expect(h.active.single.delay, const Duration(seconds: 30));
    });

    test('is not spoken on Do Not Disturb', () async {
      final ReadyCheckHarness h = await _boot();
      h
        ..mayAnnounce = false
        ..receive();
      expect(h.check, isNotNull);
      expect(h.announcements, isEmpty);
    });

    test('is spoken without a name while streaming', () async {
      final ReadyCheckHarness h = await _boot(streaming: true);
      h.receive();
      expect(h.announcements, <String>[testL10n.partyReadyCheckAnnounce]);
    });

    test('a confirmed answer counts without an echo', () async {
      final ReadyCheckHarness h = await _boot();
      h.receive();
      final Completer<void> gate = Completer<void>();
      h.api.onReact = (_) => gate.future;
      final Future<void> answering = h.controller.answer(_yes);
      expect(h.state.sendingAnswer, _yes);
      expect(h.answerOf(me), isNull, reason: 'not before the server has it');
      gate.complete();
      await answering;
      expect(h.state.sendingAnswer, isNull);
      expect(h.answerOf(me), _yes);
      expect(h.api.calls, <String>['react ready']);
    });

    test('the same answer again sends nothing', () async {
      final ReadyCheckHarness h = await _boot();
      h.receive();
      await h.controller.answer(_yes);
      await h.controller.answer(_yes);
      expect(h.api.calls, <String>['react ready']);
    });

    test('a changed answer adds first, then removes the old one', () async {
      final ReadyCheckHarness h = await _boot();
      h.receive();
      await h.controller.answer(_yes);
      await h.controller.answer(_no);
      expect(h.api.calls, <String>[
        'react ready',
        'react notReady',
        'unreact ready',
      ]);
      expect(h.check?.votes.of(me).ready, isFalse);
      expect(h.answerOf(me), _no);
    });

    test('quick changes end on the last one', () async {
      final ReadyCheckHarness h = await _boot();
      h.receive();
      final Completer<void> gate = Completer<void>();
      h.api.onReact = (_) => gate.future;
      final Future<void> answering = h.controller.answer(_yes);
      unawaited(h.controller.answer(_no));
      unawaited(h.controller.answer(_yes));
      unawaited(h.controller.answer(_no));
      expect(h.state.sendingAnswer, _no);
      gate.complete();
      await answering;
      expect(h.api.calls, <String>[
        'react ready',
        'react notReady',
        'unreact ready',
      ]);
      expect(h.answerOf(me), _no);
      expect(h.state.sendingAnswer, isNull);
    });

    test('a failed answer says so and changes nothing', () async {
      final ReadyCheckHarness h = await _boot();
      h.receive();
      h.api.onReact = (_) async => throw httpError(500);
      await h.controller.answer(_yes);
      expect(h.answerOf(me), isNull);
      expect(h.state.sendingAnswer, isNull);
      expect(h.toasts.messages, <String>[testL10n.partyReadyCheckErrorAnswer]);
    });

    test('an old reaction that will not go is tried twice; the new answer '
        'stands', () async {
      final ReadyCheckHarness h = await _boot();
      h.receive();
      await h.controller.answer(_yes);
      h.api.onUnreact = (_) async => throw httpError(500);
      await h.controller.answer(_no);
      expect(h.api.count('unreact'), 2);
      expect(h.answerOf(me), _no);
      expect(h.toasts.messages, isEmpty);
    });

    test('answering a deleted message ends the check quietly', () async {
      final ReadyCheckHarness h = await _boot();
      h.receive();
      h.api.onReact = (_) async => throw httpError(404);
      await h.controller.answer(_yes);
      expect(h.state, const ReadyCheckState());
      expect(h.toasts.messages, isEmpty);
    });

    test('leaving during an answer ends it', () async {
      final ReadyCheckHarness h = await _boot();
      h.receive();
      final Completer<void> gate = Completer<void>();
      h.api.onReact = (_) => gate.future;
      final Future<void> answering = h.controller.answer(_yes);
      h.setCall(null);
      await h.settle();
      gate.completeError(httpError(500));
      await answering;
      expect(h.state, const ReadyCheckState());
      expect(h.toasts.messages, isEmpty);
    });

    test(
      'an answer given in the chat counts through the message row',
      () async {
        final ReadyCheckHarness h = await _boot();
        h.receive();
        h.ownReactions.add((ready: false, notReady: false));
        expect(h.answerOf(me), isNull);
        h.ownReactions.add((ready: true, notReady: false));
        expect(h.answerOf(me), _yes);
        h.ownReactions.add((ready: false, notReady: false));
        expect(h.answerOf(me), isNull);
        expect(h.api.calls, isEmpty);
      },
    );

    test('hiding ignores that author for a while, not others', () async {
      final ReadyCheckHarness h = await _boot();
      h.receive();
      h.controller.hide();
      expect(h.check, isNull);
      expect(h.active, isEmpty);
      h.now = h.now.add(const Duration(minutes: 1));
      h.receive();
      expect(h.check, isNull);
      h.receive(author: ben);
      expect(h.check?.initiatorId, ben);
      h.controller.hide();
      h.now = h.now.add(const Duration(minutes: 9));
      h.receive();
      expect(h.check?.initiatorId, ana);
      expect(h.api.calls, isEmpty);
    });

    test('a hidden check counts as running until its time is up, it is '
        'deleted, or the call changes', () async {
      final ReadyCheckHarness h = await _boot();
      bool running() => h.controller.hiddenCheckRunning;
      expect(running(), isFalse);
      h.receive(age: const Duration(seconds: 30));
      expect(running(), isFalse, reason: 'on screen, not hidden');
      h.controller.hide();
      expect(running(), isTrue);
      h.now = h.now.add(const Duration(seconds: 89));
      expect(running(), isTrue);
      h.now = h.now.add(const Duration(seconds: 1));
      expect(running(), isFalse);

      final String id = h.receive(author: ben);
      h.controller.hide();
      expect(running(), isTrue);
      h.events.add(MessageDeleteEvent(channelId: squadChannel, messageId: id));
      expect(running(), isFalse);

      h.receive(author: me);
      h.controller.hide();
      expect(running(), isTrue);
      h.setCall(null);
      await h.settle();
      expect(running(), isFalse);
    });

    test('hiding a result ignores nobody', () async {
      final ReadyCheckHarness h = await _boot();
      final String id = h.receive();
      h.events
        ..add(reactionAdd(id, me, _yes))
        ..add(reactionAdd(id, ben, _yes));
      expect(h.check?.isLive, isFalse);
      h.controller.hide();
      expect(h.controller.hiddenCheckRunning, isFalse);
      h.now = h.now.add(kReadyCheckAuthorSurfaceCooldown);
      h.receive();
      expect(h.check, isNotNull);
    });

    test(
      'from another own device: a tally, nothing to answer or cancel',
      () async {
        final ReadyCheckHarness h = await _boot();
        h.receive(author: me);
        expect(h.check?.initiatorId, me);
        expect(h.check?.startedByThisDevice, isFalse);
        expect(h.announcements, isEmpty);
        await h.controller.answer(_no);
        await h.controller.cancel();
        expect(h.api.calls, isEmpty);
        expect(h.check, isNotNull);
      },
    );

    test('turning the setting off takes the bar away', () async {
      final ReadyCheckHarness h = await _boot();
      h
        ..receive()
        ..setSetting(on: false);
      await h.settle();
      expect(h.check, isNull);
      expect(h.active, isEmpty);
      expect(h.events.hasListener, isFalse);
      h.setSetting(on: true);
      await h.settle();
      h.receive(author: ben);
      expect(h.check, isNotNull);
    });

    test('blocking the author takes the bar away', () async {
      final ReadyCheckHarness h = await _boot();
      h.receive();
      h.container.read(h.blockedValue.notifier).set(<String>{ana});
      await h.settle();
      expect(h.check, isNull);
    });
  });

  group('ending', () {
    test(
      'completes when everyone answered, says the counts, and goes',
      () async {
        final ReadyCheckHarness h = await _boot();
        final String id = h.receive();
        h.events
          ..add(reactionAdd(id, me, _yes))
          ..add(reactionAdd(id, ben, _no));
        expect(h.check?.phase, ReadyCheckPhase.complete);
        expect(
          h.announcements.last,
          testL10n.partyReadyCheckAnnounceOutcome('2 of 3 ready · 1 not ready'),
        );
        expect(h.announcements, hasLength(2));
        expect(h.active.single.delay, kReadyCheckResultLinger);
        // A change of mind still shows while the result is up.
        h.events
          ..add(reactionAdd(id, ben, _yes))
          ..add(reactionRemove(id, ben, _no));
        expect(h.answerOf(ben), _yes);
        expect(h.announcements, hasLength(2));
        h.active.single.fire();
        expect(h.state, const ReadyCheckState());
      },
    );

    test('all ready goes sooner, and is spoken to the starter', () async {
      final ReadyCheckHarness h = await _boot(people: <String>[me, ana]);
      h.mayAnnounce = false;
      await h.controller.start();
      h.events.add(reactionAdd(h.ownMessageId, ana, _yes));
      expect(h.active.single.delay, kReadyCheckAllReadyLinger);
      expect(h.announcements, <String>[
        testL10n.partyReadyCheckAnnounceOutcome(
          testL10n.partyReadyCheckEveryoneReady,
        ),
      ]);
    });

    test('completes when the last one missing leaves', () async {
      final ReadyCheckHarness h = await _boot();
      final String id = h.receive();
      h.events.add(reactionAdd(id, me, _yes));
      h.setPeople(<String>[me, ana]);
      await h.settle();
      expect(h.check?.phase, ReadyCheckPhase.complete);
      h.setPeople(<String>[me, ana, ben]);
      await h.settle();
      expect(h.check?.closedRoster, <String>[me, ana]);
    });

    test('does not complete on a partly loaded call', () async {
      final ReadyCheckHarness h = await _boot();
      final String id = h.receive();
      h.events.add(reactionAdd(id, me, _yes));
      h
        ..online = false
        ..setPeople(<String>[me, ana]);
      await h.settle();
      expect(h.check?.isLive, isTrue);
      h
        ..setPeople(<String>[me, ana, ben])
        ..online = true
        ..recover();
      await h.settle();
      expect(h.check?.isLive, isTrue);
    });

    test('a check complete while offline ends with the new session', () async {
      final ReadyCheckHarness h = await _boot(people: <String>[me, ana]);
      final String id = h.receive();
      h
        ..online = false
        ..events.add(reactionAdd(id, me, _yes));
      expect(h.check?.isLive, isTrue);
      h.api.onReactors = (_) async => throw httpError(500);
      h
        ..online = true
        ..recover();
      await h.settle();
      expect(h.check?.phase, ReadyCheckPhase.complete);
    });

    for (final (String name, Duration behind) in const <(String, Duration)>[
      ('5 ms', Duration(milliseconds: 5)),
      ('1 minute', Duration(minutes: 1)),
      ('1 hour', Duration(hours: 1)),
    ]) {
      test('times out by its timer with the clock $name behind', () async {
        final ReadyCheckHarness h = await _boot();
        h.receive();
        h.now = h.now.add(kReadyCheckTimeout).subtract(behind);
        h.active.single.fire();
        expect(h.check?.phase, ReadyCheckPhase.timedOut);
        expect(h.active.single.delay, kReadyCheckResultLinger);
        // The next check has its own time.
        h.receive(author: ben, seq: 3);
        expect(h.check?.isLive, isTrue);
      });
    }

    test('time that ran out while offline is not forgotten', () async {
      final ReadyCheckHarness h = await _boot(people: <String>[me, ana]);
      final String id = h.receive();
      h
        ..online = false
        ..events.add(reactionAdd(id, me, _yes))
        ..now = h.now.add(const Duration(minutes: 1));
      h.active.single.fire();
      expect(h.check?.isLive, isTrue, reason: 'the list may miss people');
      h
        ..online = true
        ..setPeople(<String>[me, ana, ben]);
      await h.settle();
      expect(h.check?.phase, ReadyCheckPhase.timedOut);
    });

    test('times out', () async {
      final ReadyCheckHarness h = await _boot();
      h.receive();
      h.now = h.now.add(kReadyCheckTimeout);
      h.active.single.fire();
      expect(h.check?.phase, ReadyCheckPhase.timedOut);
      expect(
        h.announcements.last,
        testL10n.partyReadyCheckAnnounceOutcome(
          'Time is up · 1 of 3 ready · 2 did not answer',
        ),
      );
      expect(h.active.single.delay, kReadyCheckResultLinger);
    });

    test('a deleted message ends it, also in bulk', () async {
      final ReadyCheckHarness h = await _boot();
      String id = h.receive();
      h.events.add(
        MessageDeleteEvent(channelId: squadChannel, messageId: '${id}0'),
      );
      expect(h.check, isNotNull);
      h.events.add(MessageDeleteEvent(channelId: squadChannel, messageId: id));
      expect(h.check, isNull);
      expect(h.active, isEmpty);
      id = h.receive(author: ben);
      h.events.add(
        MessageDeleteBulkEvent(channelId: squadChannel, ids: <String>['1', id]),
      );
      expect(h.check, isNull);
    });

    test('cancel deletes the message', () async {
      final ReadyCheckHarness h = await _boot();
      await h.controller.start();
      await h.controller.cancel();
      expect(h.api.calls.last, 'delete ${h.ownMessageId}');
      expect(h.state, const ReadyCheckState());
      expect(h.toasts.messages, isEmpty);
    });

    test('a failed cancel closes the bar and says so', () async {
      final ReadyCheckHarness h = await _boot();
      await h.controller.start();
      h.api.onDelete = () async => throw Exception('refused');
      await h.controller.cancel();
      expect(h.check, isNull);
      expect(h.toasts.messages, <String>[testL10n.partyReadyCheckErrorCancel]);
    });

    test('cancel while the reactions go on stops them', () async {
      final ReadyCheckHarness h = await _boot();
      final Completer<void> gate = Completer<void>();
      h.api.onReact = (_) => gate.future;
      final Future<void> starting = h.controller.start();
      await h.settle();
      await h.controller.cancel();
      gate.complete();
      await starting;
      expect(h.api.calls, <String>[
        'send $squadChannel',
        'react ready',
        'delete ${h.ownMessageId}',
      ]);
      expect(h.state, const ReadyCheckState());
    });
  });

  group('connection', () {
    test('a new session reads the answers again', () async {
      final ReadyCheckHarness h = await _boot();
      final String id = h.receive();
      h.events.add(reactionAdd(id, ben, _no));
      h.api.onReactors = (ReadyAnswer a) async =>
          a == _yes ? <String>[ben] : <String>[];
      h.recover();
      await h.settle();
      expect(h.answerOf(ben), _yes);
    });

    test('a failed refresh keeps what is known; a 404 ends it', () async {
      final ReadyCheckHarness h = await _boot();
      final String id = h.receive();
      h.events.add(reactionAdd(id, ben, _no));
      h.api.onReactors = (_) async => throw httpError(500);
      h.recover();
      await h.settle();
      expect(h.answerOf(ben), _no);
      h.api.onReactors = (_) async => throw httpError(404);
      h.recover();
      await h.settle();
      expect(h.check, isNull);
      expect(h.toasts.messages, isEmpty);
    });

    test('reconnecting to the call keeps the check', () async {
      final ReadyCheckHarness h = await _boot();
      h.receive();
      h.container.read(h.connectedValue.notifier).set(false);
      await h.settle();
      expect(h.check?.isLive, isTrue);
      await h.controller.start();
      expect(h.toasts.messages, <String>[
        testL10n.partyReadyCheckBlockedNotInCall,
      ]);
    });

    test('asks for the community on joining and on recovery', () async {
      final ReadyCheckHarness h = await _boot();
      expect(h.syncs, <ReadyCheckCall>[squadCall]);
      h.recover();
      await h.settle();
      expect(h.syncs, hasLength(2));
    });

    test('does not ask for the community with the setting off', () async {
      final ReadyCheckHarness h = await _boot();
      h.setSetting(on: false);
      await h.settle();
      h.syncs.clear();
      h.recover();
      await h.settle();
      expect(h.syncs, isEmpty);
    });

    test('outside a call nothing listens', () async {
      final ReadyCheckHarness h = await _boot(call: null);
      expect(h.events.hasListener, isFalse);
      await h.controller.start();
      await h.controller.answer(_yes);
      await h.controller.cancel();
      h.controller.hide();
      expect(h.api.calls, isEmpty);
      expect(h.toasts.messages, <String>[
        testL10n.partyReadyCheckBlockedNotInCall,
      ]);
    });

    test('leaving ends everything', () async {
      final ReadyCheckHarness h = await _boot();
      h
        ..receive()
        ..setCall(null);
      await h.settle();
      expect(h.state, const ReadyCheckState());
      expect(h.events.hasListener, isFalse);
      expect(h.ownReactions.hasListener, isFalse);
      expect(h.active, isEmpty);
    });
  });

  // One message each that must do nothing at all, then one from an insider
  // that may only show the quiet bar.
  group('forgery', () {
    final String id = messageIdAt(testStart, 7);
    final Map<String, GatewayEvent> ignored = <String, GatewayEvent>{
      'an outsider': messageCreate(id, author: 'stranger'),
      'a bot': messageCreate(id, bot: true),
      'the system': messageCreate(id, system: true),
      'a webhook': messageCreate(id, webhookId: 'w1'),
      'another channel': messageCreate(id, channelId: 'text-1'),
      'another community': messageCreate(id, guildId: 'g2'),
      'an old message': messageCreate(
        messageIdAt(testStart.subtract(const Duration(minutes: 3))),
      ),
      'a made-up id': messageCreate('not-a-number'),
      'an edit': MessageUpdateEvent(
        message: (messageCreate(id) as MessageCreateEvent).message,
        guildId: squadGuild,
      ),
    };
    for (final MapEntry<String, GatewayEvent>(
          key: String name,
          value: GatewayEvent event,
        )
        in ignored.entries) {
      test('$name shows nothing', () async {
        final ReadyCheckHarness h = await _boot();
        h.events.add(event);
        await h.settle();
        expect(h.state, const ReadyCheckState());
        expect(h.announcements, isEmpty);
        expect(h.toasts.messages, isEmpty);
        expect(h.api.calls, isEmpty);
      });
    }

    test('a blocked person shows nothing', () async {
      final ReadyCheckHarness h = await _boot();
      h.container.read(h.blockedValue.notifier).set(<String>{ana});
      await h.settle();
      h.receive();
      expect(h.check, isNull);
    });

    test('a look-alike from someone in the call shows the bar and nothing '
        'else, one at a time', () async {
      final ReadyCheckHarness h = await _boot();
      h.events.add(
        messageCreate(id, content: '$kReadyCheckMarker@everyone free skins'),
      );
      expect(h.check?.messageId, id);
      expect(h.toasts.messages, isEmpty);
      expect(h.announcements.single, isNot(contains('skins')));
      h.receive(author: ben, seq: 9);
      expect(h.check?.messageId, id);
      h.receive(seq: 10);
      expect(h.check?.messageId, id, reason: 'the same author, too soon');
      h.now = h.now.add(kReadyCheckAuthorSurfaceCooldown);
      h.events.add(reactionAdd(id, ben, _yes));
      final String newer = h.receive(seq: 11);
      expect(h.check?.messageId, newer);
      expect(h.answerOf(ben), isNull);
      expect(h.active, hasLength(1));
    });
  });

  test('the summary seam reads one message row', () {
    expect(readyCheckOwnReactions('[]'), (ready: false, notReady: false));
    expect(readyCheckOwnReactions('broken'), (ready: false, notReady: false));
  });
}

import 'package:clock/clock.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/audio_devices/device_change_plan.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/call_time/call_clock.dart';
import 'package:fluxer_app/party/call_time/call_clock_provider.dart';
import 'package:fluxer_app/party/connection_history/connection_history_binding.dart';
import 'package:fluxer_app/party/connection_history/connection_history_provider.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';
import 'package:fluxer_app/party/connection_history/history_text.dart';
import 'package:fluxer_app/party/connection_history/history_timeline.dart';
import 'package:fluxer_app/party/connection_history/history_verdict.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:livekit_client/livekit_client.dart' show ConnectionQuality;

import '../../helpers/test_l10n.dart';
import 'support/history_fakes.dart';

void _run(
  void Function(FakeAsync async, HistoryHarness h) body, {
  HistoryHarness Function()? harness,
}) => fakeAsync((FakeAsync async) {
  final HistoryHarness h = harness?.call() ?? HistoryHarness();
  async.flushMicrotasks();
  body(async, h);
  h.dispose();
  async.flushMicrotasks();
  expect(async.periodicTimerCount, 0);
}, initialTime: DateTime.utc(2026, 1, 2, 18));

HistorySlice _sum(CallHistory call) => call.slices.fold<HistorySlice>(
  const HistorySlice(index: 0),
  (HistorySlice sum, HistorySlice slice) => sum.merge(slice, index: 0),
);

void main() {
  test('is one of the shell bindings', () {
    expect(partyShellBindings, contains(connectionHistoryBindingProvider));
  });

  test('a call starts connected, is measured all along and ends', () {
    _run((FakeAsync async, HistoryHarness h) {
      h.mountShell();
      async.elapse(const Duration(seconds: 3));
      expect(h.calls, isEmpty);
      expect(async.periodicTimerCount, 0);

      h.connect();
      async.elapse(const Duration(seconds: 60));
      expect(h.call.elapsed.inSeconds, 60);
      expect(h.call.endedAt, isNull);
      expect(_sum(h.call).measuredGoodMs, greaterThan(57000));
      expect(h.call.slices.first.peakRttMs, 40);

      h.leave();
      async.elapse(const Duration(seconds: 30));
      expect(h.calls.single.endedAt, isNotNull);
      expect(h.calls.single.elapsed.inSeconds, 60);
      expect(async.periodicTimerCount, 0);
    });
  });

  test('one sampler timer with the signal icon and the history', () {
    _run((FakeAsync async, HistoryHarness h) {
      h
        ..mountShell()
        ..connect();
      final ProviderSubscription<LinkQualityView> icon = h.container.listen(
        partyLinkQualityProvider,
        (_, _) {},
      );
      async.elapse(const Duration(seconds: 20));
      expect(async.periodicTimerCount, 1);
      expect(h.link.reads, 11);
      icon.close();
    });
  });

  test('a join that never connects leaves no call', () {
    _run((FakeAsync async, HistoryHarness h) {
      h.mountShell();
      h.session.current = const VoiceSessionState(
        isConnecting: true,
        channelId: kSecretChannel,
      );
      async.elapse(const Duration(seconds: 10));
      h.session.current = const VoiceSessionState(connectFailed: true);
      async.elapse(const Duration(seconds: 1));
      expect(h.calls, isEmpty);
    });
  });

  test('another channel is another call', () {
    _run((FakeAsync async, HistoryHarness h) {
      h
        ..mountShell()
        ..connect();
      async.elapse(const Duration(seconds: 20));
      h.connect(channelId: '222233334444555566');
      async.elapse(const Duration(seconds: 10));
      expect(h.calls, hasLength(2));
      expect(h.call.elapsed.inSeconds, 10);
      expect(h.calls.last.elapsed.inSeconds, 20);
    });
  });

  test('five calls are kept, newest first', () {
    _run((FakeAsync async, HistoryHarness h) {
      h.mountShell();
      for (int i = 1; i <= 7; i++) {
        h.connect();
        async.elapse(Duration(seconds: 10 * i));
        h.leave();
        async.elapse(const Duration(seconds: 1));
      }
      expect(h.calls.map((CallHistory c) => c.elapsed.inSeconds), <int>[
        70,
        60,
        50,
        40,
        30,
      ]);
      h.connect();
      async.elapse(const Duration(seconds: 5));
      expect(h.calls, hasLength(kHistoryMaxCalls));
      expect(h.calls.first.endedAt, isNull);
    });
  });

  test('a drop that recovers is one entry through all its phases', () {
    _run((FakeAsync async, HistoryHarness h) {
      h
        ..mountShell()
        ..connect();
      async.elapse(const Duration(seconds: 20));
      h.reconnecting(VoiceReconnectKind.sdkReconnecting);
      async.elapse(const Duration(seconds: 4));
      h.recovering();
      async.elapse(const Duration(seconds: 6));
      h.session.current = h.connectedState(room: FakeRoom());
      async.elapse(const Duration(seconds: 10));
      expect(h.calls, hasLength(1));
      expect(h.events, <HistoryEventKind>[HistoryEventKind.reconnected]);
      expect(h.call.events.single.duration!.inSeconds, 10);
      expect(h.call.droppedTotal.inSeconds, 10);
      expect(h.call.dropCount, 1);
    });
  });

  test('giving up ends the call and says so', () {
    _run((FakeAsync async, HistoryHarness h) {
      h
        ..mountShell()
        ..connect();
      async.elapse(const Duration(seconds: 20));
      h.recovering();
      async.elapse(const Duration(seconds: 30));
      h.session.current = const VoiceSessionState(connectFailed: true);
      async.flushMicrotasks();
      expect(h.calls.single.endedAt, isNotNull);
      expect(
        h.calls.single.events.single.kind,
        HistoryEventKind.endedWhileReconnecting,
      );
    });
  });

  group('a region swap', () {
    test('that works is one server move', () {
      _run((FakeAsync async, HistoryHarness h) {
        h
          ..mountShell()
          ..connect();
        async.elapse(const Duration(seconds: 20));
        h.reconnecting(VoiceReconnectKind.regionSwap);
        async.elapse(const Duration(seconds: 1));
        h.session.current = h.session.current.copyWith(liveKitRoom: FakeRoom());
        async.elapse(const Duration(seconds: 1));
        h.session.current = h.session.current.copyWith(isReconnecting: false);
        async.elapse(const Duration(seconds: 5));
        expect(
          h.events.where(
            (HistoryEventKind k) => k == HistoryEventKind.serverMoved,
          ),
          hasLength(1),
        );
        expect(h.calls, hasLength(1));
      });
    });

    test('that fails or times out is none', () {
      _run((FakeAsync async, HistoryHarness h) {
        h
          ..mountShell()
          ..connect();
        async.elapse(const Duration(seconds: 20));
        h.reconnecting(VoiceReconnectKind.regionSwap);
        async.elapse(const Duration(seconds: 15));
        h.session.current = h.session.current.copyWith(isReconnecting: false);
        async.elapse(const Duration(seconds: 5));
        expect(h.events, isNot(contains(HistoryEventKind.serverMoved)));
      });
    });
  });

  test('a direct call has no numbers', () {
    _run((FakeAsync async, HistoryHarness h) {
      h
        ..mountShell()
        ..connect(mesh: true);
      async.elapse(const Duration(seconds: 30));
      expect(h.call.direct, isTrue);
      expect(_sum(h.call).observedMs, 0);
      expect(h.link.reads, 0);
      expect(async.periodicTimerCount, 0);
    });
  });

  test('while hidden nothing is read, but a pushed rating is recorded', () {
    _run((FakeAsync async, HistoryHarness h) {
      h
        ..mountShell()
        ..connect();
      async.elapse(const Duration(seconds: 10));
      h.setPolling(on: false);
      async.flushMicrotasks();
      final int reads = h.link.reads;
      h.ratings.push(ConnectionQuality.poor, rated: 3, poor: 2);
      async.elapse(const Duration(seconds: 60));
      expect(h.link.reads, reads);
      expect(async.periodicTimerCount, 0);
      final HistorySlice sum = _sum(h.call);
      expect(sum.ratedPoorMs, greaterThanOrEqualTo(55000));
      expect(sum.sharedTroubleMs, greaterThanOrEqualTo(55000));

      h.setPolling(on: true);
      async.elapse(const Duration(seconds: 2));
      expect(h.link.reads, greaterThan(reads));
    });
  });

  test('while muted the loss left over from before is not recorded', () {
    _run((FakeAsync async, HistoryHarness h) {
      h
        ..mountShell()
        ..connect();
      async.elapse(const Duration(seconds: 10));
      h.link
        ..sending = false
        ..lossFraction = 0.5;
      async.elapse(const Duration(seconds: 30));
      expect(_sum(h.call).peakLossPercent, 0);
      expect(_sum(h.call).poorMs, 0);
    });
  });

  group('without the shell', () {
    test('no timer is left mid-call, and coming back leaves a gap', () {
      _run((FakeAsync async, HistoryHarness h) {
        h
          ..mountShell()
          ..connect();
        async.elapse(const Duration(seconds: 20));
        h.unmountShell();
        async.flushMicrotasks();
        final int reads = h.link.reads;
        async.elapse(const Duration(seconds: 60));
        expect(async.periodicTimerCount, 0);
        expect(h.link.reads, reads);

        h.mountShell();
        async.elapse(const Duration(seconds: 20));
        expect(h.calls, hasLength(1));
        expect(h.call.elapsed.inSeconds, 100);
        final HistorySlice sum = _sum(h.call);
        expect(sum.observedMs, inInclusiveRange(36000, 42000));
        expect(h.events, isEmpty);
      });
    });

    test('a call that ended meanwhile ends where it was last seen', () {
      _run((FakeAsync async, HistoryHarness h) {
        h
          ..mountShell()
          ..connect();
        async.elapse(const Duration(seconds: 20));
        h.unmountShell();
        async.elapse(const Duration(seconds: 30));
        // Nobody knows whether it goes on, so the time does not.
        expect(h.call.elapsed.inSeconds, 20);
        h.leave();
        async.elapse(const Duration(seconds: 30));
        h.mountShell();
        async.flushMicrotasks();
        expect(h.calls.single.endedAt, isNotNull);
        expect(h.calls.single.elapsed.inSeconds, 20);
      });
    });

    test('another channel meanwhile is another call', () {
      _run((FakeAsync async, HistoryHarness h) {
        h
          ..mountShell()
          ..connect();
        async.elapse(const Duration(seconds: 20));
        h.unmountShell();
        // Riverpod disposes the binding on a timer.
        async.elapse(Duration.zero);
        h.connect(channelId: '222233334444555566');
        async.elapse(const Duration(seconds: 30));
        h.mountShell();
        async.elapse(const Duration(seconds: 5));
        expect(h.calls, hasLength(2));
        expect(h.calls.last.elapsed.inSeconds, 20);
        // As long as the call timer says, which went on; only the time since
        // the shell is back is known.
        expect(h.call.elapsed.inSeconds, 35);
        expect(_sum(h.call).observedMs, lessThanOrEqualTo(5000));
      });
    });

    test('the same channel left and joined again is another call', () {
      _run((FakeAsync async, HistoryHarness h) {
        h
          ..mountShell()
          ..connect();
        async.elapse(const Duration(seconds: 20));
        h.unmountShell();
        async.elapse(const Duration(seconds: 10));
        h.leave();
        async.elapse(const Duration(seconds: 10));
        h.connect();
        async.elapse(const Duration(seconds: 10));
        h.mountShell();
        async.elapse(const Duration(seconds: 5));
        expect(h.calls, hasLength(2));
        expect(h.calls.last.elapsed.inSeconds, 20);
        expect(h.call.elapsed.inSeconds, 15);
      });
    });
  });

  test('switching off erases and stops reading; on again starts fresh', () {
    _run((FakeAsync async, HistoryHarness h) {
      h
        ..mountShell()
        ..connect();
      async.elapse(const Duration(seconds: 20));
      h.setSetting(on: false);
      async.flushMicrotasks();
      expect(h.calls, isEmpty);
      final int reads = h.link.reads;
      async.elapse(const Duration(seconds: 20));
      expect(h.link.reads, reads);
      expect(async.periodicTimerCount, 0);

      // The signal icon on screen still reads for itself.
      final ProviderSubscription<LinkQualityView> icon = h.container.listen(
        partyLinkQualityProvider,
        (_, _) {},
      );
      async.elapse(const Duration(seconds: 10));
      expect(h.link.reads, greaterThan(reads));
      expect(h.calls, isEmpty);
      icon.close();

      h.setSetting(on: true);
      async.elapse(const Duration(seconds: 10));
      expect(h.calls, hasLength(1));
      // The call is as long as the timer says; only its end is known.
      expect(h.call.elapsed.inSeconds, 60);
      expect(_sum(h.call).observedMs, lessThanOrEqualTo(10000));
      expect(_sum(h.call).measuredGoodMs, greaterThan(5000));
    });
  });

  test('an account switch erases', () {
    _run((FakeAsync async, HistoryHarness h) {
      h
        ..mountShell()
        ..connect();
      async.elapse(const Duration(seconds: 20));
      h
        ..leave()
        ..signIn('223456789012345678');
      async.elapse(const Duration(seconds: 1));
      expect(h.calls, isEmpty);
    });
  });

  for (final bool shell in <bool>[true, false]) {
    test('signing out and in as the same person erases '
        '${shell ? 'with' : 'without'} the shell', () {
      _run((FakeAsync async, HistoryHarness h) {
        h
          ..mountShell()
          ..connect();
        async.elapse(const Duration(seconds: 20));
        h.leave();
        async.flushMicrotasks();
        expect(h.calls, hasLength(1));
        if (!shell) {
          h.unmountShell();
          async.flushMicrotasks();
        }
        h.signOut();
        async.flushMicrotasks();
        h.signIn(kSecretUser);
        async.flushMicrotasks();
        expect(h.calls, isEmpty);
      });
    });
  }

  test('signed out it listens to nothing', () {
    _run((FakeAsync async, HistoryHarness h) {
      // Nobody else builds the session here.
      h.container.read(voiceSessionProvider);
      h
        ..mountShell()
        ..connect();
      async.elapse(const Duration(seconds: 20));
      expect(h.calls, isEmpty);
      expect(h.link.reads, 0);
      expect(async.periodicTimerCount, 0);
    }, harness: () => HistoryHarness(signedIn: false));
  });

  test('clearing in a call forgets the others and starts over', () {
    _run((FakeAsync async, HistoryHarness h) {
      h
        ..mountShell()
        ..connect();
      async.elapse(const Duration(seconds: 20));
      h
        ..leave()
        ..connect();
      async.elapse(const Duration(seconds: 20));
      h.container.read(connectionHistoryProvider.notifier).clear();
      expect(h.calls, hasLength(1));
      expect(h.calls.single.elapsed.inSeconds, 20);
      expect(_sum(h.calls.single).observedMs, 0);
      async.elapse(const Duration(seconds: 6));
      expect(h.call.elapsed.inSeconds, 26);
      expect(_sum(h.call).observedMs, 6000);
      expect(_sum(h.call).measuredGoodMs, greaterThanOrEqualTo(5000));
    });
  });

  test('is one call for as long as the call timer says so', () {
    _run((FakeAsync async, HistoryHarness h) {
      void agree(int seconds, {required int calls}) {
        final CallClock timer = h.container.read(partyCallClockProvider)!;
        expect(h.calls, hasLength(calls));
        expect(h.call.startedAt, timer.startedAt);
        expect(h.call.elapsed, timer.elapsedAt(clock.now()));
        expect(h.call.elapsed.inSeconds, seconds);
      }

      h
        ..mountShell()
        ..connect();
      async.elapse(const Duration(seconds: 20));
      agree(20, calls: 1);

      // The voice server moves the call.
      h.reconnecting(VoiceReconnectKind.regionSwap);
      async.elapse(const Duration(seconds: 1));
      h.session.current = h.connectedState(room: FakeRoom());
      async.elapse(const Duration(seconds: 9));
      agree(30, calls: 1);

      // Party rejoins by itself after a drop.
      h.recovering();
      async.elapse(const Duration(seconds: 5));
      agree(35, calls: 1);
      h.connect();
      async.elapse(const Duration(seconds: 5));
      agree(40, calls: 1);

      // Another device takes the call over, and the player takes it back.
      h.leave();
      async.elapse(const Duration(seconds: 5));
      expect(h.container.read(partyCallClockProvider), isNull);
      expect(h.call.endedAt, isNotNull);
      expect(h.call.elapsed.inSeconds, 40);
      h.connect();
      async.elapse(const Duration(seconds: 10));
      agree(10, calls: 2);

      // Straight to another channel.
      h.connect(channelId: '999');
      async.elapse(const Duration(seconds: 3));
      agree(3, calls: 3);

      // Another account.
      h.signIn('223456789012345678');
      async.elapse(const Duration(seconds: 4));
      agree(4, calls: 1);
    });
  });

  test('readings alone do not rebuild whoever shows the history', () {
    _run((FakeAsync async, HistoryHarness h) {
      int changes = 0;
      final ProviderSubscription<ConnectionHistoryState> view = h.container
          .listen(connectionHistoryProvider, (_, _) => changes++);
      h
        ..mountShell()
        ..connect();
      async.elapse(const Duration(seconds: 1));
      changes = 0;
      async.elapse(const Duration(minutes: 5));
      expect(changes, 0);
      view.close();
    });
  });

  test('device changes are recorded by kind, only in a call', () {
    _run((FakeAsync async, HistoryHarness h) {
      h.mountShell();
      h.voiceSettings.choose(input: 'before');
      h
        ..connect()
        ..notices.push(null);
      async.elapse(const Duration(seconds: 10));
      for (final (DeviceNoticeKind kind, HistoryEventKind event)
          in <(DeviceNoticeKind, HistoryEventKind)>[
            (DeviceNoticeKind.inputLost, HistoryEventKind.microphoneLost),
            (DeviceNoticeKind.outputLost, HistoryEventKind.outputLost),
            (DeviceNoticeKind.outputLostToSpeaker, HistoryEventKind.outputLost),
            (DeviceNoticeKind.headsetLost, HistoryEventKind.headsetLost),
            (DeviceNoticeKind.inputReturned, HistoryEventKind.deviceReturned),
            (DeviceNoticeKind.outputReturned, HistoryEventKind.deviceReturned),
          ]) {
        h.notices.push(DeviceNotice(kind));
        async.elapse(const Duration(seconds: 10));
        expect(h.events.last, event, reason: kind.name);
      }
      expect(h.events, hasLength(DeviceNoticeKind.values.length));

      h.voiceSettings.choose(input: kSecretMicrophoneId);
      async.elapse(const Duration(seconds: 10));
      expect(h.events.last, HistoryEventKind.microphoneChanged);
      h.voiceSettings.choose(output: 'other');
      async.elapse(const Duration(seconds: 10));
      expect(h.events.last, HistoryEventKind.outputChanged);
    });
  });

  test('a rating source that throws is dropped and the rest goes on', () {
    final ThrowingRatings ratings = ThrowingRatings();
    _run((FakeAsync async, HistoryHarness h) {
      h
        ..mountShell()
        ..connect();
      async.elapse(const Duration(seconds: 30));
      expect(ratings.reads, 1);
      expect(_sum(h.call).measuredGoodMs, greaterThan(25000));
    }, harness: () => HistoryHarness(ratings: ratings));
  });

  test('a store that throws does not break the shell', () {
    _run(
      (FakeAsync async, HistoryHarness h) {
        // mountShell fails the test on an error.
        h
          ..mountShell()
          ..connect();
        async.elapse(const Duration(seconds: 10));
      },
      harness: () => HistoryHarness(
        overrides: <Override>[
          connectionHistoryProvider.overrideWith(_ThrowingStore.new),
        ],
      ),
    );
  });

  test('no name, address or id gets into the history or its report', () {
    _run((FakeAsync async, HistoryHarness h) {
      h
        ..mountShell()
        ..connect();
      async.elapse(const Duration(seconds: 10));
      h.notices.push(
        const DeviceNotice(
          DeviceNoticeKind.headsetLost,
          inputId: kSecretMicrophoneId,
          inputName: kSecretMicrophone,
          outputName: kSecretOutput,
        ),
      );
      async.elapse(const Duration(seconds: 10));
      h.voiceSettings.choose(input: kSecretMicrophoneId);
      async.elapse(const Duration(seconds: 10));
      h.reconnecting(VoiceReconnectKind.sdkReconnecting);
      async.elapse(const Duration(seconds: 3));
      h.connect();
      async.elapse(const Duration(seconds: 3));

      final CallHistory call = h.call;
      expect(call.events, hasLength(3));
      final DateTime now = call.startedAt.add(call.elapsed);
      final List<String> texts = <String>[
        '${h.container.read(connectionHistoryProvider)}',
        '$call',
        for (final HistorySlice slice in call.slices) '$slice',
        for (final HistoryEvent event in call.events) '$event',
        for (final HistoryWindow window in HistoryWindow.values) ...<String>[
          buildConnectionReport(testL10n, call, window, now),
          '${judgeConnection(call, window)}',
          for (final HistoryMoment moment in historyMoments(
            call,
            window: window,
          ).moments)
            '$moment ${historyMomentText(testL10n, call, moment, now)}',
        ],
      ];
      for (final String text in texts) {
        for (final String secret in kSecrets) {
          expect(text, isNot(contains(secret)));
        }
      }
    });
  });
}

class _ThrowingStore extends ConnectionHistoryNotifier {
  @override
  ConnectionHistoryState build() => throw StateError('no history');
}

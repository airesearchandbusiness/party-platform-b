import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_policy.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_settings.dart';
import 'package:fluxer_app/party/window/always_on_top.dart';

import 'support/stream_saver_harness.dart';

const Duration _second = Duration(seconds: 1);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /// Runs [body] with a harness that is already paused under a game.
  void whilePaused(
    void Function(FakeAsync async, StreamSaverHarness h) body, {
    bool hiddenSaver = true,
  }) {
    fakeAsync((FakeAsync async) {
      final StreamSaverHarness h = StreamSaverHarness(hiddenSaver: hiddenSaver)
        ..listenPhase()
        ..game(kCovered);
      async.elapse(kStreamSaverPauseDwell);
      expect(h.phase, StreamSaverPhase.paused);
      h.phases.clear();
      body(async, h);
      h.container.dispose();
    });
  }

  test('pauses only after the cover has held for 3 seconds', () {
    fakeAsync((FakeAsync async) {
      final StreamSaverHarness h = StreamSaverHarness()
        ..listenPhase()
        ..game(kCovered);
      async.elapse(kStreamSaverPauseDwell - const Duration(milliseconds: 1));
      expect(h.phase, StreamSaverPhase.off);
      async.elapse(const Duration(milliseconds: 1));
      expect(h.phase, StreamSaverPhase.paused);
      h.container.dispose();
    });
  });

  test('a game already covering Party when the shell mounts pauses too', () {
    fakeAsync((FakeAsync async) {
      final StreamSaverHarness h = StreamSaverHarness()
        ..container.listen(partyOsQuietProvider, (_, _) {})
        ..game(kCovered);
      async.flushMicrotasks();
      h.listenPhase();
      async.elapse(kStreamSaverPauseDwell);
      expect(h.phase, StreamSaverPhase.paused);
      h.container.dispose();
    });
  });

  test('a 2 second cover does nothing', () {
    fakeAsync((FakeAsync async) {
      final StreamSaverHarness h = StreamSaverHarness()
        ..listenPhase()
        ..game(kCovered);
      async.elapse(_second * 2);
      h.game(const OsQuietState(fullScreenGame: true));
      async.elapse(Duration.zero);
      expect(h.timersPending, isFalse);
      async.elapse(_second * 30);
      expect(h.phases, isEmpty);
      expect(h.timersPending, isFalse);
      h.container.dispose();
    });
  });

  final Map<
    String,
    (void Function(StreamSaverHarness), void Function(StreamSaverHarness))
  >
  interruptions = {
    'a partly visible window': (
      (StreamSaverHarness h) =>
          h.game(const OsQuietState(fullScreenGame: true)),
      (StreamSaverHarness h) => h.game(kCovered),
    ),
    'a look at Party': (
      (StreamSaverHarness h) => h.inputs.focus(),
      (StreamSaverHarness h) => h.inputs.showUnfocused(),
    ),
  };
  for (final MapEntry(key: String name, value: (interrupt, coverAgain))
      in interruptions.entries) {
    test('$name during the wait starts the 3 seconds over', () {
      fakeAsync((FakeAsync async) {
        final StreamSaverHarness h = StreamSaverHarness()
          ..listenPhase()
          ..game(kCovered);
        async.elapse(_second * 2);
        expect(h.timersPending, isTrue);
        interrupt(h);
        async.elapse(Duration.zero);
        expect(h.timersPending, isFalse);
        async.elapse(_second ~/ 2);
        coverAgain(h);
        async.elapse(kStreamSaverPauseDwell - _second ~/ 2);
        expect(h.phase, StreamSaverPhase.off);
        async.elapse(_second ~/ 2);
        expect(h.phase, StreamSaverPhase.paused);
        h.container.dispose();
      });
    });
  }

  test('a repeated report while waiting does not restart the wait', () {
    fakeAsync((FakeAsync async) {
      final StreamSaverHarness h = StreamSaverHarness()
        ..listenPhase()
        ..game(kCovered);
      async.elapse(_second * 2);
      h.inputs.saver(on: false);
      async.elapse(_second);
      expect(h.phase, StreamSaverPhase.paused);
      h.container.dispose();
    });
  });

  test('switching to Party lifts the pause synchronously', () {
    whilePaused((FakeAsync async, StreamSaverHarness h) {
      h.inputs.focus();
      expect(h.phases, <StreamSaverPhase>[StreamSaverPhase.resuming]);
      async.elapse(kStreamSaverResumeNote - _second);
      expect(h.phase, StreamSaverPhase.resuming);
      async.elapse(_second);
      expect(h.phase, StreamSaverPhase.off);
      expect(h.timersPending, isFalse);
    });
  });

  test('going to Party and back needs a full wait again', () {
    whilePaused((FakeAsync async, StreamSaverHarness h) {
      h.inputs.focus();
      async.elapse(_second);
      h.inputs.showUnfocused();
      async.elapse(kStreamSaverPauseDwell - _second);
      expect(h.phase, StreamSaverPhase.resuming);
      async.elapse(_second);
      expect(h.phase, StreamSaverPhase.paused);
      // The old resume note must not end the new pause.
      async.elapse(kStreamSaverResumeNote * 2);
      expect(h.phase, StreamSaverPhase.paused);
      expect(h.timersPending, isFalse);
    });
  });

  test('a second resume keeps its note for the full 5 seconds', () {
    whilePaused((FakeAsync async, StreamSaverHarness h) {
      // Back to the game at once: paused again 3 s into the first note.
      h.inputs
        ..focus()
        ..showUnfocused();
      async.elapse(kStreamSaverPauseDwell);
      expect(h.phase, StreamSaverPhase.paused);
      expect(h.timersPending, isFalse);
      async.elapse(_second);
      h.inputs.focus();
      // The first note would have ended 1 s from here.
      async.elapse(kStreamSaverResumeNote - _second);
      expect(h.phase, StreamSaverPhase.resuming);
      async.elapse(_second);
      expect(h.phase, StreamSaverPhase.off);
    });
  });

  final Map<String, void Function(StreamSaverHarness)> lifts =
      <String, void Function(StreamSaverHarness)>{
        'setting off': (StreamSaverHarness h) =>
            h.setSetting(kPauseVideoUnderGame, on: false),
        'pinned on top': (StreamSaverHarness h) =>
            h.setSetting(kPartyAlwaysOnTop, on: true),
        'detection off': (StreamSaverHarness h) =>
            h.setSetting(kGameModeAutoFullScreen, on: false),
        'partial cover': (StreamSaverHarness h) =>
            h.game(const OsQuietState(fullScreenGame: true)),
        'game closed': (StreamSaverHarness h) => h.game(OsQuietState.none),
      };
  for (final MapEntry(
        key: String name,
        value: void Function(StreamSaverHarness) lift,
      )
      in lifts.entries) {
    test('$name lifts the pause', () {
      whilePaused((FakeAsync async, StreamSaverHarness h) {
        lift(h);
        async.elapse(Duration.zero);
        expect(h.phase, StreamSaverPhase.resuming);
        async.elapse(_second * 30);
        expect(h.phase, StreamSaverPhase.off);
      });
    });
  }

  test('leaving voice goes straight to off', () {
    whilePaused((FakeAsync async, StreamSaverHarness h) {
      h.inputs.voice(inVoice: false);
      async.elapse(Duration.zero);
      expect(h.phases, <StreamSaverPhase>[StreamSaverPhase.off]);
      expect(h.timersPending, isFalse);
    });
  });

  test('leaving voice ends the resume note too', () {
    whilePaused((FakeAsync async, StreamSaverHarness h) {
      h.inputs
        ..focus()
        ..voice(inVoice: false);
      async.elapse(Duration.zero);
      expect(h.phase, StreamSaverPhase.off);
      expect(h.timersPending, isFalse);
    });
  });

  test('outside voice a game never starts the wait', () {
    fakeAsync((FakeAsync async) {
      final StreamSaverHarness h = StreamSaverHarness(inVoice: false)
        ..listenPhase()
        ..game(kCovered);
      async.elapse(_second * 30);
      expect(h.timers, isEmpty);
      expect(h.phase, StreamSaverPhase.off);
      h.container.dispose();
    });
  });

  test('hiding while paused holds it with the minimised saver on', () {
    whilePaused((FakeAsync async, StreamSaverHarness h) {
      h.inputs.hide();
      h.game(OsQuietState.none);
      async.elapse(_second * 30);
      expect(h.phases, isEmpty);
      // Shown again with no game: over.
      h.inputs.showUnfocused();
      expect(h.phase, StreamSaverPhase.resuming);
    });
  });

  test('hiding while paused lifts it with the minimised saver off', () {
    whilePaused((FakeAsync async, StreamSaverHarness h) {
      h.inputs.hide();
      expect(h.phase, StreamSaverPhase.resuming);
    }, hiddenSaver: false);
  });

  test('turning the minimised saver off while hidden lifts it', () {
    whilePaused((FakeAsync async, StreamSaverHarness h) {
      h.inputs
        ..hide()
        ..saver(on: false);
      async.elapse(Duration.zero);
      expect(h.phase, StreamSaverPhase.resuming);
    });
  });

  test('hiding during the wait never pauses', () {
    fakeAsync((FakeAsync async) {
      final StreamSaverHarness h = StreamSaverHarness()
        ..listenPhase()
        ..game(kCovered);
      async.elapse(_second * 2);
      h.inputs.hide();
      expect(h.timersPending, isFalse);
      async.elapse(_second * 30);
      expect(h.phases, isEmpty);
      expect(h.timersPending, isFalse);
      h.container.dispose();
    });
  });

  test('disposing during the wait cancels it and writes no state', () {
    fakeAsync((FakeAsync async) {
      final StreamSaverHarness h = StreamSaverHarness()
        ..listenPhase()
        ..game(kCovered);
      async.elapse(_second);
      expect(h.timersPending, isTrue);
      h.container.dispose();
      expect(h.timersPending, isFalse);
      async.elapse(_second * 30);
      expect(h.phases, isEmpty);
    });
  });

  test('disposing during the resume note cancels it and writes no state', () {
    whilePaused((FakeAsync async, StreamSaverHarness h) {
      h.inputs.focus();
      h.phases.clear();
      expect(h.timersPending, isTrue);
      h.container.dispose();
      expect(h.timersPending, isFalse);
      async.elapse(_second * 30);
      expect(h.phases, isEmpty);
    });
  });

  test('without a detector it is off and builds nothing', () {
    fakeAsync((FakeAsync async) {
      final StreamSaverHarness h = StreamSaverHarness(windows: false)
        ..listenPhase();
      async.elapse(_second * 30);
      expect(h.phase, StreamSaverPhase.off);
      expect(FakeSampler.builds, 0);
      expect(h.timers, isEmpty);
      h.container.dispose();
    });
  });
}

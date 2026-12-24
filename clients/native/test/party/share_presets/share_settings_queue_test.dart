import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/share_presets/share_settings_queue.dart';

/// Passes that a test finishes by hand.
class _Passes {
  final List<String> started = <String>[];
  final List<Completer<bool>> _gates = <Completer<bool>>[];
  int _running = 0;
  int mostAtOnce = 0;

  ShareSettingsPass call(String name) => ({required bool republish}) async {
    started.add(republish ? '$name+republish' : name);
    _running++;
    if (_running > mostAtOnce) {
      mostAtOnce = _running;
    }
    final Completer<bool> gate = Completer<bool>();
    _gates.add(gate);
    try {
      return await gate.future;
    } finally {
      _running--;
    }
  };

  Future<void> finish({bool applied = true}) async {
    _gates.last.complete(applied);
    await pumpEventQueue();
  }

  Future<void> fail() async {
    _gates.last.completeError(StateError('capture'));
    await pumpEventQueue();
  }
}

void main() {
  late ShareSettingsQueue queue;
  late _Passes passes;

  setUp(() {
    queue = ShareSettingsQueue();
    passes = _Passes();
  });

  Future<void> request(String name, {bool republish = false}) =>
      queue.request(republish: republish, apply: passes(name));

  test('runs one pass and is quiet again', () async {
    final Future<void> done = request('a');
    expect(queue.isBusy, isTrue);
    await passes.finish();
    await done;
    expect(queue.isBusy, isFalse);
    expect(passes.started, <String>['a']);
  });

  test('three requests during a pass give one more, with the newest', () async {
    final List<Future<void>> all = <Future<void>>[
      request('a'),
      request('b', republish: true),
      request('c'),
      request('d'),
    ];
    expect(passes.started, <String>['a']);
    await passes.finish();
    // The republish that b asked for is kept.
    expect(passes.started, <String>['a', 'd+republish']);
    expect(queue.isBusy, isTrue);
    await passes.finish();
    await Future.wait(all);
    expect(passes.started, hasLength(2));
    expect(passes.mostAtOnce, 1);
  });

  test('a republish is not carried past its pass', () async {
    unawaited(request('a', republish: true));
    unawaited(request('b'));
    await passes.finish();
    expect(passes.started, <String>['a+republish', 'b']);
    await passes.finish();
  });

  test('a failed republish is still owed to the next pass', () async {
    unawaited(request('a', republish: true));
    unawaited(request('b'));
    await passes.fail();
    expect(passes.started, <String>['a+republish', 'b+republish']);
    await passes.finish();
  });

  test('a failure that a later pass makes good is not reported', () async {
    final Future<void> starter = request('a');
    final Future<void> joined = request('b');
    await passes.fail();
    await passes.finish();
    await expectLater(starter, completes);
    await expectLater(joined, completes);
  });

  test('a failure nothing made good reaches only the starter', () async {
    final Future<void> starter = request('a');
    final Future<void> joined = request('b');
    final Future<void> starterFails = expectLater(starter, throwsStateError);
    await passes.fail();
    await passes.finish(applied: false);
    await starterFails;
    await expectLater(joined, completes);
    expect(queue.isBusy, isFalse);
  });

  test('cancelPending drops the pass that waits', () async {
    unawaited(request('a'));
    unawaited(request('b', republish: true));
    queue.cancelPending();
    await passes.finish();
    expect(queue.isBusy, isFalse);
    unawaited(request('c'));
    expect(passes.started, <String>['a', 'c']);
    await passes.finish();
  });

  group('whenIdle', () {
    const Duration wait = Duration(seconds: 10);

    test('is true at once when idle', () async {
      expect(await queue.whenIdle(wait), isTrue);
    });

    test('is true after a pass, also a failed one', () async {
      unawaited(request('a'));
      final Future<bool> first = queue.whenIdle(wait);
      await passes.finish();
      expect(await first, isTrue);

      final Future<void> fails = expectLater(request('b'), throwsStateError);
      final Future<bool> second = queue.whenIdle(wait);
      await passes.fail();
      expect(await second, isTrue);
      await fails;
    });

    test('is false when the pass takes too long', () {
      fakeAsync((FakeAsync async) {
        bool? idle;
        unawaited(request('a'));
        unawaited(queue.whenIdle(wait).then((bool value) => idle = value));
        async.elapse(const Duration(seconds: 9));
        expect(idle, isNull);
        async.elapse(const Duration(seconds: 2));
        expect(idle, isFalse);
        expect(queue.isBusy, isTrue);
      });
    });
  });
}

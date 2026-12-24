import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/spoken_roster/roster_voice.dart';
import 'package:fluxer_app/party/spoken_roster/windows_roster_voice.dart';

const MethodChannel _channel = MethodChannel(kPartySpeechChannel);

TestDefaultBinaryMessenger get _messenger =>
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

/// Answers the voice's calls as the runner would and records them.
List<MethodCall> _runner({Future<Object?> Function()? onSpeak}) {
  final List<MethodCall> calls = <MethodCall>[];
  _messenger.setMockMethodCallHandler(_channel, (MethodCall call) async {
    calls.add(call);
    if (call.method == 'speak') {
      return onSpeak == null ? true : await onSpeak();
    }
    return null;
  });
  return calls;
}

void _ended(int id) => unawaited(
  _messenger.handlePlatformMessage(
    kPartySpeechChannel,
    const StandardMethodCodec().encodeMethodCall(
      MethodCall('onSpeechEnded', <String, Object?>{'id': id}),
    ),
    (ByteData? _) {},
  ),
);

int _idOf(MethodCall call) =>
    (call.arguments as Map<Object?, Object?>)['id']! as int;

/// Starts a sentence and collects how it ends.
List<RosterVoiceOutcome> _say(
  RosterVoice voice, {
  String text = 'Ada joined',
  double rate = 1,
  double volume = 1,
}) {
  final List<RosterVoiceOutcome> outcomes = <RosterVoiceOutcome>[];
  unawaited(
    voice
        .say(text, rate: rate, volume: volume, language: 'de')
        .then(outcomes.add),
  );
  return outcomes;
}

void _run(void Function(FakeAsync async) body) => fakeAsync((FakeAsync async) {
  body(async);
  async.flushMicrotasks();
  expect(async.pendingTimers, isEmpty);
});

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() {
    _messenger.setMockMethodCallHandler(_channel, null);
    _channel.setMethodCallHandler(null);
  });

  test('sapiRate', () {
    <double, int>{
      0: -10,
      0.1: -10,
      1 / 3: -10,
      0.5: -6,
      1: 0,
      1.5: 4,
      2: 6,
      3: 10,
      50: 10,
    }.forEach((double rate, int expected) => expect(sapiRate(rate), expected));
  });

  test('sends the text, rate and volume, and ends with the runner', () {
    _run((FakeAsync async) {
      final List<MethodCall> calls = _runner();
      final WindowsRosterVoice voice = WindowsRosterVoice();
      expect(calls, isEmpty);
      final List<RosterVoiceOutcome> outcomes = _say(
        voice,
        rate: 2,
        volume: 0.4,
      );
      async.flushMicrotasks();
      expect(calls.single.method, 'speak');
      final int id = _idOf(calls.single);
      expect(calls.single.arguments, <String, Object?>{
        'id': id,
        'text': 'Ada joined',
        'rate': 6,
        'volume': 40,
      });
      expect(outcomes, isEmpty);
      _ended(id);
      async.flushMicrotasks();
      expect(outcomes, <RosterVoiceOutcome>[RosterVoiceOutcome.finished]);
      expect(calls, hasLength(1));
    });
  });

  test('a newer sentence ends the older, whose late end is ignored', () {
    _run((FakeAsync async) {
      final List<MethodCall> calls = _runner();
      final WindowsRosterVoice voice = WindowsRosterVoice();
      final List<RosterVoiceOutcome> first = _say(voice);
      async.flushMicrotasks();
      final List<RosterVoiceOutcome> second = _say(voice, text: 'Sam left');
      async.flushMicrotasks();
      expect(first, <RosterVoiceOutcome>[RosterVoiceOutcome.stopped]);
      _ended(_idOf(calls.first));
      async.flushMicrotasks();
      expect(second, isEmpty);
      _ended(_idOf(calls.last));
      async.flushMicrotasks();
      expect(second, <RosterVoiceOutcome>[RosterVoiceOutcome.finished]);
    });
  });

  test('stop ends the sentence; with nothing said it sends nothing', () {
    _run((FakeAsync async) {
      final List<MethodCall> calls = _runner();
      final WindowsRosterVoice voice = WindowsRosterVoice();
      unawaited(voice.stop());
      async.flushMicrotasks();
      expect(calls, isEmpty);
      final List<RosterVoiceOutcome> outcomes = _say(voice);
      async.flushMicrotasks();
      unawaited(voice.stop());
      async.flushMicrotasks();
      expect(outcomes, <RosterVoiceOutcome>[RosterVoiceOutcome.stopped]);
      expect(calls.last.method, 'stop');
    });
  });

  test('stopped while the voice still loads, it is told to stop again', () {
    _run((FakeAsync async) {
      final Completer<Object?> loading = Completer<Object?>();
      final List<MethodCall> calls = _runner(onSpeak: () => loading.future);
      final WindowsRosterVoice voice = WindowsRosterVoice();
      final List<RosterVoiceOutcome> outcomes = _say(voice);
      async.flushMicrotasks();
      unawaited(voice.stop());
      async.flushMicrotasks();
      expect(outcomes, <RosterVoiceOutcome>[RosterVoiceOutcome.stopped]);
      loading.complete(true);
      async.flushMicrotasks();
      expect(calls.map((MethodCall c) => c.method), <String>[
        'speak',
        'stop',
        'stop',
      ]);
    });
  });

  test('a runner that never reports the end is given up on', () {
    _run((FakeAsync async) {
      final List<MethodCall> calls = _runner();
      final List<RosterVoiceOutcome> outcomes = _say(WindowsRosterVoice());
      // 10 characters: 10 s and 10 times 250 ms.
      async.elapse(const Duration(milliseconds: 12499));
      expect(outcomes, isEmpty);
      async.elapse(const Duration(milliseconds: 1));
      expect(outcomes, <RosterVoiceOutcome>[RosterVoiceOutcome.failed]);
      expect(calls.last.method, 'stop');
    });
  });

  test('a refusal or an error means no voice', () {
    _run((FakeAsync async) {
      final WindowsRosterVoice voice = WindowsRosterVoice();
      _runner(onSpeak: () async => false);
      final List<RosterVoiceOutcome> refused = _say(voice);
      async.flushMicrotasks();
      expect(refused, <RosterVoiceOutcome>[RosterVoiceOutcome.unavailable]);
      _runner(onSpeak: () async => throw PlatformException(code: 'com'));
      final List<RosterVoiceOutcome> error = _say(voice);
      async.flushMicrotasks();
      expect(error, <RosterVoiceOutcome>[RosterVoiceOutcome.unavailable]);
    });
  });

  test('a runner without the channel means no voice', () async {
    expect(
      await WindowsRosterVoice().say('Ada joined', rate: 1, volume: 1),
      RosterVoiceOutcome.unavailable,
    );
  });

  test('dispose ends the sentence and the voice for good', () {
    _run((FakeAsync async) {
      final List<MethodCall> calls = _runner();
      final WindowsRosterVoice voice = WindowsRosterVoice();
      final List<RosterVoiceOutcome> outcomes = _say(voice);
      async.flushMicrotasks();
      unawaited(voice.dispose());
      async.flushMicrotasks();
      expect(outcomes, <RosterVoiceOutcome>[RosterVoiceOutcome.stopped]);
      expect(async.pendingTimers, isEmpty);
      expect(calls.last.method, 'stop');
      final int sent = calls.length;
      final List<RosterVoiceOutcome> after = _say(voice);
      async.flushMicrotasks();
      expect(after, <RosterVoiceOutcome>[RosterVoiceOutcome.stopped]);
      expect(calls, hasLength(sent));
    });
  });
}

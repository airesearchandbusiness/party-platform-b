import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/spoken_roster/roster_voice.dart';
import 'package:fluxer_app/party/spoken_roster/speak_roster_voice.dart';
import 'package:speak/speak.dart';

typedef _Call = ({String text, double rate, double volume, String? language});

class _Engine {
  _Engine(this.answer);

  Future<SpeakOutcome> Function(_Call call) answer;
  final List<_Call> calls = <_Call>[];
  int created = 0;
  int stops = 0;
  int disposals = 0;
  int restores = 0;

  late final SpeakRosterVoice voice = SpeakRosterVoice(
    createEngine: () {
      created++;
      return (
        speak:
            (
              String text, {
              required double rate,
              required double volume,
              required String? language,
            }) {
              final _Call call = (
                text: text,
                rate: rate,
                volume: volume,
                language: language,
              );
              calls.add(call);
              return answer(call);
            },
        stop: () async => stops++,
        dispose: () async => disposals++,
      );
    },
    restoreAudioSession: () async => restores++,
  );

  Future<RosterVoiceOutcome> say({
    double rate = 1,
    double volume = 1,
    String? language = 'de-DE',
  }) => voice.say('Ada joined', rate: rate, volume: volume, language: language);
}

Future<SpeakOutcome> _completed(_Call _) async => SpeakOutcome.completed;

void main() {
  test('no engine before something is said, then one', () async {
    final _Engine engine = _Engine(_completed);
    await engine.voice.stop();
    expect(engine.created, 0);
    await engine.say();
    await engine.say();
    expect(engine.created, 1);
    expect(engine.restores, 0);
  });

  test('passes the volume, the language and a rate in range', () async {
    final _Engine engine = _Engine(_completed);
    expect(await engine.say(rate: 9, volume: 0.3), RosterVoiceOutcome.finished);
    expect(engine.calls.single, (
      text: 'Ada joined',
      rate: 2.0,
      volume: 0.3,
      language: 'de-DE',
    ));
  });

  test('a missing language is tried once more without one', () async {
    final _Engine engine = _Engine((_Call call) async {
      if (call.language != null) {
        throw const SpeakException(SpeakError.languageUnavailable);
      }
      return SpeakOutcome.completed;
    });
    expect(await engine.say(), RosterVoiceOutcome.finished);
    expect(engine.calls.map((_Call c) => c.language), <String?>['de-DE', null]);
  });

  test('no second try after a stop', () async {
    final Completer<SpeakOutcome> pending = Completer<SpeakOutcome>();
    final _Engine engine = _Engine((_) => pending.future);
    final Future<RosterVoiceOutcome> outcome = engine.say();
    await engine.voice.stop();
    pending.completeError(const SpeakException(SpeakError.languageUnavailable));
    expect(await outcome, RosterVoiceOutcome.stopped);
    expect(engine.calls, hasLength(1));
    expect(engine.stops, 1);
  });

  test('a newer sentence makes the older one stopped', () async {
    final Completer<SpeakOutcome> first = Completer<SpeakOutcome>();
    final _Engine engine = _Engine((_) => first.future);
    final Future<RosterVoiceOutcome> older = engine.say();
    engine.answer = _completed;
    expect(await engine.say(), RosterVoiceOutcome.finished);
    first.complete(SpeakOutcome.completed);
    expect(await older, RosterVoiceOutcome.stopped);
  });

  test('how the engine ends decides the outcome', () async {
    Future<RosterVoiceOutcome> of(Future<SpeakOutcome> Function() answer) =>
        _Engine((_) => answer()).say(language: null);
    expect(
      await of(() async => SpeakOutcome.interrupted),
      RosterVoiceOutcome.stopped,
    );
    for (final SpeakOutcome said in <SpeakOutcome>[
      SpeakOutcome.blocked,
      SpeakOutcome.expired,
    ]) {
      expect(await of(() async => said), RosterVoiceOutcome.failed);
    }
    for (final SpeakError error in SpeakError.values) {
      expect(
        await of(() async => throw SpeakException(error)),
        error == SpeakError.engineUnavailable ||
                error == SpeakError.voiceUnavailable
            ? RosterVoiceOutcome.unavailable
            : RosterVoiceOutcome.failed,
        reason: error.name,
      );
    }
    expect(
      await of(() async => throw UnsupportedError('linux')),
      RosterVoiceOutcome.unavailable,
    );
    expect(
      await of(() async => throw StateError('broken')),
      RosterVoiceOutcome.failed,
    );
  });

  test('gives the audio session back on macOS', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final _Engine engine = _Engine(_completed);
    await engine.say();
    expect(engine.restores, 1);
  });

  test('dispose lets go of the engine and says nothing more', () async {
    final _Engine engine = _Engine(_completed);
    await engine.say();
    await engine.voice.dispose();
    expect(engine.disposals, 1);
    expect(await engine.say(), RosterVoiceOutcome.stopped);
    expect(engine.calls, hasLength(1));
  });
}

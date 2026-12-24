import 'dart:async';

import 'package:fluxer_app/features/voice/tts/fluxer_tts_provider.dart';
import 'package:fluxer_app/party/spoken_roster/roster_voice.dart';

typedef FakeRosterCall = ({
  String text,
  double rate,
  double volume,
  String? language,
});

/// A voice that says nothing and ends when the test says so.
class FakeRosterVoice implements RosterVoice {
  final List<FakeRosterCall> calls = <FakeRosterCall>[];
  int stops = 0;
  Completer<RosterVoiceOutcome>? _open;

  List<String> get texts => <String>[
    for (final FakeRosterCall call in calls) call.text,
  ];

  /// Ends the sentence being said, if any.
  void finish([RosterVoiceOutcome outcome = RosterVoiceOutcome.finished]) {
    final Completer<RosterVoiceOutcome>? open = _open;
    _open = null;
    open?.complete(outcome);
  }

  @override
  Future<RosterVoiceOutcome> say(
    String text, {
    required double rate,
    required double volume,
    String? language,
  }) {
    finish(RosterVoiceOutcome.stopped);
    calls.add((text: text, rate: rate, volume: volume, language: language));
    return (_open = Completer<RosterVoiceOutcome>()).future;
  }

  @override
  Future<void> stop() async {
    stops++;
    finish(RosterVoiceOutcome.stopped);
  }

  @override
  Future<void> dispose() async => finish(RosterVoiceOutcome.stopped);
}

/// Message reading as the test sets it.
class FakeTtsService extends FluxerTtsService {
  @override
  FluxerTtsSpeakingState build() => const FluxerTtsSpeakingState();

  void show({required bool isSpeaking}) =>
      state = FluxerTtsSpeakingState(isSpeaking: isSpeaking);
}

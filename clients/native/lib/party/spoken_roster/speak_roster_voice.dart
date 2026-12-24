import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/audio/app_audio_session_restore.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/tts/tts_rate_utils.dart';
import 'package:fluxer_app/party/spoken_roster/roster_voice.dart';
import 'package:speak/speak.dart';

/// Says one text, cutting off the one before it. Throws a [SpeakException]
/// when the engine fails.
typedef RosterSpeakCall =
    Future<SpeakOutcome> Function(
      String text, {
      required double rate,
      required double volume,
      required String? language,
    });

/// The three things this voice asks of `package:speak`.
typedef RosterSpeakEngine = ({
  RosterSpeakCall speak,
  Future<void> Function() stop,
  Future<void> Function() dispose,
});

RosterSpeakEngine _createSpeakEngine() {
  final Speak speak = Speak(
    // Mixed with the call and the game: nothing is ducked or paused.
    audio: const SpeakAudio(
      otherAudio: OtherAudio.mix,
      linger: Duration.zero,
      duringCalls: SpeakDuringCalls.speak,
    ),
  );
  return (
    speak:
        (
          String text, {
          required double rate,
          required double volume,
          required String? language,
        }) => speak(
          text,
          rate: rate,
          volume: volume,
          language: language,
          queue: SpeakQueue.interrupt,
        ),
    stop: speak.stop,
    dispose: speak.dispose,
  );
}

/// The macOS and Android voice: the system's text-to-speech through its own
/// `Speak`, apart from the one that reads messages. The engine is created
/// when something is first said.
class SpeakRosterVoice implements RosterVoice {
  SpeakRosterVoice({
    @visibleForTesting RosterSpeakEngine Function()? createEngine,
    @visibleForTesting Future<void> Function()? restoreAudioSession,
  }) : _createEngine = createEngine ?? _createSpeakEngine,
       _restoreAudioSession =
           restoreAudioSession ?? restorePreferredAppAudioSession;

  final RosterSpeakEngine Function() _createEngine;
  final Future<void> Function() _restoreAudioSession;
  RosterSpeakEngine? _engine;
  bool _disposed = false;

  /// The number of the newest [say].
  int _newest = 0;

  /// The newest [say] that was told to stop.
  int _stopped = 0;

  @override
  Future<RosterVoiceOutcome> say(
    String text, {
    required double rate,
    required double volume,
    String? language,
  }) async {
    if (_disposed) {
      return RosterVoiceOutcome.stopped;
    }
    final int id = ++_newest;
    bool cutOff() => id != _newest || id <= _stopped;
    RosterVoiceOutcome outcome;
    try {
      final RosterSpeakEngine engine = _engine ??= _createEngine();
      Future<SpeakOutcome> speak(String? inLanguage) => engine.speak(
        text,
        rate: clampTtsRate(rate),
        volume: volume.clamp(0.0, 1.0),
        language: inLanguage,
      );
      SpeakOutcome said;
      try {
        said = await speak(language);
      } on SpeakException catch (error) {
        if (language == null ||
            error.error != SpeakError.languageUnavailable ||
            cutOff()) {
          rethrow;
        }
        // No voice for the language: the system's own choice is better than
        // silence.
        said = await speak(null);
      }
      outcome = switch (said) {
        SpeakOutcome.completed => RosterVoiceOutcome.finished,
        SpeakOutcome.interrupted => RosterVoiceOutcome.stopped,
        SpeakOutcome.blocked ||
        SpeakOutcome.expired => RosterVoiceOutcome.failed,
      };
    } on SpeakException catch (error) {
      outcome = switch (error.error) {
        SpeakError.engineUnavailable ||
        SpeakError.voiceUnavailable => RosterVoiceOutcome.unavailable,
        SpeakError.languageUnavailable ||
        SpeakError.notAllowed ||
        SpeakError.timeout ||
        SpeakError.synthesisFailed => RosterVoiceOutcome.failed,
      };
    } on Object catch (error) {
      talker.debug('[Party][SpokenRoster] Speech failed: ${error.runtimeType}');
      outcome = error is UnsupportedError
          ? RosterVoiceOutcome.unavailable
          : RosterVoiceOutcome.failed;
    }
    if (id == _newest && defaultTargetPlatform == TargetPlatform.macOS) {
      // As message reading does: give the audio session back to whatever
      // Party was playing.
      unawaited(_quietly(_restoreAudioSession));
    }
    return cutOff() ? RosterVoiceOutcome.stopped : outcome;
  }

  @override
  Future<void> stop() async {
    _stopped = _newest;
    final RosterSpeakEngine? engine = _engine;
    if (engine != null) {
      await _quietly(engine.stop);
    }
  }

  @override
  Future<void> dispose() async {
    _disposed = true;
    _stopped = _newest;
    final RosterSpeakEngine? engine = _engine;
    _engine = null;
    if (engine != null) {
      await _quietly(engine.dispose);
    }
  }

  static Future<void> _quietly(Future<void> Function() action) async {
    try {
      await action();
    } on Object catch (error) {
      talker.debug('[Party][SpokenRoster] Speech call failed: $error');
    }
  }
}

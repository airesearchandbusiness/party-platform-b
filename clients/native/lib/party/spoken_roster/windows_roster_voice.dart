import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/spoken_roster/roster_voice.dart';

/// The channel the Windows runner's `PartySpeech` class serves
/// (windows/runner/party_speech.cpp).
const String kPartySpeechChannel = 'party/speech';

/// [multiplier] (1 is normal speed) on the scale of the Windows speech API,
/// where 10 is three times as fast and -10 a third as fast.
int sapiRate(double multiplier) => multiplier <= 0
    ? -10
    : (10 * math.log(multiplier) / math.log(3)).round().clamp(-10, 10);

/// How long the runner may take to say it has finished [text] before the
/// voice is presumed stuck: generous even at the slowest speed.
Duration windowsSpeechTimeout(String text) =>
    Duration(seconds: 10, milliseconds: 250 * text.length);

class _Utterance {
  _Utterance(this.id);

  final int id;
  final Completer<RosterVoiceOutcome> done = Completer<RosterVoiceOutcome>();
  Timer? watchdog;
}

/// The Windows voice: the speech API built into Windows (SAPI), reached
/// through the runner, because `package:speak` does not support Windows.
///
/// It speaks with the voice and to the output device chosen in Windows, so
/// the `language` of [say] is ignored.
class WindowsRosterVoice implements RosterVoice {
  WindowsRosterVoice({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel(kPartySpeechChannel);

  final MethodChannel _channel;
  _Utterance? _current;
  int _lastId = 0;
  bool _listening = false;
  bool _loggedUnavailable = false;
  bool _disposed = false;

  @override
  Future<RosterVoiceOutcome> say(
    String text, {
    required double rate,
    required double volume,
    String? language,
  }) {
    if (_disposed) {
      return Future<RosterVoiceOutcome>.value(RosterVoiceOutcome.stopped);
    }
    _finish(_current, RosterVoiceOutcome.stopped);
    if (!_listening) {
      _listening = true;
      _channel.setMethodCallHandler(_handleCall);
    }
    final _Utterance utterance = _Utterance(++_lastId);
    _current = utterance;
    utterance.watchdog = Timer(windowsSpeechTimeout(text), () {
      _finish(utterance, RosterVoiceOutcome.failed);
      unawaited(_sendStop());
    });
    unawaited(
      _start(utterance, <String, Object?>{
        'id': utterance.id,
        'text': text,
        'rate': sapiRate(rate),
        'volume': (volume * 100).round().clamp(0, 100),
      }),
    );
    return utterance.done.future;
  }

  Future<void> _start(
    _Utterance utterance,
    Map<String, Object?> arguments,
  ) async {
    bool started = false;
    Object? problem;
    try {
      started = await _channel.invokeMethod<bool>('speak', arguments) ?? false;
    } on MissingPluginException catch (error) {
      problem = error;
    } on PlatformException catch (error) {
      problem = error.code;
    } on Object catch (error) {
      problem = error.runtimeType;
    }
    if (!started) {
      if (!utterance.done.isCompleted && !_loggedUnavailable) {
        _loggedUnavailable = true;
        talker.debug(
          '[Party][SpokenRoster] No Windows voice: ${problem ?? 'refused'}',
        );
      }
      _finish(utterance, RosterVoiceOutcome.unavailable);
      return;
    }
    if (utterance.done.isCompleted && _current == null) {
      // Stopped while the voice was still loading; the first stop may have
      // come too early to cut anything.
      await _sendStop();
    }
  }

  Future<void> _handleCall(MethodCall call) async {
    if (call.method != 'onSpeechEnded') {
      return;
    }
    final Object? arguments = call.arguments;
    final Object? id = arguments is Map<Object?, Object?>
        ? arguments['id']
        : null;
    // A late callback for something already cut off has an older id.
    if (_current case final _Utterance utterance when utterance.id == id) {
      _finish(utterance, RosterVoiceOutcome.finished);
    }
  }

  void _finish(_Utterance? utterance, RosterVoiceOutcome outcome) {
    if (utterance == null || utterance.done.isCompleted) {
      return;
    }
    utterance.watchdog?.cancel();
    if (identical(_current, utterance)) {
      _current = null;
    }
    utterance.done.complete(outcome);
  }

  Future<void> _sendStop() async {
    try {
      await _channel.invokeMethod<void>('stop');
    } on Object catch (error) {
      talker.debug(
        '[Party][SpokenRoster] Windows voice did not stop: '
        '${error.runtimeType}',
      );
    }
  }

  @override
  Future<void> stop() async {
    if (_current == null) {
      return;
    }
    _finish(_current, RosterVoiceOutcome.stopped);
    await _sendStop();
  }

  @override
  Future<void> dispose() async {
    if (_disposed) {
      return;
    }
    _disposed = true;
    if (_listening) {
      _channel.setMethodCallHandler(null);
    }
    await stop();
  }
}

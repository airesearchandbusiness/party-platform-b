import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:fluxer_app/core/audio/app_audio_session_restore.dart';
import 'package:fluxer_app/core/audio/chat_attachment/chat_attachment_audio_session.dart';
import 'package:fluxer_app/features/voice/tts/tts_rate_utils.dart';
import 'package:fluxer_app/features/voice/tts/tts_text_formatter.dart';
import 'package:fluxer_voice/fluxer_voice.dart';
import 'package:speak/speak.dart';

class FluxerTtsSpeakingTarget {
  const FluxerTtsSpeakingTarget({
    required this.messageId,
    required this.channelId,
  });

  final String messageId;
  final String channelId;
}

typedef FluxerTtsSpeakingChanged =
    void Function({required bool isSpeaking, FluxerTtsSpeakingTarget? target});

const SpeakAudio _kFluxerTtsAudio = SpeakAudio(
  otherAudio: OtherAudio.mix,
  linger: Duration.zero,
  duringCalls: SpeakDuringCalls.speak,
);

/// Party: how many messages may wait behind the one being read. In a burst the
/// oldest waiting ones are dropped, so speech never falls far behind the chat.
const int kFluxerTtsMaxWaiting = 3;

typedef _Utterance = ({
  String text,
  double? rate,
  String? locale,
  FluxerTtsSpeakingTarget? target,
  void Function()? onEnd,
  void Function()? onError,
});

class FluxerTts {
  FluxerTts({
    @visibleForTesting Speak? engine,
    @visibleForTesting bool Function()? isBlockedByCall,
  }) : _isBlockedByCall = isBlockedByCall ?? _isIosVoiceCallActive,
       _engine = engine ?? Speak(audio: _kFluxerTtsAudio),
       _supported = engine != null || Speak.isSupported;

  final Speak _engine;

  /// Whether speech must not start because it would take the audio session
  /// from a call (iOS only).
  final bool Function() _isBlockedByCall;
  final bool _supported;
  final List<_Utterance> _waiting = <_Utterance>[];
  int _stoppedGeneration = 0;
  int _clears = 0;
  bool _disposed = false;
  int _generation = 0;
  bool _isSpeaking = false;
  FluxerTtsSpeakingTarget? _currentTarget;
  FluxerTtsSpeakingChanged? onSpeakingChanged;

  bool isSpeakingMessage(String messageId) {
    return _isSpeaking && _currentTarget?.messageId == messageId;
  }

  /// Party: changes whenever waiting speech is cleared, so a message still
  /// being prepared at that moment can tell that it should stay silent.
  int get clears => _clears;

  Future<bool> isSupported() async => !_disposed && _supported;

  /// Says [text]. With [interrupt] it cuts in and drops what is waiting;
  /// without, it waits its turn behind what is being said (Party). At most
  /// [kFluxerTtsMaxWaiting] wait; a dropped one never calls back.
  Future<void> speak({
    required String text,
    double? rate,
    String? locale,
    FluxerTtsSpeakingTarget? target,
    void Function()? onEnd,
    void Function()? onError,
    bool interrupt = true,
  }) async {
    final String trimmed = text.trim();
    if (trimmed.isEmpty || _disposed || !_supported) {
      return;
    }
    if (_isBlockedByCall()) {
      onError?.call();
      return;
    }
    final _Utterance utterance = (
      text: trimmed,
      rate: rate,
      locale: locale,
      target: target,
      onEnd: onEnd,
      onError: onError,
    );
    if (!interrupt && _isSpeaking) {
      _waiting.add(utterance);
      if (_waiting.length > kFluxerTtsMaxWaiting) {
        _waiting.removeAt(0);
      }
      return;
    }
    _waiting.clear();
    await _start(utterance);
  }

  Future<void> _start(_Utterance utterance) async {
    final int generation = ++_generation;
    if (_isSpeaking) {
      _currentTarget = null;
      _setSpeaking(false);
    }
    _currentTarget = utterance.target;
    _setSpeaking(true);
    bool failed = false;
    try {
      final SpeakOutcome outcome = await _say(
        truncateTtsText(utterance.text),
        rate: clampTtsRate(utterance.rate ?? kDefaultTtsRate),
        language: _normalizeLocale(utterance.locale),
        queue: SpeakQueue.interrupt,
      );
      failed = outcome == SpeakOutcome.blocked;
      if (outcome == SpeakOutcome.interrupted &&
          generation == _generation &&
          generation != _stoppedGeneration) {
        // The system took the audio (a phone call, an alarm): what was
        // waiting must not talk over it.
        _waiting.clear();
      }
    } on Object {
      failed = true;
    }
    _completeSpeech(
      generation,
      error: failed,
      onEnd: utterance.onEnd,
      onError: utterance.onError,
    );
  }

  Future<void> speakMessage({
    required String messageId,
    required String channelId,
    required String content,
    double? rate,
    String? locale,
  }) async {
    if (isSpeakingMessage(messageId)) {
      await stop();
      return;
    }
    if (content.trim().isEmpty) {
      return;
    }
    await speak(
      text: content,
      rate: rate,
      locale: locale,
      target: FluxerTtsSpeakingTarget(
        messageId: messageId,
        channelId: channelId,
      ),
    );
  }

  /// Stops speaking and drops everything waiting.
  Future<void> stop() async {
    clearWaiting();
    await _cutCurrent();
  }

  /// Party: drops everything waiting; what is being said is finished.
  void clearWaiting() {
    _clears++;
    _waiting.clear();
  }

  /// Party: drops the speech [matches] picks, waiting or being said, and
  /// goes on with the rest.
  Future<void> dropWhere(
    bool Function(FluxerTtsSpeakingTarget target) matches,
  ) async {
    bool dropped(FluxerTtsSpeakingTarget? target) =>
        target != null && matches(target);
    _waiting.removeWhere((_Utterance waiting) => dropped(waiting.target));
    if (_isSpeaking && dropped(_currentTarget)) {
      await _cutCurrent();
    }
  }

  Future<void> _cutCurrent() async {
    if (_disposed || !_supported) {
      return;
    }
    _stoppedGeneration = _generation;
    try {
      await _engine.stop();
    } on Object {
      return;
    }
  }

  Future<void> dispose() async {
    if (_disposed) {
      return;
    }
    onSpeakingChanged = null;
    clearWaiting();
    _disposed = true;
    try {
      await _engine.dispose();
    } on Object {
      return;
    }
  }

  Future<SpeakOutcome> _say(
    String text, {
    required double rate,
    required String? language,
    required SpeakQueue queue,
  }) async {
    try {
      return await _engine(text, rate: rate, language: language, queue: queue);
    } on SpeakException catch (error) {
      if (language == null || error.error != SpeakError.languageUnavailable) {
        rethrow;
      }
      return await _engine(text, rate: rate, queue: queue);
    }
  }

  String? _normalizeLocale(String? locale) {
    final String? normalized = locale?.replaceAll('_', '-');
    if (normalized == null || normalized.isEmpty) {
      return null;
    }
    return normalized;
  }

  static bool _isIosVoiceCallActive() {
    return Platform.isIOS &&
        (ChatAttachmentAudioSession.instance.isVoiceCallActive ||
            FluxerVoiceAudioSession.instance.isActive);
  }

  void _setSpeaking(bool value) {
    if (_isSpeaking == value) {
      return;
    }
    _isSpeaking = value;
    onSpeakingChanged?.call(isSpeaking: value, target: _currentTarget);
  }

  void _completeSpeech(
    int generation, {
    required bool error,
    void Function()? onEnd,
    void Function()? onError,
  }) {
    if (generation == _generation) {
      _currentTarget = null;
      _setSpeaking(false);
      if (_waiting.isNotEmpty && _isBlockedByCall()) {
        // A call began after these were queued.
        _waiting.clear();
      }
      if (generation == _generation && _waiting.isNotEmpty) {
        unawaited(_start(_waiting.removeAt(0)));
      } else if (Platform.isIOS || Platform.isMacOS) {
        unawaited(Future<void>(restorePreferredAppAudioSession));
      }
    }
    if (error) {
      onError?.call();
      return;
    }
    onEnd?.call();
  }
}

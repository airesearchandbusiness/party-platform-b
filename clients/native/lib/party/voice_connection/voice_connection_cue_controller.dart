// Plays one "voice lost" cue when a call stays dropped for
// kVoiceLossCueDelay, and one "voice back" cue when that call returns.
//
// Both clips are feedback-lane clips under their own sound type
// (kSoundTypeVoiceConnection), so they are not blocked while deafened and are
// never dropped by the presence lane. A short blip (under the delay) and an
// SDK resume never sound: the player's attention is spent only on a drop they
// can hear. Registered in lib/party/bindings/party_shell_bindings.dart.

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_sfx_playback.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';

/// How long a call must stay dropped before the loss cue plays.
const Duration kVoiceLossCueDelay = Duration(milliseconds: 1500);

/// Keeps the loss/back cue logic alive for the signed-in shell.
final NotifierProvider<VoiceConnectionCueController, void>
voiceConnectionCueControllerProvider =
    NotifierProvider<VoiceConnectionCueController, void>(
      VoiceConnectionCueController.new,
    );

/// Whether the loss cue has played for the current drop.
///
/// A plain holder with no provider dependencies, so VoiceSession can read it
/// while leaving: the cue controller depends on VoiceSession, and reading the
/// controller from VoiceSession would be a circular dependency.
class VoiceLossCueLedger {
  /// True from the moment the loss cue plays until the call is back or a new
  /// call starts. VoiceSession reads it when leaving so the player hears one
  /// loss cue per drop, not a loss cue and then a disconnect sound.
  bool lossCuePlayedForCurrentDrop = false;
}

/// The ledger shared by [VoiceConnectionCueController] and VoiceSession.
final Provider<VoiceLossCueLedger> voiceLossCueLedgerProvider =
    Provider<VoiceLossCueLedger>((Ref ref) => VoiceLossCueLedger());

class VoiceConnectionCueController extends Notifier<void> {
  Timer? _lossTimer;
  VoiceConnectionPhase _phase = VoiceConnectionPhase.idle;

  VoiceLossCueLedger get _ledger => ref.read(voiceLossCueLedgerProvider);

  bool get _lossCuePlayed => _ledger.lossCuePlayedForCurrentDrop;

  set _lossCuePlayed(bool value) => _ledger.lossCuePlayedForCurrentDrop = value;

  /// See [VoiceLossCueLedger.lossCuePlayedForCurrentDrop].
  // ignore: riverpod_lint/avoid_public_notifier_properties -- a synchronous query for tests and wave-2 surfaces; exposing it as state would rebuild the shell listeners on every drop.
  bool get lossCuePlayedForCurrentDrop => _lossCuePlayed;

  @override
  void build() {
    ref.onDispose(_cancelLossTimer);
    try {
      ref.listen<VoiceConnectionPhase>(
        voiceConnectionPhaseProvider,
        (VoiceConnectionPhase? _, VoiceConnectionPhase next) =>
            _onPhaseChanged(next),
        fireImmediately: true,
      );
    } on Object catch (e, st) {
      talker.error('[Party][Voice] Connection cues unavailable: $e', e, st);
    }
  }

  void _onPhaseChanged(VoiceConnectionPhase next) {
    final VoiceConnectionPhase previous = _phase;
    _phase = next;
    if (_isOutOfCall(previous) && !_isOutOfCall(next)) {
      // A new call: whatever happened to the last one is over.
      _lossCuePlayed = false;
    }
    switch (next) {
      case VoiceConnectionPhase.reconnecting:
      case VoiceConnectionPhase.recovering:
        if (!_lossCuePlayed) {
          _lossTimer ??= Timer(kVoiceLossCueDelay, _onLossConfirmed);
        }
      case VoiceConnectionPhase.connected:
        _cancelLossTimer();
        if (_lossCuePlayed) {
          _lossCuePlayed = false;
          _play(FluxerSfxClip.voiceReconnected);
        }
      case VoiceConnectionPhase.resuming:
      case VoiceConnectionPhase.connecting:
      case VoiceConnectionPhase.idle:
      case VoiceConnectionPhase.failed:
        // Leaving or failing after a loss cue plays nothing more; the flag
        // stays set so a late leave does not add a disconnect sound.
        _cancelLossTimer();
    }
  }

  static bool _isOutOfCall(VoiceConnectionPhase phase) =>
      phase == VoiceConnectionPhase.idle ||
      phase == VoiceConnectionPhase.failed;

  void _onLossConfirmed() {
    _lossTimer = null;
    if (!ref.mounted || !_phase.isRestoring || _lossCuePlayed) {
      return;
    }
    _lossCuePlayed = true;
    _play(FluxerSfxClip.voiceConnectionLost);
  }

  void _play(FluxerSfxClip clip) {
    unawaited(
      playFluxerSoundEffect(
        prefs: ref.read(soundPreferencesProvider),
        sfx: ref.read(fluxerSfxProvider),
        clip: clip,
      ).catchError((Object e, StackTrace st) {
        talker.error('[Party][Voice] Connection cue failed: $e', e, st);
      }),
    );
  }

  void _cancelLossTimer() {
    _lossTimer?.cancel();
    _lossTimer = null;
  }
}

import 'dart:async';

import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';

/// Applies the current share settings once. Returns false when there was
/// nothing to apply them to.
typedef ShareSettingsPass = Future<bool> Function({required bool republish});

/// The settings a screen share was last sent with, to tell a change that
/// still has to reach the stream from one that already did.
typedef ShareSettingsSnapshot = ({
  (StreamingMode, ScreenshareResolution, int, int?) quality,
  (ScreenShareCodecPreference, bool, bool) codec,
});

ShareSettingsSnapshot shareSettingsSnapshot(VoiceSettingsState settings) => (
  quality: (
    settings.streamingMode,
    settings.screenshareResolution,
    settings.videoFrameRate,
    settings.screenShareBitrate,
  ),
  codec: (
    settings.preferredScreenShareCodec,
    settings.screenShareAv1OptIn,
    settings.screenShareHevcOptIn,
  ),
);

/// Runs live share changes one at a time.
///
/// Applying a change can take the stream down and up again. Two at once lose
/// changes or finish in the wrong order. So a request made while one runs
/// waits, and however many wait, one more pass follows, with the newest.
class ShareSettingsQueue {
  Completer<void>? _quiet;
  ShareSettingsPass? _pending;
  bool _pendingRepublish = false;

  /// Whether a pass is running.
  bool get isBusy => _quiet != null;

  /// Runs [apply] now, or after the running pass.
  ///
  /// Completes when the queue is quiet. Throws only to the caller that
  /// started the run, and only when a pass failed and no later pass applied.
  Future<void> request({
    required bool republish,
    required ShareSettingsPass apply,
  }) {
    final Completer<void>? running = _quiet;
    if (running == null) {
      return _run(republish: republish, apply: apply);
    }
    _pending = apply;
    _pendingRepublish = _pendingRepublish || republish;
    return running.future;
  }

  /// Drops the pass that waits. The running one goes on.
  void cancelPending() {
    _pending = null;
    _pendingRepublish = false;
  }

  /// Waits up to [timeout] for the queue to be quiet. False on timeout.
  Future<bool> whenIdle(Duration timeout) async {
    final Completer<void>? running = _quiet;
    if (running == null) {
      return true;
    }
    return await running.future
        .then<bool>((_) => true)
        .timeout(timeout, onTimeout: () => false);
  }

  Future<void> _run({
    required bool republish,
    required ShareSettingsPass apply,
  }) async {
    final Completer<void> quiet = _quiet = Completer<void>();
    ShareSettingsPass? pass = apply;
    bool passRepublishes = republish;
    ({Object error, StackTrace stackTrace})? failure;
    while (pass != null) {
      bool failed = false;
      try {
        if (await pass(republish: passRepublishes)) {
          failure = null;
        }
      } on Object catch (error, stackTrace) {
        failure = (error: error, stackTrace: stackTrace);
        failed = true;
      }
      pass = _pending;
      // A republish that failed is still owed.
      passRepublishes = _pendingRepublish || (failed && passRepublishes);
      cancelPending();
    }
    _quiet = null;
    quiet.complete();
    if (failure != null) {
      Error.throwWithStackTrace(failure.error, failure.stackTrace);
    }
  }
}

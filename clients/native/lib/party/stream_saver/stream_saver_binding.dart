import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/utils/media/voice_video_claims.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/background/hidden_budget_provider.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_keep.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_policy.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_settings.dart';
import 'package:fluxer_app/party/window/always_on_top.dart';

/// Creates the pause and resume timers. Tests replace it to count them.
typedef StreamSaverTimerFactory =
    Timer Function(Duration duration, void Function() callback);

final Provider<StreamSaverTimerFactory> streamSaverTimerFactoryProvider =
    Provider<StreamSaverTimerFactory>(
      (Ref ref) => Timer.new,
      name: 'partyStreamSaverTimerFactory',
    );

/// Applies the pause. [VoiceVideoClaims] stays the single owner of which
/// video is wanted, for LiveKit and peer-to-peer calls alike.
typedef StreamSaverSuspend =
    void Function({required bool suspended, Set<String> keepStreamsOf});

final Provider<StreamSaverSuspend> streamSaverSuspendProvider =
    Provider<StreamSaverSuspend>(
      (Ref ref) => VoiceVideoClaims.setGameSuspend,
      name: 'partyStreamSaverSuspend',
    );

/// Whether call video is paused because a full-screen game covers Party.
final NotifierProvider<PartyStreamSaverPhaseNotifier, StreamSaverPhase>
partyStreamSaverPhaseProvider =
    NotifierProvider<PartyStreamSaverPhaseNotifier, StreamSaverPhase>(
      PartyStreamSaverPhaseNotifier.new,
      name: 'partyStreamSaverPhase',
    );

/// Runs [shouldPauseCoveredVideo] over its inputs. A pause starts only after
/// the reason held for [kStreamSaverPauseDwell]; it ends at once. Always
/// [StreamSaverPhase.off], listening to nothing, where no full-screen game
/// can be detected (every platform but Windows).
class PartyStreamSaverPhaseNotifier extends Notifier<StreamSaverPhase> {
  Timer? _dwell;
  Timer? _resumeNote;

  @override
  StreamSaverPhase build() {
    ref.onDispose(() {
      _cancelDwell();
      _cancelResumeNote();
    });
    if (ref.watch(osQuietProbeProvider) == null) {
      return StreamSaverPhase.off;
    }
    // Listened, not watched: a rebuild would lose the dwell.
    void changed(Object? previous, Object? next) => _update();
    ref
      ..listen<WindowAttention>(windowAttentionProvider, changed)
      ..listen<(bool, bool)>(
        partyOsQuietProvider.select(
          (OsQuietState s) => (s.fullScreenGame, s.gameCoversParty),
        ),
        changed,
      )
      ..listen<bool>(partySettingProvider(kPauseVideoUnderGame), changed)
      ..listen<bool>(partySettingProvider(kPartyAlwaysOnTop), changed)
      ..listen<bool>(partyHiddenBudgetInVoiceProvider, changed)
      ..listen<bool>(partyHiddenSaverAvailableProvider, changed)
      ..listen<bool>(partyHiddenSaverEnabledProvider, changed);
    if (_shouldPause(alreadyPaused: false)) {
      _armDwell();
    }
    return StreamSaverPhase.off;
  }

  bool _shouldPause({required bool alreadyPaused}) => shouldPauseCoveredVideo(
    settingOn: ref.read(partySettingProvider(kPauseVideoUnderGame)),
    inVoice: ref.read(partyHiddenBudgetInVoiceProvider),
    attention: ref.read(windowAttentionProvider),
    quiet: ref.read(partyOsQuietProvider),
    pinnedOnTop: ref.read(partySettingProvider(kPartyAlwaysOnTop)),
    alreadyPaused: alreadyPaused,
    // The two switches of the minimised saver, not its budget: the budget
    // may not have heard about the same attention change yet.
    hiddenSaverOn:
        ref.read(partyHiddenSaverAvailableProvider) &&
        ref.read(partyHiddenSaverEnabledProvider),
  );

  void _update() {
    if (!ref.mounted) {
      return;
    }
    final bool paused = state == StreamSaverPhase.paused;
    if (_shouldPause(alreadyPaused: paused)) {
      if (!paused) {
        _armDwell();
      }
      return;
    }
    _cancelDwell();
    if (!ref.read(partyHiddenBudgetInVoiceProvider)) {
      _cancelResumeNote();
      state = StreamSaverPhase.off;
      return;
    }
    if (paused) {
      state = StreamSaverPhase.resuming;
      _resumeNote = ref.read(streamSaverTimerFactoryProvider)(
        kStreamSaverResumeNote,
        _onResumeNoteElapsed,
      );
    }
  }

  void _armDwell() {
    _dwell ??= ref.read(streamSaverTimerFactoryProvider)(
      kStreamSaverPauseDwell,
      _onDwellElapsed,
    );
  }

  void _onDwellElapsed() {
    _dwell = null;
    if (!ref.mounted || !_shouldPause(alreadyPaused: false)) {
      return;
    }
    _cancelResumeNote();
    state = StreamSaverPhase.paused;
  }

  void _onResumeNoteElapsed() {
    _resumeNote = null;
    if (ref.mounted && state == StreamSaverPhase.resuming) {
      state = StreamSaverPhase.off;
    }
  }

  void _cancelDwell() {
    _dwell?.cancel();
    _dwell = null;
  }

  void _cancelResumeNote() {
    _resumeNote?.cancel();
    _resumeNote = null;
  }
}

/// Shell binding: pauses call video while [partyStreamSaverPhaseProvider] is
/// [StreamSaverPhase.paused], except the streams in
/// [partyKeepStreamProvider]. Voice and stream sound are never touched. When
/// the shell goes away this is disposed and the pause is lifted, so it can
/// never outlive the signed-in shell.
final Provider<void> partyStreamSaverBindingProvider =
    Provider.autoDispose<void>((Ref ref) {
      try {
        if (ref.read(osQuietProbeProvider) == null) {
          return;
        }
        final StreamSaverSuspend suspend = ref.read(streamSaverSuspendProvider);
        ref.onDispose(() => suspend(suspended: false));
        bool paused = false;
        Set<String> keep = const <String>{};
        void apply() => suspend(suspended: paused, keepStreamsOf: keep);
        ref
          ..listen<Set<String>>(partyKeepStreamProvider, (_, Set<String> next) {
            keep = next;
            apply();
          }, fireImmediately: true)
          ..listen<StreamSaverPhase>(partyStreamSaverPhaseProvider, (
            _,
            StreamSaverPhase next,
          ) {
            paused = next == StreamSaverPhase.paused;
            apply();
          }, fireImmediately: true);
      } on Object catch (error, stackTrace) {
        talker.error(
          '[StreamSaver] binding failed to start',
          error,
          stackTrace,
        );
      }
    }, name: 'partyStreamSaverBinding');

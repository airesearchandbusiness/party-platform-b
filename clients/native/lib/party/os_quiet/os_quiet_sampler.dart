import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/os_quiet/foreground_fullscreen.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_mapping.dart';
import 'package:fluxer_app/party/os_quiet/windows_user_notification_state.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';

/// How often Windows is asked while Party is not the focused window.
const Duration kOsQuietSampleInterval = Duration(seconds: 5);

/// Readings in a row needed to enter, and to leave, a state. One odd
/// reading (an Alt-Tab, a loading screen) changes nothing.
const int kOsQuietHysteresis = 2;

/// How long Party must stay focused before the settled state clears. A
/// glance or a click into Party between rounds (to read a message or to
/// turn Game mode off from its indicator) keeps the game's state, so the
/// click pauses the still-present full-screen source instead of finding
/// Game mode already gone. Only a player who stays in Party this long, most
/// likely because the game has closed, loses it; a game whose Game mode the
/// player paused is kept, so the pause lasts until the game closes.
const Duration kOsQuietFocusGrace = Duration(minutes: 1);

/// One raw reading of the system.
@immutable
class OsQuietSample {
  const OsQuietSample({this.quns, this.foregroundFullScreen = false});

  /// The `SHQueryUserNotificationState` value, or null when unknown.
  final int? quns;

  /// Whether the foreground window covers its monitor and is not Party's.
  final bool foregroundFullScreen;
}

/// Reads the system once. Must be cheap: it runs every
/// [kOsQuietSampleInterval] while a game has focus.
typedef OsQuietProbe = OsQuietSample Function();

/// The Windows probe: the notification state, plus the foreground window
/// check only when the state alone cannot tell (see
/// [qunsNeedsForegroundCheck]).
OsQuietSample readWindowsOsQuietSample() {
  final int? quns = windowsUserNotificationState();
  return OsQuietSample(
    quns: quns,
    foregroundFullScreen:
        qunsNeedsForegroundCheck(quns) && windowsForegroundIsFullScreen(),
  );
}

/// The system probe, or null where there is none (every platform but
/// Windows). Off Windows nothing samples and no library is opened.
final Provider<OsQuietProbe?> osQuietProbeProvider = Provider<OsQuietProbe?>(
  (Ref ref) => Platform.isWindows ? readWindowsOsQuietSample : null,
  name: 'osQuietProbe',
);

/// Where the sampler writes its one line per new notification state value.
final Provider<void Function(String)> osQuietLogProvider =
    Provider<void Function(String)>(
      (Ref ref) => talker.info,
      name: 'osQuietLog',
    );

/// The notification state values already logged this session, so each
/// distinct value is logged once even when the sampler restarts.
final Provider<Set<int?>> _loggedQunsProvider = Provider<Set<int?>>(
  (Ref ref) => <int?>{},
  name: 'osQuietLoggedQuns',
);

/// What the system says, after hysteresis.
@immutable
class OsQuietState {
  const OsQuietState({this.osQuiet = false, this.fullScreenGame = false});

  static const OsQuietState none = OsQuietState();

  /// Windows quiet hours or presentation mode is on.
  final bool osQuiet;

  /// A full-screen game has focus.
  final bool fullScreenGame;

  @override
  bool operator ==(Object other) =>
      other is OsQuietState &&
      other.osQuiet == osQuiet &&
      other.fullScreenGame == fullScreenGame;

  @override
  int get hashCode => Object.hash(osQuiet, fullScreenGame);

  @override
  String toString() =>
      'OsQuietState(osQuiet: $osQuiet, fullScreenGame: $fullScreenGame)';
}

/// Samples the system only while Party is not the focused window: once
/// when focus leaves, then every [kOsQuietSampleInterval]. A state needs
/// [kOsQuietHysteresis] readings in a row to start and as many to end. When
/// Party gets focus sampling stops (Party is then the foreground window, so
/// readings would say nothing about the game) and the settled state is
/// kept. It clears only after Party has stayed focused for
/// [kOsQuietFocusGrace], except a full-screen game whose Game mode the
/// player paused, which stays until a reading shows it closed; when focus
/// leaves sooner, sampling resumes and the hysteresis decides as before.
class OsQuietSampler extends Notifier<OsQuietState> {
  Timer? _timer;
  Timer? _graceTimer;

  /// Positive: readings in a row that said yes; negative: that said no.
  int _gameRun = 0;
  int _quietRun = 0;

  @override
  OsQuietState build() {
    final OsQuietProbe? probe = ref.watch(osQuietProbeProvider);
    ref.onDispose(() {
      _stop();
      _cancelGrace();
    });
    if (probe == null) {
      return OsQuietState.none;
    }
    final ProviderSubscription<WindowAttention> attention = ref.listen(
      windowAttentionProvider,
      (WindowAttention? previous, WindowAttention next) =>
          _onAttention(next, probe),
    );
    if (attention.read() != WindowAttention.focused) {
      _start(probe);
    }
    return OsQuietState.none;
  }

  void _onAttention(WindowAttention attention, OsQuietProbe probe) {
    if (attention != WindowAttention.focused) {
      _cancelGrace();
      _start(probe);
      return;
    }
    _stop();
    if (_graceTimer != null) {
      return;
    }
    _graceTimer = Timer(kOsQuietFocusGrace, () {
      _graceTimer = null;
      if (!ref.mounted) {
        return;
      }
      // The grace is a guess, not a reading. When the player paused Game
      // mode for this game, keep the game: the pause must last until a
      // reading shows the game has closed, not end on a timer while it
      // still runs. A paused source holds nothing, so keeping it only
      // keeps the pause. Readings after focus leaves decide as usual.
      final bool keepGame =
          state.fullScreenGame &&
          ref
              .read(gameModeStateProvider)
              .pausedSources
              .contains(GameModeSource.fullScreen);
      if (!keepGame) {
        _gameRun = 0;
      }
      _quietRun = 0;
      state = OsQuietState(fullScreenGame: keepGame);
    });
  }

  void _cancelGrace() {
    _graceTimer?.cancel();
    _graceTimer = null;
  }

  void _start(OsQuietProbe probe) {
    if (_timer != null) {
      return;
    }
    // The first reading runs right after focus leaves, outside build.
    _timer = Timer(Duration.zero, () {
      _sample(probe);
      if (_timer != null) {
        _timer = Timer.periodic(kOsQuietSampleInterval, (_) => _sample(probe));
      }
    });
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
  }

  void _sample(OsQuietProbe probe) {
    if (!ref.mounted) {
      return;
    }
    OsQuietSample sample;
    try {
      sample = probe();
    } on Object catch (error, stackTrace) {
      talker.error('[OsQuiet] reading the system failed', error, stackTrace);
      sample = const OsQuietSample();
    }
    final OsQuietReading reading = mapQuns(
      sample.quns,
      foregroundFullScreen: sample.foregroundFullScreen,
    );
    if (ref.read(_loggedQunsProvider).add(sample.quns)) {
      ref.read(osQuietLogProvider)(
        '[OsQuiet] Windows notification state ${sample.quns}; foreground '
        'full screen: ${sample.foregroundFullScreen}; reads as $reading',
      );
    }
    _gameRun = _nextRun(_gameRun, yes: reading.gameLikely);
    _quietRun = _nextRun(_quietRun, yes: reading.osQuiet);
    final OsQuietState next = OsQuietState(
      osQuiet: _settle(_quietRun, current: state.osQuiet),
      fullScreenGame: _settle(_gameRun, current: state.fullScreenGame),
    );
    if (next != state) {
      state = next;
    }
  }

  static int _nextRun(int run, {required bool yes}) {
    if (yes) {
      return run > 0 ? run + 1 : 1;
    }
    return run < 0 ? run - 1 : -1;
  }

  static bool _settle(int run, {required bool current}) {
    if (run >= kOsQuietHysteresis) {
      return true;
    }
    if (run <= -kOsQuietHysteresis) {
      return false;
    }
    return current;
  }
}

/// The sampler. Alive only while something listens, so with the setting
/// off nothing samples.
final NotifierProvider<OsQuietSampler, OsQuietState> osQuietSamplerProvider =
    NotifierProvider.autoDispose<OsQuietSampler, OsQuietState>(
      OsQuietSampler.new,
      name: 'osQuietSampler',
    );

/// Whether Windows quiet hours or presentation mode is on (raw, without the
/// user's setting; see `partyOsQuietProvider`).
final Provider<bool> osQuietProvider = Provider.autoDispose<bool>(
  (Ref ref) =>
      ref.watch(osQuietSamplerProvider.select((OsQuietState s) => s.osQuiet)),
  name: 'osQuiet',
);

/// Whether a full-screen game has focus (raw, without the user's setting;
/// see `partyOsQuietProvider`).
final Provider<bool> fullScreenGameProvider = Provider.autoDispose<bool>(
  (Ref ref) => ref.watch(
    osQuietSamplerProvider.select((OsQuietState s) => s.fullScreenGame),
  ),
  name: 'fullScreenGame',
);

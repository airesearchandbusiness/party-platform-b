import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/os_quiet/foreground_fullscreen.dart';
import 'package:fluxer_app/party/os_quiet/fullscreen_placement.dart';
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
  const OsQuietSample({
    this.quns,
    this.foregroundFullScreen = false,
    this.placement = FullScreenPlacement.unknown,
  });

  /// The `SHQueryUserNotificationState` value, or null when unknown.
  final int? quns;

  /// Whether the foreground window covers its monitor and is not Party's.
  final bool foregroundFullScreen;

  /// Where the foreground window's monitor is relative to Party's window.
  /// Read only when a full-screen game can be in front; otherwise unknown.
  final FullScreenPlacement placement;
}

/// Reads the system once. Must be cheap: it runs every
/// [kOsQuietSampleInterval] while a game has focus.
typedef OsQuietProbe = OsQuietSample Function();

/// The Windows probe: the notification state, plus the foreground window
/// reading when a full-screen game can be in front: the states where the
/// value alone cannot tell (see [qunsNeedsForegroundCheck]) and exclusive
/// Direct3D full screen, whose monitor the reading still has to find.
///
/// [OsQuietSample.foregroundFullScreen] keeps its meaning: only the states
/// that need the check use the reading's full-screen answer, so [mapQuns]
/// is unchanged. The placement is carried only when the window in front is
/// itself full screen; otherwise it is [FullScreenPlacement.unknown], which
/// holds reads. Exclusive Direct3D counts as a game whatever is in front,
/// so without this a browser focused on another monitor would stand in for
/// a game still drawing over Party.
///
/// Cost: every unfocused sample in the states that need the check
/// (including the ordinary desktop, [Quns.acceptsNotifications]) and in
/// exclusive Direct3D reads the foreground window, as before. Only when
/// that window is full screen does the reading add one `FindWindowExW`
/// walk plus `IsIconic` and `DwmGetWindowAttribute` for Party's frame,
/// every [kOsQuietSampleInterval] while a game is in front; desktop away
/// pays the same once per idle check. Both are small next to the game.
///
/// [readQuns] and [readForeground] are for tests.
OsQuietSample readWindowsOsQuietSample({
  @visibleForTesting int? Function() readQuns = windowsUserNotificationState,
  @visibleForTesting
  ForegroundReading Function() readForeground = windowsForegroundReading,
}) {
  final int? quns = readQuns();
  final bool needsCheck = qunsNeedsForegroundCheck(quns);
  if (!needsCheck && quns != Quns.runningD3dFullScreen) {
    return OsQuietSample(quns: quns);
  }
  final ForegroundReading reading = readForeground();
  return OsQuietSample(
    quns: quns,
    foregroundFullScreen: needsCheck && reading.fullScreen,
    placement: reading.fullScreen
        ? reading.placement
        : FullScreenPlacement.unknown,
  );
}

/// Whether one [reading] shows a game beside Party's window: a game is
/// likely in front and its monitor does not overlap Party's window.
bool readingBesideParty(
  OsQuietReading reading,
  FullScreenPlacement placement,
) => reading.gameLikely && placement == FullScreenPlacement.besideParty;

/// Whether the game counts as beside Party after hysteresis: [besideRun]
/// readings in a row said beside, and the game itself is settled. Covered
/// or unknown applies at once; beside needs as many readings as the game.
bool settleBesideParty({
  required int besideRun,
  required bool fullScreenGame,
}) => fullScreenGame && besideRun >= kOsQuietHysteresis;

/// Whether one [reading] shows a game over the whole of Party's window: a
/// game is likely in front and Party's frame lies inside its monitor. A
/// partial or unknown cover is not enough.
bool readingCoversParty(
  OsQuietReading reading,
  FullScreenPlacement placement,
) => reading.gameLikely && placement == FullScreenPlacement.coversParty;

/// Whether the game counts as covering Party after hysteresis: [coverRun]
/// readings in a row said so, and the game itself is settled. Entering
/// needs as many readings as the game; any other reading leaves at once.
bool settleCoversParty({required int coverRun, required bool fullScreenGame}) =>
    fullScreenGame && coverRun >= kOsQuietHysteresis;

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
  const OsQuietState({
    this.osQuiet = false,
    this.fullScreenGame = false,
    this.gameBesideParty = false,
    this.gameCoversParty = false,
  });

  static const OsQuietState none = OsQuietState();

  /// Windows quiet hours or presentation mode is on.
  final bool osQuiet;

  /// A full-screen game has focus.
  final bool fullScreenGame;

  /// The settled game's monitor is wholly beside Party's window, so the
  /// player can see Party. False when the game covers Party, when that
  /// cannot be worked out and when there is no game. Read hold uses it;
  /// Game mode and desktop away use neither placement flag.
  final bool gameBesideParty;

  /// The settled game's monitor holds the whole of Party's window, so the
  /// player cannot see Party unless it is pinned on top. False when any
  /// part of Party is on another monitor, when that cannot be worked out
  /// and when there is no game. Not the opposite of [gameBesideParty]: both
  /// are false for a partial or unknown cover, and never both true. The
  /// video saver uses it.
  final bool gameCoversParty;

  @override
  bool operator ==(Object other) =>
      other is OsQuietState &&
      other.osQuiet == osQuiet &&
      other.fullScreenGame == fullScreenGame &&
      other.gameBesideParty == gameBesideParty &&
      other.gameCoversParty == gameCoversParty;

  @override
  int get hashCode =>
      Object.hash(osQuiet, fullScreenGame, gameBesideParty, gameCoversParty);

  @override
  String toString() =>
      'OsQuietState(osQuiet: $osQuiet, fullScreenGame: $fullScreenGame, '
      'gameBesideParty: $gameBesideParty, '
      'gameCoversParty: $gameCoversParty)';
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

  /// Readings in a row that showed a game beside Party; any other reading
  /// resets it to 0.
  int _besideRun = 0;

  /// Readings in a row that showed a game over the whole of Party; any
  /// other reading resets it to 0.
  int _coverRun = 0;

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
      _besideRun = 0;
      _coverRun = 0;
      _publish(OsQuietState(fullScreenGame: keepGame));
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
    _besideRun = readingBesideParty(reading, sample.placement)
        ? _besideRun + 1
        : 0;
    _coverRun = readingCoversParty(reading, sample.placement)
        ? _coverRun + 1
        : 0;
    final bool fullScreenGame = _settle(
      _gameRun,
      current: state.fullScreenGame,
    );
    _publish(
      OsQuietState(
        osQuiet: _settle(_quietRun, current: state.osQuiet),
        fullScreenGame: fullScreenGame,
        gameBesideParty: settleBesideParty(
          besideRun: _besideRun,
          fullScreenGame: fullScreenGame,
        ),
        gameCoversParty: settleCoversParty(
          coverRun: _coverRun,
          fullScreenGame: fullScreenGame,
        ),
      ),
    );
  }

  /// Sets [next] when it differs, logging once each time the settled
  /// [OsQuietState.gameBesideParty] or [OsQuietState.gameCoversParty]
  /// flips.
  void _publish(OsQuietState next) {
    if (next == state) {
      return;
    }
    if (next.gameBesideParty != state.gameBesideParty) {
      ref.read(osQuietLogProvider)(
        '[OsQuiet] game beside Party: ${next.gameBesideParty}',
      );
    }
    if (next.gameCoversParty != state.gameCoversParty) {
      ref.read(osQuietLogProvider)(
        '[OsQuiet] game covers Party: ${next.gameCoversParty}',
      );
    }
    state = next;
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

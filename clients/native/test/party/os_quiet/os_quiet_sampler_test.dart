import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/os_quiet/foreground_fullscreen.dart';
import 'package:fluxer_app/party/os_quiet/fullscreen_placement.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_mapping.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/os_quiet/windows_user_notification_state.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';

import 'os_quiet_test_support.dart';

/// Game mode with the full-screen source applying and paused by the player.
class _PausedFullScreenGame extends GameModeStateNotifier {
  @override
  GameModeState build() => const GameModeState(
    sources: <GameModeSource>{GameModeSource.fullScreen},
    pausedSources: <GameModeSource>{GameModeSource.fullScreen},
  );
}

class _Harness {
  _Harness({
    WindowAttention initial = WindowAttention.focused,
    bool gamePaused = false,
  }) {
    container = ProviderContainer(
      overrides: [
        if (gamePaused)
          gameModeStateProvider.overrideWith(_PausedFullScreenGame.new),
        osQuietProbeProvider.overrideWithValue(probe.call),
        osQuietLogProvider.overrideWithValue(logs.add),
        windowAttentionProvider.overrideWith(
          () => FakeWindowAttention(initial),
        ),
      ],
    );
    container.listen<OsQuietState>(
      osQuietSamplerProvider,
      (OsQuietState? previous, OsQuietState next) {},
    );
  }

  final FakeProbe probe = FakeProbe();
  final List<String> logs = <String>[];
  late final ProviderContainer container;

  OsQuietState get state => container.read(osQuietSamplerProvider);

  void attention(WindowAttention value) => fakeAttention(container).set(value);
}

void main() {
  test('never samples while Party is focused', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.probe.game();
      async.elapse(const Duration(minutes: 1));
      expect(h.probe.calls, 0);
      expect(h.state, OsQuietState.none);
      h.container.dispose();
    });
  });

  test('samples at once when focus leaves, then every 5 seconds', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()
        ..attention(WindowAttention.visibleUnfocused);
      async.flushTimers(flushPeriodicTimers: false);
      expect(h.probe.calls, 1);
      async.elapse(kOsQuietSampleInterval * 3);
      expect(h.probe.calls, 4);
      h.container.dispose();
    });
  });

  test('starts sampling when built while Party is already hidden', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(initial: WindowAttention.hidden);
      async.elapse(Duration.zero);
      expect(h.probe.calls, 1);
      h.container.dispose();
    });
  });

  test('two readings in a row enter a state and two leave it', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.probe.game();
      h.attention(WindowAttention.visibleUnfocused);
      async.elapse(Duration.zero);
      // One reading is not enough.
      expect(h.state.fullScreenGame, isFalse);
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isTrue);

      // One odd reading (a loading screen, an Alt-Tab) changes nothing.
      h.probe.normal();
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isTrue);
      h.probe.game();
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isTrue);

      h.probe.normal();
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isTrue);
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isFalse);

      h.probe.quietHours();
      async.elapse(kOsQuietSampleInterval * 2);
      expect(h.state, const OsQuietState(osQuiet: true));
      h.container.dispose();
    });
  });

  test('focus stops sampling but keeps the state for a grace period', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.probe.game();
      h.attention(WindowAttention.visibleUnfocused);
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isTrue);

      // A click into Party between rounds keeps the game's state.
      h.attention(WindowAttention.focused);
      expect(h.state.fullScreenGame, isTrue);
      final int calls = h.probe.calls;
      async.elapse(kOsQuietFocusGrace - const Duration(seconds: 1));
      expect(h.probe.calls, calls);
      expect(h.state.fullScreenGame, isTrue);

      // Back in the game before the grace ends: still on, and one reading
      // in the game keeps it on.
      h.attention(WindowAttention.visibleUnfocused);
      async.elapse(Duration.zero);
      expect(h.state.fullScreenGame, isTrue);
      async.elapse(kOsQuietFocusGrace * 2);
      expect(h.state.fullScreenGame, isTrue);
      h.container.dispose();
    });
  });

  test('two readings without the game end it after a brief focus', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.probe.game();
      h.attention(WindowAttention.visibleUnfocused);
      async.elapse(kOsQuietSampleInterval);
      h.attention(WindowAttention.focused);
      async.elapse(const Duration(seconds: 3));

      h.probe.normal();
      h.attention(WindowAttention.visibleUnfocused);
      async.elapse(Duration.zero);
      expect(h.state.fullScreenGame, isTrue);
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isFalse);
      h.container.dispose();
    });
  });

  test('clears after Party stays focused for the grace period', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.probe.game();
      h.attention(WindowAttention.visibleUnfocused);
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isTrue);

      h.attention(WindowAttention.focused);
      final int calls = h.probe.calls;
      async.elapse(kOsQuietFocusGrace);
      expect(h.state, OsQuietState.none);
      expect(h.probe.calls, calls);

      // Leaving again starts from scratch: two readings again.
      h.attention(WindowAttention.hidden);
      async.elapse(Duration.zero);
      expect(h.state.fullScreenGame, isFalse);
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isTrue);
      h.container.dispose();
    });
  });

  test('logs each distinct notification state once', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()
        ..attention(WindowAttention.visibleUnfocused);
      async.elapse(kOsQuietSampleInterval * 3);
      expect(h.logs, hasLength(1));
      expect(h.logs.single, contains('${Quns.acceptsNotifications}'));

      h.probe.next = const OsQuietSample(quns: Quns.app);
      async.elapse(kOsQuietSampleInterval * 3);
      expect(h.logs, hasLength(2));
      expect(h.logs.last, contains('${Quns.app}'));

      h.probe.normal();
      async.elapse(kOsQuietSampleInterval * 3);
      expect(h.logs, hasLength(2));
      h.container.dispose();
    });
  });

  test('a failing probe counts as a quiet reading and keeps sampling', () {
    fakeAsync((FakeAsync async) {
      int calls = 0;
      final ProviderContainer container =
          ProviderContainer(
            overrides: [
              osQuietProbeProvider.overrideWithValue(() {
                calls++;
                throw StateError('boom');
              }),
              osQuietLogProvider.overrideWithValue((String _) {}),
              windowAttentionProvider.overrideWith(
                () => FakeWindowAttention(WindowAttention.hidden),
              ),
            ],
          )..listen<OsQuietState>(
            osQuietSamplerProvider,
            (OsQuietState? previous, OsQuietState next) {},
          );
      async.elapse(kOsQuietSampleInterval * 2);
      expect(calls, 3);
      expect(container.read(osQuietSamplerProvider), OsQuietState.none);
      container.dispose();
    });
  });

  group('game beside Party', () {
    test('readingBesideParty needs a likely game and a beside placement', () {
      const OsQuietReading game = OsQuietReading(gameLikely: true);
      const OsQuietReading quietOnly = OsQuietReading(osQuiet: true);
      final List<(OsQuietReading, FullScreenPlacement, bool)> cases =
          <(OsQuietReading, FullScreenPlacement, bool)>[
            (game, FullScreenPlacement.besideParty, true),
            (game, FullScreenPlacement.coversParty, false),
            (game, FullScreenPlacement.overlapsParty, false),
            (game, FullScreenPlacement.unknown, false),
            (OsQuietReading.none, FullScreenPlacement.besideParty, false),
            (quietOnly, FullScreenPlacement.besideParty, false),
          ];
      for (final (
            OsQuietReading reading,
            FullScreenPlacement placement,
            bool expected,
          )
          in cases) {
        expect(
          readingBesideParty(reading, placement),
          expected,
          reason: '$reading, $placement',
        );
      }
    });

    test('settleBesideParty needs the settled game and enough readings', () {
      final List<(int, bool, bool)> cases = <(int, bool, bool)>[
        (0, true, false),
        (kOsQuietHysteresis - 1, true, false),
        (kOsQuietHysteresis, true, true),
        (kOsQuietHysteresis + 5, true, true),
        (kOsQuietHysteresis, false, false),
        (kOsQuietHysteresis + 5, false, false),
      ];
      for (final (int run, bool game, bool expected) in cases) {
        expect(
          settleBesideParty(besideRun: run, fullScreenGame: game),
          expected,
          reason: 'run $run, game $game',
        );
      }
    });

    test('two beside readings settle the game and beside together', () {
      for (final void Function(FakeProbe) beside in <void Function(FakeProbe)>[
        (FakeProbe p) => p.gameBeside(),
        (FakeProbe p) => p.borderlessBeside(),
      ]) {
        fakeAsync((FakeAsync async) {
          final _Harness h = _Harness();
          beside(h.probe);
          h.attention(WindowAttention.visibleUnfocused);
          async.elapse(Duration.zero);
          expect(h.state, OsQuietState.none);
          async.elapse(kOsQuietSampleInterval);
          expect(
            h.state,
            const OsQuietState(fullScreenGame: true, gameBesideParty: true),
          );
          h.container.dispose();
        });
      }
    });

    test('one covering or unknown reading drops beside at once while the '
        'game stays', () {
      for (final void Function(FakeProbe) other in <void Function(FakeProbe)>[
        (FakeProbe p) => p.gameCovering(),
        (FakeProbe p) => p.borderlessUnknown(),
        (FakeProbe p) => p.game(),
      ]) {
        fakeAsync((FakeAsync async) {
          final _Harness h = _Harness();
          h.probe.gameBeside();
          h.attention(WindowAttention.visibleUnfocused);
          async.elapse(kOsQuietSampleInterval);
          expect(h.state.gameBesideParty, isTrue);

          other(h.probe);
          async.elapse(kOsQuietSampleInterval);
          expect(h.state, const OsQuietState(fullScreenGame: true));

          // Beside again needs two readings in a row, like the game.
          h.probe.gameBeside();
          async.elapse(kOsQuietSampleInterval);
          expect(h.state.gameBesideParty, isFalse);
          async.elapse(kOsQuietSampleInterval);
          expect(h.state.gameBesideParty, isTrue);
          h.container.dispose();
        });
      }
    });

    test('one reading without the game drops beside while the settled game '
        'stays (errs toward unread)', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness();
        h.probe.gameBeside();
        h.attention(WindowAttention.visibleUnfocused);
        async.elapse(kOsQuietSampleInterval);
        expect(h.state.gameBesideParty, isTrue);

        h.probe.normalBeside();
        async.elapse(kOsQuietSampleInterval);
        expect(h.state, const OsQuietState(fullScreenGame: true));
        h.container.dispose();
      });
    });

    test('beside without a game never sets beside', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness();
        h.probe.normalBeside();
        h.attention(WindowAttention.visibleUnfocused);
        async.elapse(kOsQuietSampleInterval * 4);
        expect(h.state, OsQuietState.none);
        h.container.dispose();
      });
    });

    test('grace expiry clears beside, and keeps a paused game', () {
      for (final bool paused in <bool>[false, true]) {
        fakeAsync((FakeAsync async) {
          final _Harness h = _Harness(gamePaused: paused);
          h.probe.gameBeside();
          h.attention(WindowAttention.visibleUnfocused);
          async.elapse(kOsQuietSampleInterval);
          expect(h.state.gameBesideParty, isTrue);

          h.attention(WindowAttention.focused);
          async.elapse(kOsQuietFocusGrace - const Duration(seconds: 1));
          // Focused: the settled value is kept, sampling has stopped.
          expect(h.state.gameBesideParty, isTrue);
          async.elapse(const Duration(seconds: 1));
          expect(h.state, OsQuietState(fullScreenGame: paused));

          // Leaving again: beside needs two fresh readings.
          h.attention(WindowAttention.visibleUnfocused);
          async.elapse(Duration.zero);
          expect(h.state.gameBesideParty, isFalse);
          async.elapse(kOsQuietSampleInterval);
          expect(h.state.gameBesideParty, isTrue);
          h.container.dispose();
        });
      }
    });

    test('logs once each time the settled beside value flips', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness();
        h.probe.gameBeside();
        h.attention(WindowAttention.visibleUnfocused);
        async.elapse(kOsQuietSampleInterval * 4);
        List<String> besideLogs() => h.logs
            .where((String l) => l.contains('game beside Party'))
            .toList();
        expect(besideLogs(), <String>['[OsQuiet] game beside Party: true']);

        h.probe.gameCovering();
        async.elapse(kOsQuietSampleInterval * 3);
        expect(besideLogs(), <String>[
          '[OsQuiet] game beside Party: true',
          '[OsQuiet] game beside Party: false',
        ]);

        h.probe.gameBeside();
        async.elapse(kOsQuietSampleInterval * 3);
        expect(besideLogs(), hasLength(3));
        expect(besideLogs().last, '[OsQuiet] game beside Party: true');
        h.container.dispose();
      });
    });
  });

  group('game covering Party', () {
    test('readingCoversParty needs a likely game and a full cover', () {
      const OsQuietReading game = OsQuietReading(gameLikely: true);
      const OsQuietReading quietOnly = OsQuietReading(osQuiet: true);
      for (final FullScreenPlacement placement in FullScreenPlacement.values) {
        expect(
          readingCoversParty(game, placement),
          placement == FullScreenPlacement.coversParty,
          reason: '$placement',
        );
        expect(readingCoversParty(OsQuietReading.none, placement), isFalse);
        expect(readingCoversParty(quietOnly, placement), isFalse);
      }
    });

    test('settleCoversParty needs the settled game and enough readings', () {
      for (final (int run, bool game, bool expected) in <(int, bool, bool)>[
        (0, true, false),
        (kOsQuietHysteresis - 1, true, false),
        (kOsQuietHysteresis, true, true),
        (kOsQuietHysteresis + 5, true, true),
        (kOsQuietHysteresis, false, false),
      ]) {
        expect(
          settleCoversParty(coverRun: run, fullScreenGame: game),
          expected,
          reason: 'run $run, game $game',
        );
      }
    });

    test('the flag is part of the value', () {
      const OsQuietState covers = OsQuietState(
        fullScreenGame: true,
        gameCoversParty: true,
      );
      expect(covers, isNot(const OsQuietState(fullScreenGame: true)));
      expect(
        covers.hashCode,
        isNot(const OsQuietState(fullScreenGame: true).hashCode),
      );
      expect('$covers', contains('gameCoversParty: true'));
      expect(OsQuietState.none.gameCoversParty, isFalse);
    });

    test('two covering readings settle the game and the cover together', () {
      for (final void Function(FakeProbe) cover in <void Function(FakeProbe)>[
        (FakeProbe p) => p.gameCovering(),
        (FakeProbe p) => p.borderlessCovering(),
      ]) {
        fakeAsync((FakeAsync async) {
          final _Harness h = _Harness();
          cover(h.probe);
          h.attention(WindowAttention.visibleUnfocused);
          async.elapse(Duration.zero);
          expect(h.state, OsQuietState.none);
          async.elapse(kOsQuietSampleInterval);
          expect(
            h.state,
            const OsQuietState(fullScreenGame: true, gameCoversParty: true),
          );
          h.container.dispose();
        });
      }
    });

    test('any one other reading clears it at once while the game stays, and '
        'entering again takes two', () {
      for (final void Function(FakeProbe) other in <void Function(FakeProbe)>[
        (FakeProbe p) => p.gameBeside(),
        (FakeProbe p) => p.gameStraddling(),
        (FakeProbe p) => p.borderlessUnknown(),
        (FakeProbe p) => p.game(),
        (FakeProbe p) => p.normal(),
        (FakeProbe p) => p.normalCovering(),
      ]) {
        fakeAsync((FakeAsync async) {
          final _Harness h = _Harness();
          h.probe.gameCovering();
          h.attention(WindowAttention.visibleUnfocused);
          async.elapse(kOsQuietSampleInterval);
          expect(h.state.gameCoversParty, isTrue);

          other(h.probe);
          async.elapse(kOsQuietSampleInterval);
          expect(h.state, const OsQuietState(fullScreenGame: true));

          h.probe.gameCovering();
          async.elapse(kOsQuietSampleInterval);
          expect(h.state.gameCoversParty, isFalse);
          async.elapse(kOsQuietSampleInterval);
          expect(h.state.gameCoversParty, isTrue);
          h.container.dispose();
        });
      }
    });

    test('a partial, unknown or missing game never sets it', () {
      for (final void Function(FakeProbe) set in <void Function(FakeProbe)>[
        (FakeProbe p) => p.gameStraddling(),
        (FakeProbe p) => p.borderlessUnknown(),
        (FakeProbe p) => p.normalCovering(),
      ]) {
        fakeAsync((FakeAsync async) {
          final _Harness h = _Harness();
          set(h.probe);
          h.attention(WindowAttention.visibleUnfocused);
          async.elapse(kOsQuietSampleInterval * 4);
          expect(h.state.gameCoversParty, isFalse);
          h.container.dispose();
        });
      }
    });

    test('grace expiry clears it, also with a paused game', () {
      for (final bool paused in <bool>[false, true]) {
        fakeAsync((FakeAsync async) {
          final _Harness h = _Harness(gamePaused: paused);
          h.probe.gameCovering();
          h.attention(WindowAttention.visibleUnfocused);
          async.elapse(kOsQuietSampleInterval);
          h.attention(WindowAttention.focused);
          async.elapse(kOsQuietFocusGrace - const Duration(seconds: 1));
          expect(h.state.gameCoversParty, isTrue);
          async.elapse(const Duration(seconds: 1));
          expect(h.state, OsQuietState(fullScreenGame: paused));

          h.attention(WindowAttention.visibleUnfocused);
          async.elapse(Duration.zero);
          expect(h.state.gameCoversParty, isFalse);
          async.elapse(kOsQuietSampleInterval);
          expect(h.state.gameCoversParty, isTrue);
          h.container.dispose();
        });
      }
    });

    test('beside and covering are never both set', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness();
        int seen = 0;
        h.container.listen<OsQuietState>(osQuietSamplerProvider, (
          OsQuietState? previous,
          OsQuietState next,
        ) {
          seen++;
          expect(next.gameBesideParty && next.gameCoversParty, isFalse);
        });
        h.attention(WindowAttention.visibleUnfocused);
        final List<void Function()> steps = <void Function()>[
          h.probe.gameCovering,
          h.probe.gameCovering,
          h.probe.gameBeside,
          h.probe.gameBeside,
          h.probe.borderlessCovering,
          h.probe.borderlessCovering,
          h.probe.gameStraddling,
          h.probe.borderlessBeside,
          h.probe.borderlessBeside,
          h.probe.normal,
          h.probe.normal,
        ];
        for (final void Function() step in steps) {
          step();
          async.elapse(kOsQuietSampleInterval);
        }
        expect(seen, greaterThanOrEqualTo(5));
        h.container.dispose();
      });
    });

    test('logs once each time the settled value flips', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness();
        h.probe.gameCovering();
        h.attention(WindowAttention.visibleUnfocused);
        async.elapse(kOsQuietSampleInterval * 4);
        h.probe.gameBeside();
        async.elapse(kOsQuietSampleInterval * 4);
        expect(
          h.logs.where((String l) => l.contains('game covers Party')).toList(),
          <String>[
            '[OsQuiet] game covers Party: true',
            '[OsQuiet] game covers Party: false',
          ],
        );
        h.container.dispose();
      });
    });
  });

  group('readWindowsOsQuietSample', () {
    const ForegroundReading besideFullScreen = (
      fullScreen: true,
      placement: FullScreenPlacement.besideParty,
    );

    test('reads the foreground window only when a game can be in front', () {
      for (final int? quns in <int?>[
        null,
        Quns.notPresent,
        Quns.presentationMode,
        Quns.app,
      ]) {
        int reads = 0;
        final OsQuietSample sample = readWindowsOsQuietSample(
          readQuns: () => quns,
          readForeground: () {
            reads++;
            return besideFullScreen;
          },
        );
        expect(reads, 0, reason: '$quns');
        expect(sample.quns, quns);
        expect(sample.foregroundFullScreen, isFalse);
        expect(sample.placement, FullScreenPlacement.unknown);
      }
    });

    test('exclusive Direct3D carries the placement but keeps the full-screen '
        'flag off, so mapQuns reads it as before', () {
      final OsQuietSample sample = readWindowsOsQuietSample(
        readQuns: () => Quns.runningD3dFullScreen,
        readForeground: () => besideFullScreen,
      );
      expect(sample.quns, Quns.runningD3dFullScreen);
      expect(sample.foregroundFullScreen, isFalse);
      expect(sample.placement, FullScreenPlacement.besideParty);
    });

    test('exclusive Direct3D with an ordinary window in front gives an '
        'unknown placement, so a browser on another monitor never reads as '
        'the game being beside Party', () {
      for (final FullScreenPlacement placement in FullScreenPlacement.values) {
        final OsQuietSample sample = readWindowsOsQuietSample(
          readQuns: () => Quns.runningD3dFullScreen,
          readForeground: () => (fullScreen: false, placement: placement),
        );
        expect(
          sample.placement,
          FullScreenPlacement.unknown,
          reason: '$placement',
        );
        expect(
          readingBesideParty(
            mapQuns(
              sample.quns,
              foregroundFullScreen: sample.foregroundFullScreen,
            ),
            sample.placement,
          ),
          isFalse,
        );
      }
    });

    test('the states needing the check carry the reading as it is', () {
      for (final int quns in <int>[
        Quns.busy,
        Quns.acceptsNotifications,
        Quns.quietTime,
      ]) {
        for (final ForegroundReading reading in <ForegroundReading>[
          besideFullScreen,
          kNoForegroundReading,
          (fullScreen: false, placement: FullScreenPlacement.coversParty),
        ]) {
          final OsQuietSample sample = readWindowsOsQuietSample(
            readQuns: () => quns,
            readForeground: () => reading,
          );
          expect(sample.foregroundFullScreen, reading.fullScreen);
          expect(
            sample.placement,
            reading.fullScreen
                ? reading.placement
                : FullScreenPlacement.unknown,
          );
        }
      }
    });
  });
}

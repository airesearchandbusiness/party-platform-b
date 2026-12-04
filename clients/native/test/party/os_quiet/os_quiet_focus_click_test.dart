import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quiet_status/game_mode_summary.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/game_mode_controller.dart';
import 'package:fluxer_app/party/triage/triage_stats.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../triage/support/triage_test_support.dart';
import 'os_quiet_test_support.dart';

/// The real sampler, binding, Game mode state, controller and summary,
/// with only the system probe and window attention faked.
class _Harness {
  _Harness(this.container, this.probe);

  final ProviderContainer container;
  final FakeProbe probe;

  GameModeState get gameMode {
    // Flush the chain from the sampler to Game mode now.
    container.read(partyOsQuietProvider);
    return container.read(gameModeStateProvider);
  }

  bool get manual => container.read(partySettingProvider(kGameModeManual));

  int get visibleToasts =>
      container.read(toastProvider).where((ToastEntry e) => e.isVisible).length;

  void attention(WindowAttention value) => fakeAttention(container).set(value);
}

Future<_Harness> _start() async {
  final FakeProbe probe = FakeProbe();
  final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(path: '/', builder: (_, _) => const SizedBox.shrink()),
    ],
  );
  addTearDown(router.dispose);
  final ProviderContainer c = await startTriageContainer(
    overrides: [
      osQuietProbeProvider.overrideWithValue(probe.call),
      osQuietLogProvider.overrideWithValue((String _) {}),
      windowAttentionProvider.overrideWith(FakeWindowAttention.new),
      fluxerRouterProvider.overrideWithValue(router),
      gameModeAnnouncerProvider.overrideWithValue((String _) {}),
    ],
  );
  c
    ..read(partyOsQuietBindingProvider)
    ..listen<void>(gameModeSummaryBindingProvider, (_, _) {});
  return _Harness(c, probe);
}

/// Into a full-screen game until Game mode has turned on.
void _playGame(_Harness h, FakeAsync async) {
  h.probe.game();
  h.attention(WindowAttention.visibleUnfocused);
  async.elapse(kOsQuietSampleInterval);
  expect(h.gameMode.sources, <GameModeSource>{GameModeSource.fullScreen});
  expect(h.gameMode.active, isTrue);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  test('a click on the indicator from the game turns Game mode off and '
      'pauses it, without turning it on by hand', () async {
    final _Harness h = await _start();
    fakeAsync((FakeAsync async) {
      _playGame(h, async);

      // The mouse-down focuses Party before the tap lands.
      h.attention(WindowAttention.focused);
      expect(h.gameMode.active, isTrue);

      h.container.read(gameModeControllerProvider).toggleFromUser();
      expect(h.gameMode.active, isFalse);
      expect(h.gameMode.pausedSources, <GameModeSource>{
        GameModeSource.fullScreen,
      });
      expect(h.manual, isFalse);

      // Back into the same game: Game mode stays off.
      h.attention(WindowAttention.visibleUnfocused);
      async.elapse(kOsQuietSampleInterval * 3);
      expect(h.gameMode.active, isFalse);
      expect(h.gameMode.pausedSources, <GameModeSource>{
        GameModeSource.fullScreen,
      });
      expect(h.manual, isFalse);
    });
  });

  test('resuming from the paused indicator brings back the automatic Game '
      'mode, which ends with the game', () async {
    final _Harness h = await _start();
    fakeAsync((FakeAsync async) {
      _playGame(h, async);
      h.attention(WindowAttention.focused);
      final GameModeController controller = h.container.read(
        gameModeControllerProvider,
      )..toggleFromUser();
      expect(h.gameMode.active, isFalse);

      // The paused badge's click resumes the game's Game mode.
      controller.toggleFromUser();
      expect(h.gameMode.active, isTrue);
      expect(h.gameMode.sources, <GameModeSource>{GameModeSource.fullScreen});
      expect(h.manual, isFalse);

      // The game closes: Game mode ends with it.
      h.probe.normal();
      h.attention(WindowAttention.visibleUnfocused);
      async.elapse(kOsQuietSampleInterval * 3);
      expect(h.gameMode.active, isFalse);
      expect(h.gameMode.sources, isEmpty);
      expect(h.manual, isFalse);
    });
  });

  test('a pause outlasts a long stay in Party while the game keeps '
      'running', () async {
    final _Harness h = await _start();
    fakeAsync((FakeAsync async) {
      _playGame(h, async);
      h.attention(WindowAttention.focused);
      h.container.read(gameModeControllerProvider).toggleFromUser();
      expect(h.gameMode.active, isFalse);

      // Chatting between rounds for longer than the focus grace.
      async.elapse(kOsQuietFocusGrace * 2);
      expect(h.gameMode.active, isFalse);
      expect(h.gameMode.pausedSources, <GameModeSource>{
        GameModeSource.fullScreen,
      });

      // Back into the same game: Game mode stays paused.
      h.attention(WindowAttention.visibleUnfocused);
      async.elapse(kOsQuietSampleInterval * 3);
      expect(h.gameMode.active, isFalse);
      expect(h.gameMode.pausedSources, <GameModeSource>{
        GameModeSource.fullScreen,
      });
      expect(h.manual, isFalse);

      // The game closes: the pause ends with it, and the next game counts.
      h.probe.normal();
      async.elapse(kOsQuietSampleInterval * 3);
      expect(h.gameMode.sources, isEmpty);
      expect(h.gameMode.pausedSources, isEmpty);
      h.probe.game();
      async.elapse(kOsQuietSampleInterval * 3);
      expect(h.gameMode.active, isTrue);
    });
  });

  test('a long stay in Party after the paused game closed ends the pause '
      'once Party loses focus', () async {
    final _Harness h = await _start();
    fakeAsync((FakeAsync async) {
      _playGame(h, async);
      h.attention(WindowAttention.focused);
      h.container.read(gameModeControllerProvider).toggleFromUser();
      h.probe.normal();
      async.elapse(kOsQuietFocusGrace * 2);

      h.attention(WindowAttention.visibleUnfocused);
      async.elapse(kOsQuietSampleInterval * 3);
      expect(h.gameMode.sources, isEmpty);
      expect(h.gameMode.pausedSources, isEmpty);
    });
  });

  test(
    'a brief look at Party neither ends Game mode nor shows the summary',
    () async {
      final _Harness h = await _start();
      fakeAsync((FakeAsync async) {
        _playGame(h, async);
        h.container
            .read(heldSinceGameModeOnProvider.notifier)
            .recordHeld(channelId: 'dm', isDm: true, isMention: false);

        h.attention(WindowAttention.focused);
        async.elapse(const Duration(seconds: 20));
        expect(h.gameMode.active, isTrue);
        expect(h.visibleToasts, 0);

        h.attention(WindowAttention.visibleUnfocused);
        async.elapse(kOsQuietSampleInterval);
        expect(h.gameMode.active, isTrue);
        expect(h.visibleToasts, 0);
      });
    },
  );

  test('staying in Party after the game ends Game mode and shows the '
      'summary', () async {
    final _Harness h = await _start();
    fakeAsync((FakeAsync async) {
      _playGame(h, async);
      h.container
          .read(heldSinceGameModeOnProvider.notifier)
          .recordHeld(channelId: 'dm', isDm: true, isMention: false);

      h.attention(WindowAttention.focused);
      async.elapse(kOsQuietFocusGrace);
      expect(h.gameMode.active, isFalse);
      expect(h.visibleToasts, 1);
    });
  });
}

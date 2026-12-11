import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/game_mode_controller.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';
import 'package:fluxer_app/party/triage/triage_binding.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../triage/support/triage_test_support.dart';

int _samplerBuilds = 0;

/// Stands in for the sampler: the test says what the system reports.
class _FakeSampler extends OsQuietSampler {
  @override
  OsQuietState build() {
    _samplerBuilds++;
    return OsQuietState.none;
  }

  // A setter would not read like the system report it stands in for.
  // ignore: use_setters_to_change_properties
  void report(OsQuietState value) => state = value;
}

final Provider<TriageContext> _context = Provider<TriageContext>(
  readTriageContext,
);

/// The triage context as a message arriving now would read it.
bool _osQuietInContext(ProviderContainer c) {
  c.invalidate(_context);
  return c.read(_context).osQuiet;
}

Future<ProviderContainer> _start({bool settingOn = true}) async {
  _samplerBuilds = 0;
  final ProviderContainer c = await startTriageContainer(
    overrides: [
      osQuietProbeProvider.overrideWithValue(() => const OsQuietSample()),
      osQuietSamplerProvider.overrideWith(_FakeSampler.new),
    ],
  );
  setPartySetting(c, kGameModeAutoFullScreen, settingOn);
  c.read(partyOsQuietBindingProvider);
  return c;
}

void _report(ProviderContainer c, OsQuietState state) {
  (c.read(osQuietSamplerProvider.notifier) as _FakeSampler).report(state);
  // Rebuilds the chain now rather than on the next frame.
  c.read(partyOsQuietProvider);
}

const OsQuietState _game = OsQuietState(fullScreenGame: true);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  test('the setting is on by default', () {
    expect(kGameModeAutoFullScreen.defaultValue, isTrue);
    expect(kGameModeAutoFullScreen.name, 'party_game_mode_auto_fullscreen');
  });

  test(
    'a full-screen game turns Game mode on and its end turns it off',
    () async {
      final ProviderContainer c = await _start();
      expect(c.read(gameModeStateProvider).active, isFalse);

      _report(c, _game);
      expect(c.read(gameModeAutoSourcesProvider), <GameModeSource>{
        GameModeSource.fullScreen,
      });
      expect(c.read(gameModeStateProvider).active, isTrue);

      _report(c, OsQuietState.none);
      expect(c.read(gameModeAutoSourcesProvider), isEmpty);
      expect(c.read(gameModeStateProvider).active, isFalse);
    },
  );

  test('with the setting off nothing samples and nothing turns on', () async {
    final ProviderContainer c = await _start(settingOn: false);
    expect(_samplerBuilds, 0);
    expect(c.read(partyOsQuietProvider), OsQuietState.none);
    expect(c.read(gameModeAutoSourcesProvider), isEmpty);
    expect(_osQuietInContext(c), isFalse);
  });

  test('turning the setting off during a game clears the source', () async {
    final ProviderContainer c = await _start();
    _report(c, _game);
    expect(c.read(gameModeStateProvider).active, isTrue);

    setPartySetting(c, kGameModeAutoFullScreen, false);
    c.read(partyOsQuietProvider);
    expect(c.read(gameModeAutoSourcesProvider), isEmpty);
    expect(c.read(gameModeStateProvider).active, isFalse);
  });

  test(
    'a user turn-off lasts until the game stops being full screen',
    () async {
      final ProviderContainer c = await _start();
      _report(c, _game);
      c.read(gameModeControllerProvider).turnOffForNow();
      expect(c.read(gameModeStateProvider).active, isFalse);
      expect(c.read(gameModeStateProvider).pausedSources, <GameModeSource>{
        GameModeSource.fullScreen,
      });

      // Still the same game: stays off.
      _report(c, const OsQuietState(fullScreenGame: true, osQuiet: true));
      expect(c.read(gameModeStateProvider).active, isFalse);

      // The game closes, then the next one starts: on again.
      _report(c, OsQuietState.none);
      expect(c.read(gameModeStateProvider).pausedSources, isEmpty);
      _report(c, _game);
      expect(c.read(gameModeStateProvider).active, isTrue);
    },
  );

  test('where the game is relative to Party never reaches Game mode', () async {
    final ProviderContainer c = await _start();
    _report(c, _game);
    final GameModeState before = c.read(gameModeStateProvider);
    expect(before.active, isTrue);
    final List<GameModeState> changes = <GameModeState>[];
    c.listen<GameModeState>(
      gameModeStateProvider,
      (GameModeState? previous, GameModeState next) => changes.add(next),
    );

    for (final bool beside in <bool>[true, false, true]) {
      _report(c, OsQuietState(fullScreenGame: true, gameBesideParty: beside));
      expect(c.read(gameModeAutoSourcesProvider), <GameModeSource>{
        GameModeSource.fullScreen,
      });
      expect(c.read(gameModeStateProvider), before);
    }
    expect(changes, isEmpty);

    // A pause also survives the game moving between monitors.
    c.read(gameModeControllerProvider).turnOffForNow();
    _report(c, const OsQuietState(fullScreenGame: true));
    expect(c.read(gameModeStateProvider).active, isFalse);
    expect(c.read(gameModeStateProvider).pausedSources, <GameModeSource>{
      GameModeSource.fullScreen,
    });
  });

  test(
    'Windows quiet hours reach the triage context only with the setting',
    () async {
      final ProviderContainer c = await _start();
      expect(_osQuietInContext(c), isFalse);
      _report(c, const OsQuietState(osQuiet: true));
      expect(_osQuietInContext(c), isTrue);
      // Quiet hours alone do not turn Game mode on.
      expect(c.read(gameModeStateProvider).active, isFalse);

      setPartySetting(c, kGameModeAutoFullScreen, false);
      expect(_osQuietInContext(c), isFalse);
    },
  );

  test('osQuiet mutes the sound of ordinary messages and nothing else', () {
    const TriageContext quiet = TriageContext(osQuiet: true);
    expect(
      decideTriage(PartyUrgency.normal, quiet),
      const TriageDecision(toast: true, sound: false, tts: true),
    );
    for (final PartyUrgency urgency in <PartyUrgency>[
      PartyUrgency.direct,
      PartyUrgency.team,
      PartyUrgency.ambient,
      PartyUrgency.ring,
    ]) {
      expect(
        decideTriage(urgency, quiet),
        decideTriage(urgency, const TriageContext()),
        reason: urgency.name,
      );
    }
    // With Game mode on as well, nothing changes from Game mode alone.
    for (final PartyUrgency urgency in PartyUrgency.values) {
      expect(
        decideTriage(
          urgency,
          const TriageContext(gameMode: true, osQuiet: true),
        ),
        decideTriage(urgency, const TriageContext(gameMode: true)),
        reason: 'game mode, ${urgency.name}',
      );
    }
  });
}

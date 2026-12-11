import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/party/calm_motion/calm_motion_settings.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

import '../../helpers/open_test_database.dart';

/// What the game detection reports; the test moves it by hand.
class _Quiet extends Notifier<OsQuietState> {
  @override
  OsQuietState build() => OsQuietState.none;

  // A setter would not read like the system report it stands in for.
  // ignore: use_setters_to_change_properties
  void report(OsQuietState value) => state = value;
}

final NotifierProvider<_Quiet, OsQuietState> _quiet =
    NotifierProvider<_Quiet, OsQuietState>(_Quiet.new);

int _quietReads = 0;

ProviderContainer _container({required bool throwingQuiet}) {
  _quietReads = 0;
  final ProviderContainer c = ProviderContainer(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
      partyOsQuietProvider.overrideWith((Ref ref) {
        _quietReads++;
        if (throwingQuiet) {
          throw StateError('game detection must not be read');
        }
        return ref.watch(_quiet);
      }),
    ],
  );
  addTearDown(c.dispose);
  return c;
}

void _setCalm(ProviderContainer c, {required bool on}) =>
    c.read(partySettingProvider(kPartyCalmMotionDuringGame).notifier).set(on);

void main() {
  test('off by default, under a party_ storage name', () {
    expect(kPartyCalmMotionDuringGame.defaultValue, isFalse);
    expect(kPartyCalmMotionDuringGame.name, 'party_calm_motion_during_game');
  });

  test('follows the full-screen game while the setting is on', () {
    final ProviderContainer c = _container(throwingQuiet: false);
    _setCalm(c, on: true);
    final List<bool> seen = <bool>[];
    c.listen<bool>(
      partyCalmMotionDuringGameProvider,
      (bool? previous, bool next) => seen.add(next),
      fireImmediately: true,
    );

    c.read(_quiet.notifier).report(const OsQuietState(fullScreenGame: true));
    c.read(partyCalmMotionDuringGameProvider);
    // Beside Party (second monitor) still counts as a game.
    c
        .read(_quiet.notifier)
        .report(
          const OsQuietState(fullScreenGame: true, gameBesideParty: true),
        );
    c.read(partyCalmMotionDuringGameProvider);
    c.read(_quiet.notifier).report(OsQuietState.none);
    c.read(partyCalmMotionDuringGameProvider);

    expect(seen, <bool>[false, true, false]);
  });

  test('setting off: false, and game detection is never read', () {
    final ProviderContainer c = _container(throwingQuiet: true);
    expect(c.read(partyCalmMotionDuringGameProvider), isFalse);
    expect(_quietReads, 0);
  });

  test('no detection (OsQuietState.none) gives false', () {
    final ProviderContainer c = _container(throwingQuiet: false);
    _setCalm(c, on: true);
    expect(c.read(partyCalmMotionDuringGameProvider), isFalse);
    expect(_quietReads, 1);
  });
}

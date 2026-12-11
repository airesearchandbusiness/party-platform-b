import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/accessibility/domain/resolve_reduced_motion.dart';
import 'package:fluxer_app/features/accessibility/presentation/reduced_motion_scope.dart';
import 'package:fluxer_app/features/accessibility/providers/effective_motion_preferences_provider.dart';
import 'package:fluxer_app/party/calm_motion/calm_motion.dart';
import 'package:fluxer_app/party/calm_motion/calm_motion_settings.dart';
import 'package:fluxer_app/party/calm_motion/windows_reduced_motion.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

import '../../helpers/open_test_database.dart';

/// Exactly the composition in `lib/app.dart`, with the Accessibility
/// preferences passed in.
class _AppMotionRoot extends ConsumerWidget {
  const _AppMotionRoot({required this.sync, required this.manualOverride});

  final bool sync;
  final bool manualOverride;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool platformReducedMotion = platformReducedMotionOf(ref, context);
    final bool disableAnimations = appReducedMotion(
      upstreamResolved: resolveReducedMotion(
        syncReducedMotionWithSystem: sync,
        reducedMotionOverride: manualOverride,
        platformReducedMotion: platformReducedMotion,
      ),
      calmDuringGame: ref.watch(partyCalmMotionDuringGameProvider),
    );
    return ReducedMotionScope(
      enabled: disableAnimations,
      child: Builder(
        builder: (BuildContext context) =>
            _Probe(disabled: MediaQuery.disableAnimationsOf(context)),
      ),
    );
  }
}

class _Probe extends StatelessWidget {
  const _Probe({required this.disabled});

  final bool disabled;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _Quiet extends Notifier<OsQuietState> {
  @override
  OsQuietState build() => OsQuietState.none;

  // A setter would not read like the system report it stands in for.
  // ignore: use_setters_to_change_properties
  void report(OsQuietState value) => state = value;
}

final NotifierProvider<_Quiet, OsQuietState> _quiet =
    NotifierProvider<_Quiet, OsQuietState>(_Quiet.new);

bool _windowsAnimationsOn = true;

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  required bool sync,
  bool manualOverride = false,
  bool windowsAnimationsOn = true,
  bool calm = false,
  OsQuietState quiet = OsQuietState.none,
}) async {
  _windowsAnimationsOn = windowsAnimationsOn;
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
      androidAnimatorDurationDisabledProvider.overrideWith(
        (Ref ref) => Stream<bool>.value(false),
      ),
      partyWindowsAnimationProbeProvider.overrideWithValue(
        () => _windowsAnimationsOn,
      ),
      partyOsQuietProvider.overrideWith((Ref ref) => ref.watch(_quiet)),
    ],
  );
  addTearDown(container.dispose);
  container
      .read(partySettingProvider(kPartyCalmMotionDuringGame).notifier)
      .set(calm);
  container.read(_quiet.notifier).report(quiet);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MediaQuery(
        data: const MediaQueryData(),
        child: _AppMotionRoot(sync: sync, manualOverride: manualOverride),
      ),
    ),
  );
  return container;
}

bool _disabled(WidgetTester tester) =>
    tester.widget<_Probe>(find.byType(_Probe)).disabled;

const OsQuietState _game = OsQuietState(fullScreenGame: true);

void main() {
  testWidgets('Sync on follows Windows animation effects off', (
    WidgetTester tester,
  ) async {
    await _pump(tester, sync: true, windowsAnimationsOn: false);
    expect(_disabled(tester), isTrue);
  });

  testWidgets('Sync on with Windows animation effects on', (
    WidgetTester tester,
  ) async {
    await _pump(tester, sync: true);
    expect(_disabled(tester), isFalse);
  });

  testWidgets('Sync off: the manual choice wins over Windows', (
    WidgetTester tester,
  ) async {
    await _pump(tester, sync: false, windowsAnimationsOn: false);
    expect(_disabled(tester), isFalse);
  });

  for (final bool sync in <bool>[true, false]) {
    testWidgets('calm motion with a game reduces motion (sync $sync)', (
      WidgetTester tester,
    ) async {
      await _pump(tester, sync: sync, calm: true, quiet: _game);
      expect(_disabled(tester), isTrue);
    });
  }

  testWidgets('calm motion without a game changes nothing', (
    WidgetTester tester,
  ) async {
    await _pump(tester, sync: true, calm: true);
    expect(_disabled(tester), isFalse);
  });

  testWidgets('the game ending turns it back off', (WidgetTester tester) async {
    final ProviderContainer c = await _pump(
      tester,
      sync: true,
      calm: true,
      quiet: _game,
    );
    expect(_disabled(tester), isTrue);
    c.read(_quiet.notifier).report(OsQuietState.none);
    await tester.pump();
    expect(_disabled(tester), isFalse);
  });
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/play_times/play_reminder_binding.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';

import '../../../helpers/input_modality_override.dart';
import '../../../helpers/instance_runtime_config_override.dart';
import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_l10n.dart';
import 'play_times_support.dart';

/// Wednesday, 15 July 2026, 14:00 in Berlin.
final DateTime kTestNow = DateTime.utc(2026, 7, 15, 12);

/// Sets the real window size and text scale, so layout tests see what the
/// player sees.
void setTestWindow(
  WidgetTester tester, {
  Size size = const Size(1000, 800),
  double textScale = 1,
}) {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}

/// Shows [child] in the app's theme, at [clock]'s time in Berlin. Settings
/// live in memory only.
Future<ProviderContainer> pumpPlayTimes(
  WidgetTester tester,
  Widget child, {
  required FakeClock clock,
  bool use12Hour = false,
  bool touch = false,
  bool reducedMotion = true,
  bool supported = true,
  TextDirection textDirection = TextDirection.ltr,
  FluxerDatabase? database,
  List<Override> overrides = const <Override>[],
}) async {
  final FluxerColorTheme colors = buildDarkColorTheme();
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(database ?? openTestDatabase()),
      instanceRuntimeConfigOverride(),
      currentUserIdProvider.overrideWithValue('a'),
      authStateProvider.overrideWithValue(true),
      inputModalityOverride(touch: touch),
      playTimeClockProvider.overrideWithValue(clock.now),
      playTimeOffsetProvider.overrideWithValue(berlinOffset),
      use12HourTimeFormatProvider.overrideWithValue(use12Hour),
      playRemindersSupportedProvider.overrideWithValue(supported),
      ...overrides,
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colors,
          textTheme: FluxerTextTheme.fromColors(colors),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        builder: (BuildContext context, Widget? app) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(disableAnimations: reducedMotion),
          child: Directionality(textDirection: textDirection, child: app!),
        ),
        home: Scaffold(body: child),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return container;
}

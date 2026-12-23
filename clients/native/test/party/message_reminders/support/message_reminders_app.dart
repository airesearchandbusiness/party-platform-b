import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';

import '../../../helpers/input_modality_override.dart';
import '../../../helpers/test_l10n.dart';
import 'message_reminders_support.dart';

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

/// Shows [child] in the app's theme on a desktop, signed in as [kMe].
Future<ProviderContainer> pumpReminders(
  WidgetTester tester,
  Widget child, {
  FakeClock? clock,
  FluxerDatabase? database,
  List<MessageReminder> reminders = const <MessageReminder>[],
  bool use12Hour = false,
  bool isDesktop = true,
  TextDirection textDirection = TextDirection.ltr,
  List<Override> overrides = const <Override>[],
}) async {
  final FluxerColorTheme colors = buildDarkColorTheme();
  final ProviderContainer container = newContainer(
    clock: clock ?? FakeClock(),
    database: database,
    isDesktop: isDesktop,
    overrides: <Override>[
      inputModalityOverride(touch: false),
      use12HourTimeFormatProvider.overrideWithValue(use12Hour),
      ...overrides,
    ],
  );
  for (final MessageReminder reminder in reminders) {
    notifierOf(container).set(reminder, accountId: kMe);
  }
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
          data: MediaQuery.of(context).copyWith(disableAnimations: true),
          child: Directionality(textDirection: textDirection, child: app!),
        ),
        home: Scaffold(body: child),
      ),
    ),
  );
  await tester.pump();
  return container;
}

/// Lets a toast and what it started end before the test does.
Future<void> finish(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 12));
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 1));
}

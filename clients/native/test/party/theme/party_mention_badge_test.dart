import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_mode.dart';
import 'package:fluxer_app/core/theme/themes/coal.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/core/theme/themes/dark_legacy.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/features/ui/badge/fluxer_badge.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/theme/party_comfort_colors.dart';
import 'package:fluxer_app/party/theme/party_comfort_settings.dart';
import 'package:fluxer_app/party/theme/party_readability_scope.dart';

import '../../helpers/open_test_database.dart';
import '../names/support/name_site_harness.dart';

final Map<FluxerThemeMode, FluxerColorTheme Function()> _themes =
    <FluxerThemeMode, FluxerColorTheme Function()>{
      FluxerThemeMode.dark: buildDarkColorTheme,
      FluxerThemeMode.darkLegacy: buildDarkLegacyColorTheme,
      FluxerThemeMode.light: buildLightColorTheme,
      FluxerThemeMode.coal: buildCoalColorTheme,
    };

Widget _app(Widget child, {FluxerColorTheme? colors, double textScale = 1}) {
  final FluxerColorTheme colorTheme = colors ?? buildDarkColorTheme();
  return MediaQuery(
    data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
    child: MaterialApp(
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: Scaffold(body: Center(child: child)),
    ),
  );
}

Color _fill(WidgetTester tester) {
  final Container pill = tester.widget<Container>(
    find.descendant(
      of: find.byType(FluxerBadge),
      matching: find.byType(Container),
    ),
  );
  return (pill.decoration! as BoxDecoration).color!;
}

void main() {
  for (final MapEntry<FluxerThemeMode, FluxerColorTheme Function()> theme
      in _themes.entries) {
    for (final PartyContrastLevel level in PartyContrastLevel.values) {
      testWidgets('the pill fill is readable, or upstream as designed, in '
          '${theme.key.apiValue}, '
          '${level.name}', (WidgetTester tester) async {
        final FluxerColorTheme colors = applyPartyComfortColors(
          theme.value(),
          mode: theme.key,
          level: level,
          softerText: false,
          osHighContrast: false,
        );
        await tester.pumpWidget(
          ProviderScope(
            overrides: <Override>[
              fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
            ],
            child: _app(
              const PartyReadabilityScope(child: FluxerBadge.count(count: 7)),
              colors: colors,
            ),
          ),
        );
        setContrastLevel(tester.element(find.byType(FluxerBadge)), level);
        await tester.pump();

        final widgets.Text text = tester.widget<widgets.Text>(find.text('7'));
        expect(text.style!.color, Colors.white);
        if (level == PartyContrastLevel.asDesigned) {
          // As designed means as designed: upstream's fill, unchanged.
          expect(_fill(tester), colors.statusDanger);
        } else {
          expect(
            contrastRatio(Colors.white, _fill(tester)),
            greaterThanOrEqualTo(4.5),
          );
        }
        await releaseTestWidgetTree(tester);
      });
    }
  }

  testWidgets('the pill is 20 px tall at text scale 1.0', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app(const FluxerBadge.count(count: 7)));
    expect(tester.getSize(find.byType(FluxerBadge)).height, 20);
  });

  testWidgets('a text scale below 1.0 keeps the 11 px count and 20 px pill', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _app(const FluxerBadge.count(count: 99), textScale: 0.8),
    );
    final widgets.Text text = tester.widget<widgets.Text>(find.text('99'));
    expect(text.textScaler!.scale(11), 11);
    expect(tester.getSize(find.byType(FluxerBadge)).height, 20);
    final double small = tester.getSize(find.text('99')).width;

    await tester.pumpWidget(_app(const FluxerBadge.count(count: 99)));
    expect(tester.getSize(find.text('99')).width, closeTo(small, 0.01));
  });

  testWidgets('the count follows the text scale up to 1.3', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app(const FluxerBadge.count(count: 99)));
    final double plain = tester.getSize(find.text('99')).width;

    await tester.pumpWidget(
      _app(const FluxerBadge.count(count: 99), textScale: 1.3),
    );
    final double scaled = tester.getSize(find.text('99')).width;
    expect(scaled, closeTo(plain * 1.3, 1));

    await tester.pumpWidget(
      _app(const FluxerBadge.count(count: 99), textScale: 2),
    );
    expect(tester.getSize(find.text('99')).width, closeTo(scaled, 0.01));
  });

  testWidgets('no overflow at text scale 2.0', (WidgetTester tester) async {
    for (final Widget badge in const <Widget>[
      FluxerBadge.count(count: 150),
      FluxerBadge.count(count: 3, cutoutColor: Color(0xFF121214)),
      FluxerBadge.label(text: 'NEW'),
    ]) {
      await tester.pumpWidget(_app(badge, textScale: 2));
      expect(tester.takeException(), isNull);
      final Rect pill = tester.getRect(find.byType(FluxerBadge));
      final Rect text = tester.getRect(
        find.descendant(
          of: find.byType(FluxerBadge),
          matching: find.byType(widgets.Text),
        ),
      );
      expect(pill.height, greaterThanOrEqualTo(20));
      expect(pill.contains(text.topLeft), isTrue);
      expect(
        pill.contains(text.bottomRight - const Offset(0.01, 0.01)),
        isTrue,
      );
    }
  });
}

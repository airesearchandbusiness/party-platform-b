import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/themes/coal.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/core/theme/themes/dark_legacy.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/connection_history/connection_history_strip.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';
import 'package:fluxer_app/party/connection_history/history_timeline.dart';
import 'package:fluxer_app/party/theme/contrast.dart';

import 'support/history_app.dart';
import 'support/history_fakes.dart';

void main() {
  for (final (String name, FluxerColorTheme theme)
      in <(String, FluxerColorTheme)>[
        ('dark', buildDarkColorTheme()),
        ('light', buildLightColorTheme()),
        ('coal', buildCoalColorTheme()),
        ('legacy dark', buildDarkLegacyColorTheme()),
      ]) {
    testWidgets('every bar stands out in $name', (WidgetTester tester) async {
      late HistoryStripColors colors;
      late Color surface;
      await pumpHistoryApp(
        tester,
        colors: theme,
        child: Builder(
          builder: (BuildContext context) {
            colors = HistoryStripColors.of(context);
            surface = historyDialogSurface(context);
            return const SizedBox.shrink();
          },
        ),
      );
      expect(surface.a, 1);
      for (final HistoryState state in HistoryState.values) {
        expect(
          contrastRatio(colors.forState(state), surface),
          greaterThanOrEqualTo(kWcagMinimumNonTextContrast),
          reason: state.name,
        );
      }
    });
  }

  test('no two states look alike without colour', () {
    // The height tells the states apart, except these two pairs, which
    // differ by pattern: outline against fill, and dashes against a bar.
    expect(
      HistoryStripPainter.heightOf(HistoryState.ratedFine),
      HistoryStripPainter.heightOf(HistoryState.good),
    );
    expect(HistoryStripPainter.heightOf(HistoryState.unknown), isNull);
    expect(<double?>{
      for (final HistoryState state in HistoryState.values)
        HistoryStripPainter.heightOf(state),
    }, hasLength(HistoryState.values.length - 1));
  });

  for (final TextDirection direction in TextDirection.values) {
    testWidgets('the oldest is at the reading start in ${direction.name}', (
      WidgetTester tester,
    ) async {
      await pumpHistoryApp(
        tester,
        direction: direction,
        child: Center(
          child: SizedBox(
            width: 60,
            child: ConnectionHistoryStrip(
              call: callOf(
                elapsed: const Duration(seconds: 100),
                slices: const <HistorySlice>[
                  HistorySlice(index: 0, measuredPoorMs: 10000),
                ],
              ),
              window: HistoryWindow.wholeCall,
              colors: const HistoryStripColors(
                good: Color(0xFF00FF00),
                fair: Color(0xFFFFFF00),
                poor: Color(0xFFFF0000),
                unknown: Color(0xFF888888),
              ),
              semanticLabel: 'timeline',
            ),
          ),
        ),
      );
      // Ten columns of 6 with a gap of 2; Poor takes 85 % of the height.
      final double left = direction == TextDirection.ltr ? 1 : 55;
      expect(
        find.descendant(
          of: find.byType(ConnectionHistoryStrip),
          matching: find.byType(CustomPaint),
        ),
        paints..something((Symbol method, List<dynamic> arguments) {
          if (method != #drawRect) {
            return false;
          }
          final Rect rect = arguments[0] as Rect;
          return rect.left == left && rect.height == 34;
        }),
      );
    });
  }
}

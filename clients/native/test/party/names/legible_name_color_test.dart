import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_color_override_scope.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/coal.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/names/legible_name_color.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:material_color_utilities/material_color_utilities.dart'
    show Hct;

double _hueDrift(Color a, Color b) {
  final double d =
      (Hct.fromInt(a.toARGB32()).hue - Hct.fromInt(b.toARGB32()).hue).abs();
  return d > 180 ? 360 - d : d;
}

void main() {
  setUp(debugClearPartyLegibleNameMemo);

  test('a dark navy role on coal is lifted to 4.5:1 and stays navy', () {
    const Color navy = Color(0xFF1F2A6B);
    final Color surface = buildCoalColorTheme().chatBackground;
    expect(contrastRatio(navy, surface), lessThan(4.5));

    final Color lifted = partyLegibleNameColor(navy, surface);

    expect(contrastRatio(lifted, surface), greaterThanOrEqualTo(4.5));
    expect(_hueDrift(navy, lifted), lessThanOrEqualTo(5));
  });

  test('a bright yellow role on light is darkened to 4.5:1', () {
    const Color yellow = Color(0xFFFFEB3B);
    final Color surface = buildLightColorTheme().chatBackground;
    expect(contrastRatio(yellow, surface), lessThan(4.5));

    final Color darkened = partyLegibleNameColor(yellow, surface);

    expect(contrastRatio(darkened, surface), greaterThanOrEqualTo(4.5));
    expect(
      Hct.fromInt(darkened.toARGB32()).tone,
      lessThan(Hct.fromInt(yellow.toARGB32()).tone),
    );
  });

  test('a readable role colour comes back unchanged', () {
    const Color pink = Color(0xFFFF73FA);
    final Color surface = buildCoalColorTheme().chatBackground;
    expect(partyLegibleNameColor(pink, surface), pink);
  });

  test('the memo keeps the 512 most recently used pairs', () {
    const Color surface = Color(0xFF000000);
    Color role(int i) => Color(0xFF000000 | i);
    for (int i = 0; i < kPartyLegibleNameMemoSize; i++) {
      partyLegibleNameColor(role(i), surface);
    }
    expect(debugPartyLegibleNameMemoContains(role(0), surface), isTrue);
    // Using the oldest pair makes it the most recent one.
    partyLegibleNameColor(role(0), surface);

    partyLegibleNameColor(role(kPartyLegibleNameMemoSize), surface);

    expect(debugPartyLegibleNameMemoContains(role(0), surface), isTrue);
    expect(debugPartyLegibleNameMemoContains(role(1), surface), isFalse);
    expect(
      debugPartyLegibleNameMemoContains(
        role(kPartyLegibleNameMemoSize),
        surface,
      ),
      isTrue,
    );
  });

  test('a memo hit returns the identical colour', () {
    const Color navy = Color(0xFF1F2A6B);
    const Color surface = Color(0xFF000000);
    final Color first = partyLegibleNameColor(navy, surface);
    expect(identical(partyLegibleNameColor(navy, surface), first), isTrue);
  });

  testWidgets(
    'names are not lifted inside a colour override scope (wallpaper of the '
    'opposite tone), whose chat surface is not what they are drawn on',
    (WidgetTester tester) async {
      const Color navy = Color(0xFF1F2A6B);
      final FluxerColorTheme coal = buildCoalColorTheme();
      final FluxerColorTheme light = buildLightColorTheme();
      Color? outside;
      Color? inside;
      await tester.pumpWidget(
        MaterialApp(
          theme: buildFluxerTheme(
            colorTheme: coal,
            textTheme: FluxerTextTheme.fromColors(coal),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: Column(
            children: <Widget>[
              Builder(
                builder: (BuildContext context) {
                  outside = context.partyNameColor(navy);
                  return const SizedBox.shrink();
                },
              ),
              FluxerColorOverrideScope(
                colors: light,
                textStyles: FluxerTextTheme.fromColors(light),
                child: Builder(
                  builder: (BuildContext context) {
                    inside = context.partyNameColor(navy, opacity: 0.64);
                    return const SizedBox.shrink();
                  },
                ),
              ),
            ],
          ),
        ),
      );

      expect(outside, isNot(navy));
      expect(
        contrastRatio(outside!, coal.chatBackground),
        greaterThanOrEqualTo(4.5),
      );
      expect(inside, navy.withValues(alpha: 0.64));
    },
  );
}

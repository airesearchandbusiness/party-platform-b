import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:material_color_utilities/material_color_utilities.dart'
    show Hct;

const Color _white = Color(0xFFFFFFFF);
const Color _black = Color(0xFF000000);

/// Dark's chat surface and light's, from the theme builders.
const Color _darkChat = Color(0xFF1A181E);
const Color _lightChat = Color(0xFFEBECEF);

Color _hsl(double hue, double saturation, double lightness) =>
    HSLColor.fromAHSL(1, hue, saturation / 100, lightness / 100).toColor();

double _hueDistance(double a, double b) {
  final double d = (a - b).abs() % 360;
  return d > 180 ? 360 - d : d;
}

/// Scans from [start]'s tone towards [towards] in quarter steps, keeping hue
/// and chroma, and returns the first tone that meets [minimum], or null.
double? _nearestPassingTone(
  Hct start,
  double alpha,
  Color background,
  double minimum, {
  required double towards,
}) {
  final double step = towards > start.tone ? 0.25 : -0.25;
  for (
    double tone = start.tone;
    step > 0 ? tone <= towards : tone >= towards;
    tone += step
  ) {
    final Color candidate = Color(
      Hct.from(start.hue, start.chroma, tone).toInt(),
    ).withValues(alpha: alpha);
    if (contrastRatioOver(candidate, background) >= minimum) {
      return tone;
    }
  }
  return null;
}

void main() {
  group('relativeLuminance', () {
    test('runs from 0 for black to 1 for white', () {
      expect(relativeLuminance(_black), 0);
      expect(relativeLuminance(_white), closeTo(1, 1e-12));
    });

    test('linearises sRGB with the 0.04045 threshold', () {
      // 0.04 is below 0.04045, so it is divided by 12.92. WCAG 2.0's older
      // 0.03928 threshold would have taken the power curve and given
      // 0.0030940 instead.
      const Color dim = Color.from(
        alpha: 1,
        red: 0.04,
        green: 0.04,
        blue: 0.04,
      );
      expect(relativeLuminance(dim), closeTo(0.04 / 12.92, 1e-12));
      // 50% grey: ((128 / 255 + 0.055) / 1.055) ^ 2.4.
      expect(
        relativeLuminance(const Color(0xFF808080)),
        closeTo(0.2158605, 1e-6),
      );
    });

    test('weights red, green and blue 0.2126, 0.7152, 0.0722', () {
      expect(relativeLuminance(const Color(0xFFFF0000)), closeTo(0.2126, 1e-9));
      expect(relativeLuminance(const Color(0xFF00FF00)), closeTo(0.7152, 1e-9));
      expect(relativeLuminance(const Color(0xFF0000FF)), closeTo(0.0722, 1e-9));
    });
  });

  group('contrastRatio', () {
    test('is 21 for white on black and 1 for a colour on itself', () {
      expect(contrastRatio(_white, _black), closeTo(21, 1e-12));
      expect(contrastRatio(_darkChat, _darkChat), 1);
    });

    test('does not depend on argument order', () {
      expect(
        contrastRatio(_darkChat, _lightChat),
        contrastRatio(_lightChat, _darkChat),
      );
    });

    // Worked examples from the theme-tokens map, section 2.10. The
    // known-failure comments in theme_contrast_test.dart quote these.
    final List<({Color fg, Color bg, double ratio, String what})> examples =
        <({Color fg, Color bg, double ratio, String what})>[
          (
            fg: const Color(0xFFF4F4F6),
            bg: _darkChat,
            ratio: 16.0205,
            what: 'dark textPrimary on the chat surface',
          ),
          (
            fg: _white,
            bg: const Color(0xFFE53734),
            ratio: 4.2617,
            what: 'mention badge text on statusDanger',
          ),
          (
            fg: _black,
            bg: const Color(0xFFE53734),
            ratio: 4.9277,
            what: 'black badge text on statusDanger',
          ),
          (
            fg: _white,
            bg: const Color(0xFFE32926),
            ratio: 4.5540,
            what: 'badge text on danger red at lightness 52%',
          ),
          (
            fg: const Color(0xFFE84D4A),
            bg: _darkChat,
            ratio: 4.6857,
            what: 'danger red at lightness 60% on the dark chat surface',
          ),
          (
            fg: const Color(0xFF07709D),
            bg: _lightChat,
            ratio: 4.6615,
            what: 'link blue at lightness 32% on the light chat surface',
          ),
          (
            fg: const Color(0xFF0077B6),
            bg: _lightChat,
            ratio: 4.1206,
            what: 'a darker focus blue on the light chat surface',
          ),
          (
            fg: const Color(0xFF0077B6),
            bg: _darkChat,
            ratio: 3.6153,
            what: 'the same focus blue on the dark chat surface',
          ),
          (
            fg: const Color(0xFF00B0F4),
            bg: _lightChat,
            ratio: 2.0874,
            what: 'focusPrimary on the light chat surface',
          ),
          (
            fg: const Color(0xFF00B0F4),
            bg: _darkChat,
            ratio: 7.1368,
            what: 'focusPrimary on the dark chat surface',
          ),
        ];
    for (final ({Color fg, Color bg, double ratio, String what}) example
        in examples) {
      test('${example.what} is ${example.ratio.toStringAsFixed(4)}:1', () {
        expect(
          contrastRatio(example.fg, example.bg),
          closeTo(example.ratio, 1e-4),
        );
      });
    }

    test('refuses a translucent colour', () {
      expect(
        () => contrastRatio(_white.withValues(alpha: 0.5), _black),
        throwsArgumentError,
      );
      expect(
        () => contrastRatio(_white, _black.withValues(alpha: 0.5)),
        throwsArgumentError,
      );
    });

    test('exposes the WCAG 2.2 AA minimums', () {
      expect(kWcagMinimumTextContrast, 4.5);
      expect(kWcagMinimumLargeTextContrast, 3);
      expect(kWcagMinimumNonTextContrast, 3);
    });
  });

  group('compositeOver', () {
    test('blends a translucent colour channel by channel', () {
      // Dark's selected-row fill: white at 10% over the chat surface.
      final Color seen = compositeOver(
        _white.withValues(alpha: 0.1),
        _darkChat,
      );
      expect(seen.a, 1);
      expect(seen.r, closeTo(0.1 + 0.9 * 0x1A / 255, 1e-9));
      expect(seen.g, closeTo(0.1 + 0.9 * 0x18 / 255, 1e-9));
      expect(seen.b, closeTo(0.1 + 0.9 * 0x1E / 255, 1e-9));
      // The map's 1.33:1 for that fill.
      expect(contrastRatio(seen, _darkChat), closeTo(1.3314, 1e-4));
      expect(
        contrastRatioOver(_white.withValues(alpha: 0.1), _darkChat),
        contrastRatio(seen, _darkChat),
      );
    });

    test('matches Color.alphaBlend', () {
      final Color fill = const Color(0xFF3B82F6).withValues(alpha: 0.2);
      final Color ours = compositeOver(fill, _lightChat);
      final Color flutters = Color.alphaBlend(fill, _lightChat);
      expect(ours.r, closeTo(flutters.r, 1e-9));
      expect(ours.g, closeTo(flutters.g, 1e-9));
      expect(ours.b, closeTo(flutters.b, 1e-9));
      expect(ours.a, 1);
    });

    test('returns an opaque foreground unchanged', () {
      expect(compositeOver(_darkChat, _white), _darkChat);
    });

    test('puts a translucent background on its base first', () {
      final Color halfBlack = _black.withValues(alpha: 0.5);
      final Color halfWhite = _white.withValues(alpha: 0.5);
      // Black at 50% over white is 0.5 grey; white at 50% over that is 0.75.
      final Color seen = compositeOver(halfWhite, halfBlack, base: _white);
      expect(seen.a, 1);
      expect(seen.r, closeTo(0.75, 1e-9));
      expect(seen.g, closeTo(0.75, 1e-9));
      expect(seen.b, closeTo(0.75, 1e-9));
      expect(
        contrastRatioOver(halfWhite, halfBlack, base: _white),
        closeTo(
          contrastRatio(
            seen,
            const Color.from(alpha: 1, red: 0.5, green: 0.5, blue: 0.5),
          ),
          1e-12,
        ),
      );
    });

    test('refuses a translucent background without an opaque base', () {
      final Color halfBlack = _black.withValues(alpha: 0.5);
      expect(() => compositeOver(_white, halfBlack), throwsArgumentError);
      expect(
        () => compositeOver(_white, halfBlack, base: halfBlack),
        throwsArgumentError,
      );
    });
  });

  group('ensureContrast', () {
    test('returns a passing colour itself', () {
      const Color text = Color(0xFFF4F4F6);
      expect(ensureContrast(text, _darkChat, 4.5), same(text));
      final Color fill = _white.withValues(alpha: 0.1);
      expect(ensureContrast(fill, _darkChat, 1.3), same(fill));
    });

    test('lifts dark danger text to 4.5:1 with the smallest tone change', () {
      final Color danger = _hsl(1, 77, 55);
      final Color fixed = ensureContrast(danger, _darkChat, 4.5);
      expect(contrastRatio(fixed, _darkChat), greaterThanOrEqualTo(4.5));

      final Hct before = Hct.fromInt(danger.toARGB32());
      final Hct after = Hct.fromInt(fixed.toARGB32());
      expect(after.tone, greaterThan(before.tone));
      expect(_hueDistance(after.hue, before.hue), lessThan(2));
      expect((after.chroma - before.chroma).abs(), lessThan(3));
      // A tone half a step closer to the original no longer passes.
      final Color closer = Color(
        Hct.from(before.hue, before.chroma, after.tone - 0.5).toInt(),
      );
      expect(contrastRatio(closer, _darkChat), lessThan(4.5));
    });

    test('darkens light link text to 4.5:1', () {
      final Color link = _hsl(198, 92, 45);
      final Color fixed = ensureContrast(link, _lightChat, 4.5);
      expect(contrastRatio(fixed, _lightChat), greaterThanOrEqualTo(4.5));
      final Hct before = Hct.fromInt(link.toARGB32());
      final Hct after = Hct.fromInt(fixed.toARGB32());
      expect(after.tone, lessThan(before.tone));
      expect(_hueDistance(after.hue, before.hue), lessThan(2));
    });

    test('goes the nearer way when lighter and darker both pass', () {
      // On mid grey #777777 (tone 50) both directions reach 3:1: lighter
      // from tone 84.7 up, darker from tone 19.0 down.
      const Color grey = Color(0xFF777777);
      final Hct midGrey = Hct.fromInt(0xFF808080);
      final Color up = ensureContrast(const Color(0xFF808080), grey, 3);
      // From tone 53.6, lighter is 31 away and darker 34.6.
      expect(Hct.fromInt(up.toARGB32()).tone, greaterThan(midGrey.tone));
      expect(Hct.fromInt(up.toARGB32()).tone, closeTo(84.7, 0.5));
      expect(contrastRatio(up, grey), greaterThanOrEqualTo(3));

      final Hct darkGrey = Hct.fromInt(0xFF6A6A6A);
      final Color down = ensureContrast(const Color(0xFF6A6A6A), grey, 3);
      // From tone 45, darker is 26 away and lighter 40.
      expect(Hct.fromInt(down.toARGB32()).tone, lessThan(darkGrey.tone));
      expect(Hct.fromInt(down.toARGB32()).tone, closeTo(19.0, 0.5));
      expect(contrastRatio(down, grey), greaterThanOrEqualTo(3));
    });

    test('finds a badge red that white text can sit on', () {
      final Color danger = _hsl(1, 77, 55);
      final Color fill = ensureContrast(danger, _white, 4.5);
      expect(contrastRatio(_white, fill), greaterThanOrEqualTo(4.5));
      expect(
        Hct.fromInt(fill.toARGB32()).tone,
        lessThan(Hct.fromInt(danger.toARGB32()).tone),
      );
    });

    test('keeps the opacity of a translucent colour', () {
      const Color coal = Color(0xFF020203);
      final Color fill = const Color(0xFF808080).withValues(alpha: 0.3);
      final Color fixed = ensureContrast(fill, coal, 2);
      expect(fixed.a, closeTo(0.3, 1e-9));
      expect(contrastRatioOver(fixed, coal), greaterThanOrEqualTo(2));
    });

    test('returns the strongest tone when the minimum is out of reach', () {
      const Color grey = Color(0xFF777777);
      // Neither white (about 4.5:1) nor black (about 4.7:1) reaches 7:1 here.
      final Color best = ensureContrast(const Color(0xFF7A7A7A), grey, 7);
      expect(best, _black);
      // At 8% opacity even white cannot reach 1.3:1 on coal.
      const Color coal = Color(0xFF020203);
      final Color faint = ensureContrast(
        _white.withValues(alpha: 0.08),
        coal,
        1.3,
      );
      expect(faint.a, closeTo(0.08, 1e-9));
      expect(faint.toARGB32() & 0xFFFFFF, 0xFFFFFF);
    });

    test('accepts a translucent background on an opaque base', () {
      final Color tint = _hsl(1, 77, 60).withValues(alpha: 0.1);
      const Color panel = Color(0xFF151419);
      final Color icon = ensureContrast(_hsl(1, 77, 40), tint, 3, base: panel);
      expect(
        contrastRatioOver(icon, tint, base: panel),
        greaterThanOrEqualTo(3),
      );
      expect(() => ensureContrast(_white, tint, 3), throwsArgumentError);
    });

    test('meets every reachable minimum and leaves passing colours alone', () {
      final List<Color> backgrounds = <Color>[
        _black,
        _white,
        const Color(0xFF020203),
        _darkChat,
        _lightChat,
        const Color(0xFF777777),
        _hsl(242, 70, 55),
        _hsl(45, 93, 50),
      ];
      final List<Color> foregrounds = <Color>[
        for (double hue = 0; hue < 360; hue += 45)
          for (final double lightness in <double>[15, 35, 50, 65, 85])
            _hsl(hue, 80, lightness),
        const Color(0xFF808080),
        _white.withValues(alpha: 0.6),
        _hsl(152, 72, 40).withValues(alpha: 0.5),
      ];
      for (final Color background in backgrounds) {
        for (final Color foreground in foregrounds) {
          for (final double minimum in <double>[1.5, 3, 4.5, 7]) {
            final Color result = ensureContrast(
              foreground,
              background,
              minimum,
            );
            final String context =
                '${foreground.toARGB32().toRadixString(16)} on '
                '${background.toARGB32().toRadixString(16)}, $minimum:1';
            expect(result.a, closeTo(foreground.a, 1e-9), reason: context);
            if (contrastRatioOver(foreground, background) >= minimum) {
              expect(result, same(foreground), reason: context);
              continue;
            }
            final double best = <double>[
              contrastRatioOver(
                _white.withValues(alpha: foreground.a),
                background,
              ),
              contrastRatioOver(
                _black.withValues(alpha: foreground.a),
                background,
              ),
            ].reduce((double a, double b) => a > b ? a : b);
            if (best >= minimum) {
              expect(
                contrastRatioOver(result, background),
                greaterThanOrEqualTo(minimum),
                reason: context,
              );
              final Hct before = Hct.fromInt(
                foreground.withValues(alpha: 1).toARGB32(),
              );
              final Hct after = Hct.fromInt(
                result.withValues(alpha: 1).toARGB32(),
              );
              if (after.chroma > 15) {
                expect(
                  _hueDistance(after.hue, before.hue),
                  lessThan(3),
                  reason: context,
                );
              }
              // No passing tone in the other direction is nearer than the
              // one chosen (scanned in quarter steps, so allow a step).
              final double moved = after.tone - before.tone;
              final double? other = _nearestPassingTone(
                before,
                foreground.a,
                background,
                minimum,
                towards: moved > 0 ? 0 : 100,
              );
              if (other != null) {
                expect(
                  moved.abs(),
                  lessThanOrEqualTo((other - before.tone).abs() + 0.3),
                  reason: '$context: tone $other is nearer',
                );
              }
            } else {
              expect(
                contrastRatioOver(result, background),
                closeTo(best, 1e-9),
                reason: context,
              );
            }
          }
        }
      }
    });
  });
}

import 'dart:math' as math;
import 'dart:ui';

import 'package:material_color_utilities/material_color_utilities.dart'
    show Hct;

// WCAG 2.2 contrast maths (https://www.w3.org/TR/WCAG22/).
//
// Relative luminance ("relative luminance" in the glossary), per sRGB channel
// c in 0..1:
//   c <= 0.04045 ? c / 12.92 : ((c + 0.055) / 1.055) ^ 2.4
//   L = 0.2126 * R + 0.7152 * G + 0.0722 * B
// WCAG 2.0 and 2.1 printed 0.03928 as the threshold; WCAG 2.2 notes the sRGB
// value 0.04045. No 8-bit channel value lies between the two, so both give the
// same result for 8-bit colours.
//
// Contrast ratio ("contrast ratio" in the glossary):
//   (L1 + 0.05) / (L2 + 0.05), where L1 is the lighter of the two.
//
// Minimums for level AA: SC 1.4.3 Contrast (Minimum) asks 4.5:1 for text and
// 3:1 for large text (at least 18 pt, or 14 pt bold); SC 1.4.11 Non-text
// Contrast asks 3:1 for the parts of UI components and graphics needed to
// understand them, including state indicators and focus rings.
//
// Translucent colours have no contrast of their own. They are composited first
// with Porter-Duff source-over on gamma-encoded sRGB channels, which is what
// Color.alphaBlend and the renderer's default blending do.

/// WCAG 2.2 SC 1.4.3 minimum for text below the large-text size.
const double kWcagMinimumTextContrast = 4.5;

/// WCAG 2.2 SC 1.4.3 minimum for large text (18 pt, or 14 pt bold).
const double kWcagMinimumLargeTextContrast = 3;

/// WCAG 2.2 SC 1.4.11 minimum for UI components, state indicators, focus
/// rings and graphics.
const double kWcagMinimumNonTextContrast = 3;

/// WCAG relative luminance of [color], from 0 (black) to 1 (white).
///
/// Alpha is ignored: composite a translucent colour with [compositeOver]
/// first. Colours in another colour space are converted to sRGB.
double relativeLuminance(Color color) {
  final Color srgb = _toSrgb(color);
  return 0.2126 * _linearize(srgb.r) +
      0.7152 * _linearize(srgb.g) +
      0.0722 * _linearize(srgb.b);
}

/// WCAG contrast ratio between two opaque colours, from 1 to 21.
///
/// The order of the arguments does not matter. Throws an [ArgumentError] for
/// a translucent colour, because its contrast depends on what is behind it:
/// use [contrastRatioOver] or [compositeOver] for those.
double contrastRatio(Color a, Color b) {
  _checkOpaque(a, 'a');
  _checkOpaque(b, 'b');
  final double la = relativeLuminance(a);
  final double lb = relativeLuminance(b);
  final double lighter = la > lb ? la : lb;
  final double darker = la > lb ? lb : la;
  return (lighter + 0.05) / (darker + 0.05);
}

/// Contrast ratio of [foreground] as it is seen over [background].
///
/// A translucent [foreground] is composited over [background] first. A
/// translucent [background] needs the opaque [base] it is drawn on.
double contrastRatioOver(Color foreground, Color background, {Color? base}) {
  final Color surface = _opaqueSurface(background, base);
  return contrastRatio(compositeOver(foreground, surface), surface);
}

/// The opaque colour seen when [foreground] is drawn over [background].
///
/// When [background] is itself translucent it is first composited over
/// [base], which must then be given and be opaque. Throws an [ArgumentError]
/// when the result would still be see-through.
Color compositeOver(Color foreground, Color background, {Color? base}) {
  final Color surface = _opaqueSurface(background, base);
  final Color top = _toSrgb(foreground);
  final double alpha = top.a;
  if (alpha >= 1) {
    return top;
  }
  final double rest = 1 - alpha;
  return Color.from(
    alpha: 1,
    red: top.r * alpha + surface.r * rest,
    green: top.g * alpha + surface.g * rest,
    blue: top.b * alpha + surface.b * rest,
  );
}

/// The colour closest to [foreground] whose contrast over [background] is at
/// least [minimum], changing only its HCT tone.
///
/// Returns [foreground] itself when it already passes. Otherwise hue and
/// chroma are kept (chroma drops only where the sRGB gamut forces it), alpha
/// is kept, and the tone moves in whichever direction, lighter or darker,
/// needs the smaller change. A translucent [foreground] is measured after
/// compositing; a translucent [background] needs an opaque [base].
///
/// When no tone reaches [minimum] (only possible above about 4.6:1, or for a
/// translucent foreground), the tone with the highest contrast is returned;
/// check the result with [contrastRatioOver] if that case matters.
///
/// A failing colour costs a few dozen HCT solves: cache the result when it
/// is computed per build or per message.
Color ensureContrast(
  Color foreground,
  Color background,
  double minimum, {
  Color? base,
}) {
  final Color surface = _opaqueSurface(background, base);
  double ratioOf(Color candidate) =>
      contrastRatio(compositeOver(candidate, surface), surface);
  if (ratioOf(foreground) >= minimum) {
    return foreground;
  }

  final Color source = _toSrgb(foreground);
  final Hct hct = Hct.fromInt(source.withValues(alpha: 1).toARGB32());
  final double hue = hct.hue;
  final double chroma = hct.chroma;
  final double startTone = hct.tone;
  Color atTone(double tone) =>
      Color(Hct.from(hue, chroma, tone).toInt()).withValues(alpha: source.a);
  bool passes(double tone) => ratioOf(atTone(tone)) >= minimum;

  final double? lighter = _closestPassingTone(
    from: startTone,
    to: 100,
    passes: passes,
  );
  final double? darker = _closestPassingTone(
    from: startTone,
    to: 0,
    passes: passes,
  );
  if (lighter == null && darker == null) {
    final Color white = atTone(100);
    final Color black = atTone(0);
    return ratioOf(white) >= ratioOf(black) ? white : black;
  }
  if (darker == null) {
    return atTone(lighter!);
  }
  if (lighter == null) {
    return atTone(darker);
  }
  return (lighter - startTone).abs() <= (startTone - darker).abs()
      ? atTone(lighter)
      : atTone(darker);
}

/// Searches the tones between [from] (which fails) and [to] for the one
/// nearest [from] that passes. Returns null when even [to] fails.
double? _closestPassingTone({
  required double from,
  required double to,
  required bool Function(double tone) passes,
}) {
  if (!passes(to)) {
    return null;
  }
  // Contrast against a fixed background changes monotonically once the tone
  // has moved past the background's own tone, so the passing tones form one
  // run that ends at [to]. Bisect for its start; [passing] only ever holds a
  // tone that was seen to pass.
  double failing = from;
  double passing = to;
  for (int step = 0; step < 32; step++) {
    if ((passing - failing).abs() < 0.01) {
      break;
    }
    final double middle = (failing + passing) / 2;
    if (passes(middle)) {
      passing = middle;
    } else {
      failing = middle;
    }
  }
  return passing;
}

Color _opaqueSurface(Color background, Color? base) {
  final Color surface = _toSrgb(background);
  if (surface.a >= 1) {
    return surface;
  }
  if (base == null) {
    throw ArgumentError.value(
      background,
      'background',
      'is translucent; pass the opaque base it is drawn on',
    );
  }
  _checkOpaque(base, 'base');
  return compositeOver(surface, base);
}

void _checkOpaque(Color color, String name) {
  if (color.a < 1) {
    throw ArgumentError.value(
      color,
      name,
      'is translucent; composite it with compositeOver first',
    );
  }
}

Color _toSrgb(Color color) => color.colorSpace == ColorSpace.sRGB
    ? color
    : color.withValues(colorSpace: ColorSpace.sRGB);

double _linearize(double channel) {
  final double c = channel.clamp(0.0, 1.0);
  return c <= 0.04045
      ? c / 12.92
      : math.pow((c + 0.055) / 1.055, 2.4).toDouble();
}

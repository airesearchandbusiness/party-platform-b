import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/theme/custom_theme_css.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_mode.dart';
import 'package:fluxer_app/core/theme/theme_token_aliases.dart';
import 'package:fluxer_app/core/theme/theme_variable_mapping.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/theme/party_comfort_settings.dart';
import 'package:material_color_utilities/material_color_utilities.dart'
    show Hct;

// Party's colour floor: lifts theme tokens that are too faint on the surfaces
// they are drawn on, after the theme, Material You and the user's custom CSS
// have been applied. It mirrors the pairs measured by
// test/party/theme/theme_contrast_test.dart (lib/party/README-theme-contrast.md
// explains the rules). Only failing tokens move, and only their HCT tone
// changes, so a colour keeps its hue and the theme keeps its character.

/// WCAG 2.2 SC 1.4.6 (enhanced, level AAA) minimum for text, used by
/// [PartyContrastLevel.high].
const double kPartyHighTextContrast = 7;

/// Party's floor for hover fills over the chat surface. WCAG asks nothing of
/// hover; below this the feedback all but vanishes on a dim panel.
const double kPartyHoverFloor = 1.1;

/// The brightest the softer-text option lets body text be on the chat
/// surface, as a contrast ratio. Still three times the 4.5:1 text minimum.
const double kPartySofterTextMaximum = 14;

/// The yellow upstream paints for a message that mentions you
/// (message_item.dart), rgb(234 197 50).
const Color kPartyMentionYellow = Color.from(
  alpha: 1,
  red: 234 / 255,
  green: 197 / 255,
  blue: 50 / 255,
);

/// Opacity of the mention tint behind a mentioned message
/// (message_item.dart).
const double kPartyMentionTintOpacity = 0.1;

/// The colour of the mention start bar and tint for [colors]: upstream's
/// yellow, with its tone moved until it reaches 3:1 on the chat surface
/// (WCAG 1.4.11; it is the glance cue for "someone pinged me"). Unchanged on
/// the dark themes; darkened to an amber on light.
Color partyMentionAccent(FluxerColorTheme colors) => _derivedMemo(
  _mentionAccentMemo,
  colors.chatBackground,
  () => ensureContrast(
    kPartyMentionYellow,
    colors.chatBackground,
    kWcagMinimumNonTextContrast,
  ),
);

/// The fill of count pills (FluxerBadge): [FluxerColorTheme.statusDanger]
/// darkened until its white 11 px count reaches 4.5:1.
Color partyMentionBadgeFill(FluxerColorTheme colors) => _derivedMemo(
  _badgeFillMemo,
  colors.statusDanger,
  () => ensureContrast(
    colors.statusDanger,
    const Color(0xFFFFFFFF),
    kWcagMinimumTextContrast,
  ),
);

final Map<int, Color> _mentionAccentMemo = <int, Color>{};
final Map<int, Color> _badgeFillMemo = <int, Color>{};

Color _derivedMemo(Map<int, Color> memo, Color key, Color Function() compute) {
  final int argb = key.toARGB32();
  final Color? hit = memo[argb];
  if (hit != null) {
    return hit;
  }
  if (memo.length >= 16) {
    memo.clear();
  }
  return memo[argb] = compute();
}

/// The theme tokens the user's custom CSS sets for [mode], including those it
/// sets through upstream's linked tokens (setting `--text-link` also sets the
/// mention chip text). The floor never moves these.
///
/// Every declaration that names a theme variable counts, even one whose
/// value upstream later fails to parse: when unsure, the user's intent wins.
Set<String> partyCustomCssTokens(String? css, FluxerThemeMode mode) {
  final String? normalized = normalizeCustomThemeCss(css);
  if (normalized == null) {
    return const <String>{};
  }
  final _CssTokensMemo? last = _cssTokensMemo[mode];
  if (last != null && last.css == normalized) {
    return last.tokens;
  }
  final Map<String, String> declarations = resolveScopedOverridesForMode(
    extractScopedThemeVariableOverrides(normalized),
    mode,
  );
  final Map<String, Color> properties = <String, Color>{};
  final Set<String> explicit = <String>{};
  for (final MapEntry<String, String> entry in declarations.entries) {
    final String? property = kThemeCssVariableToProperty[entry.key];
    if (property == null || entry.value.contains('url(')) {
      continue;
    }
    explicit.add(property);
    properties[property] = const Color(0xFF000000);
  }
  propagateLinkedThemeProperties(properties, explicit);
  final Set<String> tokens = Set<String>.unmodifiable(properties.keys);
  _cssTokensMemo[mode] = (css: normalized, tokens: tokens);
  return tokens;
}

typedef _CssTokensMemo = ({String css, Set<String> tokens});

final Map<FluxerThemeMode, _CssTokensMemo> _cssTokensMemo =
    <FluxerThemeMode, _CssTokensMemo>{};

/// The level actually applied: [PartyContrastLevel.standard] becomes
/// [PartyContrastLevel.high] while the operating system asks for high
/// contrast (Windows High Contrast, Android high-contrast text).
PartyContrastLevel effectivePartyContrastLevel(
  PartyContrastLevel level, {
  required bool osHighContrast,
}) => level == PartyContrastLevel.standard && osHighContrast
    ? PartyContrastLevel.high
    : level;

/// Whether the softer-text option applies to [mode]. It only dims light text
/// on dark surfaces.
bool partySofterTextApplies(FluxerThemeMode mode) => switch (mode) {
  FluxerThemeMode.dark ||
  FluxerThemeMode.darkLegacy ||
  FluxerThemeMode.coal => true,
  FluxerThemeMode.light || FluxerThemeMode.system => false,
};

/// [base] with Party's readability adjustments for [mode], a concrete theme
/// mode (pass light or dark, not system).
///
/// - [level] [PartyContrastLevel.standard] lifts every token of the floor
///   table that is below 4.5:1 (text) or 3:1 (state colours, focus ring) on
///   any surface it is drawn on; [PartyContrastLevel.high] (and standard
///   while [osHighContrast]) asks 7:1 of text, body text included, where the
///   theme allows it. The danger button fill darkens until its label reaches
///   4.5:1, and translucent hover fills gain opacity until they reach 1.1:1.
/// - [softerText] dims textPrimary and textChat of the dark themes to at most
///   14:1 on the chat surface, then caps textSecondary so the tiers keep
///   their order.
/// - A token in [userSetTokens] (see [partyCustomCssTokens]) is never moved.
/// - brandPrimary and the selected-row fills are never moved.
///
/// Tokens that already pass come back `==`. [PartyContrastLevel.asDesigned]
/// without [softerText] returns [base] itself, and so does any call that
/// moves nothing. The result is memoised per mode on all inputs, so the same
/// inputs give the identical instance (upstream caches its ThemeData by
/// instance).
FluxerColorTheme applyPartyComfortColors(
  FluxerColorTheme base, {
  required FluxerThemeMode mode,
  required PartyContrastLevel level,
  required bool softerText,
  required bool osHighContrast,
  Set<String> userSetTokens = const <String>{},
}) {
  final PartyContrastLevel effective = effectivePartyContrastLevel(
    level,
    osHighContrast: osHighContrast,
  );
  final bool softer = softerText && partySofterTextApplies(mode);
  if (effective == PartyContrastLevel.asDesigned && !softer) {
    return base;
  }
  final _ComfortMemo? last = _comfortMemo[mode];
  if (last != null &&
      identical(last.base, base) &&
      last.level == effective &&
      last.softer == softer &&
      setEquals(last.userSetTokens, userSetTokens)) {
    return last.result;
  }
  final Map<String, Color> moved = <String, Color>{};
  if (effective != PartyContrastLevel.asDesigned) {
    _applyFloors(
      base,
      moved,
      high: effective == PartyContrastLevel.high,
      userSet: userSetTokens,
    );
  }
  if (softer) {
    _applySofterText(base, moved, userSet: userSetTokens);
  }
  final FluxerColorTheme result = moved.isEmpty
      ? base
      : base.applyPropertyOverrides(moved);
  _comfortMemo[mode] = (
    base: base,
    level: effective,
    softer: softer,
    userSetTokens: Set<String>.of(userSetTokens),
    result: result,
  );
  return result;
}

typedef _ComfortMemo = ({
  FluxerColorTheme base,
  PartyContrastLevel level,
  bool softer,
  Set<String> userSetTokens,
  FluxerColorTheme result,
});

final Map<FluxerThemeMode, _ComfortMemo> _comfortMemo =
    <FluxerThemeMode, _ComfortMemo>{};

// The floor table ---------------------------------------------------------

/// What a floor row is held to.
enum PartyFloorRule {
  /// WCAG 1.4.3 text: 4.5:1, or 7:1 at the high level.
  text,

  /// Body text that only the high level lifts (to 7:1); the theme's own
  /// values are far above 4.5:1.
  highText,

  /// WCAG 1.4.11 non-text: 3:1 at every level.
  nonText,
}

/// A surface a floor token is drawn on: theme tokens from the top down,
/// ending with an opaque one. Translucent layers are composited first.
@immutable
final class PartyFloorSurface {
  const PartyFloorSurface(this.layers)
    : selfTintOpacity = null,
      isMentionTint = false;

  /// The token itself at [opacity], drawn over [layers] (the muted mic icon
  /// on its own tint).
  const PartyFloorSurface.selfTint(double opacity, this.layers)
    : selfTintOpacity = opacity,
      isMentionTint = false;

  /// The mention tint ([partyMentionAccent] at 10%) over the chat surface.
  const PartyFloorSurface.mentionTint()
    : layers = const <String>['chatBackground'],
      selfTintOpacity = null,
      isMentionTint = true;

  /// Theme tokens from the top down; the last one is opaque.
  final List<String> layers;

  /// For a self tint, the opacity of the token over [layers].
  final double? selfTintOpacity;

  /// Whether the mention tint lies over [layers].
  final bool isMentionTint;

  /// The opaque colour [foreground] is seen against in [colors].
  Color resolve(FluxerColorTheme colors, Color foreground) {
    Color surface = _read(colors, layers.last);
    for (final String layer in layers.reversed.skip(1)) {
      surface = compositeOver(_read(colors, layer), surface);
    }
    final double? tint = selfTintOpacity;
    if (tint != null) {
      return compositeOver(
        foreground.withValues(alpha: foreground.a * tint),
        surface,
      );
    }
    if (isMentionTint) {
      return compositeOver(
        partyMentionAccent(colors).withValues(alpha: kPartyMentionTintOpacity),
        surface,
      );
    }
    return surface;
  }
}

/// One token of the floor and the surfaces it must stand out on.
@immutable
final class PartyFloorRow {
  const PartyFloorRow(this.token, this.surfaces, this.rule);

  final String token;
  final List<PartyFloorSurface> surfaces;
  final PartyFloorRule rule;

  /// The minimum this row asks at [high] or standard level.
  double minimum({required bool high}) => switch (rule) {
    PartyFloorRule.text =>
      high ? kPartyHighTextContrast : kWcagMinimumTextContrast,
    PartyFloorRule.highText => kPartyHighTextContrast,
    PartyFloorRule.nonText => kWcagMinimumNonTextContrast,
  };

  bool appliesAt({required bool high}) =>
      rule != PartyFloorRule.highText || high;
}

const PartyFloorSurface _chat = PartyFloorSurface(<String>['chatBackground']);
const PartyFloorSurface _app = PartyFloorSurface(<String>['backgroundPrimary']);
const PartyFloorSurface _sheet = PartyFloorSurface(<String>[
  'backgroundSecondaryAlt',
]);
const PartyFloorSurface _raised = PartyFloorSurface(<String>[
  'backgroundTertiary',
]);
const PartyFloorSurface _floating = PartyFloorSurface(<String>[
  'backgroundFloating',
]);
const PartyFloorSurface _userPanel = PartyFloorSurface(<String>[
  'panelControlBg',
]);
const PartyFloorSurface _composer = PartyFloorSurface(<String>[
  'backgroundTextarea',
]);
const PartyFloorSurface _mentionTint = PartyFloorSurface.mentionTint();

/// The floor, mirroring the pairs of theme_contrast_test.dart. Surfaces are
/// never floor tokens, so the rows are independent of one another.
const List<PartyFloorRow> kPartyFloorTable = <PartyFloorRow>[
  // Body text: only the high level asks more of it.
  PartyFloorRow('textPrimary', <PartyFloorSurface>[
    _chat,
    _app,
    _sheet,
    _raised,
    _floating,
    _userPanel,
    _composer,
  ], PartyFloorRule.highText),
  PartyFloorRow('textChat', <PartyFloorSurface>[
    _chat,
    _composer,
    _mentionTint,
  ], PartyFloorRule.highText),
  // Secondary text tiers.
  PartyFloorRow('textSecondary', <PartyFloorSurface>[
    _chat,
    _app,
    _sheet,
    _raised,
    _floating,
  ], PartyFloorRule.text),
  PartyFloorRow('textPrimaryMuted', <PartyFloorSurface>[
    _chat,
    _app,
    _sheet,
    _raised,
    _floating,
    _userPanel,
  ], PartyFloorRule.text),
  PartyFloorRow('textChatMuted', <PartyFloorSurface>[
    _chat,
    _composer,
    _mentionTint,
  ], PartyFloorRule.text),
  PartyFloorRow('textTertiary', <PartyFloorSurface>[
    _chat,
    _app,
    _sheet,
    _raised,
    _floating,
    _userPanel,
  ], PartyFloorRule.text),
  PartyFloorRow('textTertiaryMuted', <PartyFloorSurface>[
    _chat,
    _sheet,
    _floating,
  ], PartyFloorRule.text),
  PartyFloorRow('textTertiarySecondary', <PartyFloorSurface>[
    _chat,
    _floating,
  ], PartyFloorRule.text),
  // Text that carries meaning.
  PartyFloorRow('textLink', <PartyFloorSurface>[
    _chat,
    _app,
    _sheet,
    _floating,
    _mentionTint,
  ], PartyFloorRule.text),
  PartyFloorRow('textDanger', <PartyFloorSurface>[
    _chat,
    _app,
    _sheet,
  ], PartyFloorRule.text),
  PartyFloorRow('textWarning', <PartyFloorSurface>[
    _chat,
    _sheet,
    _floating,
  ], PartyFloorRule.text),
  PartyFloorRow('textPositive', <PartyFloorSurface>[
    _chat,
    _sheet,
    _floating,
  ], PartyFloorRule.text),
  PartyFloorRow('markupMentionText', <PartyFloorSurface>[
    PartyFloorSurface(<String>['markupMentionFill', 'chatBackground']),
  ], PartyFloorRule.text),
  // State colours as graphics: presence dots, voice-state fills, focus.
  PartyFloorRow('statusOnline', <PartyFloorSurface>[
    _chat,
    _floating,
    _userPanel,
  ], PartyFloorRule.nonText),
  PartyFloorRow('statusIdle', <PartyFloorSurface>[
    _chat,
    _floating,
    _userPanel,
  ], PartyFloorRule.nonText),
  PartyFloorRow('statusDnd', <PartyFloorSurface>[
    _chat,
    _floating,
    _userPanel,
  ], PartyFloorRule.nonText),
  PartyFloorRow('statusOffline', <PartyFloorSurface>[
    _chat,
    _floating,
    _userPanel,
  ], PartyFloorRule.nonText),
  PartyFloorRow('statusDanger', <PartyFloorSurface>[
    _chat,
    _floating,
  ], PartyFloorRule.nonText),
  PartyFloorRow('focusPrimary', <PartyFloorSurface>[
    _chat,
    _app,
    _sheet,
    _raised,
    _floating,
  ], PartyFloorRule.nonText),
  // The muted mic: the icon on a 10% (20% hovered) tint of itself.
  PartyFloorRow('controlButtonDangerText', <PartyFloorSurface>[
    PartyFloorSurface.selfTint(0.1, <String>['panelControlBg']),
    PartyFloorSurface.selfTint(0.2, <String>['panelControlBg']),
  ], PartyFloorRule.nonText),
];

/// Hover fills held to [kPartyHoverFloor] over the chat surface.
const List<String> kPartyHoverFillTokens = <String>[
  'surfaceInteractiveHoverBg',
  'backgroundModifierHover',
];

Color _read(FluxerColorTheme colors, String token) {
  final Color Function(FluxerColorTheme)? read =
      kThemePropertyColorReaders[token];
  if (read == null) {
    throw StateError('Unknown theme token "$token" in the Party floor.');
  }
  return read(colors);
}

double _ratioOver(Color foreground, Color surface) =>
    contrastRatio(compositeOver(foreground, surface), surface);

void _applyFloors(
  FluxerColorTheme base,
  Map<String, Color> moved, {
  required bool high,
  required Set<String> userSet,
}) {
  for (final PartyFloorRow row in kPartyFloorTable) {
    if (!row.appliesAt(high: high) || userSet.contains(row.token)) {
      continue;
    }
    final double minimum = row.minimum(high: high);
    bool passes(Color candidate) => row.surfaces.every(
      (PartyFloorSurface surface) =>
          _ratioOver(candidate, surface.resolve(base, candidate)) >= minimum,
    );
    double worst(Color candidate) => row.surfaces
        .map(
          (PartyFloorSurface surface) =>
              _ratioOver(candidate, surface.resolve(base, candidate)),
        )
        .reduce((double a, double b) => a < b ? a : b);
    final Color current = _read(base, row.token);
    final Color lifted = _closestPassingColor(current, passes, worst);
    if (lifted != current) {
      moved[row.token] = lifted;
    }
  }

  // The danger button: its fill darkens (or lightens) until the label on it
  // reaches 4.5:1 at every level.
  if (!userSet.contains('buttonDangerFill')) {
    final Color fill = base.buttonDangerFill;
    final Color label = base.buttonDangerText;
    Color seen(Color candidate) =>
        compositeOver(candidate, base.chatBackground);
    double ratio(Color candidate) => _ratioOver(label, seen(candidate));
    final Color lifted = _closestPassingColor(
      fill,
      (Color candidate) => ratio(candidate) >= kWcagMinimumTextContrast,
      ratio,
    );
    if (lifted != fill) {
      moved['buttonDangerFill'] = lifted;
    }
  }

  // Hover fills: a translucent fill gains opacity until it shows.
  for (final String token in kPartyHoverFillTokens) {
    if (userSet.contains(token)) {
      continue;
    }
    final Color fill = _read(base, token);
    final Color lifted = _strengthenHover(fill, base.chatBackground);
    if (lifted != fill) {
      moved[token] = lifted;
    }
  }
}

Color _strengthenHover(Color fill, Color surface) {
  if (fill.a >= 1 || _ratioOver(fill, surface) >= kPartyHoverFloor) {
    return fill;
  }
  // Raise opacity in 1% steps, at most to 30%, so hover stays a tint.
  for (int percent = (fill.a * 100).ceil() + 1; percent <= 30; percent++) {
    final Color candidate = fill.withValues(alpha: percent / 100);
    if (_ratioOver(candidate, surface) >= kPartyHoverFloor) {
      return candidate;
    }
  }
  return fill;
}

void _applySofterText(
  FluxerColorTheme base,
  Map<String, Color> moved, {
  required Set<String> userSet,
}) {
  final Color chat = base.chatBackground;
  Color current(String token) => moved[token] ?? _read(base, token);
  void limit(String token, double maximum) {
    if (userSet.contains(token)) {
      return;
    }
    final Color color = current(token);
    final Color limited = _limitContrast(color, chat, maximum);
    if (limited != color) {
      moved[token] = limited;
    }
  }

  // Body and message text first, then keep the tiers in order:
  // textPrimary >= textChat >= textSecondary >= textPrimaryMuted.
  limit('textPrimary', kPartySofterTextMaximum);
  limit('textChat', kPartySofterTextMaximum);
  limit('textChat', _ratioOver(current('textPrimary'), chat));
  limit('textSecondary', _ratioOver(current('textChat'), chat));
  limit('textPrimaryMuted', _ratioOver(current('textSecondary'), chat));
}

/// [color] with its HCT tone moved toward [surface] until its contrast is at
/// most [maximum], keeping hue and chroma. Returns [color] when it is already
/// at or below [maximum].
Color _limitContrast(Color color, Color surface, double maximum) {
  if (_ratioOver(color, surface) <= maximum) {
    return color;
  }
  final Hct hct = Hct.fromInt(color.withValues(alpha: 1).toARGB32());
  final double surfaceTone = Hct.fromInt(surface.toARGB32()).tone;
  Color atTone(double tone) => Color(
    Hct.from(hct.hue, hct.chroma, tone).toInt(),
  ).withValues(alpha: color.a);
  // Contrast falls monotonically as the tone approaches the surface's; find
  // the tone nearest the original that is at or below the maximum.
  double tooHigh = hct.tone;
  double fine = surfaceTone;
  for (int step = 0; step < 32; step++) {
    if ((tooHigh - fine).abs() < 0.01) {
      break;
    }
    final double middle = (tooHigh + fine) / 2;
    if (_ratioOver(atTone(middle), surface) <= maximum) {
      fine = middle;
    } else {
      tooHigh = middle;
    }
  }
  return atTone(fine);
}

/// The colour nearest [color] in HCT tone that [passes], keeping hue,
/// chroma and alpha. Returns [color] itself when it passes. When no tone
/// passes, returns the tone (black or white end) whose [score] is higher.
Color _closestPassingColor(
  Color color,
  bool Function(Color candidate) passes,
  double Function(Color candidate) score,
) {
  if (passes(color)) {
    return color;
  }
  final Hct hct = Hct.fromInt(color.withValues(alpha: 1).toARGB32());
  Color atTone(double tone) => Color(
    Hct.from(hct.hue, hct.chroma, tone).toInt(),
  ).withValues(alpha: color.a);
  bool tonePasses(double tone) => passes(atTone(tone));
  final double? lighter = _closestPassingTone(hct.tone, 100, tonePasses);
  final double? darker = _closestPassingTone(hct.tone, 0, tonePasses);
  if (lighter == null && darker == null) {
    final Color white = atTone(100);
    final Color black = atTone(0);
    return score(white) >= score(black) ? white : black;
  }
  if (darker == null) {
    return atTone(lighter!);
  }
  if (lighter == null) {
    return atTone(darker);
  }
  return (lighter - hct.tone).abs() <= (hct.tone - darker).abs()
      ? atTone(lighter)
      : atTone(darker);
}

/// Bisects between [from] (which fails) and [to] for the passing tone
/// nearest [from]. Against fixed surfaces the passing tones toward an end
/// form one run ending at that end (the intersection of such runs is one
/// too), so bisection finds its start. Null when [to] itself fails.
double? _closestPassingTone(
  double from,
  double to,
  bool Function(double tone) passes,
) {
  if (!passes(to)) {
    return null;
  }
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

/// The largest text scale a count pill (FluxerBadge) follows. Above it the
/// count would outgrow the rail and row layouts it sits in.
const double kPartyBadgeMaxTextScale = 1.3;

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/custom_theme_css.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_mode.dart';
import 'package:fluxer_app/core/theme/theme_variable_mapping.dart';
import 'package:fluxer_app/core/theme/themes/coal.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/core/theme/themes/dark_legacy.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/theme/party_comfort_colors.dart';
import 'package:fluxer_app/party/theme/party_comfort_settings.dart';

typedef _Builder = FluxerColorTheme Function({double saturationFactor});

const Map<FluxerThemeMode, _Builder> _builders = <FluxerThemeMode, _Builder>{
  FluxerThemeMode.dark: buildDarkColorTheme,
  FluxerThemeMode.darkLegacy: buildDarkLegacyColorTheme,
  FluxerThemeMode.light: buildLightColorTheme,
  FluxerThemeMode.coal: buildCoalColorTheme,
};

// Floor rows that cannot reach 7:1 at the high level in some theme. Empty:
// every built-in theme reaches it at saturation 1.0 and 0.5. A theme change
// that makes a row unreachable fails the high-level test below; list it
// here as "mode token" with a comment if that is accepted.
const Set<String> _unreachableAtHigh = <String>{};

FluxerColorTheme _apply(
  FluxerColorTheme base,
  FluxerThemeMode mode, {
  PartyContrastLevel level = PartyContrastLevel.standard,
  bool softerText = false,
  bool osHighContrast = false,
  Set<String> userSetTokens = const <String>{},
}) => applyPartyComfortColors(
  base,
  mode: mode,
  level: level,
  softerText: softerText,
  osHighContrast: osHighContrast,
  userSetTokens: userSetTokens,
);

Color _token(FluxerColorTheme colors, String token) =>
    kThemePropertyColorReaders[token]!(colors);

/// Every floor row below its minimum in [colors], as readable lines.
List<String> _floorFailures(FluxerColorTheme colors, {required bool high}) {
  final List<String> failures = <String>[];
  for (final PartyFloorRow row in kPartyFloorTable) {
    if (!row.appliesAt(high: high)) {
      continue;
    }
    final Color foreground = _token(colors, row.token);
    for (final PartyFloorSurface surface in row.surfaces) {
      final Color behind = surface.resolve(colors, foreground);
      final double ratio = contrastRatioOver(foreground, behind);
      if (ratio < row.minimum(high: high)) {
        failures.add(
          '${row.token} on ${surface.layers.join(' over ')}'
          '${surface.isMentionTint ? ' (mention tint)' : ''}: '
          '${ratio.toStringAsFixed(2)}',
        );
      }
    }
  }
  final double danger = contrastRatioOver(
    colors.buttonDangerText,
    compositeOver(colors.buttonDangerFill, colors.chatBackground),
  );
  if (danger < kWcagMinimumTextContrast) {
    failures.add('buttonDangerText on buttonDangerFill: $danger');
  }
  for (final String token in kPartyHoverFillTokens) {
    final double ratio = contrastRatioOver(
      _token(colors, token),
      colors.chatBackground,
    );
    if (ratio < kPartyHoverFloor) {
      failures.add('$token on chatBackground: $ratio');
    }
  }
  return failures;
}

void main() {
  for (final MapEntry<FluxerThemeMode, _Builder> theme in _builders.entries) {
    for (final double saturation in <double>[1, 0.5]) {
      final String name = '${theme.key.apiValue} at saturation $saturation';

      test('$name: Standard meets every floor', () {
        final FluxerColorTheme base = theme.value(saturationFactor: saturation);
        final FluxerColorTheme out = _apply(base, theme.key);
        expect(_floorFailures(out, high: false), isEmpty);
        expect(
          contrastRatio(partyMentionAccent(out), out.chatBackground),
          greaterThanOrEqualTo(kWcagMinimumNonTextContrast),
        );
      });

      test('$name: High reaches 7:1 for text where reachable', () {
        final FluxerColorTheme base = theme.value(saturationFactor: saturation);
        final FluxerColorTheme out = _apply(
          base,
          theme.key,
          level: PartyContrastLevel.high,
        );
        final List<String> failures = _floorFailures(out, high: true)
            .where(
              (String line) => !_unreachableAtHigh.contains(
                '${theme.key.apiValue} ${line.split(' ').first}',
              ),
            )
            .toList();
        expect(failures, isEmpty);
      });

      test('$name: passing tokens are untouched', () {
        final FluxerColorTheme base = theme.value(saturationFactor: saturation);
        final FluxerColorTheme out = _apply(base, theme.key);
        final Set<String> floorTokens = <String>{
          for (final PartyFloorRow row in kPartyFloorTable) row.token,
          'buttonDangerFill',
          ...kPartyHoverFillTokens,
        };
        final List<String> passingFloorTokens = <String>[
          for (final PartyFloorRow row in kPartyFloorTable)
            if (row.appliesAt(high: false) &&
                row.surfaces.every(
                  (PartyFloorSurface surface) =>
                      contrastRatioOver(
                        _token(base, row.token),
                        surface.resolve(base, _token(base, row.token)),
                      ) >=
                      row.minimum(high: false),
                ))
              row.token,
        ];
        for (final String token in kThemePropertyColorReaders.keys) {
          if (floorTokens.contains(token) &&
              !passingFloorTokens.contains(token)) {
            continue;
          }
          expect(_token(out, token), _token(base, token), reason: token);
        }
        expect(out.brandPrimary, base.brandPrimary);
        expect(
          out.surfaceInteractiveSelectedBg,
          base.surfaceInteractiveSelectedBg,
        );
        expect(out.backgroundModifierSelected, base.backgroundModifierSelected);
        expect(out.listItemSelectedBg, base.listItemSelectedBg);
      });
    }
  }

  test('as designed returns the identical theme', () {
    for (final MapEntry<FluxerThemeMode, _Builder> theme in _builders.entries) {
      final FluxerColorTheme base = theme.value();
      expect(
        _apply(base, theme.key, level: PartyContrastLevel.asDesigned),
        same(base),
      );
      expect(
        _apply(
          base,
          theme.key,
          level: PartyContrastLevel.asDesigned,
          osHighContrast: true,
        ),
        same(base),
      );
    }
  });

  test('Standard moves the failing tokens, not as designed', () {
    final FluxerColorTheme light = buildLightColorTheme();
    final FluxerColorTheme out = _apply(light, FluxerThemeMode.light);
    expect(out.textLink, isNot(light.textLink));
    expect(
      contrastRatio(out.textLink, out.backgroundFloating),
      greaterThanOrEqualTo(4.5),
    );
    // The hue of the link survives: only the tone moved.
    expect(
      HSLColor.fromColor(out.textLink).hue,
      closeTo(HSLColor.fromColor(light.textLink).hue, 6),
    );
  });

  test('a token the custom CSS sets is never moved', () {
    const String css = ':root { --text-link: #0000ff; }';
    final FluxerColorTheme custom = applyCustomThemeCss(
      buildDarkColorTheme(),
      css: css,
      saturationFactor: 1,
      mode: FluxerThemeMode.dark,
    );
    expect(custom.textLink, const Color(0xFF0000FF));
    // #0000ff is 2.4:1 on dark's chat surface: the floor would lift it.
    expect(contrastRatio(custom.textLink, custom.chatBackground), lessThan(3));
    final Set<String> userSet = partyCustomCssTokens(css, FluxerThemeMode.dark);
    expect(userSet, containsAll(<String>['textLink', 'markupMentionText']));

    final FluxerColorTheme out = _apply(
      custom,
      FluxerThemeMode.dark,
      level: PartyContrastLevel.high,
      userSetTokens: userSet,
    );
    expect(out.textLink, const Color(0xFF0000FF));
    expect(out.brandPrimary, custom.brandPrimary);

    final FluxerColorTheme unprotected = _apply(custom, FluxerThemeMode.dark);
    expect(unprotected.textLink, isNot(const Color(0xFF0000FF)));
  });

  test('custom CSS for another theme does not protect this one', () {
    const String css = '.theme-light { --text-link: #0000ff; }';
    expect(
      partyCustomCssTokens(css, FluxerThemeMode.light),
      contains('textLink'),
    );
    expect(partyCustomCssTokens(css, FluxerThemeMode.coal), isEmpty);
    expect(partyCustomCssTokens(null, FluxerThemeMode.coal), isEmpty);
  });

  group('softer text', () {
    for (final FluxerThemeMode mode in <FluxerThemeMode>[
      FluxerThemeMode.dark,
      FluxerThemeMode.darkLegacy,
      FluxerThemeMode.coal,
    ]) {
      test(
        '${mode.apiValue}: body text between 12 and 15:1, tiers in order',
        () {
          final FluxerColorTheme base = _builders[mode]!();
          final FluxerColorTheme out = _apply(
            base,
            mode,
            level: PartyContrastLevel.asDesigned,
            softerText: true,
          );
          double onChat(Color color) =>
              contrastRatio(color, out.chatBackground);
          expect(onChat(base.textPrimary), greaterThan(15));
          expect(onChat(out.textPrimary), inInclusiveRange(12, 15));
          expect(onChat(out.textChat), inInclusiveRange(12, 15));
          expect(
            onChat(out.textPrimary),
            greaterThanOrEqualTo(onChat(out.textChat)),
          );
          expect(
            onChat(out.textChat),
            greaterThanOrEqualTo(onChat(out.textSecondary)),
          );
          expect(
            onChat(out.textSecondary),
            greaterThanOrEqualTo(onChat(out.textPrimaryMuted)),
          );
          expect(onChat(out.textPrimaryMuted), greaterThanOrEqualTo(4.5));
        },
      );
    }

    test('light is unchanged', () {
      final FluxerColorTheme light = buildLightColorTheme();
      expect(
        _apply(
          light,
          FluxerThemeMode.light,
          level: PartyContrastLevel.asDesigned,
          softerText: true,
        ),
        same(light),
      );
      final FluxerColorTheme standard = _apply(light, FluxerThemeMode.light);
      expect(
        _apply(light, FluxerThemeMode.light, softerText: true).textPrimary,
        standard.textPrimary,
      );
    });
  });

  test('the system high contrast setting makes Standard equal High', () {
    for (final MapEntry<FluxerThemeMode, _Builder> theme in _builders.entries) {
      final FluxerColorTheme base = theme.value();
      final FluxerColorTheme high = _apply(
        base,
        theme.key,
        level: PartyContrastLevel.high,
      );
      final FluxerColorTheme standardOs = _apply(
        base,
        theme.key,
        osHighContrast: true,
      );
      for (final String token in kThemePropertyColorReaders.keys) {
        expect(_token(standardOs, token), _token(high, token), reason: token);
      }
      expect(
        _token(_apply(base, theme.key), 'textTertiarySecondary'),
        isNot(_token(high, 'textTertiarySecondary')),
        reason: '${theme.key}: High differs from Standard',
      );
    }
  });

  test('the same inputs give the identical instance', () {
    final FluxerColorTheme base = buildLightColorTheme();
    final FluxerColorTheme first = _apply(base, FluxerThemeMode.light);
    expect(first, isNot(same(base)));
    expect(_apply(base, FluxerThemeMode.light), same(first));
    expect(
      _apply(base, FluxerThemeMode.light, userSetTokens: <String>{'x'}),
      isNot(same(first)),
    );
  });

  test('the count pill fill carries white text at 4.5:1 in every theme', () {
    for (final MapEntry<FluxerThemeMode, _Builder> theme in _builders.entries) {
      for (final double saturation in <double>[1, 0.5]) {
        final FluxerColorTheme colors = _apply(
          theme.value(saturationFactor: saturation),
          theme.key,
        );
        expect(
          contrastRatio(const Color(0xFFFFFFFF), partyMentionBadgeFill(colors)),
          greaterThanOrEqualTo(4.5),
          reason: '${theme.key} $saturation',
        );
      }
    }
  });
}

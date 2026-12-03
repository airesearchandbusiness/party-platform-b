import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/themes/coal.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/core/theme/themes/dark_legacy.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/voice_speaking/speaking_avatar_ring.dart';

void main() {
  final Map<String, FluxerColorTheme> themes = <String, FluxerColorTheme>{
    'dark': buildDarkColorTheme(),
    'dark legacy': buildDarkLegacyColorTheme(),
    'light': buildLightColorTheme(),
    'coal': buildCoalColorTheme(),
  };

  for (final MapEntry<String, FluxerColorTheme> theme in themes.entries) {
    final FluxerColorTheme colors = theme.value;
    final Map<String, Color> surfaces = <String, Color>{
      'channel list': colors.channelSidebarBackground,
      'user area': colors.panelControlBg,
    };
    for (final MapEntry<String, Color> surface in surfaces.entries) {
      test('the ring reaches 3:1 on the ${surface.key} '
          '(${theme.key} theme)', () {
        final Color base = colors.backgroundPrimary;
        final Color ring = partySpeakingRingColor(colors, surface.value);
        final Color opaqueSurface = surface.value.a < 1
            ? compositeOver(surface.value, base)
            : surface.value;
        expect(
          contrastRatioOver(ring, opaqueSurface),
          greaterThanOrEqualTo(kWcagMinimumNonTextContrast),
        );
      });
    }
  }

  test('a colour that already passes is left as the theme designed it', () {
    final FluxerColorTheme colors = buildDarkColorTheme();
    const Color black = Color(0xFF000000);
    expect(
      contrastRatio(colors.statusOnline, black),
      greaterThanOrEqualTo(kWcagMinimumNonTextContrast),
    );
    expect(partySpeakingRingColor(colors, black), colors.statusOnline);
  });

  test('a colour that fails is moved until it passes', () {
    final FluxerColorTheme colors = buildDarkColorTheme();
    // The online green itself as the surface: 1:1 before the fix.
    final Color surface = colors.statusOnline.withValues(alpha: 1);
    final Color ring = partySpeakingRingColor(colors, surface);
    expect(
      contrastRatio(ring, surface),
      greaterThanOrEqualTo(kWcagMinimumNonTextContrast),
    );
  });

  test('the ring is at least 2 px wide', () {
    expect(kPartySpeakingRingWidth, greaterThanOrEqualTo(2));
  });
}

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/themes/coal.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/theme/party_comfort_settings.dart';

/// A navy role colour that fails 4.5:1 on coal's chat surface.
const Color kNavyRole = Color(0xFF1F2A6B);

/// The surface names are measured against on coal.
Color get coalChatSurface => buildCoalColorTheme().chatBackground;

/// The colour of the first text span (or Text) whose text is [name], as
/// drawn: the span's own colour when it sets one.
Color? drawnTextColor(WidgetTester tester, String name) {
  for (final widgets.RichText rich in tester.widgetList<widgets.RichText>(
    find.byType(widgets.RichText),
  )) {
    Color? found;
    rich.text.visitChildren((InlineSpan span) {
      if (span is TextSpan && span.text == name) {
        found = span.style?.color;
        return false;
      }
      return true;
    });
    if (found != null) {
      return found;
    }
  }
  return null;
}

/// Contrast of [color] on [surface], compositing a translucent [color].
double drawnContrast(Color color, Color surface) =>
    contrastRatio(compositeOver(color, surface), surface);

/// Turns "Make dark name colours readable" on or off in the container
/// that owns [element].
void setLegibleNames(widgets.Element element, {required bool enabled}) {
  ProviderScope.containerOf(
    element,
  ).read(partySettingProvider(kPartyLegibleNameColours).notifier).set(enabled);
}

/// Sets the contrast level in the container that owns [element].
void setContrastLevel(widgets.Element element, PartyContrastLevel level) {
  ProviderScope.containerOf(
    element,
  ).read(partySettingProvider(kPartyContrastLevel).notifier).set(level);
}

/// The coal theme, for name-site tests.
FluxerColorTheme coalTheme() => buildCoalColorTheme();

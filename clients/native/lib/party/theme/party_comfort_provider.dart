import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_mode.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/theme/party_comfort_colors.dart';
import 'package:fluxer_app/party/theme/party_comfort_settings.dart';

/// The user's readability choices that shape the theme colours.
typedef PartyComfortOptions = ({PartyContrastLevel level, bool softerText});

/// The current [PartyComfortOptions], from the device-local settings.
final Provider<PartyComfortOptions> partyComfortOptionsProvider =
    Provider<PartyComfortOptions>(
      (Ref ref) => (
        level: ref.watch(partySettingProvider(kPartyContrastLevel)),
        softerText: ref.watch(partySettingProvider(kPartySofterText)),
      ),
      name: 'partyComfortOptions',
    );

/// Applies Party's readability adjustments to one colour theme of a concrete
/// mode (light, dark, dark legacy or coal).
typedef PartyComfortColors =
    FluxerColorTheme Function(FluxerColorTheme base, FluxerThemeMode mode);

/// The app's theme hook (app.dart). Watches [partyComfortOptionsProvider]
/// and the platform's high-contrast flag (MediaQuery, so Windows High
/// Contrast and Android high-contrast text rebuild the app when toggled), and
/// returns a function that adjusts each colour theme with
/// [applyPartyComfortColors], leaving every token that [customThemeCss] sets
/// for that mode alone.
///
/// Cheap per build: the adjusted themes are memoised, so the same inputs
/// give the same instances and upstream's ThemeData cache keeps hitting.
PartyComfortColors watchPartyComfortColors(
  WidgetRef ref,
  BuildContext context, {
  required String? customThemeCss,
}) {
  final PartyComfortOptions options = ref.watch(partyComfortOptionsProvider);
  final bool osHighContrast = MediaQuery.maybeHighContrastOf(context) ?? false;
  return (FluxerColorTheme base, FluxerThemeMode mode) =>
      applyPartyComfortColors(
        base,
        mode: mode,
        level: options.level,
        softerText: options.softerText,
        osHighContrast: osHighContrast,
        userSetTokens: partyCustomCssTokens(customThemeCss, mode),
      );
}

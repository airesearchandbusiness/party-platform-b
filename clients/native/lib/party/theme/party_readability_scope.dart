import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/theme/party_comfort_colors.dart';
import 'package:fluxer_app/party/theme/party_comfort_provider.dart';
import 'package:fluxer_app/party/theme/party_comfort_settings.dart';
import 'package:fluxer_app/party/theme/party_state_cues.dart'
    as party_state_cues;

/// Publishes the readability choices that widgets apply themselves (name
/// colours, the mention accent and the count badge fill) to the widgets
/// below it.
///
/// The app puts one above every route (app.dart). Reading it is one
/// inherited-widget lookup, and only the widgets that read it rebuild when
/// a choice changes. Without a scope above them (isolated widget tests),
/// widgets use the settings' defaults.
class PartyReadabilityScope extends ConsumerWidget {
  const PartyReadabilityScope({required this.child, super.key});

  final Widget child;

  /// Whether "Make dark name colours readable" is on.
  static bool legibleNamesOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<_PartyReadability>()
          ?.legibleNames ??
      kPartyLegibleNameColours.defaultValue;

  /// Whether "Theme colours as designed" is chosen, so widget colours must
  /// stay exactly as upstream draws them.
  static bool themeAsDesignedOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<_PartyReadability>()
          ?.themeAsDesigned ??
      kPartyContrastLevel.defaultValue == PartyContrastLevel.asDesigned;

  /// Whether "Show unread, open and mentioned with shapes, not only color"
  /// is on (party_state_cues.dart).
  static bool shapeCuesOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<_PartyReadability>()
          ?.shapeCues ??
      kPartyShapeCues.defaultValue;

  @override
  Widget build(BuildContext context, WidgetRef ref) => _PartyReadability(
    legibleNames: ref.watch(partySettingProvider(kPartyLegibleNameColours)),
    shapeCues: ref.watch(partySettingProvider(kPartyShapeCues)),
    themeAsDesigned: ref.watch(
      partyComfortOptionsProvider.select(
        (PartyComfortOptions options) =>
            options.level == PartyContrastLevel.asDesigned,
      ),
    ),
    child: child,
  );
}

class _PartyReadability extends InheritedWidget {
  const _PartyReadability({
    required this.legibleNames,
    required this.themeAsDesigned,
    required this.shapeCues,
    required super.child,
  });

  final bool legibleNames;
  final bool themeAsDesigned;
  final bool shapeCues;

  @override
  bool updateShouldNotify(_PartyReadability oldWidget) =>
      legibleNames != oldWidget.legibleNames ||
      themeAsDesigned != oldWidget.themeAsDesigned ||
      shapeCues != oldWidget.shapeCues;
}

/// Widget colours that follow the contrast level.
extension PartyReadableAccentsX on BuildContext {
  /// The mention start bar and tint colour: [partyMentionAccent], or
  /// upstream's yellow ([kPartyMentionYellow]) when the theme is shown as
  /// designed.
  Color get partyMentionAccentColor =>
      PartyReadabilityScope.themeAsDesignedOf(this)
      ? kPartyMentionYellow
      : partyMentionAccent(colors);

  /// The count badge fill: [partyMentionBadgeFill], or upstream's
  /// `statusDanger` when the theme is shown as designed.
  Color get partyBadgeFillColor => PartyReadabilityScope.themeAsDesignedOf(this)
      ? colors.statusDanger
      : partyMentionBadgeFill(colors);

  /// The outline around the open channel's fill
  /// ([party_state_cues.partySelectedOutlineColor]), or the raw
  /// `textTertiaryMuted` when the theme is shown as designed.
  Color get partySelectedOutlineColor =>
      party_state_cues.partySelectedOutlineColor(
        colors,
        asDesigned: PartyReadabilityScope.themeAsDesignedOf(this),
      );
}

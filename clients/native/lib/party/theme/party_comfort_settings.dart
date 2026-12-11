import 'package:fluxer_app/party/prefs/party_setting.dart';

/// How far Party lifts theme colours that are too faint to read.
enum PartyContrastLevel {
  /// The theme exactly as it was made, even where text is faint.
  asDesigned,

  /// Text reaches 4.5:1 and state colours 3:1 on the surfaces they are drawn
  /// on (WCAG 2.2 AA). The default.
  standard,

  /// Text reaches 7:1 (WCAG 2.2 AAA) where the theme allows it; state colours
  /// keep the 3:1 floor. Also used for [standard] while the operating system
  /// asks for high contrast.
  high,
}

/// Device-local: how far faint theme colours are lifted.
const PartyEnumSetting<PartyContrastLevel> kPartyContrastLevel =
    PartyEnumSetting<PartyContrastLevel>(
      'party_contrast_level',
      values: PartyContrastLevel.values,
      defaultValue: PartyContrastLevel.standard,
    );

/// Device-local: dims the brightest text of the dark themes (dark, dark
/// legacy, coal) to at most 14:1 on the chat surface.
const PartyBoolSetting kPartySofterText = PartyBoolSetting(
  'party_softer_text',
  defaultValue: false,
);

/// Device-local: lift role colours that are too dark (or too light) to read
/// on the current theme. On by default.
const PartyBoolSetting kPartyLegibleNameColours = PartyBoolSetting(
  'party_legible_name_colours',
  defaultValue: true,
);

/// Device-local: draw a thicker mention bar, an outline on the open channel
/// and bold unread channels on desktop, so these states do not rely on
/// colour alone. On by default.
const PartyBoolSetting kPartyShapeCues = PartyBoolSetting(
  'party_shape_cues',
  defaultValue: true,
);

// Contrast regression suite for the built-in themes.
//
// Every pair below is measured in every selectable theme with the WCAG 2.2
// formulas in lib/party/theme/contrast.dart. A pair must meet its minimum,
// or be listed in _knownFailureTable with its measured ratio. The suite fails
// when:
// - a pair that is not listed is below its minimum (a new regression);
// - a listed pair now passes (remove it: the list only shrinks);
// - a listed pair's ratio has moved (update the figure so the list stays
//   true).
// lib/party/README-theme-contrast.md shows the same measurements to the
// design team, and a test below keeps it in step. To regenerate it, run this
// file with PARTY_UPDATE_CONTRAST_README=1 in the environment.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_mode.dart';
import 'package:fluxer_app/core/theme/theme_variable_mapping.dart';
import 'package:fluxer_app/core/theme/themes/coal.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/core/theme/themes/dark_legacy.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_grid/desktop_tile_style.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/theme/contrast.dart';

/// The theme a mode shows, or null for a mode that only picks one of the
/// others. The switch is exhaustive, so a new mode cannot be left out.
FluxerColorTheme? _buildTheme(FluxerThemeMode mode) => switch (mode) {
  FluxerThemeMode.dark => buildDarkColorTheme(),
  FluxerThemeMode.darkLegacy => buildDarkLegacyColorTheme(),
  FluxerThemeMode.light => buildLightColorTheme(),
  FluxerThemeMode.coal => buildCoalColorTheme(),
  FluxerThemeMode.system => null,
};

typedef _Theme = ({String name, FluxerColorTheme colors});

final List<_Theme> _themes = <_Theme>[
  for (final FluxerThemeMode mode in FluxerThemeMode.values)
    if (_buildTheme(mode) case final FluxerColorTheme colors)
      (name: mode.apiValue, colors: colors),
];

/// A colour in a pair: a theme token, optionally drawn at an opacity, or a
/// constant that a widget paints instead of a token.
final class _Ink {
  const _Ink(this.name, {this.opacity, this.where}) : constant = null;

  const _Ink.constant(
    this.name,
    Color this.constant, {
    this.opacity,
    this.where,
  });

  /// The token name, or the Dart name of the constant.
  final String name;
  final double? opacity;
  final Color? constant;

  /// For a surface: what is drawn on it, shown in the report's legend.
  final String? where;

  String get label {
    final double? alpha = opacity;
    return alpha == null ? '`$name`' : '`$name` at ${(alpha * 100).round()}%';
  }

  Color resolve(FluxerColorTheme colors) {
    final Color color = constant ?? _readToken(colors);
    final double? alpha = opacity;
    return alpha == null ? color : color.withValues(alpha: alpha);
  }

  Color _readToken(FluxerColorTheme colors) {
    final Color Function(FluxerColorTheme)? read =
        kThemePropertyColorReaders[name];
    if (read == null) {
      throw StateError('Unknown theme token "$name" in the contrast table.');
    }
    return read(colors);
  }
}

/// The minimum a pair is held to, and where it comes from.
enum _Rule {
  text(kWcagMinimumTextContrast, 'WCAG 1.4.3 text'),
  nonText(kWcagMinimumNonTextContrast, 'WCAG 1.4.11 non-text'),
  hoverFloor(1.1, 'Party hover floor');

  const _Rule(this.minimum, this.label);

  final double minimum;
  final String label;
}

/// A foreground seen over a stack of backgrounds. [over] lists the layers
/// from the top down and ends with an opaque surface; translucent layers are
/// composited onto the layer below them before anything is measured.
final class _Pair {
  const _Pair(this.foreground, this.over, this.rule, {required this.use});

  final _Ink foreground;
  final List<_Ink> over;
  final _Rule rule;

  /// What the pair is, for the report.
  final String use;

  String get id {
    final String layers = over.map((_Ink ink) => ink.label).join(' over ');
    return '${foreground.label} on $layers';
  }

  double measure(FluxerColorTheme colors) {
    Color surface = over.last.resolve(colors);
    for (final _Ink layer in over.reversed.skip(1)) {
      surface = compositeOver(layer.resolve(colors), surface);
    }
    return contrastRatioOver(foreground.resolve(colors), surface);
  }
}

// Surfaces. The channel, member, server and DM lists have tokens of their
// own, but every built-in theme gives them the chat surface's value (a test
// below checks this), so list text is measured once, on chatBackground.
const _Ink _chat = _Ink(
  'chatBackground',
  where: 'chat; channel, member, server and DM lists',
);
const _Ink _app = _Ink(
  'backgroundPrimary',
  where: 'app shell, guild rail, toasts, auth and reconnect screens',
);
const _Ink _sheet = _Ink(
  'backgroundSecondaryAlt',
  where: 'bottom sheets (fluxer_bottom_sheet.dart)',
);
const _Ink _raised = _Ink(
  'backgroundTertiary',
  where: 'text inputs, selects, raised sheets (fluxer_input.dart)',
);
const _Ink _floating = _Ink(
  'backgroundFloating',
  where:
      'popouts, tooltips, voice call control bar (fluxer_popout.dart, '
      'fluxer_tooltip.dart, voice_channel_control_bar.dart)',
);
const _Ink _userPanel = _Ink(
  'panelControlBg',
  where: 'user area with self mute and deafen (user_area.dart)',
);
const _Ink _composer = _Ink(
  'backgroundTextarea',
  where: 'message composer and inline editor (wide_composer_layout.dart)',
);
// Voice tiles paint fixed colours in every theme (desktop_tile_style.dart).
const _Ink _tile = _Ink.constant(
  'kVoiceDesktopTileSurface',
  kVoiceDesktopTileSurface,
  where: 'voice tile without video, every theme',
);
const _Ink _videoTile = _Ink.constant(
  'kVoiceDesktopTileVideoSurface',
  kVoiceDesktopTileVideoSurface,
  where: 'voice tile behind video, every theme',
);
const _Ink _streamTile = _Ink.constant(
  'kVoiceDesktopTileStreamSurface',
  kVoiceDesktopTileStreamSurface,
  where: 'screen-share tile, every theme',
);

// message_item.dart's private _kMentionColor, rgb(234 197 50), mirrored
// here because it is not exported; keep the two in step.
const Color _kMentionColorMirror = Color.from(
  alpha: 1,
  red: 234 / 255,
  green: 197 / 255,
  blue: 50 / 255,
);
const _Ink _mentionYellow = _Ink.constant(
  '_kMentionColor',
  _kMentionColorMirror,
);
const _Ink _mentionTint = _Ink.constant(
  '_kMentionColor',
  _kMentionColorMirror,
  opacity: 0.1,
);

List<_Pair> _on(
  String token,
  List<_Ink> surfaces,
  _Rule rule, {
  required String use,
}) => <_Pair>[
  for (final _Ink surface in surfaces)
    _Pair(_Ink(token), <_Ink>[surface], rule, use: use),
];

final List<_Pair> _pairs = <_Pair>[
  // Body and secondary text (WCAG 1.4.3, 4.5:1), on the surfaces each tier
  // is drawn on.
  ..._on(
    'textPrimary',
    <_Ink>[_chat, _app, _sheet, _raised, _floating, _userPanel, _composer],
    _Rule.text,
    use: 'body text, names',
  ),
  ..._on('textChat', <_Ink>[_chat, _composer], _Rule.text, use: 'messages'),
  ..._on(
    'textSecondary',
    <_Ink>[_chat, _app, _sheet, _raised, _floating],
    _Rule.text,
    use: 'secondary text',
  ),
  ..._on(
    'textPrimaryMuted',
    <_Ink>[_chat, _app, _sheet, _raised, _floating, _userPanel],
    _Rule.text,
    use: 'muted text, timestamps',
  ),
  ..._on(
    'textChatMuted',
    <_Ink>[_chat, _composer],
    _Rule.text,
    use: 'quotes, composer hint',
  ),
  ..._on(
    'textTertiary',
    <_Ink>[_chat, _app, _sheet, _raised, _floating, _userPanel],
    _Rule.text,
    use: 'tertiary text, placeholders',
  ),
  ..._on(
    'textTertiaryMuted',
    <_Ink>[_chat, _sheet, _floating],
    _Rule.text,
    use: 'channel names, captions',
  ),
  ..._on(
    'textTertiarySecondary',
    <_Ink>[_chat, _floating],
    _Rule.text,
    use: 'inactive tab labels',
  ),

  // Text that carries meaning (WCAG 1.4.3, 4.5:1).
  ..._on(
    'textLink',
    <_Ink>[_chat, _app, _sheet, _floating],
    _Rule.text,
    use: 'links',
  ),
  ..._on(
    'textDanger',
    <_Ink>[_chat, _app, _sheet],
    _Rule.text,
    use: 'error text',
  ),
  ..._on(
    'textWarning',
    <_Ink>[_chat, _sheet, _floating],
    _Rule.text,
    use: 'warning text',
  ),
  ..._on(
    'textPositive',
    <_Ink>[_chat, _sheet, _floating],
    _Rule.text,
    use: 'positive text',
  ),

  // Text on filled controls (WCAG 1.4.3, 4.5:1).
  const _Pair(
    _Ink('brandPrimaryFill'),
    <_Ink>[_Ink('brandPrimary')],
    _Rule.text,
    use: 'primary button label (fluxer_button_variant.dart)',
  ),
  const _Pair(
    _Ink('textOnBrandPrimary'),
    <_Ink>[_Ink('brandPrimary')],
    _Rule.text,
    use: 'text on brand fills',
  ),
  const _Pair(
    _Ink('buttonDangerText'),
    <_Ink>[_Ink('buttonDangerFill')],
    _Rule.text,
    use: 'danger button label (fluxer_button_variant.dart)',
  ),
  const _Pair(
    _Ink('markupMentionText'),
    <_Ink>[_Ink('markupMentionFill'), _chat],
    _Rule.text,
    use: 'mention chip in a message (message_mention.dart)',
  ),
  // The badge paints Colors.white, not a token, at 11 px with text scaling
  // switched off (fluxer_badge.dart).
  const _Pair(
    _Ink.constant('Colors.white', Color(0xFFFFFFFF)),
    <_Ink>[_Ink('statusDanger')],
    _Rule.text,
    use: 'mention count badge (fluxer_badge.dart)',
  ),

  // A message that mentions you: a 2 px start bar of a fixed yellow and a 10%
  // tint of it behind the text, in every theme (message_item.dart). The bar
  // is the glance cue for "someone pinged me", so it is held to 1.4.11.
  const _Pair(
    _mentionYellow,
    <_Ink>[_chat],
    _Rule.nonText,
    use: 'mentioned message, start bar (message_item.dart)',
  ),
  for (final String token in <String>['textChat', 'textChatMuted', 'textLink'])
    _Pair(
      _Ink(token),
      const <_Ink>[_mentionTint, _chat],
      _Rule.text,
      use: 'text in a mentioned message',
    ),

  // Status colours as graphics (WCAG 1.4.11, 3:1): presence dots, the
  // speaking ring, voice-state fills.
  ..._on(
    'statusOnline',
    <_Ink>[_chat, _floating, _userPanel],
    _Rule.nonText,
    use: 'online dot',
  ),
  ..._on(
    'statusOnline',
    <_Ink>[_tile, _videoTile, _streamTile],
    _Rule.nonText,
    use: 'speaking ring (voice_speaking_ring.dart)',
  ),
  ..._on(
    'statusIdle',
    <_Ink>[_chat, _floating, _userPanel],
    _Rule.nonText,
    use: 'idle dot',
  ),
  ..._on(
    'statusDnd',
    <_Ink>[_chat, _floating, _userPanel],
    _Rule.nonText,
    use: 'do-not-disturb dot',
  ),
  ..._on(
    'statusOffline',
    <_Ink>[_chat, _floating, _userPanel],
    _Rule.nonText,
    use: 'offline dot',
  ),
  ..._on(
    'statusDanger',
    <_Ink>[_chat, _floating],
    _Rule.nonText,
    use: 'mention badge, mute and hang-up fills',
  ),
  // The muted mic in the user panel is an icon on a 10% tint of its own
  // colour, 20% while hovered (user_panel_widgets.dart).
  const _Pair(
    _Ink('controlButtonDangerText'),
    <_Ink>[_Ink('controlButtonDangerText', opacity: 0.1), _userPanel],
    _Rule.nonText,
    use: 'muted mic icon',
  ),
  const _Pair(
    _Ink('controlButtonDangerText'),
    <_Ink>[_Ink('controlButtonDangerText', opacity: 0.2), _userPanel],
    _Rule.nonText,
    use: 'muted mic icon, hovered',
  ),
  // The unread pill drawn at 40% opacity for muted channels, DMs,
  // favourites and threads (channel_unread_indicator.dart). It still reports
  // unread state, so it is held to 1.4.11 like the full pill.
  const _Pair(
    _Ink('textPrimary', opacity: 0.4),
    <_Ink>[_chat],
    _Rule.nonText,
    use: 'faded unread pill, muted channel',
  ),
  ..._on(
    'brandPrimary',
    <_Ink>[_chat, _sheet],
    _Rule.nonText,
    use: 'checked switch, checkbox, radio',
  ),

  // Keyboard focus ring (WCAG 1.4.11, 3:1) on every surface that holds
  // focusable controls (fluxer_focus_ring.dart).
  ..._on(
    'focusPrimary',
    <_Ink>[_chat, _app, _sheet, _raised, _floating],
    _Rule.nonText,
    use: 'focus ring',
  ),

  // Selected-row fills against the list (WCAG 1.4.11, 3:1). In the channel
  // list the selected row and an unread row both get the textPrimary label
  // (guild_sidebar_channel_tile.dart), so the fill is the only cue for which
  // channel is open.
  ..._on(
    'surfaceInteractiveSelectedBg',
    <_Ink>[_chat],
    _Rule.nonText,
    use: 'selected row, desktop (fluxer_selectable_row.dart)',
  ),
  ..._on(
    'backgroundModifierSelected',
    <_Ink>[_chat],
    _Rule.nonText,
    use: 'selected channel, touch',
  ),
  ..._on(
    'listItemSelectedBg',
    <_Ink>[_chat],
    _Rule.nonText,
    use: 'selected DM, touch (dm_list.dart)',
  ),

  // Hover fills. WCAG asks no contrast of pointer hover, which the pointer
  // itself locates; Party holds them to a 1.1:1 floor so the feedback does
  // not vanish on a dim panel (coal's 1.06:1 is nearly invisible, dark's
  // 1.14:1 is visible; theme-tokens map, gap G6).
  ..._on(
    'surfaceInteractiveHoverBg',
    <_Ink>[_chat],
    _Rule.hoverFloor,
    use: 'hovered row, desktop',
  ),
  ..._on(
    'backgroundModifierHover',
    <_Ink>[_chat],
    _Rule.hoverFloor,
    use: 'hovered row',
  ),
];

/// A pair that fails its minimum today, with its ratio truncated to two
/// decimals, measured at the default saturation and without a custom theme.
typedef _KnownFailure = ({String theme, String pair, String ratio});

// Known failures: theme, ratio, pair. Fixes remove lines; a new failure is
// fixed, not added here. Gap numbers refer to the theme-tokens map.
const String _knownFailureTable = '''
# Mention count badge (gap G2): white 11 px text with text scaling off, on
# the danger red hsl(1 77% 55%). At lightness 52% (#E32926) it is 4.55:1.
dark         4.26  `Colors.white` on `statusDanger`
dark_legacy  4.26  `Colors.white` on `statusDanger`
light        4.26  `Colors.white` on `statusDanger`
coal         4.26  `Colors.white` on `statusDanger`

# Danger button label: white on hsl(359 70% 54%) is 4.497:1, just short.
dark         4.49  `buttonDangerText` on `buttonDangerFill`
dark_legacy  4.49  `buttonDangerText` on `buttonDangerFill`
light        4.49  `buttonDangerText` on `buttonDangerFill`
coal         4.49  `buttonDangerText` on `buttonDangerFill`

# Error text (gap G3): the danger red at lightness 55% is too dark for the
# dark surfaces and too light for the light ones. Dark at 60% (#E84D4A) is
# 4.68:1 on chat.
dark         4.12  `textDanger` on `chatBackground`
dark         3.76  `textDanger` on `backgroundSecondaryAlt`
dark_legacy  4.04  `textDanger` on `chatBackground`
dark_legacy  3.59  `textDanger` on `backgroundSecondaryAlt`
light        3.60  `textDanger` on `chatBackground`
light        4.12  `textDanger` on `backgroundPrimary`
light        3.44  `textDanger` on `backgroundSecondaryAlt`

# Checked switches, checkboxes and radios: the brand indigo
# hsl(242 70% 55%) is too dark against the dark surfaces.
dark         2.44  `brandPrimary` on `chatBackground`
dark         2.22  `brandPrimary` on `backgroundSecondaryAlt`
dark_legacy  2.39  `brandPrimary` on `chatBackground`
dark_legacy  2.12  `brandPrimary` on `backgroundSecondaryAlt`
coal         2.87  `brandPrimary` on `chatBackground`
coal         2.66  `brandPrimary` on `backgroundSecondaryAlt`

# Selected rows: 4-10% overlays that no theme brings near 3:1. A fix needs a
# cue beyond the fill (a selection bar, a heavier label) or a much stronger
# fill. Coal is the faintest (gap G6).
dark         1.34  `surfaceInteractiveSelectedBg` on `chatBackground`
dark         1.34  `backgroundModifierSelected` on `chatBackground`
dark         1.10  `listItemSelectedBg` on `chatBackground`
dark_legacy  1.34  `surfaceInteractiveSelectedBg` on `chatBackground`
dark_legacy  1.34  `backgroundModifierSelected` on `chatBackground`
dark_legacy  1.10  `listItemSelectedBg` on `chatBackground`
light        1.22  `surfaceInteractiveSelectedBg` on `chatBackground`
light        1.22  `backgroundModifierSelected` on `chatBackground`
light        1.12  `listItemSelectedBg` on `chatBackground`
coal         1.14  `surfaceInteractiveSelectedBg` on `chatBackground`
coal         1.14  `backgroundModifierSelected` on `chatBackground`
coal         1.05  `listItemSelectedBg` on `chatBackground`

# Hover in coal (gap G6): a 4% white overlay on near-black.
coal         1.06  `surfaceInteractiveHoverBg` on `chatBackground`
coal         1.06  `backgroundModifierHover` on `chatBackground`

# Dark legacy: the two lowest text tiers on its lighter surfaces.
dark_legacy  4.35  `textTertiaryMuted` on `backgroundSecondaryAlt`
dark_legacy  4.28  `textTertiarySecondary` on `chatBackground`

# Light (gap G4). `system` is the default mode, so a device in light mode
# shows this theme on first launch. Popouts and tooltips
# (backgroundFloating, hsl(220 10% 80%)) are the weakest surface.
# Text tiers below textSecondary:
light        4.23  `textPrimaryMuted` on `backgroundTertiary`
light        3.41  `textPrimaryMuted` on `backgroundFloating`
light        3.86  `textTertiary` on `chatBackground`
light        4.41  `textTertiary` on `backgroundPrimary`
light        3.69  `textTertiary` on `backgroundSecondaryAlt`
light        3.45  `textTertiary` on `backgroundTertiary`
light        2.78  `textTertiary` on `backgroundFloating`
light        4.10  `textTertiary` on `panelControlBg`
light        3.21  `textTertiaryMuted` on `chatBackground`
light        3.07  `textTertiaryMuted` on `backgroundSecondaryAlt`
light        2.31  `textTertiaryMuted` on `backgroundFloating`
light        3.40  `textTertiarySecondary` on `chatBackground`
light        2.45  `textTertiarySecondary` on `backgroundFloating`
# Links, hsl(198 92% 45%); at 32% (#07709D) they are 4.66:1 on chat. The
# mention chip uses the same colour.
light        2.58  `textLink` on `chatBackground`
light        2.95  `textLink` on `backgroundPrimary`
light        2.47  `textLink` on `backgroundSecondaryAlt`
light        1.86  `textLink` on `backgroundFloating`
light        2.13  `markupMentionText` on `markupMentionFill` over `chatBackground`
# Warning text is dark's yellow, hsl(45 93% 55%), unchanged on white.
light        1.40  `textWarning` on `chatBackground`
light        1.33  `textWarning` on `backgroundSecondaryAlt`
light        1.00  `textWarning` on `backgroundFloating`
# Positive text and the online dot, hsl(152 70% 40%).
light        2.45  `textPositive` on `chatBackground`
light        2.34  `textPositive` on `backgroundSecondaryAlt`
light        1.76  `textPositive` on `backgroundFloating`
light        2.45  `statusOnline` on `chatBackground`
light        1.76  `statusOnline` on `backgroundFloating`
light        2.60  `statusOnline` on `panelControlBg`
# Idle and offline dots, and the danger fill on popouts and the call bar.
light        1.88  `statusIdle` on `chatBackground`
light        1.35  `statusIdle` on `backgroundFloating`
light        1.99  `statusIdle` on `panelControlBg`
light        2.89  `statusOffline` on `chatBackground`
light        2.08  `statusOffline` on `backgroundFloating`
light        2.59  `statusDanger` on `backgroundFloating`
# The mentioned-message bar, a fixed yellow rgb(234 197 50) in every theme
# (message_item.dart), all but vanishes on the light chat surface; links on
# its 10% tint fall further.
light        1.41  `_kMentionColor` on `chatBackground`
light        2.49  `textLink` on `_kMentionColor` at 10% over `chatBackground`
# The faded unread pill (textPrimary at 40%) of muted channels, DMs,
# favourites and threads. If the team decides muted channels are exempt from
# 1.4.11, record that decision here and in the note rather than dropping it.
light        2.31  `textPrimary` at 40% on `chatBackground`
# Focus ring: #00B0F4 in every theme. #0077B6 is 4.12:1 on the light chat
# surface and 3.61:1 on dark's, so each theme needs its own value.
light        2.08  `focusPrimary` on `chatBackground`
light        2.38  `focusPrimary` on `backgroundPrimary`
light        1.99  `focusPrimary` on `backgroundSecondaryAlt`
light        1.86  `focusPrimary` on `backgroundTertiary`
light        1.50  `focusPrimary` on `backgroundFloating`
''';

final RegExp _knownFailureLine = RegExp(r'^(\S+) +(\d+\.\d\d) +(\S.*)$');

final List<_KnownFailure> _knownFailures = <_KnownFailure>[
  for (final String line in _knownFailureTable.split('\n'))
    if (line.trim().isNotEmpty && !line.startsWith('#'))
      _parseKnownFailure(line),
];

_KnownFailure _parseKnownFailure(String line) {
  final RegExpMatch? match = _knownFailureLine.firstMatch(line);
  if (match == null) {
    throw FormatException('Unreadable known-failure line', line);
  }
  return (theme: match[1]!, pair: match[3]!, ratio: match[2]!);
}

/// What is wrong with [theme] against [pairs] and the [known] failures:
/// one line per regression, fixed pair or moved ratio.
List<String> _problems(
  _Theme theme,
  List<_Pair> pairs,
  List<_KnownFailure> known,
) {
  final List<String> problems = <String>[];
  for (final _Pair pair in pairs) {
    final double ratio = pair.measure(theme.colors);
    final double minimum = pair.rule.minimum;
    final _KnownFailure? listed = known
        .where(
          (_KnownFailure entry) =>
              entry.theme == theme.name && entry.pair == pair.id,
        )
        .firstOrNull;
    if (listed == null) {
      if (ratio < minimum) {
        problems.add(
          'regression: ${pair.id} is ${_ratio(ratio)}:1, needs '
          '${_minimum(minimum)}:1 (${pair.rule.label})',
        );
      }
    } else if (ratio >= minimum) {
      problems.add(
        'fixed: ${pair.id} now passes at ${_ratio(ratio)}:1; delete its line '
        'from _knownFailureTable',
      );
    } else if (_ratio(ratio) != listed.ratio) {
      problems.add(
        'moved: ${pair.id} is ${_ratio(ratio)}:1, listed as '
        '${listed.ratio}:1; update _knownFailureTable',
      );
    }
  }
  return problems;
}

/// Ratios are shown and recorded truncated, never rounded up, so a ratio just
/// below a minimum never reads as meeting it (WCAG does not round). The tiny
/// offset keeps a value such as 4.13, stored as 4.12999..., from printing as
/// 4.12.
String _ratio(double value) =>
    ((value * 100 + 1e-9).floorToDouble() / 100).toStringAsFixed(2);

String _minimum(double value) =>
    value == value.roundToDouble() ? value.toStringAsFixed(0) : '$value';

// The design note --------------------------------------------------------

const String _readmePath = 'lib/party/README-theme-contrast.md';
const String _beginMarker = '<!-- BEGIN generated contrast table -->';
const String _endMarker = '<!-- END generated contrast table -->';

String _report() {
  final StringBuffer out = StringBuffer()
    ..writeln(_beginMarker)
    ..writeln()
    ..writeln('| Theme | Pairs | Pass | Fail |')
    ..writeln('| --- | ---: | ---: | ---: |');
  for (final _Theme theme in _themes) {
    final int failing = _pairs
        .where((_Pair pair) => pair.measure(theme.colors) < pair.rule.minimum)
        .length;
    out.writeln(
      '| ${theme.name} | ${_pairs.length} | ${_pairs.length - failing} '
      '| $failing |',
    );
  }

  out
    ..writeln()
    ..writeln('Surfaces:')
    ..writeln();
  final Set<String> listed = <String>{};
  for (final _Pair pair in _pairs) {
    final _Ink surface = pair.over.last;
    final String? where = surface.where;
    if (where != null && listed.add(surface.name)) {
      out.writeln('- ${surface.label}: $where');
    }
  }

  out
    ..writeln()
    ..write('| Pair | Use | Rule | Min |');
  for (final _Theme theme in _themes) {
    out.write(' ${theme.name} |');
  }
  out
    ..writeln()
    ..write('| --- | --- | --- | ---: |');
  for (int i = 0; i < _themes.length; i++) {
    out.write(' ---: |');
  }
  out.writeln();
  for (final _Pair pair in _pairs) {
    out.write(
      '| ${pair.id} | ${pair.use} | ${pair.rule.label} '
      '| ${_minimum(pair.rule.minimum)} |',
    );
    for (final _Theme theme in _themes) {
      final double ratio = pair.measure(theme.colors);
      out.write(
        ratio >= pair.rule.minimum
            ? ' ${_ratio(ratio)} |'
            : ' **${_ratio(ratio)} fail** |',
      );
    }
    out.writeln();
  }
  out
    ..writeln()
    ..write(_endMarker);
  return out.toString();
}

void main() {
  test('every selectable theme is measured', () {
    expect(
      _themes.map((_Theme theme) => theme.name),
      unorderedEquals(<String>['dark', 'dark_legacy', 'light', 'coal']),
    );
  });

  test('the table names real tokens and lists each pair once', () {
    final List<String> ids = _pairs.map((_Pair pair) => pair.id).toList();
    expect(ids.toSet(), hasLength(ids.length));
    for (final _Theme theme in _themes) {
      for (final _Pair pair in _pairs) {
        expect(() => pair.measure(theme.colors), returnsNormally);
      }
    }
  });

  test('the lists share the chat surface in every theme', () {
    // List text is measured once, on chatBackground. If a theme gives a list
    // a surface of its own, add that surface to the table.
    for (final _Theme theme in _themes) {
      final FluxerColorTheme colors = theme.colors;
      expect(
        <Color>[
          colors.channelSidebarBackground,
          colors.memberListBackground,
          colors.serverSidebarBackground,
        ],
        everyElement(colors.chatBackground),
        reason: theme.name,
      );
    }
  });

  test('every known failure names a measured theme and pair once', () {
    final Set<String> themes = _themes
        .map((_Theme theme) => theme.name)
        .toSet();
    final Set<String> pairs = _pairs.map((_Pair pair) => pair.id).toSet();
    final Set<String> seen = <String>{};
    for (final _KnownFailure entry in _knownFailures) {
      expect(themes, contains(entry.theme));
      expect(pairs, contains(entry.pair));
      expect(
        seen.add('${entry.theme} ${entry.pair}'),
        isTrue,
        reason: 'listed twice: ${entry.theme}, ${entry.pair}',
      );
    }
  });

  for (final _Theme theme in _themes) {
    test(
      '${theme.name}: each pair meets its minimum or is a known failure',
      () {
        final List<String> problems = _problems(theme, _pairs, _knownFailures);
        expect(problems, isEmpty, reason: problems.join('\n'));
      },
    );
  }

  group('the checker', () {
    final _Theme dark = _themes.firstWhere(
      (_Theme theme) => theme.name == 'dark',
    );
    // Dark's textPrimary passes on chat at 16.02:1; its textDanger fails at
    // 4.12:1.
    const _Pair passing = _Pair(
      _Ink('textPrimary'),
      <_Ink>[_chat],
      _Rule.text,
      use: 'test',
    );
    const _Pair failing = _Pair(
      _Ink('textDanger'),
      <_Ink>[_chat],
      _Rule.text,
      use: 'test',
    );

    test('accepts a failure listed with its ratio', () {
      expect(
        _problems(
          dark,
          <_Pair>[passing, failing],
          <_KnownFailure>[(theme: 'dark', pair: failing.id, ratio: '4.12')],
        ),
        isEmpty,
      );
    });

    test('reports a failure that is not listed', () {
      expect(
        _problems(
          dark,
          <_Pair>[failing],
          <_KnownFailure>[(theme: 'coal', pair: failing.id, ratio: '4.12')],
        ),
        <Matcher>[startsWith('regression: `textDanger` on `chatBackground`')],
      );
    });

    test('reports a listed pair that now passes', () {
      expect(
        _problems(
          dark,
          <_Pair>[passing],
          <_KnownFailure>[(theme: 'dark', pair: passing.id, ratio: '16.02')],
        ),
        <Matcher>[startsWith('fixed: `textPrimary` on `chatBackground`')],
      );
    });

    test('reports a listed ratio that has moved', () {
      expect(
        _problems(
          dark,
          <_Pair>[failing],
          <_KnownFailure>[(theme: 'dark', pair: failing.id, ratio: '4.20')],
        ),
        <Matcher>[
          startsWith('moved: `textDanger` on `chatBackground` is 4.12'),
        ],
      );
    });

    test('reads the table lines and refuses a malformed one', () {
      expect(
        _parseKnownFailure('coal         1.06  `backgroundModifierHover` on x'),
        (theme: 'coal', pair: '`backgroundModifierHover` on x', ratio: '1.06'),
      );
      expect(
        () => _parseKnownFailure('coal 1.1 `backgroundModifierHover`'),
        throwsFormatException,
      );
    });

    test('truncates ratios instead of rounding them up', () {
      expect(_ratio(4.497), '4.49');
      expect(_ratio(4.5), '4.50');
      expect(_ratio(4.13), '4.13');
    });
  });

  test('the design note shows the current measurements', () {
    final File note = File(_readmePath);
    final String current = note.readAsStringSync();
    final int begin = current.indexOf(_beginMarker);
    final int end = current.indexOf(_endMarker);
    expect(begin, isNonNegative, reason: 'missing $_beginMarker');
    expect(end, greaterThan(begin), reason: 'missing $_endMarker');
    final String expected = _report();
    final String actual = current.substring(begin, end + _endMarker.length);
    if (actual != expected &&
        Platform.environment['PARTY_UPDATE_CONTRAST_README'] == '1') {
      note.writeAsStringSync(
        current.replaceRange(begin, end + _endMarker.length, expected),
      );
      return;
    }
    expect(
      actual,
      expected,
      reason:
          '$_readmePath is out of date. Run this test with '
          'PARTY_UPDATE_CONTRAST_README=1 in the environment to regenerate '
          'the table.',
    );
  });
}

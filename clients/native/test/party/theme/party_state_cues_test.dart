import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_mode.dart';
import 'package:fluxer_app/core/theme/themes/coal.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/core/theme/themes/dark_legacy.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/theme/party_comfort_colors.dart';
import 'package:fluxer_app/party/theme/party_comfort_settings.dart';
import 'package:fluxer_app/party/theme/party_state_cues.dart';

typedef _Theme = ({String name, FluxerColorTheme colors});

FluxerColorTheme _designed(FluxerThemeMode mode) => switch (mode) {
  FluxerThemeMode.dark => buildDarkColorTheme(),
  FluxerThemeMode.darkLegacy => buildDarkLegacyColorTheme(),
  FluxerThemeMode.light => buildLightColorTheme(),
  FluxerThemeMode.coal => buildCoalColorTheme(),
  FluxerThemeMode.system => throw ArgumentError.value(mode),
};

FluxerColorTheme _shipped(FluxerThemeMode mode, PartyContrastLevel level) =>
    applyPartyComfortColors(
      _designed(mode),
      mode: mode,
      level: level,
      softerText: kPartySofterText.defaultValue,
      osHighContrast: false,
    );

const List<FluxerThemeMode> _modes = <FluxerThemeMode>[
  FluxerThemeMode.dark,
  FluxerThemeMode.darkLegacy,
  FluxerThemeMode.light,
  FluxerThemeMode.coal,
];

/// Each theme as designed, as shipped at Standard, and at High.
final List<_Theme> _themes = <_Theme>[
  for (final FluxerThemeMode mode in _modes) ...<_Theme>[
    (name: '${mode.apiValue} as designed', colors: _designed(mode)),
    (
      name: '${mode.apiValue} standard',
      colors: _shipped(mode, PartyContrastLevel.standard),
    ),
    (
      name: '${mode.apiValue} high',
      colors: _shipped(mode, PartyContrastLevel.high),
    ),
  ],
];

/// Each theme as Party ships it at its default contrast level.
final List<_Theme> _shippedThemes = <_Theme>[
  for (final FluxerThemeMode mode in _modes)
    (
      name: mode.apiValue,
      colors: _shipped(mode, kPartyContrastLevel.defaultValue),
    ),
];

Color _selectedFill(FluxerColorTheme colors) =>
    compositeOver(colors.surfaceInteractiveSelectedBg, colors.chatBackground);

/// Upstream's message_item.dart before the hook, written out.
PartyMessageMark _upstreamMark({
  required bool mentioned,
  required bool jumpHighlighted,
  required bool inboxPreview,
}) {
  final bool bar = mentioned || jumpHighlighted;
  return PartyMessageMark(
    kind: jumpHighlighted
        ? PartyMessageMarkKind.jump
        : mentioned
        ? PartyMessageMarkKind.mention
        : PartyMessageMarkKind.none,
    barWidth: bar ? 2 : 0,
    startPadding: inboxPreview ? (bar ? 7 : 8) : (bar ? 14 : 16),
  );
}

/// Upstream's guild_sidebar_channel_tile.dart before the hook, written out.
FontWeight _upstreamWeight({
  required bool selected,
  required bool unreadHighlight,
  required bool desktopPointer,
}) => unreadHighlight && !selected && !desktopPointer
    ? FontWeight.w600
    : FontWeight.w500;

const List<bool> _bools = <bool>[false, true];

void main() {
  group('partyMessageMark', () {
    for (final bool inbox in _bools) {
      for (final bool mentioned in _bools) {
        for (final bool jump in _bools) {
          for (final bool shapes in _bools) {
            final String row =
                'inbox: $inbox, mentioned: $mentioned, jump: $jump, '
                'shapes: $shapes';
            test(row, () {
              final PartyMessageMark mark = partyMessageMark(
                mentioned: mentioned,
                jumpHighlighted: jump,
                inboxPreview: inbox,
                shapeCues: shapes,
              );
              final PartyMessageMark upstream = _upstreamMark(
                mentioned: mentioned,
                jumpHighlighted: jump,
                inboxPreview: inbox,
              );
              final double plainPadding = inbox ? 8 : 16;

              // Off equals upstream.
              if (!shapes) {
                expect(mark, upstream, reason: 'off equals upstream');
              }
              // Jump beats mention.
              if (jump) {
                expect(mark.kind, PartyMessageMarkKind.jump);
                // The jump bar is 2 in both states, and the jump row is
                // laid out as upstream lays it out.
                expect(mark.barWidth, 2, reason: 'jump bar is 2');
                expect(mark, upstream);
              } else if (mentioned) {
                expect(mark.kind, PartyMessageMarkKind.mention);
                expect(mark.barWidth, shapes ? kPartyMentionBarWidth : 2);
              } else {
                expect(mark.kind, PartyMessageMarkKind.none);
                expect(mark.barWidth, 0);
                expect(mark.startPadding, plainPadding);
              }
              // The bar is painted, not laid out, so with shapes on a
              // mentioned row keeps the text where a plain row has it.
              if (shapes && mentioned && !jump) {
                expect(
                  mark.startPadding,
                  plainPadding,
                  reason: 'mention text lines up with plain rows',
                );
              }
              // The bar always fits inside the start padding.
              expect(mark.barWidth, lessThan(mark.startPadding));
            });
          }
        }
      }
    }

    test('while the row chrome animates a mention keeps upstream layout, '
        'so bar + padding of a chat row stays at the plain padding', () {
      for (final bool inbox in _bools) {
        for (final bool shapes in _bools) {
          final PartyMessageMark mark = partyMessageMark(
            mentioned: true,
            jumpHighlighted: false,
            inboxPreview: inbox,
            shapeCues: shapes,
            borderInsetsContent: true,
          );
          final PartyMessageMark upstream = _upstreamMark(
            mentioned: true,
            jumpHighlighted: false,
            inboxPreview: inbox,
          );
          expect(mark, upstream, reason: 'inbox: $inbox, shapes: $shapes');
          // AnimatedContainer lays the bar out as padding, so the text of a
          // chat row stays at the plain padding. (Inbox previews never show
          // the jump highlight, so their chrome never animates.)
          if (!inbox) {
            expect(mark.barWidth + mark.startPadding, 16);
          }
        }
      }
    });

    test('borderInsetsContent changes nothing but an animating mention', () {
      for (final bool inbox in _bools) {
        for (final bool shapes in _bools) {
          for (final bool jump in _bools) {
            PartyMessageMark mark({required bool insets}) => partyMessageMark(
              mentioned: false,
              jumpHighlighted: jump,
              inboxPreview: inbox,
              shapeCues: shapes,
              borderInsetsContent: insets,
            );
            expect(mark(insets: true), mark(insets: false));
          }
        }
      }
    });

    test('a mention bar differs from the jump bar by width only when on', () {
      for (final bool inbox in _bools) {
        double width({required bool jump, required bool shapes}) =>
            partyMessageMark(
              mentioned: !jump,
              jumpHighlighted: jump,
              inboxPreview: inbox,
              shapeCues: shapes,
            ).barWidth;
        expect(
          width(jump: false, shapes: true),
          greaterThanOrEqualTo(2 * width(jump: true, shapes: true)),
        );
        expect(
          width(jump: false, shapes: false),
          width(jump: true, shapes: false),
        );
      }
    });
  });

  group('partyChannelRowCues', () {
    for (final bool selected in _bools) {
      for (final bool unread in _bools) {
        for (final bool desktop in _bools) {
          for (final bool shapes in _bools) {
            final String row =
                'selected: $selected, unread: $unread, desktop: $desktop, '
                'shapes: $shapes';
            test(row, () {
              final PartyChannelRowCues cues = partyChannelRowCues(
                selected: selected,
                unreadHighlight: unread,
                desktopPointer: desktop,
                shapeCues: shapes,
              );
              if (!shapes) {
                expect(
                  cues.labelWeight,
                  _upstreamWeight(
                    selected: selected,
                    unreadHighlight: unread,
                    desktopPointer: desktop,
                  ),
                  reason: 'off equals upstream',
                );
                expect(cues.selectedOutline, isFalse);
              } else {
                expect(
                  cues.labelWeight,
                  unread && !selected ? FontWeight.w600 : FontWeight.w500,
                  reason: 'unread is bold with a pointer as on touch',
                );
                expect(cues.selectedOutline, selected);
              }
              if (!unread) {
                // A muted channel without a mention has no highlight and
                // stays regular, whatever the switch.
                expect(cues.labelWeight, FontWeight.w500);
              }
            });
          }
        }
      }
    }
  });

  group('partySelectedOutlineColor', () {
    for (final _Theme theme in _themes) {
      test('${theme.name}: 3:1 on the list and on the selected fill', () {
        final FluxerColorTheme colors = theme.colors;
        final Color outline = partySelectedOutlineColor(
          colors,
          asDesigned: false,
        );
        expect(outline.a, 1);
        expect(
          contrastRatio(outline, colors.chatBackground),
          greaterThanOrEqualTo(kWcagMinimumNonTextContrast),
        );
        expect(
          contrastRatio(outline, _selectedFill(colors)),
          greaterThanOrEqualTo(kWcagMinimumNonTextContrast),
        );
        // On a touch layout the same row fills with
        // backgroundModifierSelected.
        expect(
          contrastRatioOver(
            outline,
            compositeOver(
              colors.backgroundModifierSelected,
              colors.chatBackground,
            ),
          ),
          greaterThanOrEqualTo(kWcagMinimumNonTextContrast),
        );
      });

      test('${theme.name}: as designed returns textTertiaryMuted', () {
        expect(
          partySelectedOutlineColor(theme.colors, asDesigned: true),
          theme.colors.textTertiaryMuted,
        );
      });

      test('${theme.name}: repeat calls return the same colour', () {
        final Color first = partySelectedOutlineColor(
          theme.colors,
          asDesigned: false,
        );
        expect(
          identical(
            partySelectedOutlineColor(theme.colors, asDesigned: false),
            first,
          ),
          isTrue,
        );
      });
    }
  });

  group('focus ring next to the new cues', () {
    for (final _Theme theme in _shippedThemes) {
      final FluxerColorTheme colors = theme.colors;
      test('${theme.name}: focusPrimary on the mention tint', () {
        final Color tinted = compositeOver(
          partyMentionAccent(
            colors,
          ).withValues(alpha: kPartyMentionTintOpacity),
          colors.chatBackground,
        );
        expect(
          contrastRatio(colors.focusPrimary, tinted),
          greaterThanOrEqualTo(kWcagMinimumNonTextContrast),
        );
      });

      test('${theme.name}: focusPrimary on the selected fill', () {
        expect(
          contrastRatio(colors.focusPrimary, _selectedFill(colors)),
          greaterThanOrEqualTo(kWcagMinimumNonTextContrast),
        );
      });
    }
  });
}

# Theme contrast

Party is used for hours in dark rooms, often glanced at on a second monitor
between rounds. Text and state colours must meet WCAG 2.2 level AA:

| Rule | Minimum | Applies to |
| --- | ---: | --- |
| WCAG 1.4.3 text | 4.5:1 | Text below 18 pt (14 pt bold) |
| WCAG 1.4.3 large text | 3:1 | Text from 18 pt, or 14 pt bold (no pair uses it yet) |
| WCAG 1.4.11 non-text | 3:1 | Icons, presence dots, focus rings, checked controls, selected-row fills |
| Party hover floor | 1.1:1 | Hover fills. WCAG asks nothing of hover; below this a hover tint disappears on a dim panel |

## How it is measured

- `lib/party/theme/contrast.dart` implements the WCAG formulas
  (`relativeLuminance`, `contrastRatio`), compositing (`compositeOver`,
  `contrastRatioOver`) and `ensureContrast`, which moves a colour's HCT tone
  until it reaches a minimum while keeping its hue and chroma.
- `test/party/theme/theme_contrast_test.dart` builds every selectable theme
  (dark, dark legacy, light, coal), composites translucent tokens over the
  surface they are drawn on, and checks each pair below against its minimum.
- Pairs that fail today are listed, with their ratio, in `_knownFailureTable`
  in that test. The test fails when an unlisted pair falls below its minimum,
  when a listed pair starts to pass (delete its line), and when a listed
  ratio moves (update it). The list can only shrink.
- Ratios are truncated to two decimals, never rounded up: 4.497:1 shows as
  4.49 and fails 4.5.
- Measured as Party ships the themes: with the colour floor below at its
  default level (Standard), at the default saturation, without custom theme
  CSS, Material You, HDR or chat wallpaper. Glyph rendering is not measured.

## Party adjustments

Party lifts faint colours on top of the theme, the user's custom CSS and
Material You (`lib/party/theme/party_comfort_colors.dart`, applied in
`app.dart`). Settings, Gaming, Readability chooses the level.

- **Standard** (default): each token of the floor table that is below its
  minimum on any surface it is drawn on moves until it passes: the text
  tiers, links, danger, warning and positive text and the mention chip text
  to 4.5:1; presence and danger colours, the focus ring and the muted mic
  icon to 3:1. Only the HCT tone moves, so hue and chroma stay. Tokens that
  already pass are untouched. The danger button fill darkens until its label
  reaches 4.5:1; translucent hover fills gain opacity (up to 30%) until they
  reach 1.1:1.
- **High**, and Standard while the operating system asks for high contrast:
  text, body text included, to 7:1. Every built-in theme reaches it.
- **Theme colors as designed**: no change, the widget colours below
  included.
- **Softer white text** (dark, dark legacy, coal): body and message text
  dimmed to at most 14:1 on the chat surface, secondary tiers capped below
  them so the order of emphasis stays.
- Never moved: any token the user's custom CSS sets for the current theme,
  `brandPrimary` (the theme's and user's accent, see the known failures), and
  the selected-row fills (still below 3:1; on desktop and web the shape cues
  below add an outline, so the fill is no longer the only cue there).
- Widgets (read through `PartyReadabilityScope`, placed in `app.dart`): the
  count pill (`FluxerBadge`, every unread, mention and rail count) uses
  `partyMentionBadgeFill`, the danger colour darkened until white reaches
  4.5:1, except as designed. Its count follows the text scale between 1x
  and 1.3x (never smaller than upstream's 11 px). A mentioned message uses
  `partyMentionAccent`, the upstream yellow darkened to 3:1 on light, except
  as designed. Role-coloured names use `partyLegibleNameColor` (4.5:1 on the
  chat surface, measured as drawn, so the 64% reply-preview name is lifted
  further) unless "Make dark name colors readable" is off. Names inside a
  colour override scope (a chat wallpaper of the opposite tone, the theme
  editor preview) are not lifted, because the override keeps the outer
  theme's chat surface; that chat area also shows the raw theme tokens of
  the other tone, so the contrast level does not reach it yet.

### Shape cues

"Show unread, open and mentioned with shapes, not only color"
(`kPartyShapeCues`, on by default) gives three states a cue that is not a
colour (`lib/party/theme/party_state_cues.dart`):

- A message that mentions you gets a 4 px start bar instead of 2 px, so it
  differs from the 2 px jump-to-message bar by width. The bar is painted,
  not laid out, so the text stays where it is in a plain row. While a jump
  highlight on a mentioned message fades out, the row is an
  AnimatedContainer that lays the bar out as padding; the mention keeps the
  2 px bar until the fade ends, so the text does not move.
- The open channel in the server sidebar gets a 1 px outline,
  `partySelectedOutlineColor`: `textTertiaryMuted` with its tone moved to
  3:1 on the list and on the selected fill (raw when the theme is shown as
  designed). `FluxerSelectableRow` does not draw it on mobile form factors.
- Unread channels are semibold with a pointer as well as on touch.

The 4 px focus ring keeps 3:1 next to these cues on every theme
(`test/party/theme/party_state_cues_test.dart`). Turning the switch off
restores upstream's rows exactly.

## Scope decisions

- Divider borders (`borderColor`) are not measured: they are decorative,
  which WCAG 1.4.11 exempts.
- The faded unread pill of muted channels, DMs, favourites and threads is
  measured as a state indicator (1.4.11). Muting is a deliberate
  de-emphasis, so design may decide to exempt it; if so, remove its pair
  and record the decision here.
- Fixed widget colours that every theme shares (the voice tile surfaces, the
  mention badge's white text, the yellow of a message that mentions you) are
  measured against each theme's surfaces.

## When you change a theme colour

1. Run `flutter test test/party/theme/theme_contrast_test.dart`.
2. Follow its messages: delete the lines of pairs that now pass from
   `_knownFailureTable`, update ratios that moved, and fix any regression.
3. Regenerate the table below with
   `PARTY_UPDATE_CONTRAST_README=1 flutter test test/party/theme/theme_contrast_test.dart`.

## Measurements

<!-- BEGIN generated contrast table -->

| Theme | Pairs | Pass | Fail |
| --- | ---: | ---: | ---: |
| dark | 88 | 83 | 5 |
| dark_legacy | 88 | 83 | 5 |
| light | 88 | 84 | 4 |
| coal | 88 | 83 | 5 |

Surfaces:

- `chatBackground`: chat; channel, member, server and DM lists
- `backgroundPrimary`: app shell, guild rail, toasts, auth and reconnect screens
- `backgroundSecondaryAlt`: bottom sheets (fluxer_bottom_sheet.dart)
- `backgroundTertiary`: text inputs, selects, raised sheets (fluxer_input.dart)
- `backgroundFloating`: popouts, tooltips, voice call control bar (fluxer_popout.dart, fluxer_tooltip.dart, voice_channel_control_bar.dart)
- `panelControlBg`: user area with self mute and deafen (user_area.dart)
- `backgroundTextarea`: message composer and inline editor (wide_composer_layout.dart)
- `kVoiceDesktopTileSurface`: voice tile without video, every theme
- `kVoiceDesktopTileVideoSurface`: voice tile behind video, every theme
- `kVoiceDesktopTileStreamSurface`: screen-share tile, every theme

| Pair | Use | Rule | Min | dark | dark_legacy | light | coal |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: |
| `textPrimary` on `chatBackground` | body text, names | WCAG 1.4.3 text | 4.5 | 16.02 | 15.65 | 13.01 | 18.88 |
| `textPrimary` on `backgroundPrimary` | body text, names | WCAG 1.4.3 text | 4.5 | 17.86 | 17.78 | 14.86 | 18.88 |
| `textPrimary` on `backgroundSecondaryAlt` | body text, names | WCAG 1.4.3 text | 4.5 | 14.60 | 13.93 | 12.43 | 17.50 |
| `textPrimary` on `backgroundTertiary` | body text, names | WCAG 1.4.3 text | 4.5 | 13.35 | 12.54 | 11.63 | 16.93 |
| `textPrimary` on `backgroundFloating` | body text, names | WCAG 1.4.3 text | 4.5 | 18.33 | 18.28 | 9.36 | 18.33 |
| `textPrimary` on `panelControlBg` | body text, names | WCAG 1.4.3 text | 4.5 | 15.09 | 15.05 | 13.81 | 18.90 |
| `textPrimary` on `backgroundTextarea` | body text, names | WCAG 1.4.3 text | 4.5 | 14.31 | 13.76 | 13.95 | 17.38 |
| `textChat` on `chatBackground` | messages | WCAG 1.4.3 text | 4.5 | 15.09 | 14.68 | 10.58 | 17.78 |
| `textChat` on `backgroundTextarea` | messages | WCAG 1.4.3 text | 4.5 | 13.48 | 12.91 | 11.35 | 16.37 |
| `textSecondary` on `chatBackground` | secondary text | WCAG 1.4.3 text | 4.5 | 13.91 | 13.29 | 6.52 | 16.39 |
| `textSecondary` on `backgroundPrimary` | secondary text | WCAG 1.4.3 text | 4.5 | 15.52 | 15.09 | 7.44 | 16.39 |
| `textSecondary` on `backgroundSecondaryAlt` | secondary text | WCAG 1.4.3 text | 4.5 | 12.68 | 11.83 | 6.22 | 15.20 |
| `textSecondary` on `backgroundTertiary` | secondary text | WCAG 1.4.3 text | 4.5 | 11.60 | 10.65 | 5.82 | 14.71 |
| `textSecondary` on `backgroundFloating` | secondary text | WCAG 1.4.3 text | 4.5 | 15.92 | 15.52 | 4.69 | 15.92 |
| `textPrimaryMuted` on `chatBackground` | muted text, timestamps | WCAG 1.4.3 text | 4.5 | 10.99 | 9.95 | 6.25 | 12.95 |
| `textPrimaryMuted` on `backgroundPrimary` | muted text, timestamps | WCAG 1.4.3 text | 4.5 | 12.26 | 11.30 | 7.14 | 12.95 |
| `textPrimaryMuted` on `backgroundSecondaryAlt` | muted text, timestamps | WCAG 1.4.3 text | 4.5 | 10.02 | 8.85 | 5.97 | 12.01 |
| `textPrimaryMuted` on `backgroundTertiary` | muted text, timestamps | WCAG 1.4.3 text | 4.5 | 9.16 | 7.97 | 5.58 | 11.62 |
| `textPrimaryMuted` on `backgroundFloating` | muted text, timestamps | WCAG 1.4.3 text | 4.5 | 12.57 | 11.62 | 4.50 | 12.57 |
| `textPrimaryMuted` on `panelControlBg` | muted text, timestamps | WCAG 1.4.3 text | 4.5 | 10.35 | 9.57 | 6.63 | 12.97 |
| `textChatMuted` on `chatBackground` | quotes, composer hint | WCAG 1.4.3 text | 4.5 | 10.99 | 9.95 | 4.96 | 12.95 |
| `textChatMuted` on `backgroundTextarea` | quotes, composer hint | WCAG 1.4.3 text | 4.5 | 9.81 | 8.74 | 5.32 | 11.92 |
| `textTertiary` on `chatBackground` | tertiary text, placeholders | WCAG 1.4.3 text | 4.5 | 7.93 | 6.63 | 6.25 | 9.34 |
| `textTertiary` on `backgroundPrimary` | tertiary text, placeholders | WCAG 1.4.3 text | 4.5 | 8.84 | 7.53 | 7.14 | 9.34 |
| `textTertiary` on `backgroundSecondaryAlt` | tertiary text, placeholders | WCAG 1.4.3 text | 4.5 | 7.23 | 5.90 | 5.97 | 8.66 |
| `textTertiary` on `backgroundTertiary` | tertiary text, placeholders | WCAG 1.4.3 text | 4.5 | 6.61 | 5.31 | 5.58 | 8.38 |
| `textTertiary` on `backgroundFloating` | tertiary text, placeholders | WCAG 1.4.3 text | 4.5 | 9.07 | 7.75 | 4.50 | 9.07 |
| `textTertiary` on `panelControlBg` | tertiary text, placeholders | WCAG 1.4.3 text | 4.5 | 7.47 | 6.38 | 6.63 | 9.35 |
| `textTertiaryMuted` on `chatBackground` | channel names, captions | WCAG 1.4.3 text | 4.5 | 6.23 | 5.08 | 6.26 | 7.34 |
| `textTertiaryMuted` on `backgroundSecondaryAlt` | channel names, captions | WCAG 1.4.3 text | 4.5 | 5.68 | 4.52 | 5.98 | 6.81 |
| `textTertiaryMuted` on `backgroundFloating` | channel names, captions | WCAG 1.4.3 text | 4.5 | 7.13 | 5.94 | 4.50 | 7.13 |
| `textTertiarySecondary` on `chatBackground` | inactive tab labels | WCAG 1.4.3 text | 4.5 | 5.64 | 4.52 | 6.25 | 6.65 |
| `textTertiarySecondary` on `backgroundFloating` | inactive tab labels | WCAG 1.4.3 text | 4.5 | 6.45 | 5.29 | 4.50 | 6.45 |
| `textLink` on `chatBackground` | links | WCAG 1.4.3 text | 4.5 | 9.99 | 7.75 | 6.29 | 11.78 |
| `textLink` on `backgroundPrimary` | links | WCAG 1.4.3 text | 4.5 | 11.15 | 8.81 | 7.19 | 11.78 |
| `textLink` on `backgroundSecondaryAlt` | links | WCAG 1.4.3 text | 4.5 | 9.11 | 6.90 | 6.01 | 10.92 |
| `textLink` on `backgroundFloating` | links | WCAG 1.4.3 text | 4.5 | 11.43 | 9.06 | 4.53 | 11.43 |
| `textDanger` on `chatBackground` | error text | WCAG 1.4.3 text | 4.5 | 4.95 | 5.07 | 4.72 | 4.86 |
| `textDanger` on `backgroundPrimary` | error text | WCAG 1.4.3 text | 4.5 | 5.52 | 5.76 | 5.39 | 4.86 |
| `textDanger` on `backgroundSecondaryAlt` | error text | WCAG 1.4.3 text | 4.5 | 4.51 | 4.51 | 4.51 | 4.51 |
| `textWarning` on `chatBackground` | warning text | WCAG 1.4.3 text | 4.5 | 10.63 | 10.41 | 6.27 | 12.53 |
| `textWarning` on `backgroundSecondaryAlt` | warning text | WCAG 1.4.3 text | 4.5 | 9.70 | 9.27 | 5.99 | 11.62 |
| `textWarning` on `backgroundFloating` | warning text | WCAG 1.4.3 text | 4.5 | 12.17 | 12.16 | 4.51 | 12.17 |
| `textPositive` on `chatBackground` | positive text | WCAG 1.4.3 text | 4.5 | 6.19 | 6.30 | 6.25 | 7.30 |
| `textPositive` on `backgroundSecondaryAlt` | positive text | WCAG 1.4.3 text | 4.5 | 5.65 | 5.61 | 5.97 | 6.77 |
| `textPositive` on `backgroundFloating` | positive text | WCAG 1.4.3 text | 4.5 | 7.09 | 7.36 | 4.50 | 7.09 |
| `brandPrimaryFill` on `brandPrimary` | primary button label (fluxer_button_variant.dart) | WCAG 1.4.3 text | 4.5 | 7.20 | 7.20 | 7.20 | 7.20 |
| `textOnBrandPrimary` on `brandPrimary` | text on brand fills | WCAG 1.4.3 text | 4.5 | 6.90 | 6.90 | 6.90 | 6.90 |
| `buttonDangerText` on `buttonDangerFill` | danger button label (fluxer_button_variant.dart) | WCAG 1.4.3 text | 4.5 | 4.52 | 4.52 | 4.52 | 4.52 |
| `markupMentionText` on `markupMentionFill` over `chatBackground` | mention chip in a message (message_mention.dart) | WCAG 1.4.3 text | 4.5 | 6.42 | 5.28 | 4.54 | 8.32 |
| `Colors.white` on `partyMentionBadgeFill` | mention count badge (fluxer_badge.dart) | WCAG 1.4.3 text | 4.5 | 4.51 | 4.51 | 4.93 | 4.51 |
| `partyMentionAccent` on `chatBackground` | mentioned message, start bar (message_item.dart) | WCAG 1.4.11 non-text | 3 | 10.50 | 10.28 | 3.01 | 12.37 |
| `textChat` on `partyMentionAccent` at 10% over `chatBackground` | text in a mentioned message | WCAG 1.4.3 text | 4.5 | 12.31 | 11.94 | 9.59 | 15.57 |
| `textChatMuted` on `partyMentionAccent` at 10% over `chatBackground` | text in a mentioned message | WCAG 1.4.3 text | 4.5 | 8.97 | 8.09 | 4.50 | 11.34 |
| `textLink` on `partyMentionAccent` at 10% over `chatBackground` | text in a mentioned message | WCAG 1.4.3 text | 4.5 | 8.15 | 6.30 | 5.70 | 10.31 |
| `statusOnline` on `chatBackground` | online dot | WCAG 1.4.11 non-text | 3 | 6.19 | 6.30 | 4.18 | 7.30 |
| `statusOnline` on `backgroundFloating` | online dot | WCAG 1.4.11 non-text | 3 | 7.09 | 7.36 | 3.01 | 7.09 |
| `statusOnline` on `panelControlBg` | online dot | WCAG 1.4.11 non-text | 3 | 5.84 | 6.06 | 4.44 | 7.31 |
| `statusOnline` on `kVoiceDesktopTileSurface` | speaking ring (voice_speaking_ring.dart) | WCAG 1.4.11 non-text | 3 | 6.42 | 6.67 | 3.68 | 6.42 |
| `statusOnline` on `kVoiceDesktopTileVideoSurface` | speaking ring (voice_speaking_ring.dart) | WCAG 1.4.11 non-text | 3 | 6.83 | 7.10 | 3.92 | 6.83 |
| `statusOnline` on `kVoiceDesktopTileStreamSurface` | speaking ring (voice_speaking_ring.dart) | WCAG 1.4.11 non-text | 3 | 5.45 | 5.66 | 3.13 | 5.45 |
| `statusIdle` on `chatBackground` | idle dot | WCAG 1.4.11 non-text | 3 | 10.08 | 9.86 | 4.17 | 11.88 |
| `statusIdle` on `backgroundFloating` | idle dot | WCAG 1.4.11 non-text | 3 | 11.53 | 11.53 | 3.00 | 11.53 |
| `statusIdle` on `panelControlBg` | idle dot | WCAG 1.4.11 non-text | 3 | 9.50 | 9.49 | 4.43 | 11.89 |
| `statusDnd` on `chatBackground` | do-not-disturb dot | WCAG 1.4.11 non-text | 3 | 4.65 | 4.55 | 4.17 | 5.48 |
| `statusDnd` on `backgroundFloating` | do-not-disturb dot | WCAG 1.4.11 non-text | 3 | 5.32 | 5.32 | 3.00 | 5.32 |
| `statusDnd` on `panelControlBg` | do-not-disturb dot | WCAG 1.4.11 non-text | 3 | 4.38 | 4.38 | 4.42 | 5.49 |
| `statusOffline` on `chatBackground` | offline dot | WCAG 1.4.11 non-text | 3 | 6.93 | 6.79 | 4.19 | 8.17 |
| `statusOffline` on `backgroundFloating` | offline dot | WCAG 1.4.11 non-text | 3 | 7.93 | 7.93 | 3.02 | 7.93 |
| `statusOffline` on `panelControlBg` | offline dot | WCAG 1.4.11 non-text | 3 | 6.53 | 6.53 | 4.45 | 8.18 |
| `statusDanger` on `chatBackground` | mention badge, mute and hang-up fills | WCAG 1.4.11 non-text | 3 | 4.12 | 4.04 | 4.17 | 4.86 |
| `statusDanger` on `backgroundFloating` | mention badge, mute and hang-up fills | WCAG 1.4.11 non-text | 3 | 4.72 | 4.72 | 3.00 | 4.72 |
| `controlButtonDangerText` on `controlButtonDangerText` at 10% over `panelControlBg` | muted mic icon | WCAG 1.4.11 non-text | 3 | 3.97 | 3.98 | 3.81 | 5.15 |
| `controlButtonDangerText` on `controlButtonDangerText` at 20% over `panelControlBg` | muted mic icon, hovered | WCAG 1.4.11 non-text | 3 | 3.49 | 3.51 | 3.26 | 4.61 |
| `textPrimary` at 40% on `chatBackground` | faded unread pill, muted channel | WCAG 1.4.11 non-text | 3 | 3.58 | 3.56 | **2.31 fail** | 3.44 |
| `brandPrimary` on `chatBackground` | checked switch, checkbox, radio | WCAG 1.4.11 non-text | 3 | **2.44 fail** | **2.39 fail** | 6.09 | **2.87 fail** |
| `brandPrimary` on `backgroundSecondaryAlt` | checked switch, checkbox, radio | WCAG 1.4.11 non-text | 3 | **2.22 fail** | **2.12 fail** | 5.82 | **2.66 fail** |
| `focusPrimary` on `chatBackground` | focus ring | WCAG 1.4.11 non-text | 3 | 7.13 | 6.98 | 4.17 | 8.41 |
| `focusPrimary` on `backgroundPrimary` | focus ring | WCAG 1.4.11 non-text | 3 | 7.96 | 7.93 | 4.76 | 8.41 |
| `focusPrimary` on `backgroundSecondaryAlt` | focus ring | WCAG 1.4.11 non-text | 3 | 6.50 | 6.22 | 3.98 | 7.79 |
| `focusPrimary` on `backgroundTertiary` | focus ring | WCAG 1.4.11 non-text | 3 | 5.95 | 5.59 | 3.73 | 7.54 |
| `focusPrimary` on `backgroundFloating` | focus ring | WCAG 1.4.11 non-text | 3 | 8.16 | 8.16 | 3.00 | 8.16 |
| `partySelectedOutline` on `chatBackground` | open channel outline, desktop (party_state_cues.dart) | WCAG 1.4.11 non-text | 3 | 6.23 | 5.08 | 6.26 | 7.34 |
| `surfaceInteractiveSelectedBg` on `chatBackground` | selected row, desktop (fluxer_selectable_row.dart) | WCAG 1.4.11 non-text | 3 | **1.34 fail** | **1.34 fail** | **1.22 fail** | **1.14 fail** |
| `backgroundModifierSelected` on `chatBackground` | selected channel, touch | WCAG 1.4.11 non-text | 3 | **1.34 fail** | **1.34 fail** | **1.22 fail** | **1.14 fail** |
| `listItemSelectedBg` on `chatBackground` | selected DM, touch (dm_list.dart) | WCAG 1.4.11 non-text | 3 | **1.10 fail** | **1.10 fail** | **1.12 fail** | **1.05 fail** |
| `surfaceInteractiveHoverBg` on `chatBackground` | hovered row, desktop | Party hover floor | 1.1 | 1.14 | 1.14 | 1.10 | 1.10 |
| `backgroundModifierHover` on `chatBackground` | hovered row | Party hover floor | 1.1 | 1.14 | 1.14 | 1.10 | 1.10 |

<!-- END generated contrast table -->

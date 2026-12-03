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
- Measured at the default saturation, without custom theme CSS, Material
  You, HDR or chat wallpaper. Glyph rendering is not measured.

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
| dark | 87 | 78 | 9 |
| dark_legacy | 87 | 76 | 11 |
| light | 87 | 38 | 49 |
| coal | 87 | 78 | 9 |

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
| `textPrimaryMuted` on `chatBackground` | muted text, timestamps | WCAG 1.4.3 text | 4.5 | 10.99 | 9.95 | 4.74 | 12.95 |
| `textPrimaryMuted` on `backgroundPrimary` | muted text, timestamps | WCAG 1.4.3 text | 4.5 | 12.26 | 11.30 | 5.41 | 12.95 |
| `textPrimaryMuted` on `backgroundSecondaryAlt` | muted text, timestamps | WCAG 1.4.3 text | 4.5 | 10.02 | 8.85 | 4.52 | 12.01 |
| `textPrimaryMuted` on `backgroundTertiary` | muted text, timestamps | WCAG 1.4.3 text | 4.5 | 9.16 | 7.97 | **4.23 fail** | 11.62 |
| `textPrimaryMuted` on `backgroundFloating` | muted text, timestamps | WCAG 1.4.3 text | 4.5 | 12.57 | 11.62 | **3.41 fail** | 12.57 |
| `textPrimaryMuted` on `panelControlBg` | muted text, timestamps | WCAG 1.4.3 text | 4.5 | 10.35 | 9.57 | 5.03 | 12.97 |
| `textChatMuted` on `chatBackground` | quotes, composer hint | WCAG 1.4.3 text | 4.5 | 10.99 | 9.95 | 4.74 | 12.95 |
| `textChatMuted` on `backgroundTextarea` | quotes, composer hint | WCAG 1.4.3 text | 4.5 | 9.81 | 8.74 | 5.08 | 11.92 |
| `textTertiary` on `chatBackground` | tertiary text, placeholders | WCAG 1.4.3 text | 4.5 | 7.93 | 6.63 | **3.86 fail** | 9.34 |
| `textTertiary` on `backgroundPrimary` | tertiary text, placeholders | WCAG 1.4.3 text | 4.5 | 8.84 | 7.53 | **4.41 fail** | 9.34 |
| `textTertiary` on `backgroundSecondaryAlt` | tertiary text, placeholders | WCAG 1.4.3 text | 4.5 | 7.23 | 5.90 | **3.69 fail** | 8.66 |
| `textTertiary` on `backgroundTertiary` | tertiary text, placeholders | WCAG 1.4.3 text | 4.5 | 6.61 | 5.31 | **3.45 fail** | 8.38 |
| `textTertiary` on `backgroundFloating` | tertiary text, placeholders | WCAG 1.4.3 text | 4.5 | 9.07 | 7.75 | **2.78 fail** | 9.07 |
| `textTertiary` on `panelControlBg` | tertiary text, placeholders | WCAG 1.4.3 text | 4.5 | 7.47 | 6.38 | **4.10 fail** | 9.35 |
| `textTertiaryMuted` on `chatBackground` | channel names, captions | WCAG 1.4.3 text | 4.5 | 6.23 | 4.88 | **3.21 fail** | 7.34 |
| `textTertiaryMuted` on `backgroundSecondaryAlt` | channel names, captions | WCAG 1.4.3 text | 4.5 | 5.68 | **4.35 fail** | **3.07 fail** | 6.81 |
| `textTertiaryMuted` on `backgroundFloating` | channel names, captions | WCAG 1.4.3 text | 4.5 | 7.13 | 5.71 | **2.31 fail** | 7.13 |
| `textTertiarySecondary` on `chatBackground` | inactive tab labels | WCAG 1.4.3 text | 4.5 | 5.64 | **4.28 fail** | **3.40 fail** | 6.65 |
| `textTertiarySecondary` on `backgroundFloating` | inactive tab labels | WCAG 1.4.3 text | 4.5 | 6.45 | 5.00 | **2.45 fail** | 6.45 |
| `textLink` on `chatBackground` | links | WCAG 1.4.3 text | 4.5 | 9.99 | 7.75 | **2.58 fail** | 11.78 |
| `textLink` on `backgroundPrimary` | links | WCAG 1.4.3 text | 4.5 | 11.15 | 8.81 | **2.95 fail** | 11.78 |
| `textLink` on `backgroundSecondaryAlt` | links | WCAG 1.4.3 text | 4.5 | 9.11 | 6.90 | **2.47 fail** | 10.92 |
| `textLink` on `backgroundFloating` | links | WCAG 1.4.3 text | 4.5 | 11.43 | 9.06 | **1.86 fail** | 11.43 |
| `textDanger` on `chatBackground` | error text | WCAG 1.4.3 text | 4.5 | **4.12 fail** | **4.04 fail** | **3.60 fail** | 4.86 |
| `textDanger` on `backgroundPrimary` | error text | WCAG 1.4.3 text | 4.5 | 4.60 | 4.59 | **4.12 fail** | 4.86 |
| `textDanger` on `backgroundSecondaryAlt` | error text | WCAG 1.4.3 text | 4.5 | **3.76 fail** | **3.59 fail** | **3.44 fail** | 4.51 |
| `textWarning` on `chatBackground` | warning text | WCAG 1.4.3 text | 4.5 | 10.63 | 10.41 | **1.40 fail** | 12.53 |
| `textWarning` on `backgroundSecondaryAlt` | warning text | WCAG 1.4.3 text | 4.5 | 9.70 | 9.27 | **1.33 fail** | 11.62 |
| `textWarning` on `backgroundFloating` | warning text | WCAG 1.4.3 text | 4.5 | 12.17 | 12.16 | **1.00 fail** | 12.17 |
| `textPositive` on `chatBackground` | positive text | WCAG 1.4.3 text | 4.5 | 6.19 | 6.30 | **2.45 fail** | 7.30 |
| `textPositive` on `backgroundSecondaryAlt` | positive text | WCAG 1.4.3 text | 4.5 | 5.65 | 5.61 | **2.34 fail** | 6.77 |
| `textPositive` on `backgroundFloating` | positive text | WCAG 1.4.3 text | 4.5 | 7.09 | 7.36 | **1.76 fail** | 7.09 |
| `brandPrimaryFill` on `brandPrimary` | primary button label (fluxer_button_variant.dart) | WCAG 1.4.3 text | 4.5 | 7.20 | 7.20 | 7.20 | 7.20 |
| `textOnBrandPrimary` on `brandPrimary` | text on brand fills | WCAG 1.4.3 text | 4.5 | 6.90 | 6.90 | 6.90 | 6.90 |
| `buttonDangerText` on `buttonDangerFill` | danger button label (fluxer_button_variant.dart) | WCAG 1.4.3 text | 4.5 | **4.49 fail** | **4.49 fail** | **4.49 fail** | **4.49 fail** |
| `markupMentionText` on `markupMentionFill` over `chatBackground` | mention chip in a message (message_mention.dart) | WCAG 1.4.3 text | 4.5 | 6.42 | 5.28 | **2.13 fail** | 8.32 |
| `Colors.white` on `statusDanger` | mention count badge (fluxer_badge.dart) | WCAG 1.4.3 text | 4.5 | **4.26 fail** | **4.26 fail** | **4.26 fail** | **4.26 fail** |
| `_kMentionColor` on `chatBackground` | mentioned message, start bar (message_item.dart) | WCAG 1.4.11 non-text | 3 | 10.50 | 10.28 | **1.41 fail** | 12.37 |
| `textChat` on `_kMentionColor` at 10% over `chatBackground` | text in a mentioned message | WCAG 1.4.3 text | 4.5 | 12.31 | 11.94 | 10.18 | 15.57 |
| `textChatMuted` on `_kMentionColor` at 10% over `chatBackground` | text in a mentioned message | WCAG 1.4.3 text | 4.5 | 8.97 | 8.09 | 4.56 | 11.34 |
| `textLink` on `_kMentionColor` at 10% over `chatBackground` | text in a mentioned message | WCAG 1.4.3 text | 4.5 | 8.15 | 6.30 | **2.49 fail** | 10.31 |
| `statusOnline` on `chatBackground` | online dot | WCAG 1.4.11 non-text | 3 | 6.19 | 6.30 | **2.45 fail** | 7.30 |
| `statusOnline` on `backgroundFloating` | online dot | WCAG 1.4.11 non-text | 3 | 7.09 | 7.36 | **1.76 fail** | 7.09 |
| `statusOnline` on `panelControlBg` | online dot | WCAG 1.4.11 non-text | 3 | 5.84 | 6.06 | **2.60 fail** | 7.31 |
| `statusOnline` on `kVoiceDesktopTileSurface` | speaking ring (voice_speaking_ring.dart) | WCAG 1.4.11 non-text | 3 | 6.42 | 6.67 | 6.29 | 6.42 |
| `statusOnline` on `kVoiceDesktopTileVideoSurface` | speaking ring (voice_speaking_ring.dart) | WCAG 1.4.11 non-text | 3 | 6.83 | 7.10 | 6.70 | 6.83 |
| `statusOnline` on `kVoiceDesktopTileStreamSurface` | speaking ring (voice_speaking_ring.dart) | WCAG 1.4.11 non-text | 3 | 5.45 | 5.66 | 5.34 | 5.45 |
| `statusIdle` on `chatBackground` | idle dot | WCAG 1.4.11 non-text | 3 | 10.08 | 9.86 | **1.88 fail** | 11.88 |
| `statusIdle` on `backgroundFloating` | idle dot | WCAG 1.4.11 non-text | 3 | 11.53 | 11.53 | **1.35 fail** | 11.53 |
| `statusIdle` on `panelControlBg` | idle dot | WCAG 1.4.11 non-text | 3 | 9.50 | 9.49 | **1.99 fail** | 11.89 |
| `statusDnd` on `chatBackground` | do-not-disturb dot | WCAG 1.4.11 non-text | 3 | 4.65 | 4.55 | 4.17 | 5.48 |
| `statusDnd` on `backgroundFloating` | do-not-disturb dot | WCAG 1.4.11 non-text | 3 | 5.32 | 5.32 | 3.00 | 5.32 |
| `statusDnd` on `panelControlBg` | do-not-disturb dot | WCAG 1.4.11 non-text | 3 | 4.38 | 4.38 | 4.42 | 5.49 |
| `statusOffline` on `chatBackground` | offline dot | WCAG 1.4.11 non-text | 3 | 6.93 | 6.79 | **2.89 fail** | 8.17 |
| `statusOffline` on `backgroundFloating` | offline dot | WCAG 1.4.11 non-text | 3 | 7.93 | 7.93 | **2.08 fail** | 7.93 |
| `statusOffline` on `panelControlBg` | offline dot | WCAG 1.4.11 non-text | 3 | 6.53 | 6.53 | 3.07 | 8.18 |
| `statusDanger` on `chatBackground` | mention badge, mute and hang-up fills | WCAG 1.4.11 non-text | 3 | 4.12 | 4.04 | 3.60 | 4.86 |
| `statusDanger` on `backgroundFloating` | mention badge, mute and hang-up fills | WCAG 1.4.11 non-text | 3 | 4.72 | 4.72 | **2.59 fail** | 4.72 |
| `controlButtonDangerText` on `controlButtonDangerText` at 10% over `panelControlBg` | muted mic icon | WCAG 1.4.11 non-text | 3 | 3.97 | 3.98 | 3.81 | 5.15 |
| `controlButtonDangerText` on `controlButtonDangerText` at 20% over `panelControlBg` | muted mic icon, hovered | WCAG 1.4.11 non-text | 3 | 3.49 | 3.51 | 3.26 | 4.61 |
| `textPrimary` at 40% on `chatBackground` | faded unread pill, muted channel | WCAG 1.4.11 non-text | 3 | 3.58 | 3.56 | **2.31 fail** | 3.44 |
| `brandPrimary` on `chatBackground` | checked switch, checkbox, radio | WCAG 1.4.11 non-text | 3 | **2.44 fail** | **2.39 fail** | 6.09 | **2.87 fail** |
| `brandPrimary` on `backgroundSecondaryAlt` | checked switch, checkbox, radio | WCAG 1.4.11 non-text | 3 | **2.22 fail** | **2.12 fail** | 5.82 | **2.66 fail** |
| `focusPrimary` on `chatBackground` | focus ring | WCAG 1.4.11 non-text | 3 | 7.13 | 6.98 | **2.08 fail** | 8.41 |
| `focusPrimary` on `backgroundPrimary` | focus ring | WCAG 1.4.11 non-text | 3 | 7.96 | 7.93 | **2.38 fail** | 8.41 |
| `focusPrimary` on `backgroundSecondaryAlt` | focus ring | WCAG 1.4.11 non-text | 3 | 6.50 | 6.22 | **1.99 fail** | 7.79 |
| `focusPrimary` on `backgroundTertiary` | focus ring | WCAG 1.4.11 non-text | 3 | 5.95 | 5.59 | **1.86 fail** | 7.54 |
| `focusPrimary` on `backgroundFloating` | focus ring | WCAG 1.4.11 non-text | 3 | 8.16 | 8.16 | **1.50 fail** | 8.16 |
| `surfaceInteractiveSelectedBg` on `chatBackground` | selected row, desktop (fluxer_selectable_row.dart) | WCAG 1.4.11 non-text | 3 | **1.34 fail** | **1.34 fail** | **1.22 fail** | **1.14 fail** |
| `backgroundModifierSelected` on `chatBackground` | selected channel, touch | WCAG 1.4.11 non-text | 3 | **1.34 fail** | **1.34 fail** | **1.22 fail** | **1.14 fail** |
| `listItemSelectedBg` on `chatBackground` | selected DM, touch (dm_list.dart) | WCAG 1.4.11 non-text | 3 | **1.10 fail** | **1.10 fail** | **1.12 fail** | **1.05 fail** |
| `surfaceInteractiveHoverBg` on `chatBackground` | hovered row, desktop | Party hover floor | 1.1 | 1.14 | 1.14 | 1.10 | **1.06 fail** |
| `backgroundModifierHover` on `chatBackground` | hovered row | Party hover floor | 1.1 | 1.14 | 1.14 | 1.10 | **1.06 fail** |

<!-- END generated contrast table -->

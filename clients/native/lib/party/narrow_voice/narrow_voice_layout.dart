import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_style.dart';
import 'package:fluxer_app/party/narrow_shell/channel_panel_state.dart';

/// How the voice page lays out a call on the desktop.
enum PartyVoicePageMode {
  /// Upstream's stage: header and call bar float over the tiles and fade.
  wide,

  /// A column of people with the call bar in its own row below the list.
  narrow,
}

/// Below this page width the voice page switches to the narrow layout.
const double kPartyNarrowVoiceBelowWidth = 600;

/// From this page width a narrow voice page goes back to upstream's stage.
/// The 40 px gap keeps a window dragged around 600 px from flipping layout
/// on every frame.
const double kPartyNarrowVoiceWideFromWidth = 640;

/// From this page width the people list uses two columns.
const double kPartyNarrowVoiceTwoColumnsFromWidth = 480;

/// Space between tiles, and around the list.
const double kPartyNarrowVoiceGap = 8;

/// Height an audio row keeps above the name for the avatar and its
/// speaking ring: upstream's smallest desktop avatar (44 px) with its ring
/// and a few pixels to spare.
const double kPartyNarrowVoiceAvatarArea = 56;

/// Upstream's desktop tile nameplate: its height at text scale 1 (the
/// plate's minimum, private to upstream) and its inset from the tile edge.
const double kPartyNarrowVoiceNameplateHeight = 22;
const double kPartyNarrowVoiceNameplateInset = 6;

/// The band at the bottom of an audio row that the always-shown name
/// takes at [textScale] (clamped to 1..3): the plate, scaled with the
/// text, plus its inset. The avatar and its speaking ring sit above it so
/// the name never covers the ring.
double partyNarrowVoiceNameplateBand(double textScale) {
  final double scale = textScale.isFinite ? textScale.clamp(1.0, 3.0) : 1.0;
  return kPartyNarrowVoiceNameplateInset +
      kPartyNarrowVoiceNameplateHeight * scale;
}

/// The least height the people list gets at [textScale], however short
/// the page: one audio row with the list's padding. A page too short for
/// that, the header and the call controls scrolls as a whole.
double partyNarrowVoiceMinListHeight(double textScale) =>
    kPartyNarrowVoiceAvatarArea +
    partyNarrowVoiceNameplateBand(textScale) +
    2 * kPartyNarrowVoiceGap;

/// Shortest row of an audio-only person (at text scale 1): the avatar area
/// above the name band.
const double kPartyNarrowVoiceMinAudioHeight =
    kPartyNarrowVoiceAvatarArea +
    kPartyNarrowVoiceNameplateInset +
    kPartyNarrowVoiceNameplateHeight;

/// Tallest a camera or screen-share tile gets in the list.
const double kPartyNarrowVoiceMaxVideoHeight = 180;

/// Share of the stage height the main tile may take at most.
const double kPartyNarrowVoiceMainMaxHeightFraction = 0.55;

/// The voice page's mode at a page [width] of logical pixels: narrow below
/// [kPartyNarrowVoiceBelowWidth], wide from [kPartyNarrowVoiceWideFromWidth],
/// and [previous] in between, so a resize across the boundary changes the
/// layout once. Always wide when the setting is off ([enabled] false), on a
/// platform whose channel panel does not fold (phones and tablets keep
/// their own layouts), or for a width that is not a finite number.
PartyVoicePageMode resolvePartyVoicePageMode({
  required double width,
  required bool enabled,
  required TargetPlatform platform,
  PartyVoicePageMode previous = PartyVoicePageMode.wide,
}) {
  if (!enabled ||
      !partyChannelPanelFoldsOn(platform) ||
      !width.isFinite ||
      width >= kPartyNarrowVoiceWideFromWidth) {
    return PartyVoicePageMode.wide;
  }
  if (width < kPartyNarrowVoiceBelowWidth) {
    return PartyVoicePageMode.narrow;
  }
  return previous;
}

/// Columns of the people list at a stage [width]: one below
/// [kPartyNarrowVoiceTwoColumnsFromWidth], else two. One for a width that is
/// not a finite positive number.
int partyNarrowVoiceColumns(double width) {
  if (!width.isFinite || width < kPartyNarrowVoiceTwoColumnsFromWidth) {
    return 1;
  }
  return 2;
}

/// What a tile in the people list shows, which decides its height.
enum PartyNarrowTileKind {
  /// An avatar: a short row.
  audio,

  /// A camera: 16:9.
  camera,

  /// A screen share: 16:9.
  screenShare,
}

/// Where the tiles of the narrow voice page go.
@immutable
class PartyNarrowVoicePlan {
  const PartyNarrowVoicePlan({
    required this.mainRect,
    required this.itemRects,
    required this.itemTileIndexes,
    required this.scrollExtent,
  });

  /// The main tile in stage coordinates, above the list; null without one.
  final Rect? mainRect;

  /// Each list tile in the list's scroll coordinates, in tile order.
  final List<Rect> itemRects;

  /// The index in the input tile list of each entry of [itemRects].
  final List<int> itemTileIndexes;

  /// Total height of the scrolling list, padding included.
  final double scrollExtent;

  /// Height of the list's viewport in a stage [stageHeight] high.
  double listViewportHeight(double stageHeight) {
    final double stage = _finiteOrZero(stageHeight);
    final Rect? main = mainRect;
    return math.max(0, main == null ? stage : stage - main.bottom);
  }
}

double _finiteOrZero(double value) => value.isFinite ? math.max(0, value) : 0;

/// Lays out the narrow voice page in a [stage] (the space between the page
/// header and the call controls).
///
/// The tile at [mainIndex] goes full width at 16:9 above the list, its
/// height capped at [kPartyNarrowVoiceMainMaxHeightFraction] of the stage.
/// Every other tile goes in the list, in order, [columns] per row with a
/// [kPartyNarrowVoiceGap] between them: audio tiles
/// [kPartyNarrowVoiceAvatarArea] plus [partyNarrowVoiceNameplateBand]
/// high, so the avatar and its ring clear the name at any text scale,
/// camera and screen-share tiles 16:9 at column width, at most
/// [kPartyNarrowVoiceMaxVideoHeight] high. A row is as tall as its tallest
/// tile.
///
/// A zero, negative or non-finite stage or text scale never throws and
/// never yields a non-finite rectangle; [textScale] is clamped to 1..3.
PartyNarrowVoicePlan resolvePartyNarrowVoicePlan({
  required Size stage,
  required double textScale,
  required int columns,
  required List<PartyNarrowTileKind> tiles,
  required int? mainIndex,
}) {
  final double width = _finiteOrZero(stage.width);
  final double height = _finiteOrZero(stage.height);
  final double scale = textScale.isFinite ? textScale.clamp(1.0, 3.0) : 1.0;
  final int columnCount = math.max(1, columns);
  final double contentWidth = math.max(0, width - 2 * kPartyNarrowVoiceGap);
  final int? main =
      mainIndex != null && mainIndex >= 0 && mainIndex < tiles.length
      ? mainIndex
      : null;

  if (contentWidth <= 0) {
    // Too narrow to place anything: empty rectangles, nothing to scroll.
    return PartyNarrowVoicePlan(
      mainRect: main == null ? null : Rect.zero,
      itemRects: List<Rect>.unmodifiable(<Rect>[
        for (int index = 0; index < tiles.length; index++)
          if (index != main) Rect.zero,
      ]),
      itemTileIndexes: List<int>.unmodifiable(<int>[
        for (int index = 0; index < tiles.length; index++)
          if (index != main) index,
      ]),
      scrollExtent: 0,
    );
  }

  Rect? mainRect;
  if (main != null) {
    final double mainHeight = math.min(
      contentWidth * 9 / 16,
      height * kPartyNarrowVoiceMainMaxHeightFraction,
    );
    mainRect = Rect.fromLTWH(
      kPartyNarrowVoiceGap,
      kPartyNarrowVoiceGap,
      contentWidth,
      math.max(0, mainHeight),
    );
  }

  final double columnWidth = math.max(
    0,
    (contentWidth - (columnCount - 1) * kPartyNarrowVoiceGap) / columnCount,
  );
  final double audioHeight =
      kPartyNarrowVoiceAvatarArea + partyNarrowVoiceNameplateBand(scale);
  final double videoHeight = math.min(
    columnWidth * 9 / 16,
    kPartyNarrowVoiceMaxVideoHeight,
  );

  final List<Rect> rects = <Rect>[];
  final List<int> indexes = <int>[];
  double rowTop = kPartyNarrowVoiceGap;
  double rowHeight = 0;
  int column = 0;
  for (int index = 0; index < tiles.length; index++) {
    if (index == main) {
      continue;
    }
    if (column == columnCount) {
      rowTop += rowHeight + kPartyNarrowVoiceGap;
      rowHeight = 0;
      column = 0;
    }
    final double tileHeight = switch (tiles[index]) {
      PartyNarrowTileKind.audio => audioHeight,
      PartyNarrowTileKind.camera ||
      PartyNarrowTileKind.screenShare => videoHeight,
    };
    rects.add(
      Rect.fromLTWH(
        kPartyNarrowVoiceGap + column * (columnWidth + kPartyNarrowVoiceGap),
        rowTop,
        columnWidth,
        tileHeight,
      ),
    );
    indexes.add(index);
    rowHeight = math.max(rowHeight, tileHeight);
    column++;
  }
  final double extent = rects.isEmpty
      ? 0
      : rowTop + rowHeight + kPartyNarrowVoiceGap;
  return PartyNarrowVoicePlan(
    mainRect: mainRect,
    itemRects: List<Rect>.unmodifiable(rects),
    itemTileIndexes: List<int>.unmodifiable(indexes),
    scrollExtent: extent,
  );
}

/// Where the chat and full-screen buttons go on the narrow voice page.
enum PartyNarrowCornerPlacement {
  /// In the same row as the call bar, after it.
  besideBar,

  /// Stacked in a column after the call bar: when they do not fit side by
  /// side but one does. Keeps the people list a row taller than
  /// [aboveBar] in the narrowest window.
  besideBarStacked,

  /// In their own row above the call bar.
  aboveBar,
}

/// Whether [cornerCount] corner buttons fit beside a call bar [barWidth]
/// wide in a row [rowWidth] wide, with [kVoiceHudCornerGap] between them
/// and [kVoiceHudCornerMinInset] at each end: side by side when they all
/// fit in a row, stacked when one column of them fits, else above the bar.
PartyNarrowCornerPlacement partyNarrowCornerPlacement({
  required double rowWidth,
  required double barWidth,
  required int cornerCount,
}) {
  if (cornerCount <= 0) {
    return PartyNarrowCornerPlacement.besideBar;
  }
  final double needed =
      barWidth +
      cornerCount * kVoiceHudCornerButtonSize +
      cornerCount * kVoiceHudCornerGap +
      2 * kVoiceHudCornerMinInset;
  if (needed <= rowWidth) {
    return PartyNarrowCornerPlacement.besideBar;
  }
  final double stacked =
      barWidth +
      kVoiceHudCornerButtonSize +
      kVoiceHudCornerGap +
      2 * kVoiceHudCornerMinInset;
  return cornerCount > 1 && stacked <= rowWidth
      ? PartyNarrowCornerPlacement.besideBarStacked
      : PartyNarrowCornerPlacement.aboveBar;
}

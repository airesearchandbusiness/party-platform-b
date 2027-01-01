import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:fluxer_app/party/narrow_shell/party_window_size.dart';
import 'package:screen_retriever/screen_retriever.dart';

// Party: small enough for a side column beside a game.
const Size kDesktopWindowMinimumSize = kPartyMinimumWindowSize;
const double _kMaxWorkAreaFraction = 0.9;
const double _kMinVisibleTitlebarWidth = 120;
const double _kMinVisibleTitlebarHeight = 24;

/// A monitor, in its own logical pixels.
@immutable
class DesktopDisplay {
  const DesktopDisplay({required this.workArea, required this.scale});

  factory DesktopDisplay._from(Display display) => DesktopDisplay(
    workArea:
        (display.visiblePosition ?? Offset.zero) &
        (display.visibleSize ?? display.size),
    scale: display.scaleFactor?.toDouble() ?? 1,
  );

  final Rect workArea;
  final double scale;
}

Future<List<DesktopDisplay>> desktopDisplays() async {
  try {
    final List<Display> displays = await screenRetriever.getAllDisplays();
    return [
      for (final Display display in displays) DesktopDisplay._from(display),
    ];
  } on Object {
    return const [];
  }
}

Future<DesktopDisplay?> primaryDesktopDisplay() async {
  try {
    final DesktopDisplay display = DesktopDisplay._from(
      await screenRetriever.getPrimaryDisplay(),
    );
    return display.workArea.isEmpty ? null : display;
  } on Object {
    return null;
  }
}

Future<List<Rect>> displayWorkAreas() async => [
  for (final DesktopDisplay display in await desktopDisplays())
    display.workArea,
];

Future<Rect?> primaryWorkArea() async =>
    (await primaryDesktopDisplay())?.workArea;

Size fitToWorkArea(Size size, Rect? workArea) {
  double width = math.max(size.width, kDesktopWindowMinimumSize.width);
  double height = math.max(size.height, kDesktopWindowMinimumSize.height);
  if (workArea != null) {
    width = math.min(
      width,
      math.max(
        kDesktopWindowMinimumSize.width,
        workArea.width * _kMaxWorkAreaFraction,
      ),
    );
    height = math.min(
      height,
      math.max(
        kDesktopWindowMinimumSize.height,
        workArea.height * _kMaxWorkAreaFraction,
      ),
    );
  }
  return Size(width.floorToDouble(), height.floorToDouble());
}

Rect? workAreaShowingTitlebar(Rect bounds, List<Rect> workAreas) {
  final Rect titlebar = Rect.fromLTWH(
    bounds.left,
    bounds.top,
    bounds.width,
    _kMinVisibleTitlebarHeight,
  );
  for (final Rect area in workAreas) {
    final Rect overlap = titlebar.intersect(area);
    if (overlap.width >= _kMinVisibleTitlebarWidth &&
        overlap.height >= _kMinVisibleTitlebarHeight / 2) {
      return area;
    }
  }
  return null;
}

Offset clampIntoWorkArea(Offset position, Size size, Rect area) {
  return Offset(
    position.dx.clamp(area.left, math.max(area.left, area.right - size.width)),
    position.dy.clamp(area.top, math.max(area.top, area.bottom - size.height)),
  );
}

/// Where the window goes on Windows, in the physical pixels all monitors
/// share.
@immutable
class WindowsWindowPlacement {
  const WindowsWindowPlacement({
    required this.physicalBounds,
    required this.scale,
  });

  final Rect physicalBounds;

  /// The scale of the monitor the window goes on.
  final double scale;

  Rect get logicalBounds => Rect.fromLTWH(
    physicalBounds.left / scale,
    physicalBounds.top / scale,
    physicalBounds.width / scale,
    physicalBounds.height / scale,
  );
}

/// Places the window on Windows from [savedBounds], read at [savedRatio], or
/// centres it at [defaultSize] when nothing is saved.
///
/// Windows reports the window and each monitor in logical pixels of their own
/// scale, so with mixed scales those numbers do not compare: everything goes
/// through physical pixels. Null leaves centring to the plugin, which is only
/// right when all monitors share one scale.
WindowsWindowPlacement? windowsWindowPlacement({
  required Rect? savedBounds,
  required double? savedRatio,
  required Size defaultSize,
  required List<DesktopDisplay> displays,
  required DesktopDisplay? primary,
}) {
  final bool sameScale = displays.every(
    (DesktopDisplay display) => display.scale == displays.first.scale,
  );
  final double? ratio =
      savedRatio != null && savedRatio.isFinite && savedRatio > 0
      ? savedRatio
      : sameScale && displays.isNotEmpty
      // Saved by an older version: unambiguous only with a single scale.
      ? displays.first.scale
      : null;
  // Rect keeps edges, so a saved width of 1000 can read 999.999...; without
  // this, fitToWorkArea would take a pixel off on some starts.
  final Size wanted = savedBounds == null
      ? defaultSize
      : Size(
          (savedBounds.width * 1000).roundToDouble() / 1000,
          (savedBounds.height * 1000).roundToDouble() / 1000,
        );
  if (savedBounds != null && ratio != null) {
    for (final DesktopDisplay display in displays) {
      final double toLocal = ratio / display.scale;
      final Rect local = Rect.fromLTWH(
        savedBounds.left * toLocal,
        savedBounds.top * toLocal,
        savedBounds.width * toLocal,
        savedBounds.height * toLocal,
      );
      if (workAreaShowingTitlebar(local, [display.workArea]) != null) {
        // The logical size is kept, as Windows does between monitors.
        final Size size = fitToWorkArea(wanted, display.workArea);
        return _windowsPlacement(
          clampIntoWorkArea(local.topLeft, size, display.workArea),
          size,
          display.scale,
        );
      }
    }
  }
  if (sameScale || primary == null) {
    return null;
  }
  final Size size = fitToWorkArea(wanted, primary.workArea);
  return _windowsPlacement(
    primary.workArea.center - size.center(Offset.zero),
    size,
    primary.scale,
  );
}

WindowsWindowPlacement _windowsPlacement(
  Offset position,
  Size size,
  double scale,
) => WindowsWindowPlacement(
  // The size is rounded up: fitToWorkArea rounds down, so rounding to the
  // nearest could shrink the window a little on every start.
  physicalBounds: Rect.fromLTWH(
    (position.dx * scale).roundToDouble(),
    (position.dy * scale).roundToDouble(),
    (size.width * scale).ceilToDouble(),
    (size.height * scale).ceilToDouble(),
  ),
  scale: scale,
);

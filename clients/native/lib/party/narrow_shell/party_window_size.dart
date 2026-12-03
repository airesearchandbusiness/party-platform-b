import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' show Rect, Size;

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/desktop/window/desktop_window_placement.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/win32/party_main_window.dart';
import 'package:window_manager/window_manager.dart';

/// The smallest desktop window at 100% zoom: a 400 px side column beside a
/// game, and a quarter of a 1080p screen at 100% and 125% scaling (960x540
/// and 768x432 logical pixels, less the title bar) both fit.
const Size kPartyMinimumWindowSize = Size(400, 420);

/// The minimum window size, in screen logical pixels, at app [zoom], so the
/// app itself always lays out at least [kPartyMinimumWindowSize]: zooming in
/// never pushes a mouse user below the desktop UI's width. Rounded up to
/// whole pixels; an invalid zoom counts as 100%.
///
/// With the [workArea] of the window's display, the scaled minimum is held
/// to 90% of it (never below [kPartyMinimumWindowSize]), so a high zoom on a
/// small screen cannot push the window's bottom, and the voice controls
/// pinned there, off the screen.
Size partyMinimumWindowSize(double zoom, {Rect? workArea}) {
  final double factor = zoom.isFinite && zoom > 0 ? zoom : 1;
  double width = (kPartyMinimumWindowSize.width * factor).ceilToDouble();
  double height = (kPartyMinimumWindowSize.height * factor).ceilToDouble();
  if (workArea != null && !workArea.isEmpty) {
    width = math.min(
      width,
      math.max(
        kPartyMinimumWindowSize.width,
        (workArea.width * _kMaxWorkAreaShare).floorToDouble(),
      ),
    );
    height = math.min(
      height,
      math.max(
        kPartyMinimumWindowSize.height,
        (workArea.height * _kMaxWorkAreaShare).floorToDouble(),
      ),
    );
  }
  return Size(width, height);
}

/// The largest share of the work area the minimum may take, as upstream's
/// window placement allows.
const double _kMaxWorkAreaShare = 0.9;

/// The work area of the display showing a window at [bounds]; null when it
/// cannot be told.
typedef PartyWorkAreaFinder = Future<Rect?> Function(Rect bounds);

Future<Rect?> _displayWorkAreaFor(Rect bounds) async {
  return workAreaShowingTitlebar(bounds, await displayWorkAreas()) ??
      await primaryWorkArea();
}

/// `SetWindowPos` flags for a resize that keeps the position and Z order and
/// never activates the window (so it cannot take focus from a game).
const int _kSwpNoZOrder = 0x0004;
const int _kSwpNoOwnerZOrder = 0x0200;

/// Grows the main window to [physicalWidth] x [physicalHeight] device pixels
/// without moving or activating it. Returns false when that is not possible
/// (always off Windows).
typedef PartyWindowGrower =
    bool Function({required int physicalWidth, required int physicalHeight});

bool _growMainWindowWithoutActivating({
  required int physicalWidth,
  required int physicalHeight,
}) {
  final PartyUser32? api = partyUser32();
  final int? hwnd = api == null ? null : findPartyMainWindow();
  if (api == null || hwnd == null) {
    return false;
  }
  return api.setWindowPos(
        hwnd,
        0,
        0,
        0,
        physicalWidth,
        physicalHeight,
        kSwpNoMove | kSwpNoActivate | _kSwpNoZOrder | _kSwpNoOwnerZOrder,
      ) !=
      0;
}

/// Keeps the desktop window's minimum size in step with the app zoom.
///
/// The zoom is known before the window exists (it is read with the
/// settings), so a zoom applied early is recorded and applied once the
/// window is ready. Calls are coalesced: dragging the zoom slider sends at
/// most one plugin round trip at a time and always ends on the last zoom.
/// Desktop only; plugin errors are logged and swallowed, since a minimum
/// size that cannot be applied must never break startup or zooming.
final class PartyWindowMinimum {
  PartyWindowMinimum({
    @visibleForTesting bool Function()? isDesktop,
    @visibleForTesting bool Function()? isWindows,
    @visibleForTesting PartyWindowGrower? growWithoutActivating,
    @visibleForTesting PartyWorkAreaFinder? workAreaFor,
  }) : _isDesktop = isDesktop ?? (() => isFluxerDesktopOs),
       _isWindows = isWindows ?? (() => Platform.isWindows),
       _grow = growWithoutActivating ?? _growMainWindowWithoutActivating,
       _workAreaFor = workAreaFor ?? _displayWorkAreaFor;

  final bool Function() _isDesktop;
  final bool Function() _isWindows;
  final PartyWindowGrower _grow;
  final PartyWorkAreaFinder _workAreaFor;

  double _zoom = 1;
  bool _ready = false;
  bool _dirty = false;
  Future<void>? _running;

  /// The last zoom recorded, applied or not.
  double get recordedZoom => _zoom;

  /// Whether the window exists, so a zoom is applied at once.
  bool get isReady => _ready;

  /// Records [zoom]; once the window is ready, applies its minimum size and
  /// grows the window if it is now smaller.
  Future<void> apply(double zoom) {
    if (!_isDesktop() || !zoom.isFinite || zoom <= 0) {
      return Future<void>.value();
    }
    _zoom = zoom;
    return _ready ? _schedule() : Future<void>.value();
  }

  /// Marks the window ready and applies the recorded zoom.
  Future<void> applyRecorded() {
    if (!_isDesktop()) {
      return Future<void>.value();
    }
    _ready = true;
    return _schedule();
  }

  Future<void> _schedule() {
    _dirty = true;
    return _running ??= _drain();
  }

  Future<void> _drain() async {
    try {
      while (_dirty) {
        _dirty = false;
        await _applyOnce(_zoom);
      }
    } finally {
      _running = null;
    }
  }

  Future<void> _applyOnce(double zoom) async {
    try {
      final Rect bounds = await windowManager.getBounds();
      final Size minimum = partyMinimumWindowSize(
        zoom,
        workArea: await _findWorkArea(bounds),
      );
      await windowManager.setMinimumSize(minimum);
      if (await windowManager.isMaximized() ||
          await windowManager.isFullScreen() ||
          await windowManager.isMinimized()) {
        return;
      }
      final Size current = bounds.size;
      if (current.width >= minimum.width && current.height >= minimum.height) {
        return;
      }
      final Size target = Size(
        math.max(current.width, minimum.width),
        math.max(current.height, minimum.height),
      );
      if (_isWindows()) {
        // window_manager's setSize calls SetWindowPos without
        // SWP_NOACTIVATE, which would bring Party over a game.
        final double ratio = windowManager.getDevicePixelRatio();
        if (!_grow(
          physicalWidth: (target.width * ratio).ceil(),
          physicalHeight: (target.height * ratio).ceil(),
        )) {
          talker.warning('[Party] Growing the window to its minimum failed');
        }
        return;
      }
      await windowManager.setSize(target);
    } on Object catch (error, stackTrace) {
      talker.warning(
        '[Party] Applying the minimum window size failed',
        error,
        stackTrace,
      );
    }
  }

  Future<Rect?> _findWorkArea(Rect bounds) async {
    try {
      return await _workAreaFor(bounds);
    } on Object catch (error, stackTrace) {
      // Without it the minimum is only the zoomed size, as before.
      talker.warning('[Party] Reading the work area failed', error, stackTrace);
      return null;
    }
  }
}

/// The app's one [PartyWindowMinimum].
PartyWindowMinimum partyWindowMinimum = PartyWindowMinimum();

/// Replaces [partyWindowMinimum] with a fresh one, for tests.
@visibleForTesting
void debugResetPartyWindowMinimum([PartyWindowMinimum? replacement]) {
  partyWindowMinimum = replacement ?? PartyWindowMinimum();
}

/// Called whenever the app zoom changes: records it and, once the window
/// exists, applies the matching minimum window size.
Future<void> applyPartyWindowMinimum(double zoom) =>
    partyWindowMinimum.apply(zoom);

/// Called once the desktop window is ready: applies the zoom recorded so
/// far, which covers a saved zoom applied before the window existed.
Future<void> partyApplyRecordedWindowMinimum() =>
    partyWindowMinimum.applyRecorded();

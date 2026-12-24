import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/os_quiet/fullscreen_placement.dart';
import 'package:fluxer_app/party/win32/party_main_window.dart';

/// A screen rectangle in physical pixels (`RECT`): left and top inclusive,
/// right and bottom exclusive.
@immutable
class ScreenRect {
  const ScreenRect(this.left, this.top, this.right, this.bottom);

  final int left;
  final int top;
  final int right;
  final int bottom;

  @override
  bool operator ==(Object other) =>
      other is ScreenRect &&
      other.left == left &&
      other.top == top &&
      other.right == right &&
      other.bottom == bottom;

  @override
  int get hashCode => Object.hash(left, top, right, bottom);

  @override
  String toString() => 'ScreenRect($left, $top, $right, $bottom)';
}

/// Window classes of the Windows shell itself: the desktop and the taskbar.
/// They cover a monitor without being a game.
const Set<String> kShellWindowClasses = <String>{
  'Progman',
  'WorkerW',
  'Shell_TrayWnd',
};

/// Whether a foreground window counts as a full-screen app: it covers its
/// whole monitor, has no title bar, is not a maximised window spilling over
/// its monitor, is not part of the shell and is not this app's own window.
/// Pure, so it is tested on every platform.
///
/// A maximised ordinary window (a browser, an IDE) on a monitor without a
/// taskbar also covers the monitor: Windows reports its rectangle a few
/// pixels larger on every side (the invisible resize border). [captioned]
/// (the `WS_CAPTION` style) and [maximised] (`IsZoomed`) rule it out. A
/// borderless game has no title bar, and when it maximises itself its
/// rectangle equals the monitor's exactly, so it still counts.
bool isForegroundFullScreen({
  required ScreenRect window,
  required ScreenRect monitor,
  required String windowClass,
  required bool ownProcess,
  required bool captioned,
  required bool maximised,
}) {
  if (ownProcess || kShellWindowClasses.contains(windowClass)) {
    return false;
  }
  final bool covers =
      window.left <= monitor.left &&
      window.top <= monitor.top &&
      window.right >= monitor.right &&
      window.bottom >= monitor.bottom;
  if (!covers || captioned) {
    return false;
  }
  return !maximised || window == monitor;
}

/// `WS_CAPTION` from winuser.h: a title bar (border plus caption).
const int kWsCaption = 0x00C00000;

final class _Rect extends Struct {
  @Int32()
  external int left;

  @Int32()
  external int top;

  @Int32()
  external int right;

  @Int32()
  external int bottom;
}

/// `MONITORINFO` from winuser.h.
final class _MonitorInfo extends Struct {
  @Uint32()
  external int cbSize;

  external _Rect rcMonitor;

  external _Rect rcWork;

  @Uint32()
  external int dwFlags;
}

/// `MONITOR_DEFAULTTONULL`: no monitor for a window that is on none.
const int _kMonitorDefaultToNull = 0;

/// `GWL_STYLE`: the index of a window's style for `GetWindowLongPtrW`.
const int _kGwlStyle = -16;
const int _kClassNameCapacity = 64;

final class _ForegroundApi {
  _ForegroundApi._({
    required this.getForegroundWindow,
    required this.getWindowRect,
    required this.monitorFromWindow,
    required this.getMonitorInfo,
    required this.getClassName,
    required this.getWindowThreadProcessId,
    required this.getCurrentProcessId,
    required this.getWindowLongPtr,
    required this.isZoomed,
    required this.isIconic,
  });

  factory _ForegroundApi.load() {
    final DynamicLibrary user32 = DynamicLibrary.open('user32.dll');
    final DynamicLibrary kernel32 = DynamicLibrary.open('kernel32.dll');
    return _ForegroundApi._(
      getForegroundWindow: user32
          .lookupFunction<IntPtr Function(), int Function()>(
            'GetForegroundWindow',
          ),
      getWindowRect: user32
          .lookupFunction<
            Int32 Function(IntPtr, Pointer<_Rect>),
            int Function(int, Pointer<_Rect>)
          >('GetWindowRect'),
      monitorFromWindow: user32
          .lookupFunction<
            IntPtr Function(IntPtr, Uint32),
            int Function(int, int)
          >('MonitorFromWindow'),
      getMonitorInfo: user32
          .lookupFunction<
            Int32 Function(IntPtr, Pointer<_MonitorInfo>),
            int Function(int, Pointer<_MonitorInfo>)
          >('GetMonitorInfoW'),
      getClassName: user32
          .lookupFunction<
            Int32 Function(IntPtr, Pointer<Utf16>, Int32),
            int Function(int, Pointer<Utf16>, int)
          >('GetClassNameW'),
      getWindowThreadProcessId: user32
          .lookupFunction<
            Uint32 Function(IntPtr, Pointer<Uint32>),
            int Function(int, Pointer<Uint32>)
          >('GetWindowThreadProcessId'),
      getCurrentProcessId: kernel32
          .lookupFunction<Uint32 Function(), int Function()>(
            'GetCurrentProcessId',
          ),
      // Party ships 64-bit only, where this export exists.
      getWindowLongPtr: user32
          .lookupFunction<
            IntPtr Function(IntPtr, Int32),
            int Function(int, int)
          >('GetWindowLongPtrW'),
      isZoomed: user32
          .lookupFunction<Int32 Function(IntPtr), int Function(int)>(
            'IsZoomed',
          ),
      isIconic: user32
          .lookupFunction<Int32 Function(IntPtr), int Function(int)>(
            'IsIconic',
          ),
    );
  }

  final int Function() getForegroundWindow;
  final int Function(int, Pointer<_Rect>) getWindowRect;
  final int Function(int, int) monitorFromWindow;
  final int Function(int, Pointer<_MonitorInfo>) getMonitorInfo;
  final int Function(int, Pointer<Utf16>, int) getClassName;
  final int Function(int, Pointer<Uint32>) getWindowThreadProcessId;
  final int Function() getCurrentProcessId;
  final int Function(int, int) getWindowLongPtr;
  final int Function(int) isZoomed;
  final int Function(int) isIconic;
}

_ForegroundApi? _api;
bool _loadAttempted = false;

/// Whether this process has tried to open user32 for the foreground window.
/// Tests use it to prove the library is never touched off Windows.
@visibleForTesting
bool get debugForegroundLibraryLoadAttempted => _loadAttempted;

_ForegroundApi? _loadApi() {
  if (_loadAttempted) {
    return _api;
  }
  _loadAttempted = true;
  try {
    _api = _ForegroundApi.load();
  } on Object catch (error) {
    debugPrint('Party: foreground window check unavailable: $error');
    _api = null;
  }
  return _api;
}

ScreenRect _toScreenRect(_Rect r) =>
    ScreenRect(r.left, r.top, r.right, r.bottom);

/// `DWMWA_EXTENDED_FRAME_BOUNDS` from dwmapi.h: a window's visible frame,
/// without the invisible resize border `GetWindowRect` includes.
const int kDwmwaExtendedFrameBounds = 9;

/// The one dwmapi function Party calls. Loaded on its own so a missing
/// dwmapi only loses the placement, never the full-screen check.
final class _DwmApi {
  _DwmApi._({required this.getWindowAttribute});

  factory _DwmApi.load() {
    final DynamicLibrary dwmapi = DynamicLibrary.open('dwmapi.dll');
    return _DwmApi._(
      getWindowAttribute: dwmapi
          .lookupFunction<
            Int32 Function(IntPtr, Uint32, Pointer<Void>, Uint32),
            int Function(int, int, Pointer<Void>, int)
          >('DwmGetWindowAttribute'),
    );
  }

  /// `DwmGetWindowAttribute(hwnd, attribute, &value, size)`; 0 (`S_OK`)
  /// on success.
  final int Function(int, int, Pointer<Void>, int) getWindowAttribute;
}

_DwmApi? _dwm;
bool _dwmLoadAttempted = false;

/// Whether this process has tried to open dwmapi for Party's window frame.
/// Tests use it to prove the library is never touched off Windows.
@visibleForTesting
bool get debugDwmLoadAttempted => _dwmLoadAttempted;

_DwmApi? _loadDwm() {
  if (_dwmLoadAttempted) {
    return _dwm;
  }
  _dwmLoadAttempted = true;
  try {
    _dwm = _DwmApi.load();
  } on Object catch (error) {
    debugPrint('Party: window frame check unavailable: $error');
    _dwm = null;
  }
  return _dwm;
}

/// One reading of the window in front: whether it is a full-screen app
/// (see [isForegroundFullScreen]) and where its monitor is relative to
/// Party's window (see [resolveFullScreenPlacement]).
typedef ForegroundReading = ({bool fullScreen, FullScreenPlacement placement});

/// The reading when nothing could be read.
const ForegroundReading kNoForegroundReading = (
  fullScreen: false,
  placement: FullScreenPlacement.unknown,
);

/// Whether the window in front covers its whole monitor without a title bar
/// and is another app's (see [isForegroundFullScreen]), and where that
/// monitor is relative to Party's window. Borderless games count; maximised
/// ordinary windows do not; a video played full screen does, which is a
/// known false positive.
///
/// The placement reuses the monitor already read for the full-screen check
/// and costs one `FindWindowExW` walk for Party's window ([findPartyWindow]),
/// `IsIconic` and one `DwmGetWindowAttribute` for Party's visible frame. It
/// is worked out only when the window in front is full screen (see
/// [foregroundReadingFor]): an ordinary window in front pays nothing more
/// than the full-screen check, and its monitor never stands in for a
/// game's. Any failure there keeps that answer and gives
/// [FullScreenPlacement.unknown].
///
/// [kNoForegroundReading] on every platform other than Windows (the
/// libraries are then never opened) and when a Win32 call fails before the
/// monitor is known.
ForegroundReading windowsForegroundReading({
  @visibleForTesting int? Function() findPartyWindow = findPartyMainWindow,
}) => _readForeground(findPartyWindow: findPartyWindow);

/// Whether the window in front is a full-screen app: the
/// [windowsForegroundReading] answer without the placement, which is then
/// not worked out. False off Windows and when any Win32 call fails.
bool windowsForegroundIsFullScreen() =>
    _readForeground(findPartyWindow: null).fullScreen;

/// One reading of the window in front for "what am I playing": whether it
/// is a full-screen app (see [isForegroundFullScreen]) and, only when it
/// is, the id of the process that owns that same window.
typedef ForegroundProcessReading = ({bool fullScreen, int? pid});

/// The process reading when nothing could be read.
const ForegroundProcessReading kNoForegroundProcessReading = (
  fullScreen: false,
  pid: null,
);

/// Whether the window in front is a full-screen app, and the id of its
/// process. Both come from one read of one window handle, so the pid can
/// never belong to a window that came to the front between two reads.
/// Party's own windows are never full screen, so the pid is never Party's.
/// The placement is not worked out.
///
/// [kNoForegroundProcessReading] off Windows (no library is opened) and
/// when any Win32 call fails.
ForegroundProcessReading windowsForegroundFullScreenProcess() {
  final ({ForegroundReading reading, int? pid}) read = _readForegroundWithPid(
    findPartyWindow: null,
  );
  final int? pid = read.pid;
  if (!read.reading.fullScreen || pid == null || pid == 0) {
    return kNoForegroundProcessReading;
  }
  return (fullScreen: true, pid: pid);
}

/// Builds one reading from the full-screen answer. [placement] is called
/// only when [fullScreen] is true; otherwise, or when it is null, the
/// placement is [FullScreenPlacement.unknown]. A window in front that is
/// not full screen is not the game, so where its monitor is says nothing
/// about the game, and skipping the work keeps the ordinary desktop sample
/// (Party unfocused, a browser in front) as cheap as before placement.
@visibleForTesting
ForegroundReading foregroundReadingFor({
  required bool fullScreen,
  required FullScreenPlacement Function()? placement,
}) => (
  fullScreen: fullScreen,
  placement: fullScreen && placement != null
      ? placement()
      : FullScreenPlacement.unknown,
);

/// Reads the foreground window; with [findPartyWindow] null the placement
/// is skipped and reads as unknown.
ForegroundReading _readForeground({
  required int? Function()? findPartyWindow,
}) => _readForegroundWithPid(findPartyWindow: findPartyWindow).reading;

const ({ForegroundReading reading, int? pid}) _kNoReadingWithPid = (
  reading: kNoForegroundReading,
  pid: null,
);

/// [_readForeground] plus the pid of the window it read, given only when
/// that window is full screen.
({ForegroundReading reading, int? pid}) _readForegroundWithPid({
  required int? Function()? findPartyWindow,
}) {
  if (!Platform.isWindows) {
    return _kNoReadingWithPid;
  }
  final _ForegroundApi? api = _loadApi();
  if (api == null) {
    return _kNoReadingWithPid;
  }
  final Pointer<_Rect> rect = calloc<_Rect>();
  final Pointer<_MonitorInfo> info = calloc<_MonitorInfo>();
  final Pointer<Utf16> className = calloc<Uint16>(
    _kClassNameCapacity,
  ).cast<Utf16>();
  final Pointer<Uint32> pid = calloc<Uint32>();
  try {
    final int hwnd = api.getForegroundWindow();
    if (hwnd == 0 || api.getWindowRect(hwnd, rect) == 0) {
      return _kNoReadingWithPid;
    }
    final int monitor = api.monitorFromWindow(hwnd, _kMonitorDefaultToNull);
    if (monitor == 0) {
      return _kNoReadingWithPid;
    }
    info.ref.cbSize = sizeOf<_MonitorInfo>();
    if (api.getMonitorInfo(monitor, info) == 0) {
      return _kNoReadingWithPid;
    }
    final ScreenRect gameMonitor = _toScreenRect(info.ref.rcMonitor);
    final int classLength = api.getClassName(
      hwnd,
      className,
      _kClassNameCapacity,
    );
    api.getWindowThreadProcessId(hwnd, pid);
    final bool fullScreen = isForegroundFullScreen(
      window: _toScreenRect(rect.ref),
      monitor: gameMonitor,
      windowClass: classLength > 0 ? className.toDartString() : '',
      ownProcess: pid.value == api.getCurrentProcessId(),
      captioned:
          (api.getWindowLongPtr(hwnd, _kGwlStyle) & kWsCaption) == kWsCaption,
      maximised: api.isZoomed(hwnd) != 0,
    );
    return (
      reading: foregroundReadingFor(
        fullScreen: fullScreen,
        placement: findPartyWindow == null
            ? null
            : () => _partyPlacement(api, gameMonitor, findPartyWindow),
      ),
      pid: fullScreen ? pid.value : null,
    );
  } on Object catch (error) {
    debugPrint('Party: foreground window check failed: $error');
    return _kNoReadingWithPid;
  } finally {
    calloc
      ..free(rect)
      ..free(info)
      ..free(className)
      ..free(pid);
  }
}

/// Where [gameMonitor] is relative to Party's visible frame. Never throws:
/// every failure reads as [FullScreenPlacement.unknown].
///
/// Party's frame comes from `DWMWA_EXTENDED_FRAME_BOUNDS`, not
/// `GetWindowRect`: the runner window has a resize border that Windows 10
/// and 11 draw invisibly outside the frame, so a Party maximised on the
/// next monitor would report a rectangle reaching a few pixels into the
/// game's and read as covered. Both rectangles are physical pixels of the
/// same per-monitor-aware process.
FullScreenPlacement _partyPlacement(
  _ForegroundApi api,
  ScreenRect gameMonitor,
  int? Function() findPartyWindow,
) {
  final Pointer<_Rect> frame = calloc<_Rect>();
  try {
    final _DwmApi? dwm = _loadDwm();
    if (dwm == null) {
      return FullScreenPlacement.unknown;
    }
    final int? hwnd = findPartyWindow();
    if (hwnd == null) {
      return FullScreenPlacement.unknown;
    }
    if (api.isIconic(hwnd) != 0) {
      return resolveFullScreenPlacement(
        gameMonitor: gameMonitor,
        partyFrame: null,
        partyMinimised: true,
      );
    }
    final int result = dwm.getWindowAttribute(
      hwnd,
      kDwmwaExtendedFrameBounds,
      frame.cast<Void>(),
      sizeOf<_Rect>(),
    );
    if (result != 0) {
      return FullScreenPlacement.unknown;
    }
    return resolveFullScreenPlacement(
      gameMonitor: gameMonitor,
      partyFrame: _toScreenRect(frame.ref),
      partyMinimised: false,
    );
  } on Object catch (error) {
    debugPrint('Party: reading Party window placement failed: $error');
    return FullScreenPlacement.unknown;
  } finally {
    calloc.free(frame);
  }
}

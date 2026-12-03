import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';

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

/// Whether the window in front covers its whole monitor without a title bar
/// and is another app's (see [isForegroundFullScreen]). Borderless games
/// count; maximised ordinary windows do not; a
/// video played full screen, which is a known false positive.
///
/// False on every platform other than Windows (the libraries are then never
/// opened) and when any Win32 call fails.
bool windowsForegroundIsFullScreen() {
  if (!Platform.isWindows) {
    return false;
  }
  final _ForegroundApi? api = _loadApi();
  if (api == null) {
    return false;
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
      return false;
    }
    final int monitor = api.monitorFromWindow(hwnd, _kMonitorDefaultToNull);
    if (monitor == 0) {
      return false;
    }
    info.ref.cbSize = sizeOf<_MonitorInfo>();
    if (api.getMonitorInfo(monitor, info) == 0) {
      return false;
    }
    final int classLength = api.getClassName(
      hwnd,
      className,
      _kClassNameCapacity,
    );
    api.getWindowThreadProcessId(hwnd, pid);
    return isForegroundFullScreen(
      window: _toScreenRect(rect.ref),
      monitor: _toScreenRect(info.ref.rcMonitor),
      windowClass: classLength > 0 ? className.toDartString() : '',
      ownProcess: pid.value == api.getCurrentProcessId(),
      captioned:
          (api.getWindowLongPtr(hwnd, _kGwlStyle) & kWsCaption) == kWsCaption,
      maximised: api.isZoomed(hwnd) != 0,
    );
  } on Object catch (error) {
    debugPrint('Party: foreground window check failed: $error');
    return false;
  } finally {
    calloc
      ..free(rect)
      ..free(info)
      ..free(className)
      ..free(pid);
  }
}

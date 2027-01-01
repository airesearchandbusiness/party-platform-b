import 'dart:ffi';
import 'dart:io';
import 'dart:ui' show Rect;

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';

/// Window class of the runner's top-level window
/// (`windows/runner/win32_window.cpp`, `kWindowClassName`).
const String kPartyRunnerWindowClass = 'FLUTTER_RUNNER_WIN32_WINDOW';

/// `ShowWindow` command that shows a window minimised without activating it.
const int kSwShowMinNoActive = 7;

/// `SetWindowPos` insert-after handles for entering and leaving the topmost
/// band.
const int kHwndTopmost = -1;
const int kHwndNoTopmost = -2;

/// `SetWindowPos` flags: keep size, position and Z order, and never activate.
const int kSwpNoSize = 0x0001;
const int kSwpNoMove = 0x0002;
const int kSwpNoZOrder = 0x0004;
const int kSwpNoActivate = 0x0010;

/// Size of `WINDOWPLACEMENT` in 32-bit words: length, flags, showCmd,
/// ptMinPosition (2), ptMaxPosition (2), rcNormalPosition (4).
const int kWindowPlacementWords = 11;

/// `WINDOWPLACEMENT.flags` bit: the next restore of the minimised window
/// maximises it.
const int kWpfRestoreToMaximized = 0x0002;

/// Upper bound on top-level windows of the runner's class looked at, so a
/// misbehaving enumeration can never spin forever.
const int _kMaxWindowsScanned = 256;

/// The few user32 and kernel32 functions Party calls directly. Only plain
/// calls: nothing here needs a callback into Dart.
final class PartyUser32 {
  PartyUser32._({
    required this.findWindowEx,
    required this.getWindowThreadProcessId,
    required this.getCurrentProcessId,
    required this.showWindow,
    required this.setWindowPos,
    required this.getWindowPlacement,
    required this.setWindowPlacement,
  });

  factory PartyUser32._load() {
    final DynamicLibrary user32 = DynamicLibrary.open('user32.dll');
    final DynamicLibrary kernel32 = DynamicLibrary.open('kernel32.dll');
    return PartyUser32._(
      findWindowEx: user32
          .lookupFunction<
            IntPtr Function(IntPtr, IntPtr, Pointer<Utf16>, Pointer<Utf16>),
            int Function(int, int, Pointer<Utf16>, Pointer<Utf16>)
          >('FindWindowExW'),
      getWindowThreadProcessId: user32
          .lookupFunction<
            Uint32 Function(IntPtr, Pointer<Uint32>),
            int Function(int, Pointer<Uint32>)
          >('GetWindowThreadProcessId'),
      getCurrentProcessId: kernel32
          .lookupFunction<Uint32 Function(), int Function()>(
            'GetCurrentProcessId',
          ),
      showWindow: user32
          .lookupFunction<
            Int32 Function(IntPtr, Int32),
            int Function(int, int)
          >('ShowWindow'),
      setWindowPos: user32
          .lookupFunction<
            Int32 Function(IntPtr, IntPtr, Int32, Int32, Int32, Int32, Uint32),
            int Function(int, int, int, int, int, int, int)
          >('SetWindowPos'),
      getWindowPlacement: user32
          .lookupFunction<
            Int32 Function(IntPtr, Pointer<Uint32>),
            int Function(int, Pointer<Uint32>)
          >('GetWindowPlacement'),
      setWindowPlacement: user32
          .lookupFunction<
            Int32 Function(IntPtr, Pointer<Uint32>),
            int Function(int, Pointer<Uint32>)
          >('SetWindowPlacement'),
    );
  }

  /// `FindWindowExW(parent, childAfter, className, windowName)`.
  final int Function(int, int, Pointer<Utf16>, Pointer<Utf16>) findWindowEx;

  /// `GetWindowThreadProcessId(hwnd, &pid)`.
  final int Function(int, Pointer<Uint32>) getWindowThreadProcessId;

  /// `GetCurrentProcessId()`.
  final int Function() getCurrentProcessId;

  /// `ShowWindow(hwnd, cmd)`; returns whether the window was visible before.
  final int Function(int, int) showWindow;

  /// `SetWindowPos(hwnd, insertAfter, x, y, cx, cy, flags)`.
  final int Function(int, int, int, int, int, int, int) setWindowPos;

  /// `GetWindowPlacement(hwnd, &placement)`; the `WINDOWPLACEMENT` is passed
  /// as [kWindowPlacementWords] 32-bit words.
  final int Function(int, Pointer<Uint32>) getWindowPlacement;

  /// `SetWindowPlacement(hwnd, &placement)`.
  final int Function(int, Pointer<Uint32>) setWindowPlacement;
}

PartyUser32? _user32;
bool _loadAttempted = false;

/// Whether this process has tried to open user32 for the window helpers.
/// Tests use it to prove the library is never opened off Windows.
@visibleForTesting
bool get debugPartyUser32LoadAttempted => _loadAttempted;

/// The user32 bindings, opened on first use; null off Windows or when the
/// library cannot be opened.
PartyUser32? partyUser32() {
  if (!Platform.isWindows) {
    return null;
  }
  if (_loadAttempted) {
    return _user32;
  }
  _loadAttempted = true;
  try {
    _user32 = PartyUser32._load();
  } on Object catch (error) {
    debugPrint('Party: user32 unavailable: $error');
    _user32 = null;
  }
  return _user32;
}

/// Walks the windows [nextWindow] yields (each call gets the previous
/// handle, 0 first; 0 ends the walk) and returns the first one owned by
/// [processId].
@visibleForTesting
int? findWindowOfProcess({
  required int Function(int previous) nextWindow,
  required int? Function(int hwnd) processIdOf,
  required int processId,
}) {
  int previous = 0;
  for (int i = 0; i < _kMaxWindowsScanned; i++) {
    final int hwnd = nextWindow(previous);
    if (hwnd == 0) {
      return null;
    }
    if (processIdOf(hwnd) == processId) {
      return hwnd;
    }
    previous = hwnd;
  }
  return null;
}

/// The HWND of this process's main window, or null when it cannot be found
/// (always null off Windows; the Win32 libraries are then never opened).
///
/// A callback-free lookup: `FindWindowExW` over the top-level windows of the
/// runner's class, keeping the first one this process owns. Use it for
/// Win32 calls `window_manager` does not offer, such as flashing the
/// taskbar button or showing the window without activating it.
int? findPartyMainWindow() {
  final PartyUser32? api = partyUser32();
  if (api == null) {
    return null;
  }
  final Pointer<Utf16> className = kPartyRunnerWindowClass.toNativeUtf16();
  final Pointer<Uint32> pid = calloc<Uint32>();
  try {
    return findWindowOfProcess(
      nextWindow: (int previous) =>
          api.findWindowEx(0, previous, className, nullptr),
      processIdOf: (int hwnd) {
        pid.value = 0;
        return api.getWindowThreadProcessId(hwnd, pid) == 0 ? null : pid.value;
      },
      processId: api.getCurrentProcessId(),
    );
  } on Object catch (error) {
    debugPrint('Party: finding the main window failed: $error');
    return null;
  } finally {
    calloc
      ..free(className)
      ..free(pid);
  }
}

/// Puts the main window in or out of the topmost band without activating
/// it. `window_manager`'s `setAlwaysOnTop` calls `SetWindowPos` without
/// `SWP_NOACTIVATE`, which would activate Party over a game.
///
/// Returns false when the window or user32 is unavailable (always off
/// Windows). [findWindow] and [setWindowPos] are for tests.
bool setPartyMainWindowTopmost({
  required bool topmost,
  @visibleForTesting int? Function() findWindow = findPartyMainWindow,
  @visibleForTesting
  int Function(int, int, int, int, int, int, int)? setWindowPos,
}) {
  final int Function(int, int, int, int, int, int, int)? place =
      setWindowPos ?? partyUser32()?.setWindowPos;
  if (place == null) {
    return false;
  }
  final int? hwnd = findWindow();
  if (hwnd == null) {
    return false;
  }
  try {
    return place(
          hwnd,
          topmost ? kHwndTopmost : kHwndNoTopmost,
          0,
          0,
          0,
          0,
          kSwpNoMove | kSwpNoSize | kSwpNoActivate,
        ) !=
        0;
  } on Object catch (error) {
    debugPrint('Party: changing the topmost state failed: $error');
    return false;
  }
}

/// Moves and sizes the main window to [physicalBounds], in the physical
/// pixels all monitors share, without activating it. `window_manager` only
/// takes logical pixels of the monitor the window is on now.
///
/// Returns false when the window or user32 is unavailable (always off
/// Windows). [findWindow] and [setWindowPos] are for tests.
bool movePartyMainWindow(
  Rect physicalBounds, {
  @visibleForTesting int? Function() findWindow = findPartyMainWindow,
  @visibleForTesting
  int Function(int, int, int, int, int, int, int)? setWindowPos,
}) {
  final int Function(int, int, int, int, int, int, int)? place =
      setWindowPos ?? partyUser32()?.setWindowPos;
  if (place == null) {
    return false;
  }
  final int? hwnd = findWindow();
  if (hwnd == null) {
    return false;
  }
  bool move() =>
      place(
        hwnd,
        0,
        physicalBounds.left.round(),
        physicalBounds.top.round(),
        physicalBounds.width.round(),
        physicalBounds.height.round(),
        kSwpNoZOrder | kSwpNoActivate,
      ) !=
      0;
  try {
    // Twice: crossing to a monitor of another scale rescales the window
    // during the first call (WM_DPICHANGED).
    return move() && move();
  } on Object catch (error) {
    debugPrint('Party: moving the main window failed: $error');
    return false;
  }
}

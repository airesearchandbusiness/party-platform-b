import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/os_quiet/foreground_fullscreen.dart';
import 'package:fluxer_app/party/os_quiet/windows_user_notification_state.dart';
import 'package:fluxer_app/party/win32/party_main_window.dart';

/// `FLASHWINFO.dwFlags`: stop flashing and restore the button.
const int kFlashwStop = 0x0;

/// `FLASHWINFO.dwFlags`: flash the taskbar button only (never the caption,
/// which a game in front would not show anyway).
const int kFlashwTray = 0x2;

/// `FlashWindowEx(hwnd, flags, count, timeoutMs)` with the `FLASHWINFO`
/// fields passed flat; returns the Win32 result. Tests pass a fake.
typedef FlashWindowCall =
    int Function({
      required int hwnd,
      required int flags,
      required int count,
      required int timeoutMs,
    });

/// `FLASHWINFO` (winuser.h).
final class _FlashWInfo extends Struct {
  @Uint32()
  external int cbSize;

  @IntPtr()
  external int hwnd;

  @Uint32()
  external int dwFlags;

  @Uint32()
  external int uCount;

  @Uint32()
  external int dwTimeout;
}

bool _loadAttempted = false;
FlashWindowCall? _flashWindowEx;
bool Function(int hwnd)? _isWindowVisible;

/// Opens `FlashWindowEx` and `IsWindowVisible` on first use; both stay
/// null off Windows or when user32 cannot be opened.
void _loadUser32() {
  if (!Platform.isWindows || _loadAttempted) {
    return;
  }
  _loadAttempted = true;
  try {
    final DynamicLibrary user32 = DynamicLibrary.open('user32.dll');
    final int Function(Pointer<_FlashWInfo>) native = user32
        .lookupFunction<
          Int32 Function(Pointer<_FlashWInfo>),
          int Function(Pointer<_FlashWInfo>)
        >('FlashWindowEx');
    final int Function(int) isVisible = user32
        .lookupFunction<Int32 Function(IntPtr), int Function(int)>(
          'IsWindowVisible',
        );
    _isWindowVisible = (int hwnd) => isVisible(hwnd) != 0;
    _flashWindowEx =
        ({
          required int hwnd,
          required int flags,
          required int count,
          required int timeoutMs,
        }) {
          final Pointer<_FlashWInfo> info = calloc<_FlashWInfo>();
          try {
            info.ref
              ..cbSize = sizeOf<_FlashWInfo>()
              ..hwnd = hwnd
              ..dwFlags = flags
              ..uCount = count
              ..dwTimeout = timeoutMs;
            return native(info);
          } finally {
            calloc.free(info);
          }
        };
  } on Object catch (error) {
    debugPrint('Party: FlashWindowEx unavailable: $error');
    _flashWindowEx = null;
    _isWindowVisible = null;
  }
}

/// The Win32 calls behind [TaskbarAttention]: `FlashWindowEx` and
/// `IsWindowVisible` (null when unavailable, always off Windows), the
/// lookup of Party's window, and whether a full-screen app in front hides
/// the taskbar now (null: never).
typedef TaskbarFlashBackend = ({
  FlashWindowCall? flashWindow,
  bool Function(int hwnd)? isWindowVisible,
  int? Function() findWindow,
  bool Function()? taskbarObscured,
});

/// Whether the taskbar is hidden behind a full-screen app: an exclusive
/// Direct3D game, or a borderless window covering its monitor. Asked once
/// per flash, never polled. With a second monitor showing a taskbar this
/// still says hidden, which only costs a ring the player did not need.
bool _windowsTaskbarObscured() =>
    windowsForegroundIsFullScreen() ||
    windowsUserNotificationState() == Quns.runningD3dFullScreen;

/// The real [TaskbarFlashBackend], opened on first read. Tests override it.
final Provider<TaskbarFlashBackend> taskbarFlashBackendProvider =
    Provider<TaskbarFlashBackend>((Ref ref) {
      _loadUser32();
      return (
        flashWindow: _flashWindowEx,
        isWindowVisible: _isWindowVisible,
        findWindow: findPartyMainWindow,
        taskbarObscured: _flashWindowEx == null
            ? null
            : _windowsTaskbarObscured,
      );
    }, name: 'taskbarFlashBackend');

/// Flashes Party's taskbar button to say "look here" without taking focus
/// from the game. It never activates or raises the window.
class TaskbarAttention {
  TaskbarAttention(this.backend);

  /// The Win32 calls used.
  final TaskbarFlashBackend backend;

  bool _flashing = false;

  /// Whether a flash was started and not stopped since.
  bool get flashing => _flashing;

  /// Flashes the taskbar button [count] times; Windows then leaves it
  /// highlighted until Party is activated. Returns whether the player can
  /// see it: false off Windows, when the window cannot be found, when it
  /// is hidden to the tray (a hidden window has no taskbar button; a
  /// minimised one keeps it and stays visible to `IsWindowVisible`), and
  /// while a full-screen game hides the taskbar. In that last case the
  /// flash still starts, so the button is lit when the player alt-tabs.
  bool flash(int count) {
    final bool done = _call(
      flags: kFlashwTray,
      count: count,
      requireVisible: true,
    );
    if (!done) {
      return false;
    }
    _flashing = true;
    final bool Function()? obscured = backend.taskbarObscured;
    return obscured == null || !obscured();
  }

  /// Stops a flash and clears the highlight. Does nothing when no flash is
  /// running.
  void stopFlash() {
    if (!_flashing) {
      return;
    }
    _flashing = false;
    _call(flags: kFlashwStop, count: 0, requireVisible: false);
  }

  bool _call({
    required int flags,
    required int count,
    required bool requireVisible,
  }) {
    final FlashWindowCall? call = backend.flashWindow;
    if (call == null) {
      return false;
    }
    try {
      final int? hwnd = backend.findWindow();
      if (hwnd == null) {
        return false;
      }
      if (requireVisible) {
        // Without proof that the button is there, the flash does not count.
        final bool Function(int)? isVisible = backend.isWindowVisible;
        if (isVisible == null || !isVisible(hwnd)) {
          return false;
        }
      }
      // FlashWindowEx returns the previous highlight state, not success.
      call(hwnd: hwnd, flags: flags, count: count, timeoutMs: 0);
      return true;
    } on Object catch (error) {
      debugPrint('Party: taskbar flash failed: $error');
      return false;
    }
  }
}

/// The taskbar flash for this app. Stops the flash as soon as the player
/// looks at Party.
final Provider<TaskbarAttention> taskbarAttentionProvider =
    Provider<TaskbarAttention>((Ref ref) {
      final TaskbarAttention attention = TaskbarAttention(
        ref.watch(taskbarFlashBackendProvider),
      );
      ref.listen<WindowAttention>(windowAttentionProvider, (
        WindowAttention? _,
        WindowAttention next,
      ) {
        if (next == WindowAttention.focused) {
          attention.stopFlash();
        }
      });
      return attention;
    }, name: 'taskbarAttention');

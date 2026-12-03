import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';

/// `LASTINPUTINFO` from winuser.h.
final class _LastInputInfo extends Struct {
  @Uint32()
  external int cbSize;

  @Uint32()
  external int dwTime;
}

final class _WindowsIdleApi {
  _WindowsIdleApi._(this.getLastInputInfo, this.getTickCount64);

  factory _WindowsIdleApi.load() {
    final DynamicLibrary user32 = DynamicLibrary.open('user32.dll');
    final DynamicLibrary kernel32 = DynamicLibrary.open('kernel32.dll');
    return _WindowsIdleApi._(
      user32.lookupFunction<
        Int32 Function(Pointer<_LastInputInfo>),
        int Function(Pointer<_LastInputInfo>)
      >('GetLastInputInfo'),
      kernel32.lookupFunction<Uint64 Function(), int Function()>(
        'GetTickCount64',
      ),
    );
  }

  final int Function(Pointer<_LastInputInfo>) getLastInputInfo;
  final int Function() getTickCount64;
}

_WindowsIdleApi? _api;
bool _loadAttempted = false;

/// Whether this process has tried to open user32/kernel32 for idle time.
///
/// Tests use it to prove the Windows libraries are never touched on other
/// platforms.
@visibleForTesting
bool get debugWindowsIdleLibraryLoadAttempted => _loadAttempted;

_WindowsIdleApi? _loadApi() {
  if (_loadAttempted) {
    return _api;
  }
  _loadAttempted = true;
  try {
    _api = _WindowsIdleApi.load();
  } on Object catch (error) {
    debugPrint('Party: Windows idle time unavailable: $error');
    _api = null;
  }
  return _api;
}

const int _kUint32Mask = 0xFFFFFFFF;

/// Milliseconds since the last input, from `GetTickCount64()` and
/// `LASTINPUTINFO.dwTime`.
///
/// `dwTime` is a 32-bit tick count that wraps every 49.7 days, while the
/// 64-bit count does not; comparing both modulo 2^32 gives the right answer
/// across the wrap.
@visibleForTesting
int windowsIdleMillis({required int tickCount64, required int lastInputTick}) {
  return ((tickCount64 & _kUint32Mask) - (lastInputTick & _kUint32Mask)) &
      _kUint32Mask;
}

/// How long Windows has seen no keyboard or mouse input, system-wide.
///
/// Null on any platform other than Windows (the libraries are then never
/// opened) and when the Win32 calls fail. Controller (XInput) input is not
/// counted by Windows here.
Duration? windowsIdleDuration() {
  if (!Platform.isWindows) {
    return null;
  }
  final _WindowsIdleApi? api = _loadApi();
  if (api == null) {
    return null;
  }
  final Pointer<_LastInputInfo> info = calloc<_LastInputInfo>();
  try {
    info.ref.cbSize = sizeOf<_LastInputInfo>();
    if (api.getLastInputInfo(info) == 0) {
      return null;
    }
    return Duration(
      milliseconds: windowsIdleMillis(
        tickCount64: api.getTickCount64(),
        lastInputTick: info.ref.dwTime,
      ),
    );
  } on Object catch (error) {
    debugPrint('Party: reading Windows idle time failed: $error');
    return null;
  } finally {
    calloc.free(info);
  }
}

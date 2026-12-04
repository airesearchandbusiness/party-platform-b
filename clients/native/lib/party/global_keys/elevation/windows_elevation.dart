// Whether the window in front belongs to a program running as administrator
// while Party does not.
//
// Windows (User Interface Privilege Isolation) does not deliver Raw Input to a
// program of a lower integrity level while a higher one has the foreground, so
// the system-wide voice keys silently stop while such a game has focus. This
// file only reads: it never touches a window or takes focus.

import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';

/// `PROCESS_QUERY_LIMITED_INFORMATION`: enough to read another process's
/// token, image name and exit code.
const int kProcessQueryLimitedInformation = 0x1000;

/// `TOKEN_QUERY`.
const int kTokenQuery = 0x0008;

/// `TokenElevation` in `TOKEN_INFORMATION_CLASS`.
const int kTokenElevationClass = 20;

/// `STILL_ACTIVE`: the exit code of a process that has not exited.
const int kStillActive = 259;

/// The Win32 calls the check makes, one method per call, each returning the
/// call's own failure value (0 or null) instead of throwing. Handles are
/// plain integers; every handle an `open` method returns must be passed to
/// [closeHandle]. Tests replace it with a fake that counts handles.
abstract interface class ElevationWin32 {
  /// `GetForegroundWindow()`; 0 when no window has the foreground.
  int foregroundWindow();

  /// The process id from `GetWindowThreadProcessId`; 0 on failure.
  int windowProcessId(int hwnd);

  /// `GetCurrentProcessId()`.
  int currentProcessId();

  /// `GetCurrentProcess()`: a pseudo handle that must not be closed.
  int currentProcess();

  /// `OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION, FALSE, pid)`; 0 on
  /// failure.
  int openProcess(int pid);

  /// `OpenProcessToken(process, TOKEN_QUERY, &token)`; 0 on failure.
  int openProcessToken(int process);

  /// `GetTokenInformation(token, TokenElevation, ...)`: whether the token is
  /// elevated; null on failure.
  bool? tokenIsElevated(int token);

  /// `QueryFullProcessImageNameW(process, 0, ...)`; null on failure.
  String? processImagePath(int process);

  /// `GetExitCodeProcess(process, &code)`; null on failure.
  int? processExitCode(int process);

  /// `CloseHandle(handle)`; false on failure.
  bool closeHandle(int handle);
}

/// One reading of the foreground window.
@immutable
class ForegroundElevation {
  const ForegroundElevation({
    required this.blocked,
    this.pid = 0,
    this.programName,
  });

  /// Nothing in front blocks the keys: no foreground window, Party's own
  /// window, a program that is not elevated, or Party is elevated itself.
  static const ForegroundElevation clear = ForegroundElevation(blocked: false);

  /// Whether the foreground program runs as administrator and Party does
  /// not, so Windows keeps the voice keys from Party.
  final bool blocked;

  /// The foreground program's process id; 0 when it does not matter.
  final int pid;

  /// The file name of the foreground program (for example `game.exe`),
  /// never its folder; null when it could not be read.
  final String? programName;

  @override
  bool operator ==(Object other) =>
      other is ForegroundElevation &&
      other.blocked == blocked &&
      other.pid == pid &&
      other.programName == programName;

  @override
  int get hashCode => Object.hash(blocked, pid, programName);

  @override
  String toString() =>
      'ForegroundElevation(blocked: $blocked, pid: $pid, '
      'programName: $programName)';
}

/// The last part of a Windows path: `C:\Games\game.exe` gives `game.exe`.
/// Null for an empty or missing path.
String? programFileName(String? path) {
  if (path == null) {
    return null;
  }
  final int cut = path.lastIndexOf(RegExp(r'[\\/]'));
  final String name = path.substring(cut + 1).trim();
  return name.isEmpty ? null : name;
}

/// Whether this process's own token is elevated; null when it could not be
/// read. Closes the token it opens.
bool? readSelfElevated(ElevationWin32 api) {
  final int token = api.openProcessToken(api.currentProcess());
  if (token == 0) {
    return null;
  }
  try {
    return api.tokenIsElevated(token);
  } finally {
    api.closeHandle(token);
  }
}

/// Reads the foreground window once: null when a call failed, so nothing
/// is known. [selfElevated] is this process's own elevation
/// ([readSelfElevated]). Every handle opened here is closed before it
/// returns, also when a call throws.
///
/// `OpenProcess` can fail with access denied for a protected process (some
/// anti-cheat services); Windows does not document that as a sign of
/// elevation, so it reads as unknown, not as blocked.
ForegroundElevation? readForegroundElevation(
  ElevationWin32 api, {
  required bool? selfElevated,
}) {
  final int hwnd = api.foregroundWindow();
  if (hwnd == 0) {
    return ForegroundElevation.clear;
  }
  final int pid = api.windowProcessId(hwnd);
  if (pid == 0) {
    return null;
  }
  if (pid == api.currentProcessId()) {
    return ForegroundElevation.clear;
  }
  if (selfElevated == null) {
    return null;
  }
  if (selfElevated) {
    // An elevated Party receives keys from every window.
    return ForegroundElevation.clear;
  }
  final int process = api.openProcess(pid);
  if (process == 0) {
    return null;
  }
  try {
    final int token = api.openProcessToken(process);
    if (token == 0) {
      return null;
    }
    final bool? elevated;
    try {
      elevated = api.tokenIsElevated(token);
    } finally {
      api.closeHandle(token);
    }
    if (elevated == null) {
      return null;
    }
    if (!elevated) {
      return ForegroundElevation(blocked: false, pid: pid);
    }
    return ForegroundElevation(
      blocked: true,
      pid: pid,
      programName: programFileName(api.processImagePath(process)),
    );
  } finally {
    api.closeHandle(process);
  }
}

/// Whether the process [pid] still runs; null when it cannot be told (it
/// may have exited, or may refuse to be opened).
bool? readProcessRunning(ElevationWin32 api, int pid) {
  final int process = api.openProcess(pid);
  if (process == 0) {
    return null;
  }
  try {
    final int? code = api.processExitCode(process);
    return code == null ? null : code == kStillActive;
  } finally {
    api.closeHandle(process);
  }
}

/// What the notice needs from the system; see [WindowsElevationProbe].
abstract interface class ElevationProbe {
  /// One reading of the foreground window; null when unknown.
  ForegroundElevation? readForeground();

  /// Whether [pid] still runs; null when unknown.
  bool? isRunning(int pid);
}

/// [ElevationProbe] over [ElevationWin32]. Party's own elevation is read
/// once, on the first reading that needs it, and kept: a process's
/// elevation never changes. Any throw reads as unknown.
class WindowsElevationProbe implements ElevationProbe {
  WindowsElevationProbe(this._api);

  /// Null when the Windows libraries could not be opened.
  final ElevationWin32? Function() _api;
  bool? _selfElevated;

  @override
  ForegroundElevation? readForeground() {
    final ElevationWin32? api = _api();
    if (api == null) {
      return null;
    }
    try {
      final bool? self = _selfElevated ??= readSelfElevated(api);
      return readForegroundElevation(api, selfElevated: self);
    } on Object catch (error) {
      debugPrint('Party: elevation check failed: $error');
      return null;
    }
  }

  @override
  bool? isRunning(int pid) {
    final ElevationWin32? api = _api();
    if (api == null) {
      return null;
    }
    try {
      return readProcessRunning(api, pid);
    } on Object catch (error) {
      debugPrint('Party: process check failed: $error');
      return null;
    }
  }
}

final class _FfiElevationWin32 implements ElevationWin32 {
  _FfiElevationWin32._({
    required this.winGetForegroundWindow,
    required this.winGetWindowThreadProcessId,
    required this.winGetCurrentProcessId,
    required this.winGetCurrentProcess,
    required this.winOpenProcess,
    required this.winOpenProcessToken,
    required this.winGetTokenInformation,
    required this.winQueryFullProcessImageName,
    required this.winGetExitCodeProcess,
    required this.winCloseHandle,
  });

  factory _FfiElevationWin32.load() {
    final DynamicLibrary user32 = DynamicLibrary.open('user32.dll');
    final DynamicLibrary kernel32 = DynamicLibrary.open('kernel32.dll');
    final DynamicLibrary advapi32 = DynamicLibrary.open('advapi32.dll');
    return _FfiElevationWin32._(
      winGetForegroundWindow: user32
          .lookupFunction<IntPtr Function(), int Function()>(
            'GetForegroundWindow',
          ),
      winGetWindowThreadProcessId: user32
          .lookupFunction<
            Uint32 Function(IntPtr, Pointer<Uint32>),
            int Function(int, Pointer<Uint32>)
          >('GetWindowThreadProcessId'),
      winGetCurrentProcessId: kernel32
          .lookupFunction<Uint32 Function(), int Function()>(
            'GetCurrentProcessId',
          ),
      winGetCurrentProcess: kernel32
          .lookupFunction<IntPtr Function(), int Function()>(
            'GetCurrentProcess',
          ),
      winOpenProcess: kernel32
          .lookupFunction<
            IntPtr Function(Uint32, Int32, Uint32),
            int Function(int, int, int)
          >('OpenProcess'),
      winOpenProcessToken: advapi32
          .lookupFunction<
            Int32 Function(IntPtr, Uint32, Pointer<IntPtr>),
            int Function(int, int, Pointer<IntPtr>)
          >('OpenProcessToken'),
      winGetTokenInformation: advapi32
          .lookupFunction<
            Int32 Function(
              IntPtr,
              Int32,
              Pointer<Uint32>,
              Uint32,
              Pointer<Uint32>,
            ),
            int Function(int, int, Pointer<Uint32>, int, Pointer<Uint32>)
          >('GetTokenInformation'),
      winQueryFullProcessImageName: kernel32
          .lookupFunction<
            Int32 Function(IntPtr, Uint32, Pointer<Utf16>, Pointer<Uint32>),
            int Function(int, int, Pointer<Utf16>, Pointer<Uint32>)
          >('QueryFullProcessImageNameW'),
      winGetExitCodeProcess: kernel32
          .lookupFunction<
            Int32 Function(IntPtr, Pointer<Uint32>),
            int Function(int, Pointer<Uint32>)
          >('GetExitCodeProcess'),
      winCloseHandle: kernel32
          .lookupFunction<Int32 Function(IntPtr), int Function(int)>(
            'CloseHandle',
          ),
    );
  }

  /// Characters read for an image path; longer paths read as unknown.
  static const int _kPathCapacity = 1024;

  final int Function() winGetForegroundWindow;
  final int Function(int, Pointer<Uint32>) winGetWindowThreadProcessId;
  final int Function() winGetCurrentProcessId;
  final int Function() winGetCurrentProcess;
  final int Function(int, int, int) winOpenProcess;
  final int Function(int, int, Pointer<IntPtr>) winOpenProcessToken;
  final int Function(int, int, Pointer<Uint32>, int, Pointer<Uint32>)
  winGetTokenInformation;
  final int Function(int, int, Pointer<Utf16>, Pointer<Uint32>)
  winQueryFullProcessImageName;
  final int Function(int, Pointer<Uint32>) winGetExitCodeProcess;
  final int Function(int) winCloseHandle;

  @override
  int foregroundWindow() => winGetForegroundWindow();

  @override
  int windowProcessId(int hwnd) {
    final Pointer<Uint32> pid = calloc<Uint32>();
    try {
      if (winGetWindowThreadProcessId(hwnd, pid) == 0) {
        return 0;
      }
      return pid.value;
    } finally {
      calloc.free(pid);
    }
  }

  @override
  int currentProcessId() => winGetCurrentProcessId();

  @override
  int currentProcess() => winGetCurrentProcess();

  @override
  int openProcess(int pid) =>
      winOpenProcess(kProcessQueryLimitedInformation, 0, pid);

  @override
  int openProcessToken(int process) {
    final Pointer<IntPtr> token = calloc<IntPtr>();
    try {
      if (winOpenProcessToken(process, kTokenQuery, token) == 0) {
        return 0;
      }
      return token.value;
    } finally {
      calloc.free(token);
    }
  }

  @override
  bool? tokenIsElevated(int token) {
    // TOKEN_ELEVATION is a single DWORD.
    final Pointer<Uint32> elevation = calloc<Uint32>();
    final Pointer<Uint32> length = calloc<Uint32>();
    try {
      final int ok = winGetTokenInformation(
        token,
        kTokenElevationClass,
        elevation,
        sizeOf<Uint32>(),
        length,
      );
      if (ok == 0) {
        return null;
      }
      return elevation.value != 0;
    } finally {
      calloc
        ..free(elevation)
        ..free(length);
    }
  }

  @override
  String? processImagePath(int process) {
    final Pointer<Utf16> buffer = calloc<Uint16>(_kPathCapacity).cast<Utf16>();
    final Pointer<Uint32> size = calloc<Uint32>()..value = _kPathCapacity;
    try {
      if (winQueryFullProcessImageName(process, 0, buffer, size) == 0) {
        return null;
      }
      return buffer.toDartString(length: size.value);
    } finally {
      calloc
        ..free(buffer)
        ..free(size);
    }
  }

  @override
  int? processExitCode(int process) {
    final Pointer<Uint32> code = calloc<Uint32>();
    try {
      if (winGetExitCodeProcess(process, code) == 0) {
        return null;
      }
      return code.value;
    } finally {
      calloc.free(code);
    }
  }

  @override
  bool closeHandle(int handle) => winCloseHandle(handle) != 0;
}

ElevationWin32? _api;
bool _loadAttempted = false;

/// Whether this process has tried to open the Windows libraries for the
/// elevation check. Tests use it to prove nothing opens off Windows.
@visibleForTesting
bool get debugElevationLibraryLoadAttempted => _loadAttempted;

/// The Windows calls, opened on first use; null off Windows (nothing is
/// opened then) or when the libraries could not be opened.
ElevationWin32? loadWindowsElevationWin32() {
  if (!Platform.isWindows) {
    return null;
  }
  if (_loadAttempted) {
    return _api;
  }
  _loadAttempted = true;
  try {
    _api = _FfiElevationWin32.load();
  } on Object catch (error) {
    debugPrint('Party: elevation check unavailable: $error');
    _api = null;
  }
  return _api;
}

WindowsElevationProbe? _probe;

/// The process-wide Windows probe, so Party's own elevation is read once.
/// Null off Windows.
WindowsElevationProbe? windowsElevationProbe() {
  if (!Platform.isWindows) {
    return null;
  }
  return _probe ??= WindowsElevationProbe(loadWindowsElevationWin32);
}

/// Whether the foreground window runs as administrator while Party does
/// not; null when unknown, and always null off Windows. False for Party's
/// own window and when no window has the foreground.
bool? foregroundIsElevatedAndWeAreNot() =>
    windowsElevationProbe()?.readForeground()?.blocked;

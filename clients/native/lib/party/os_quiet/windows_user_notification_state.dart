import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';

/// `QUERY_USER_NOTIFICATION_STATE` values from shellapi.h.
abstract final class Quns {
  /// A screen saver is running, the machine is locked, or another user is
  /// active.
  static const int notPresent = 1;

  /// A full-screen application is running or presentation settings apply.
  static const int busy = 2;

  /// A full-screen (exclusive mode) Direct3D application is running.
  static const int runningD3dFullScreen = 3;

  /// The user turned on presentation mode.
  static const int presentationMode = 4;

  /// Nothing stops notifications.
  static const int acceptsNotifications = 5;

  /// Windows quiet time (quiet hours, focus assist, do not disturb).
  static const int quietTime = 6;

  /// A Windows Store app is running full screen.
  static const int app = 7;
}

int Function(Pointer<Int32>)? _query;
bool _loadAttempted = false;

/// Whether this process has tried to open shell32 for the notification
/// state. Tests use it to prove the library is never touched off Windows.
@visibleForTesting
bool get debugWindowsQunsLibraryLoadAttempted => _loadAttempted;

int Function(Pointer<Int32>)? _load() {
  if (_loadAttempted) {
    return _query;
  }
  _loadAttempted = true;
  try {
    _query = DynamicLibrary.open('shell32.dll')
        .lookupFunction<
          Int32 Function(Pointer<Int32>),
          int Function(Pointer<Int32>)
        >('SHQueryUserNotificationState');
  } on Object catch (error) {
    debugPrint('Party: Windows notification state unavailable: $error');
    _query = null;
  }
  return _query;
}

/// What Windows says about interrupting the user now, one of [Quns], from
/// `SHQueryUserNotificationState`.
///
/// Null on every platform other than Windows (shell32 is then never opened)
/// and when the call fails.
int? windowsUserNotificationState() {
  if (!Platform.isWindows) {
    return null;
  }
  final int Function(Pointer<Int32>)? query = _load();
  if (query == null) {
    return null;
  }
  final Pointer<Int32> out = calloc<Int32>();
  try {
    // S_OK is 0; any other HRESULT means the value is not usable.
    if (query(out) != 0) {
      return null;
    }
    return out.value;
  } on Object catch (error) {
    debugPrint('Party: reading the Windows notification state failed: $error');
    return null;
  } finally {
    calloc.free(out);
  }
}

import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';

/// Who a process is: the full path of its executable, the file name of that
/// path, and the product name from the executable's version resource (or
/// its file description), when it has one.
typedef ProcessIdentity = ({
  String exePath,
  String exeName,
  String? productName,
});

/// `PROCESS_QUERY_LIMITED_INFORMATION`: enough to read the image path and
/// exit code, and granted for most processes of the same user, including
/// many that refuse fuller access.
const int _kProcessQueryLimitedInformation = 0x1000;

/// `STILL_ACTIVE`: the exit code of a process that has not exited.
const int kStillActive = 259;

/// Capacity, in UTF-16 units, of the buffer for an image path.
const int _kImagePathCapacity = 1024;

/// The file name at the end of a Windows path ("C:\Games\x.exe" gives
/// "x.exe"). Pure, so it is tested on every platform; the binding also uses
/// it to match the shown game against the hidden list.
String exeNameFromPath(String path) {
  final int cut = path.lastIndexOf(RegExp(r'[\\/]'));
  return cut < 0 ? path : path.substring(cut + 1);
}

/// The `VerQueryValueW` sub-block for one string of a version resource, for
/// example `\StringFileInfo\040904b0\ProductName`. Pure, so it is tested on
/// every platform.
@visibleForTesting
String versionStringQuery({
  required int language,
  required int codePage,
  required String name,
}) {
  String hex(int value) => value.toRadixString(16).padLeft(4, '0');
  return '\\StringFileInfo\\${hex(language)}${hex(codePage)}\\$name';
}

/// A version string as read from the resource: trailing NULs and blanks
/// removed; null when nothing is left.
@visibleForTesting
String? cleanVersionString(String raw) {
  final String value = raw.replaceAll('\u0000', '').trim();
  return value.isEmpty ? null : value;
}

final class _KernelApi {
  _KernelApi._({
    required this.openProcess,
    required this.queryFullProcessImageName,
    required this.getExitCodeProcess,
    required this.closeHandle,
  });

  factory _KernelApi.load() {
    final DynamicLibrary kernel32 = DynamicLibrary.open('kernel32.dll');
    return _KernelApi._(
      openProcess: kernel32
          .lookupFunction<
            IntPtr Function(Uint32, Int32, Uint32),
            int Function(int, int, int)
          >('OpenProcess'),
      queryFullProcessImageName: kernel32
          .lookupFunction<
            Int32 Function(IntPtr, Uint32, Pointer<Utf16>, Pointer<Uint32>),
            int Function(int, int, Pointer<Utf16>, Pointer<Uint32>)
          >('QueryFullProcessImageNameW'),
      getExitCodeProcess: kernel32
          .lookupFunction<
            Int32 Function(IntPtr, Pointer<Uint32>),
            int Function(int, Pointer<Uint32>)
          >('GetExitCodeProcess'),
      closeHandle: kernel32
          .lookupFunction<Int32 Function(IntPtr), int Function(int)>(
            'CloseHandle',
          ),
    );
  }

  final int Function(int, int, int) openProcess;
  final int Function(int, int, Pointer<Utf16>, Pointer<Uint32>)
  queryFullProcessImageName;
  final int Function(int, Pointer<Uint32>) getExitCodeProcess;
  final int Function(int) closeHandle;
}

/// version.dll, loaded on its own so a missing library only loses the
/// product name, never the identity.
final class _VersionApi {
  _VersionApi._({
    required this.getFileVersionInfoSize,
    required this.getFileVersionInfo,
    required this.verQueryValue,
  });

  factory _VersionApi.load() {
    final DynamicLibrary version = DynamicLibrary.open('version.dll');
    return _VersionApi._(
      getFileVersionInfoSize: version
          .lookupFunction<
            Uint32 Function(Pointer<Utf16>, Pointer<Uint32>),
            int Function(Pointer<Utf16>, Pointer<Uint32>)
          >('GetFileVersionInfoSizeW'),
      getFileVersionInfo: version
          .lookupFunction<
            Int32 Function(Pointer<Utf16>, Uint32, Uint32, Pointer<Void>),
            int Function(Pointer<Utf16>, int, int, Pointer<Void>)
          >('GetFileVersionInfoW'),
      verQueryValue: version
          .lookupFunction<
            Int32 Function(
              Pointer<Void>,
              Pointer<Utf16>,
              Pointer<Pointer<Void>>,
              Pointer<Uint32>,
            ),
            int Function(
              Pointer<Void>,
              Pointer<Utf16>,
              Pointer<Pointer<Void>>,
              Pointer<Uint32>,
            )
          >('VerQueryValueW'),
    );
  }

  final int Function(Pointer<Utf16>, Pointer<Uint32>) getFileVersionInfoSize;
  final int Function(Pointer<Utf16>, int, int, Pointer<Void>)
  getFileVersionInfo;
  final int Function(
    Pointer<Void>,
    Pointer<Utf16>,
    Pointer<Pointer<Void>>,
    Pointer<Uint32>,
  )
  verQueryValue;
}

_KernelApi? _kernel;
bool _loadAttempted = false;
_VersionApi? _version;
bool _versionLoadAttempted = false;

/// Whether this process has tried to open kernel32 or version.dll for a
/// process identity. Tests use it to prove neither is touched off Windows.
@visibleForTesting
bool get debugProcessIdentityLoadAttempted =>
    _loadAttempted || _versionLoadAttempted;

_KernelApi? _loadKernel() {
  if (_loadAttempted) {
    return _kernel;
  }
  _loadAttempted = true;
  try {
    _kernel = _KernelApi.load();
  } on Object catch (error) {
    debugPrint('Party: process identity unavailable: $error');
    _kernel = null;
  }
  return _kernel;
}

_VersionApi? _loadVersion() {
  if (_versionLoadAttempted) {
    return _version;
  }
  _versionLoadAttempted = true;
  try {
    _version = _VersionApi.load();
  } on Object catch (error) {
    debugPrint('Party: product names unavailable: $error');
    _version = null;
  }
  return _version;
}

/// The image path of an open process handle, or null.
String? _imagePath(_KernelApi api, int handle) {
  final Pointer<Utf16> buffer = calloc<Uint16>(
    _kImagePathCapacity,
  ).cast<Utf16>();
  final Pointer<Uint32> size = calloc<Uint32>();
  try {
    size.value = _kImagePathCapacity;
    if (api.queryFullProcessImageName(handle, 0, buffer, size) == 0) {
      return null;
    }
    final String path = buffer.toDartString(length: size.value);
    return path.isEmpty ? null : path;
  } finally {
    calloc
      ..free(buffer)
      ..free(size);
  }
}

/// Opens [pid] for limited queries, runs [body] with the handle and closes
/// it. Null when the process cannot be opened (closed, access denied,
/// protected by anti-cheat) or [body] throws.
T? _withProcess<T extends Object>(int pid, T? Function(_KernelApi, int) body) {
  if (!Platform.isWindows || pid <= 0) {
    return null;
  }
  final _KernelApi? api = _loadKernel();
  if (api == null) {
    return null;
  }
  int handle = 0;
  try {
    handle = api.openProcess(_kProcessQueryLimitedInformation, 0, pid);
    if (handle == 0) {
      return null;
    }
    return body(api, handle);
  } on Object catch (error) {
    debugPrint('Party: process query failed: $error');
    return null;
  } finally {
    if (handle != 0) {
      api.closeHandle(handle);
    }
  }
}

/// Who process [pid] is, or null off Windows and on any failure (closed,
/// access denied, protected). A missing version resource, common for
/// Windows Store packages, still gives the identity with a null
/// [ProcessIdentity] product name. Never throws.
ProcessIdentity? windowsProcessIdentity(int pid) {
  final String? path = _withProcess<String>(pid, _imagePath);
  if (path == null) {
    return null;
  }
  return (
    exePath: path,
    exeName: exeNameFromPath(path),
    productName: _productName(path),
  );
}

/// Whether process [pid] still runs the executable at [exePath]: it has not
/// exited, and its image path is the same (compared without case), so a
/// new process that reuses the id does not count. False off Windows and on
/// any failure. Never throws.
bool windowsProcessRunning(int pid, String exePath) =>
    _withProcess<bool>(pid, (_KernelApi api, int handle) {
      final Pointer<Uint32> code = calloc<Uint32>();
      try {
        if (api.getExitCodeProcess(handle, code) == 0 ||
            code.value != kStillActive) {
          return false;
        }
        final String? path = _imagePath(api, handle);
        return path != null && path.toLowerCase() == exePath.toLowerCase();
      } finally {
        calloc.free(code);
      }
    }) ??
    false;

/// The ProductName, else the FileDescription, of the first language of the
/// version resource of [path]; null when there is none or anything fails.
String? _productName(String path) {
  final _VersionApi? api = _loadVersion();
  if (api == null) {
    return null;
  }
  final Pointer<Utf16> nativePath = path.toNativeUtf16();
  final Pointer<Uint32> ignored = calloc<Uint32>();
  final Pointer<Pointer<Void>> value = calloc<Pointer<Void>>();
  final Pointer<Uint32> length = calloc<Uint32>();
  Pointer<Uint8> data = nullptr;
  try {
    final int size = api.getFileVersionInfoSize(nativePath, ignored);
    if (size == 0) {
      return null;
    }
    data = calloc<Uint8>(size);
    if (api.getFileVersionInfo(nativePath, 0, size, data.cast<Void>()) == 0) {
      return null;
    }
    final ({int language, int codePage})? translation = _firstTranslation(
      api,
      data.cast<Void>(),
      value,
      length,
    );
    if (translation == null) {
      return null;
    }
    for (final String name in const <String>[
      'ProductName',
      'FileDescription',
    ]) {
      final String? text = _queryString(
        api,
        data.cast<Void>(),
        versionStringQuery(
          language: translation.language,
          codePage: translation.codePage,
          name: name,
        ),
        value,
        length,
      );
      if (text != null) {
        return text;
      }
    }
    return null;
  } on Object catch (error) {
    debugPrint('Party: reading a product name failed: $error');
    return null;
  } finally {
    if (data != nullptr) {
      calloc.free(data);
    }
    calloc
      ..free(nativePath)
      ..free(ignored)
      ..free(value)
      ..free(length);
  }
}

({int language, int codePage})? _firstTranslation(
  _VersionApi api,
  Pointer<Void> data,
  Pointer<Pointer<Void>> value,
  Pointer<Uint32> length,
) {
  final Pointer<Utf16> query = r'\VarFileInfo\Translation'.toNativeUtf16();
  try {
    if (api.verQueryValue(data, query, value, length) == 0 ||
        length.value < 4 ||
        value.value == nullptr) {
      return null;
    }
    final Pointer<Uint16> pair = value.value.cast<Uint16>();
    return (language: pair[0], codePage: pair[1]);
  } finally {
    calloc.free(query);
  }
}

String? _queryString(
  _VersionApi api,
  Pointer<Void> data,
  String subBlock,
  Pointer<Pointer<Void>> value,
  Pointer<Uint32> length,
) {
  final Pointer<Utf16> query = subBlock.toNativeUtf16();
  try {
    if (api.verQueryValue(data, query, value, length) == 0 ||
        length.value == 0 ||
        value.value == nullptr) {
      return null;
    }
    return cleanVersionString(
      value.value.cast<Utf16>().toDartString(length: length.value),
    );
  } finally {
    calloc.free(query);
  }
}

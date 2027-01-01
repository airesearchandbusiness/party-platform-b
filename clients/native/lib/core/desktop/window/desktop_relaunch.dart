import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/talker.dart';

/// Read and removed by `windows/runner/main.cpp`; Dart never sees it.
const String _kRelaunchAfterArg = '--relaunch-after=';

typedef DesktopAppStarter =
    Future<void> Function(String executable, List<String> arguments);

Future<void> _startDetached(String executable, List<String> arguments) =>
    Process.start(executable, arguments, mode: ProcessStartMode.detached);

bool _relaunching = false;

Future<bool> _startDesktopAppInstance({
  required bool isWindows,
  required DesktopAppStarter start,
}) async {
  try {
    if (Platform.isMacOS) {
      final String bundlePath = File(
        Platform.resolvedExecutable,
      ).parent.parent.parent.path;
      await start('/usr/bin/open', <String>['-n', bundlePath]);
    } else {
      await start(Platform.resolvedExecutable, <String>[
        // The runner waits for this process to exit; otherwise the new copy
        // finds the old window, takes Party for running and exits.
        if (isWindows) '$_kRelaunchAfterArg$pid',
      ]);
    }
    return true;
  } on Object catch (error, stackTrace) {
    talker.warning('[Desktop] Failed to relaunch', error, stackTrace);
    return false;
  }
}

Future<void> relaunchDesktopApp({
  required void Function() quit,
  @visibleForTesting bool? isWindows,
  @visibleForTesting DesktopAppStarter start = _startDetached,
}) async {
  if (_relaunching) {
    return;
  }
  _relaunching = true;
  if (!await _startDesktopAppInstance(
    isWindows: isWindows ?? Platform.isWindows,
    start: start,
  )) {
    _relaunching = false;
    return;
  }
  quit();
}

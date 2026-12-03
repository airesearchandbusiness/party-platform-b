import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/presence/windows_idle_time.dart';

void main() {
  group('windowsIdleMillis', () {
    test('subtracts the last input tick from the current tick', () {
      expect(windowsIdleMillis(tickCount64: 10000, lastInputTick: 4000), 6000);
    });

    test('is zero right after input', () {
      expect(windowsIdleMillis(tickCount64: 777, lastInputTick: 777), 0);
    });

    test('ignores the high bits of the 64-bit tick count', () {
      const int high = 3 << 32;
      expect(
        windowsIdleMillis(tickCount64: high + 9000, lastInputTick: 1000),
        8000,
      );
    });

    test('survives the 32-bit wrap of the last input tick', () {
      // Input 1 s before the 32-bit count wrapped; now 2 s after the wrap.
      const int wrap = 1 << 32;
      expect(
        windowsIdleMillis(tickCount64: wrap + 2000, lastInputTick: wrap - 1000),
        3000,
      );
    });
  });

  test('never opens the Windows libraries off Windows, even with a Windows '
      'target override', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);

    expect(windowsIdleDuration(), isNull);
    expect(debugWindowsIdleLibraryLoadAttempted, isFalse);
  }, skip: Platform.isWindows ? 'Only meaningful off Windows' : false);
}

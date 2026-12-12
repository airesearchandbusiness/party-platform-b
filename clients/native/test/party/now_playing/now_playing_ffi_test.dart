@TestOn('!windows')
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/now_playing/now_playing_binding.dart';
import 'package:fluxer_app/party/now_playing/windows_process_identity.dart';
import 'package:fluxer_app/party/os_quiet/foreground_fullscreen.dart';

void main() {
  test('off Windows nothing is read and no Windows library opens', () {
    expect(windowsForegroundFullScreenProcess(), kNoForegroundProcessReading);
    expect(windowsForegroundFullScreenProcess(), (
      fullScreen: false,
      pid: null,
    ));
    expect(windowsProcessIdentity(1234), isNull);
    expect(windowsProcessRunning(1234, r'C:\Games\x.exe'), isFalse);

    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    expect(container.read(nowPlayingProbeProvider), isNull);

    expect(debugProcessIdentityLoadAttempted, isFalse);
    expect(debugForegroundLibraryLoadAttempted, isFalse);
  });

  test('path and version helpers', () {
    expect(
      exeNameFromPath(r'C:\Games\Elden Ring\eldenring.exe'),
      'eldenring.exe',
    );
    expect(exeNameFromPath('C:/x/y.exe'), 'y.exe');
    expect(exeNameFromPath('plain.exe'), 'plain.exe');
    expect(
      versionStringQuery(
        language: 0x0409,
        codePage: 0x04b0,
        name: 'ProductName',
      ),
      r'\StringFileInfo\040904b0\ProductName',
    );
    expect(cleanVersionString('ELDEN RING\u0000'), 'ELDEN RING');
    expect(cleanVersionString(' \u0000 '), isNull);
  });
}

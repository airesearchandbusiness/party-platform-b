import 'dart:ffi';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/build/app_build_environment.dart';
import 'package:fluxer_app/core/desktop/updater/oxygen_updater.dart';

// Party ships with the update feed disabled (see test/party), so the URL
// layout is checked against the upstream feed passed explicitly.
const String _feed = 'https://pkgs.fluxer.com/oxygen';

void main() {
  test('builds channel/platform/arch update urls', () {
    expect(
      oxygenUpdateUrl(
        environment: AppBuildEnvironment.stable,
        abi: Abi.windowsX64,
        baseUrl: _feed,
      ),
      '$_feed/stable/win32/x64',
    );
    expect(
      oxygenUpdateUrl(
        environment: AppBuildEnvironment.beta,
        abi: Abi.macosArm64,
        baseUrl: _feed,
      ),
      '$_feed/beta/darwin/arm64',
    );
    expect(
      oxygenUpdateUrl(
        environment: AppBuildEnvironment.canary,
        abi: Abi.linuxArm64,
        baseUrl: _feed,
      ),
      '$_feed/canary/linux/arm64',
    );
  });

  test('returns null for unsupported abis', () {
    expect(
      oxygenUpdateUrl(
        environment: AppBuildEnvironment.stable,
        abi: Abi.androidArm64,
        baseUrl: _feed,
      ),
      isNull,
    );
  });

  test('maps full packages to their partial download name', () {
    expect(
      oxygenUpdatePartialFileName(
        'com.fluxer.oxygen.canary-2026.11.200-canary.3035-canary-full.nupkg',
      ),
      'com.fluxer.oxygen.canary-2026.11.200-canary.3035-canary-full.partial',
    );
  });

  test('locates the macos partial download', () {
    expect(
      oxygenUpdatePartialPaths(
        operatingSystem: 'macos',
        packageId: 'com.fluxer.oxygen.canary',
        fileName: 'oxygen-1-full.nupkg',
        executablePath: '/Applications/Fluxer.app/Contents/MacOS/Fluxer',
        home: '/Users/me',
      ),
      <String>[
        '/Users/me/Library/Caches/velopack/com.fluxer.oxygen.canary/packages/oxygen-1-full.partial',
      ],
    );
  });

  test('locates the linux partial download', () {
    expect(
      oxygenUpdatePartialPaths(
        operatingSystem: 'linux',
        packageId: 'com.fluxer.oxygen.canary',
        fileName: 'oxygen-1-full.nupkg',
        executablePath: '/tmp/.mount/usr/bin/fluxer',
        home: '/home/me',
      ),
      <String>[
        '/var/tmp/velopack/com.fluxer.oxygen.canary/packages/oxygen-1-full.partial',
      ],
    );
  });

  test('locates the windows partial download beside current', () {
    expect(
      oxygenUpdatePartialPaths(
        operatingSystem: 'windows',
        packageId: 'com.fluxer.oxygen.canary',
        fileName: 'oxygen-1-full.nupkg',
        executablePath: r'C:\Users\me\AppData\Local\Fluxer\current\Fluxer.exe',
        home: null,
      ),
      <String>[
        r'C:\Users\me\AppData\Local\Fluxer\packages\oxygen-1-full.partial',
      ],
    );
  });
}

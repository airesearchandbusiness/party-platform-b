@TestOn('!windows')
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/os_quiet/foreground_fullscreen.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/os_quiet/windows_user_notification_state.dart';

void main() {
  test('off Windows nothing is sampled and no Windows library opens', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(osQuietProbeProvider), isNull);
    container.read(partyOsQuietBindingProvider);
    expect(container.read(partyOsQuietProvider), OsQuietState.none);
    expect(windowsUserNotificationState(), isNull);
    expect(windowsForegroundIsFullScreen(), isFalse);

    expect(debugWindowsQunsLibraryLoadAttempted, isFalse);
    expect(debugForegroundLibraryLoadAttempted, isFalse);
  });
}

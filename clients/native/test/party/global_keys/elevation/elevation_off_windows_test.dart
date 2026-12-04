@TestOn('!windows')
library;

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice.dart';
import 'package:fluxer_app/party/global_keys/elevation/windows_elevation.dart';

void main() {
  test('off Windows nothing is read, no timer runs, no library opens', () {
    fakeAsync((FakeAsync async) {
      final ProviderContainer container = ProviderContainer()
        ..listen<void>(elevatedNoticeWatcherProvider, (_, _) {});

      expect(container.read(elevationProbeProvider), isNull);
      async.elapse(const Duration(minutes: 1));
      expect(async.pendingTimers, isEmpty);
      expect(container.read(elevatedKeysBlockProvider), isNull);

      expect(foregroundIsElevatedAndWeAreNot(), isNull);
      expect(windowsElevationProbe(), isNull);
      expect(loadWindowsElevationWin32(), isNull);
      expect(debugElevationLibraryLoadAttempted, isFalse);
      container.dispose();
    });
  });
}

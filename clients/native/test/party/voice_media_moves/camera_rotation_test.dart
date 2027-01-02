import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/call_room.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // The test default is Android, where a start waits for a system service.
  setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.linux);
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  for (final bool on in <bool>[true, false]) {
    test('turning the phone with the camera ${on ? 'on' : 'off'} '
        '${on ? 'restarts it' : 'does not open it'}', () async {
      final Call call = Call();
      await call.join('a', connection: 'c1');
      final CameraPublication camera = CameraPublication()..muted = !on;
      call.me.camera = camera;
      await call.harness.session.refreshLocalCameraAfterOrientationChange();
      expect(camera.track.restarts, on ? 1 : 0);
    });
  }
}

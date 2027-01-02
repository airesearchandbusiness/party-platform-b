import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/call_room.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // The test default is Android, where a start waits for a system service.
  setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.linux);
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('the camera and the share stop with the session itself', () async {
    final Call call = Call();
    await call.join('a', connection: 'c1');
    await call.harness.session.toggleSelfVideo();
    await call.share();
    expect(call.me.cameraOn, isTrue);
    expect(call.me.sharing, isTrue);

    await call.harness.dispose();
    await pumpEventQueue();
    expect(call.me.cameraOn, isFalse);
    expect(call.me.sharing, isFalse);
  });
}

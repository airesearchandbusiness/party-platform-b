import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/call_room.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // The test default is Android, where a start waits for a system service.
  setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.linux);
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  group('the camera after a move by a moderator', () {
    test('is off, for the others too, and one press turns it on', () async {
      final Call call = Call();
      await call.join('a', connection: 'c1');
      await call.harness.session.toggleSelfVideo();
      await call.settle();
      expect(call.server?.selfVideo, isTrue);

      call.log.clear();
      expect(call.toasts, isEmpty);
      await call.moveTo('b');
      expect(call.toasts, hasLength(1));
      expect(call.toasts.single, contains('your camera was turned off'));
      expect(call.me.cameraOn, isFalse);
      expect(call.log, isNot(contains('camera')));
      expect(call.server?.selfVideo, isFalse);

      await call.harness.session.toggleSelfVideo();
      await call.settle();
      expect(call.me.cameraOn, isTrue);
      expect(call.server?.selfVideo, isTrue);
    });

    test('stays off while the server still says on', () async {
      final Call call = Call();
      await call.join('a', connection: 'c1');
      await call.harness.session.toggleSelfVideo();
      await call.settle();
      call.answers = false;
      await call.moveTo('b');
      call.log.clear();
      final int before = call.sent.length;

      await call.changeRegion();
      call.harness.session.updateViewerStreamKeys(const <String>[]);

      expect(call.log, isNot(contains('camera')));
      expect(call.me.cameraOn, isFalse);
      expect(
        call.sent.skip(before).map((update) => update.selfVideo),
        everyElement(isFalse),
      );

      // The button still says on, so a press on it means off.
      await call.harness.session.toggleSelfVideo();
      expect(call.me.cameraOn, isFalse);
      expect(call.sent.last.selfVideo, isFalse);
    });

    test('is reported off again when the first report was lost', () async {
      final Call call = Call();
      await call.join('a', connection: 'c1');
      await call.harness.session.toggleSelfVideo();
      await call.settle();
      call.answers = false;
      await call.moveTo('b');
      call.answers = true;
      call.harness.session.handleGatewayResumed();
      await call.settle();
      expect(call.server?.selfVideo, isFalse);
    });

    test('with the camera off, a move reports nothing', () async {
      final Call call = Call();
      await call.join('a', connection: 'c1');
      final int before = call.sent.length;
      await call.moveTo('b');
      expect(call.sent.length, before);
      expect(call.toasts, isEmpty);
    });
  });

  test('a camera that opens only after the move is not reported', () async {
    final Call call = Call();
    await call.join('a', connection: 'c1');
    call.beforeCamera = () async {
      call.beforeCamera = null;
      await call.moveTo('b');
    };
    await call.harness.session.toggleSelfVideo();
    await call.settle();
    expect(call.rooms.map((room) => room.me.cameraOn), everyElement(isFalse));
    expect(call.server?.selfVideo, isFalse);
  });
}

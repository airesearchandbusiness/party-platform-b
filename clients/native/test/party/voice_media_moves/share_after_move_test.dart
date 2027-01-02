import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';
import 'package:fluxer_app/features/voice/providers/active_screen_share_source_provider.dart';
import 'package:fluxer_app/features/voice/providers/self_screen_sharing_provider.dart';

import 'support/call_room.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // The test default is Android, where a start waits for a system service.
  setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.linux);
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  group('a share', () {
    test('after switching channel while sharing is shown as on', () async {
      final Call call = Call();
      await call.join('a', connection: 'c1');
      await call.share();
      await call.settle();
      expect(call.server?.selfStream, isTrue);

      await call.join('b', connection: 'c2');
      expect(call.me.sharing, isFalse);
      expect(call.server?.selfStream, isFalse);
      final ScreenShareSource? source = call.harness.container.read(
        activeScreenShareSourceProvider,
      );

      await call.share();
      await call.settle();
      expect(call.me.sharing, isTrue);
      expect(call.server?.selfStream, isTrue);
      expect(source, isNull);
    });

    test('ends for the others when a moderator moves the player', () async {
      final Call call = Call();
      await call.join('a', connection: 'c1');
      await call.share();
      await call.settle();

      await call.moveTo('b');
      expect(call.me.sharing, isFalse);
      expect(call.server?.selfStream, isFalse);

      await call.share();
      await call.settle();
      expect(call.server?.selfStream, isTrue);
    });

    test('that is only shown as on is stopped, never started', () async {
      final Call call = Call();
      await call.join('a', connection: 'c1');
      call.claim(selfStream: true);
      await call.harness.session.toggleSelfStream(
        screenShareNotificationText: 'sharing',
        stopOnly: true,
      );
      await call.settle();
      expect(call.log, isNot(contains('share')));
      expect(call.me.sharing, isFalse);
      expect(call.server?.selfStream, isFalse);
    });

    test('running unknown to the server still offers Stop', () async {
      final Call call = Call();
      await call.join('a', connection: 'c1');
      bool shown() => call.harness.container.read(selfScreenSharingProvider);
      call.harness.container.listen(
        selfScreenSharingProvider,
        (bool? _, bool _) {},
      );
      expect(shown(), isFalse);
      call.answers = false;
      await call.share();
      expect(call.server?.selfStream, isFalse);
      expect(shown(), isTrue);

      await call.harness.session.toggleSelfStream(
        screenShareNotificationText: 'sharing',
        stopOnly: true,
      );
      expect(call.me.sharing, isFalse);
      expect(call.sent.last.selfStream, isFalse);
      expect(shown(), isFalse);
    });

    test('stopped while the gateway is down is reported on resume', () async {
      final Call call = Call();
      await call.join('a', connection: 'c1');
      await call.share();
      await call.settle();
      call.loseGateway();
      await call.harness.session.toggleSelfStream(
        screenShareNotificationText: 'sharing',
        stopOnly: true,
      );
      await call.settle();
      expect(call.me.sharing, isFalse);
      expect(call.server?.selfStream, isTrue);

      final int before = call.sent.length;
      await call.resumeGateway();
      expect(call.sent.skip(before).single.selfStream, isFalse);
      expect(call.server?.selfStream, isFalse);
      expect(call.me.sharing, isFalse);

      await call.resumeGateway();
      expect(call.sent, hasLength(before + 1));
    });

    test('started while the gateway is down is reported on resume', () async {
      final Call call = Call();
      await call.join('a', connection: 'c1');
      call.loseGateway();
      await call.share();
      await call.settle();
      expect(call.me.sharing, isTrue);
      expect(call.server?.selfStream, isFalse);

      call.log.clear();
      final int before = call.sent.length;
      await call.resumeGateway();
      expect(call.sent.skip(before).single.selfStream, isTrue);
      expect(call.server?.selfStream, isTrue);
      expect(call.log, isNot(contains('share')));
    });

    test('the server already showed stays on in a resent mute', () async {
      final Call call = Call();
      await call.join('a', connection: 'c1');
      call.claim(selfStream: true);
      await call.share();
      await call.settle();
      call.loseGateway();
      await call.harness.session.setSelfMute(isMuted: true);
      final int before = call.sent.length;
      await call.resumeGateway();
      expect(call.sent.skip(before), isNotEmpty);
      expect(call.sent.last.selfStream, isTrue);
      expect(call.server?.selfStream, isTrue);
    });

    test('is off in what is sent before the server says so', () async {
      final Call call = Call();
      await call.join('a', connection: 'c1');
      await call.share();
      await call.settle();
      call.answers = false;
      await call.moveTo('b');
      call.harness.session.updateViewerStreamKeys(const <String>[]);
      await call.harness.session.setSelfMute(isMuted: true);
      expect(call.server?.selfStream, isTrue);
      expect(call.sent.last.selfStream, isFalse);
    });
  });
}

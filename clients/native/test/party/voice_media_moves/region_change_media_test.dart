import 'dart:async';
import 'dart:ui' show Locale;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/providers/active_screen_share_source_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_capability_providers.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

import 'support/call_room.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // The test default is Android, where a start waits for a system service.
  setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.linux);
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  group('a region change', () {
    Future<Call> sharingWithCamera({
      List<Override> overrides = const <Override>[],
    }) async {
      final Call call = Call(overrides: overrides);
      await call.join('a', connection: 'c1');
      await call.harness.session.toggleSelfVideo();
      await call.share();
      await call.settle();
      call.log.clear();
      return call;
    }

    String shownError(Call call) => resolveVoiceSessionErrorMessage(
      call.harness.state.errorMessage ?? 'no error',
      lookupFluxerLocalizations(const Locale('en')),
    );

    test('lets the player hear the others before the camera opens', () async {
      final Call call = await sharingWithCamera();
      await call.changeRegion();
      expect(call.log, <String>['hear', 'camera', 'share']);
      expect(call.server?.selfVideo, isTrue);
      expect(call.server?.selfStream, isTrue);
    });

    test('whose camera fails keeps the share and the others', () async {
      final Call call = await sharingWithCamera();
      call.cameraFails = true;
      await call.changeRegion();
      expect(call.log, <String>['hear', 'camera', 'share']);
      expect(call.server?.selfVideo, isFalse);
      expect(call.server?.selfStream, isTrue);
      expect(call.toasts.single, contains('camera could not be restarted'));
    });

    test('ends a share that would need a new consent', () async {
      final Call call = await sharingWithCamera(
        overrides: <Override>[
          screenCaptureConsentReusableProvider.overrideWith((_) => false),
        ],
      );
      await call.changeRegion();
      expect(call.log, <String>['hear', 'camera']);
      expect(call.server?.selfStream, isFalse);
      expect(shownError(call), contains('screen share ended'));
    });

    test('ends a share that only asks the player again', () async {
      final Call call = await sharingWithCamera();
      call.shareAsksFirst = true;
      await call.changeRegion();
      expect(call.log, <String>['hear', 'camera', 'ask']);
      expect(call.me.sharing, isFalse);
      expect(call.server?.selfStream, isFalse);
      expect(shownError(call), contains('screen share ended'));
    });

    test('left while the camera opens leaves nothing running', () async {
      final Call call = await sharingWithCamera();
      final Completer<void> left = Completer<void>();
      call.beforeCamera = () async {
        call.beforeCamera = null;
        left.complete(call.harness.session.leaveVoice());
        await call.settle();
      };
      call.startRegionChange();
      await left.future;
      expect(call.log, contains('camera'));
      expect(call.harness.state.isInVoice, isFalse);
      expect(call.rooms.map((room) => room.me.cameraOn), everyElement(isFalse));
      expect(call.log, isNot(contains('share')));
    });

    test('does not bring back a share stopped while it restarts', () async {
      final Call call = await sharingWithCamera();
      call.beforeCamera = () async {
        call
          ..beforeCamera = null
          ..answers = false;
        await call.harness.session.toggleSelfStream(
          screenShareNotificationText: 'sharing',
          stopOnly: true,
        );
      };
      await call.changeRegion();
      expect(call.me.sharing, isFalse);
      expect(call.sent.last.selfStream, isFalse);
    });

    test('whose share fails says so and keeps the camera', () async {
      final Call call = await sharingWithCamera();
      call.shareFails = true;
      await call.changeRegion();
      expect(call.log, <String>['hear', 'camera', 'share']);
      expect(call.server?.selfVideo, isTrue);
      expect(call.server?.selfStream, isFalse);
      expect(
        call.harness.container.read(activeScreenShareSourceProvider),
        isNull,
      );
      expect(shownError(call), contains('screen share ended'));

      call.shareFails = false;
      await call.share();
      await call.settle();
      expect(call.server?.selfStream, isTrue);
      expect(call.harness.state.errorMessage, isNull);
    });

    test('whose microphone fails still brings the rest back', () async {
      final Call call = await sharingWithCamera();
      call.microphoneFails = true;
      await call.changeRegion();
      expect(call.log, <String>['hear', 'camera', 'share']);
    });

    test('does not bring back a camera turned off meanwhile', () async {
      final Call call = await sharingWithCamera();
      call.answers = false;
      await call.harness.session.toggleSelfVideo();
      await call.share();
      call.log.clear();
      await call.changeRegion();
      expect(call.me.cameraOn, isFalse);
    });
  });
}

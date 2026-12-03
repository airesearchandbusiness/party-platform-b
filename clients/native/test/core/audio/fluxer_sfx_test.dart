import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/app_media_audio_session.dart';
import 'package:fluxer_app/core/audio/chat_attachment/chat_attachment_audio_session.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/audio/fluxer_sfx.dart';
import 'package:fluxer_app/party/cues/self_cue_settings.dart';
import 'package:fluxer_app/party/cues/sfx_suppression.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'fluxer_sfx_test.mocks.dart';

const MethodChannel _androidNotificationsChannel = MethodChannel(
  'fluxer_app/android_notifications',
);

@GenerateMocks(<Type>[AudioPlayer])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockAudioPlayer mockLoopPlayer;
  late MockAudioPlayer mockOneShotPlayer;
  late MockAudioPlayer mockFeedbackPlayer;
  late MockAudioPlayer mockPresencePlayer;
  late FluxerSFX sfx;
  late StreamController<void> oneShotCompleteController;

  setUp(() {
    mockLoopPlayer = MockAudioPlayer();
    mockOneShotPlayer = MockAudioPlayer();
    mockFeedbackPlayer = MockAudioPlayer();
    mockPresencePlayer = MockAudioPlayer();
    oneShotCompleteController = StreamController<void>.broadcast();
    when(
      mockOneShotPlayer.onPlayerComplete,
    ).thenAnswer((_) => oneShotCompleteController.stream);
    sfx = FluxerSFX(
      loopPlayer: mockLoopPlayer,
      oneShotPlayer: mockOneShotPlayer,
      feedbackPlayer: mockFeedbackPlayer,
      presencePlayer: mockPresencePlayer,
    );
  });

  tearDown(() async {
    await oneShotCompleteController.close();
  });

  group('audioContextForSfxClip', () {
    test('message clips use the notification context', () {
      expect(
        audioContextForSfxClip(
          FluxerSfxClip.message,
          ignoreRingerPolicy: false,
          isIncomingRingLoop: false,
        ),
        kNotificationSfxContext,
      );
    });

    test('session feedback clips use media mixable context', () {
      expect(
        audioContextForSfxClip(
          FluxerSfxClip.mute,
          ignoreRingerPolicy: false,
          isIncomingRingLoop: false,
        ),
        kSessionFeedbackSfxContext,
      );
    });

    test('preview playback can ignore ringer policy', () {
      expect(
        audioContextForSfxClip(
          FluxerSfxClip.message,
          ignoreRingerPolicy: true,
          isIncomingRingLoop: false,
        ),
        kSessionFeedbackSfxContext,
      );
    });
  });

  group('android audio attributes', () {
    test('message sounds mix with other media as notifications', () {
      final AudioContextAndroid android = kNotificationSfxContext.android;
      expect(android.usageType, AndroidUsageType.notification);
      expect(android.contentType, AndroidContentType.sonification);
      expect(android.audioFocus, AndroidAudioFocus.none);
    });

    test('only the incoming ring loop plays as a ringtone', () {
      expect(
        kIncomingRingLoopContext.android.usageType,
        AndroidUsageType.notificationRingtone,
      );
      expect(
        kSessionFeedbackSfxContext.android.usageType,
        isNot(AndroidUsageType.notificationRingtone),
      );
    });
  });

  group('shouldRestorePreferredAudioAfterOneShot', () {
    test('only incoming ring restores preferred audio session', () {
      expect(
        shouldRestorePreferredAudioAfterOneShot(kNotificationSfxContext),
        isFalse,
      );
      expect(
        shouldRestorePreferredAudioAfterOneShot(kIncomingRingLoopContext),
        isTrue,
      );
      expect(
        shouldRestorePreferredAudioAfterOneShot(kSessionFeedbackSfxContext),
        isFalse,
      );
    });
  });

  group('playOneShot', () {
    test('uses notification context for message sounds', () async {
      when(mockOneShotPlayer.setAudioContext(any)).thenAnswer((_) async {
        return;
      });
      when(mockOneShotPlayer.setReleaseMode(any)).thenAnswer((_) async {
        return;
      });
      when(mockOneShotPlayer.stop()).thenAnswer((_) async {
        return;
      });
      when(mockOneShotPlayer.setVolume(any)).thenAnswer((_) async {
        return;
      });
      when(mockOneShotPlayer.play(any)).thenAnswer((_) async {
        return;
      });

      await sfx.playOneShot(FluxerSfxClip.message);

      verify(
        mockOneShotPlayer.setAudioContext(kNotificationSfxContext),
      ).called(1);
    });

    test(
      'reapplies notification context for back to back message sounds',
      () async {
        when(mockOneShotPlayer.setAudioContext(any)).thenAnswer((_) async {
          return;
        });
        when(mockOneShotPlayer.setReleaseMode(any)).thenAnswer((_) async {
          return;
        });
        when(mockOneShotPlayer.stop()).thenAnswer((_) async {
          return;
        });
        when(mockOneShotPlayer.setVolume(any)).thenAnswer((_) async {
          return;
        });
        when(mockOneShotPlayer.play(any)).thenAnswer((_) async {
          return;
        });

        await sfx.playOneShot(FluxerSfxClip.message);
        await sfx.playOneShot(FluxerSfxClip.message);

        verify(
          mockOneShotPlayer.setAudioContext(kNotificationSfxContext),
        ).called(2);
      },
    );

    test('uses session feedback context for voice ui sounds', () async {
      when(mockFeedbackPlayer.setAudioContext(any)).thenAnswer((_) async {
        return;
      });
      when(mockFeedbackPlayer.setReleaseMode(any)).thenAnswer((_) async {
        return;
      });
      when(mockFeedbackPlayer.stop()).thenAnswer((_) async {
        return;
      });
      when(mockFeedbackPlayer.setVolume(any)).thenAnswer((_) async {
        return;
      });
      when(mockFeedbackPlayer.play(any)).thenAnswer((_) async {
        return;
      });

      await sfx.playOneShot(FluxerSfxClip.mute);

      verify(
        mockFeedbackPlayer.setAudioContext(kSessionFeedbackSfxContext),
      ).called(1);
    });
  });

  group('startLoop', () {
    test(
      'does not play incoming ring when android ringer is silenced',
      () async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(_androidNotificationsChannel, (
              MethodCall call,
            ) async {
              if (call.method == 'isNotificationSoundSuppressed') {
                return true;
              }
              return null;
            });
        when(mockLoopPlayer.setAudioContext(any)).thenAnswer((_) async {
          return;
        });
        when(mockLoopPlayer.setReleaseMode(any)).thenAnswer((_) async {
          return;
        });
        when(mockLoopPlayer.stop()).thenAnswer((_) async {
          return;
        });
        when(mockLoopPlayer.setVolume(any)).thenAnswer((_) async {
          return;
        });
        when(mockLoopPlayer.play(any)).thenAnswer((_) async {
          return;
        });

        await sfx.startLoop(FluxerSfxClip.incomingRing);

        verifyNever(mockLoopPlayer.play(any));
        debugDefaultTargetPlatformOverride = null;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(_androidNotificationsChannel, null);
      },
    );

    test('uses incoming ring context for the ring loop', () async {
      when(mockLoopPlayer.setAudioContext(any)).thenAnswer((_) async {
        return;
      });
      when(mockLoopPlayer.setReleaseMode(any)).thenAnswer((_) async {
        return;
      });
      when(mockLoopPlayer.stop()).thenAnswer((_) async {
        return;
      });
      when(mockLoopPlayer.setVolume(any)).thenAnswer((_) async {
        return;
      });
      when(mockLoopPlayer.play(any)).thenAnswer((_) async {
        return;
      });

      await sfx.startLoop(FluxerSfxClip.incomingRing);
      await sfx.startLoop(FluxerSfxClip.incomingRing);

      verify(
        mockLoopPlayer.setAudioContext(kIncomingRingLoopContext),
      ).called(1);
      verify(mockLoopPlayer.setReleaseMode(ReleaseMode.loop)).called(1);
      verify(mockLoopPlayer.stop()).called(1);
      verify(mockLoopPlayer.setVolume(any)).called(2);
      verify(mockLoopPlayer.play(any)).called(1);
    });
  });

  group('stopLoop', () {
    test('restores app media context after stopping the ring', () async {
      when(mockLoopPlayer.stop()).thenAnswer((_) async {
        return;
      });
      when(mockLoopPlayer.setAudioContext(any)).thenAnswer((_) async {
        return;
      });
      when(mockOneShotPlayer.setAudioContext(any)).thenAnswer((_) async {
        return;
      });

      await sfx.stopLoop();

      verify(mockLoopPlayer.stop()).called(1);
      verify(
        mockOneShotPlayer.setAudioContext(kAppMediaAudioContext),
      ).called(1);
      verify(mockLoopPlayer.setAudioContext(kAppMediaAudioContext)).called(1);
    });
  });

  group('Android voice call audio route', () {
    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      ChatAttachmentAudioSession.instance.resetForTest();
      for (final MockAudioPlayer player in <MockAudioPlayer>[
        mockOneShotPlayer,
        mockFeedbackPlayer,
        mockPresencePlayer,
        mockLoopPlayer,
      ]) {
        when(player.setAudioContext(any)).thenAnswer((_) async {
          return;
        });
        when(player.setReleaseMode(any)).thenAnswer((_) async {
          return;
        });
        when(player.stop()).thenAnswer((_) async {
          return;
        });
        when(player.setVolume(any)).thenAnswer((_) async {
          return;
        });
        when(player.play(any)).thenAnswer((_) async {
          return;
        });
      }
    });

    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
      ChatAttachmentAudioSession.instance.resetForTest();
    });

    test('sounds during a call leave the audio mode and route alone', () async {
      await ChatAttachmentAudioSession.instance.clearForVoiceCall();

      await sfx.playOneShot(FluxerSfxClip.userJoin);
      await sfx.playOneShot(FluxerSfxClip.message);
      await sfx.startLoop(FluxerSfxClip.incomingRing);
      await sfx.stopLoop();

      verifyNever(mockOneShotPlayer.setAudioContext(any));
      verifyNever(mockPresencePlayer.setAudioContext(any));
      verifyNever(mockLoopPlayer.setAudioContext(any));
      verify(mockOneShotPlayer.play(any)).called(1);
      verify(mockPresencePlayer.play(any)).called(1);
      verify(mockLoopPlayer.play(any)).called(1);
    });

    test('the sound context applies again once the call ends', () async {
      await ChatAttachmentAudioSession.instance.clearForVoiceCall();
      await sfx.playOneShot(FluxerSfxClip.message);
      ChatAttachmentAudioSession.instance.restoreAfterVoiceCall();

      await sfx.playOneShot(FluxerSfxClip.message);

      verify(
        mockOneShotPlayer.setAudioContext(kNotificationSfxContext),
      ).called(1);
    });
  });

  group('iOS voice call audio session', () {
    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      ChatAttachmentAudioSession.instance.resetForTest();
      for (final MockAudioPlayer player in <MockAudioPlayer>[
        mockOneShotPlayer,
        mockFeedbackPlayer,
        mockPresencePlayer,
        mockLoopPlayer,
      ]) {
        when(player.setAudioContext(any)).thenAnswer((_) async {
          return;
        });
        when(player.setReleaseMode(any)).thenAnswer((_) async {
          return;
        });
        when(player.stop()).thenAnswer((_) async {
          return;
        });
        when(player.setVolume(any)).thenAnswer((_) async {
          return;
        });
        when(player.play(any)).thenAnswer((_) async {
          return;
        });
      }
    });

    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
      ChatAttachmentAudioSession.instance.resetForTest();
    });

    test('sounds during a call keep the call audio session category', () async {
      await ChatAttachmentAudioSession.instance.clearForVoiceCall();

      expect(voiceCallOwnsAudioSession(), isTrue);
      await sfx.playOneShot(FluxerSfxClip.userJoin);
      await sfx.playOneShot(FluxerSfxClip.message);
      await sfx.playOneShot(FluxerSfxClip.mute, ignoreRingerPolicy: true);

      for (final MockAudioPlayer player in <MockAudioPlayer>[
        mockOneShotPlayer,
        mockFeedbackPlayer,
        mockPresencePlayer,
      ]) {
        verifyNever(player.setAudioContext(any));
        verify(player.play(any)).called(1);
      }
    });

    test('sound contexts apply again once the call ends', () async {
      await ChatAttachmentAudioSession.instance.clearForVoiceCall();
      await sfx.playOneShot(FluxerSfxClip.message);
      ChatAttachmentAudioSession.instance.restoreAfterVoiceCall();

      expect(voiceCallOwnsAudioSession(), isFalse);
      await sfx.playOneShot(FluxerSfxClip.message);

      verify(
        mockOneShotPlayer.setAudioContext(kNotificationSfxContext),
      ).called(1);
    });
  });

  group('sound lanes', () {
    late MockAudioPlayer notification;
    late MockAudioPlayer feedback;
    late MockAudioPlayer presence;
    late MockAudioPlayer loop;
    late List<String> events;

    MockAudioPlayer stubbed(String name) {
      final MockAudioPlayer player = MockAudioPlayer();
      when(player.setAudioContext(any)).thenAnswer((_) async {});
      when(player.setReleaseMode(any)).thenAnswer((_) async {});
      when(player.stop()).thenAnswer((_) async {
        events.add('$name.stop');
      });
      when(player.setVolume(any)).thenAnswer((_) async {});
      when(player.play(any)).thenAnswer((_) async {
        events.add('$name.play');
      });
      when(
        player.onPlayerComplete,
      ).thenAnswer((_) => const Stream<void>.empty());
      return player;
    }

    setUp(() {
      events = <String>[];
      notification = stubbed('notification');
      feedback = stubbed('feedback');
      presence = stubbed('presence');
      loop = stubbed('loop');
    });

    FluxerSFX lanes({
      bool Function(FluxerSfxClip clip)? suppress,
      double Function(FluxerSfxClip clip)? feedbackVolumeScale,
    }) => FluxerSFX(
      loopPlayer: loop,
      oneShotPlayer: notification,
      feedbackPlayer: feedback,
      presencePlayer: presence,
      suppress: suppress,
      feedbackVolumeScale: feedbackVolumeScale,
    );

    test('a join during a mute cue never stops the feedback player', () async {
      final FluxerSFX sfx = lanes();
      await sfx.playOneShot(FluxerSfxClip.mute);
      events.clear();

      await sfx.playOneShot(FluxerSfxClip.userJoin);
      await sfx.playOneShot(FluxerSfxClip.mention);

      expect(events, <String>[
        'presence.stop',
        'presence.play',
        'notification.stop',
        'notification.play',
      ]);
      verify(feedback.play(any)).called(1);
    });

    test('a mute cue during a join never stops the presence player', () async {
      final FluxerSFX sfx = lanes();
      await sfx.playOneShot(FluxerSfxClip.userJoin);
      events.clear();

      await sfx.playOneShot(FluxerSfxClip.pttActive);

      expect(events, <String>['feedback.stop', 'feedback.play']);
    });

    test('a clip stops what plays on its own lane', () async {
      final FluxerSFX sfx = lanes();
      await sfx.playOneShot(FluxerSfxClip.mute);
      await sfx.playOneShot(FluxerSfxClip.unmute);

      verify(feedback.stop()).called(2);
      verify(feedback.play(any)).called(2);
    });

    test('a suppressed clip never reaches a player', () async {
      final FluxerSFX sfx = lanes(suppress: (_) => true);
      await sfx.playOneShot(FluxerSfxClip.message);
      await sfx.playOneShot(FluxerSfxClip.userJoin);
      await sfx.playOneShot(FluxerSfxClip.mute);

      expect(events, isEmpty);
      for (final MockAudioPlayer player in <MockAudioPlayer>[
        notification,
        feedback,
        presence,
      ]) {
        verifyNever(player.setVolume(any));
        verifyNever(player.setAudioContext(any));
      }
    });

    test('bypassing suppression plays anyway (previews)', () async {
      final FluxerSFX sfx = lanes(suppress: (_) => true);
      await sfx.playOneShot(FluxerSfxClip.message, bypassSuppression: true);
      await sfx.playOneShot(FluxerSfxClip.userJoin, bypassSuppression: true);

      expect(events, contains('notification.play'));
      expect(events, contains('presence.play'));
    });

    test('a throwing policy does not silence sounds', () async {
      final FluxerSFX sfx = lanes(suppress: (_) => throw StateError('boom'));
      await sfx.playOneShot(FluxerSfxClip.mute);
      expect(events, contains('feedback.play'));
    });

    test('own cue volume 50 halves only the feedback lane', () async {
      final FluxerSFX sfx = lanes(feedbackVolumeScale: (_) => 0.5);
      await sfx.playOneShot(FluxerSfxClip.mute);
      await sfx.playOneShot(FluxerSfxClip.userJoin);
      await sfx.playOneShot(FluxerSfxClip.message);

      verify(feedback.setVolume(0.2)).called(1);
      verify(presence.setVolume(0.4)).called(1);
      verify(notification.setVolume(0.4)).called(1);
    });

    test('own cue volume 0 never silences the connection warnings', () async {
      final FluxerSFX sfx = lanes(
        feedbackVolumeScale: (FluxerSfxClip clip) =>
            partySelfCueVolumeScaleFor(clip, percent: 0),
      );
      await sfx.playOneShot(FluxerSfxClip.voiceConnectionLost);
      await sfx.playOneShot(FluxerSfxClip.voiceReconnected);
      await sfx.playOneShot(FluxerSfxClip.mute);

      verify(feedback.setVolume(0.4)).called(2);
      verify(feedback.setVolume(0)).called(1);
    });

    test('a lane created while stopLoop restores audio does not end the '
        'restore early', () async {
      final Completer<void> gate = Completer<void>();
      final List<String> contexts = <String>[];
      when(notification.setAudioContext(any)).thenAnswer((_) async {
        contexts.add('notification');
        await gate.future;
      });
      when(feedback.setAudioContext(any)).thenAnswer((_) async {
        contexts.add('feedback');
      });
      when(loop.setAudioContext(any)).thenAnswer((_) async {
        contexts.add('loop');
      });
      final FluxerSFX sfx = FluxerSFX(
        loopPlayer: loop,
        oneShotPlayer: notification,
        presencePlayer: presence,
        createPlayer: () => feedback,
      );

      final Future<void> stopping = sfx.stopLoop();
      await pumpEventQueue();
      expect(contexts, <String>['notification']);

      await sfx.playOneShot(FluxerSfxClip.mute);
      gate.complete();
      await stopping;

      expect(contexts.last, 'loop');
      verify(loop.setAudioContext(kAppMediaAudioContext)).called(1);
    });

    test(
      'the ring loop still starts when streamer mode mutes sounds',
      () async {
        final FluxerSFX sfx = lanes(
          suppress: (FluxerSfxClip clip) =>
              suppressSfx(clip, streamerDisablesSounds: true),
        );
        expect(await sfx.startLoop(FluxerSfxClip.incomingRing), isTrue);
        verify(loop.play(any)).called(1);
      },
    );

    test('a suppressed loop does not start', () async {
      final FluxerSFX sfx = lanes(suppress: (_) => true);
      expect(await sfx.startLoop(FluxerSfxClip.incomingRing), isFalse);
      verifyNever(loop.play(any));
    });

    test('with two players injected, lane players are created on first '
        'use', () async {
      int created = 0;
      final FluxerSFX sfx = FluxerSFX(
        loopPlayer: loop,
        oneShotPlayer: notification,
        createPlayer: () {
          created++;
          return created == 1 ? feedback : presence;
        },
      );
      await sfx.playOneShot(FluxerSfxClip.message);
      expect(created, 0);

      await sfx.playOneShot(FluxerSfxClip.mute);
      await sfx.playOneShot(FluxerSfxClip.unmute);
      expect(created, 1);
      verify(feedback.play(any)).called(2);

      await sfx.playOneShot(FluxerSfxClip.userLeave);
      expect(created, 2);
      verify(presence.play(any)).called(1);
      verify(notification.play(any)).called(1);
    });

    test('dispose releases the lane players that exist', () async {
      when(loop.dispose()).thenAnswer((_) async {});
      when(notification.dispose()).thenAnswer((_) async {});
      when(feedback.dispose()).thenAnswer((_) async {});
      await lanes().dispose();
      verify(feedback.dispose()).called(1);
      verify(presence.dispose()).called(1);
      verify(notification.dispose()).called(1);
    });
  });

  group('dispose', () {
    test('disposes both players', () async {
      when(mockLoopPlayer.dispose()).thenAnswer((_) async {
        return;
      });
      when(mockOneShotPlayer.dispose()).thenAnswer((_) async {
        return;
      });

      await sfx.dispose();

      verify(mockLoopPlayer.dispose()).called(1);
      verify(mockOneShotPlayer.dispose()).called(1);
    });
  });
}

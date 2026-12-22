import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';

void main() {
  const Set<FluxerSfxClip> notificationClips = <FluxerSfxClip>{
    FluxerSfxClip.message,
    FluxerSfxClip.directMessage,
    FluxerSfxClip.mention,
    FluxerSfxClip.sameChannelMessage,
    FluxerSfxClip.incomingRing,
  };

  const Set<FluxerSfxClip> sessionFeedbackClips = <FluxerSfxClip>{
    FluxerSfxClip.cameraOff,
    FluxerSfxClip.cameraOn,
    FluxerSfxClip.deaf,
    FluxerSfxClip.undeaf,
    FluxerSfxClip.mute,
    FluxerSfxClip.unmute,
    FluxerSfxClip.unmutePending,
    FluxerSfxClip.pttActive,
    FluxerSfxClip.pttInactive,
    FluxerSfxClip.streamStart,
    FluxerSfxClip.streamStop,
    FluxerSfxClip.userJoin,
    FluxerSfxClip.userLeave,
    FluxerSfxClip.userMove,
    FluxerSfxClip.viewerJoin,
    FluxerSfxClip.viewerLeave,
    FluxerSfxClip.voiceDisconnect,
    FluxerSfxClip.voiceConnectionLost,
    FluxerSfxClip.voiceReconnected,
    FluxerSfxClip.quickMessageSent,
    FluxerSfxClip.quickMessageNotSent,
  };

  group('FluxerSfxClip.respectsRinger', () {
    test('every clip is assigned to exactly one policy', () {
      final Set<FluxerSfxClip> allClips = FluxerSfxClip.values.toSet();
      expect(FluxerSfxClip.values, hasLength(26));
      expect(notificationClips.length + sessionFeedbackClips.length, 26);
      expect(notificationClips.union(sessionFeedbackClips), allClips);
      expect(notificationClips.intersection(sessionFeedbackClips), isEmpty);
    });

    test('notification clips respect the ringer', () {
      for (final FluxerSfxClip clip in notificationClips) {
        expect(clip.respectsRinger, isTrue, reason: clip.name);
      }
    });

    test('session feedback clips ignore the ringer', () {
      for (final FluxerSfxClip clip in sessionFeedbackClips) {
        expect(clip.respectsRinger, isFalse, reason: clip.name);
      }
    });
  });

  group('FluxerSfxClip.lane', () {
    const Map<SfxLane, Set<FluxerSfxClip>> lanes =
        <SfxLane, Set<FluxerSfxClip>>{
          SfxLane.feedback: <FluxerSfxClip>{
            FluxerSfxClip.mute,
            FluxerSfxClip.unmute,
            FluxerSfxClip.unmutePending,
            FluxerSfxClip.deaf,
            FluxerSfxClip.undeaf,
            FluxerSfxClip.pttActive,
            FluxerSfxClip.pttInactive,
            FluxerSfxClip.cameraOn,
            FluxerSfxClip.cameraOff,
            FluxerSfxClip.streamStart,
            FluxerSfxClip.streamStop,
            FluxerSfxClip.voiceDisconnect,
            FluxerSfxClip.voiceConnectionLost,
            FluxerSfxClip.voiceReconnected,
            FluxerSfxClip.quickMessageSent,
            FluxerSfxClip.quickMessageNotSent,
          },
          SfxLane.notification: <FluxerSfxClip>{
            FluxerSfxClip.message,
            FluxerSfxClip.directMessage,
            FluxerSfxClip.mention,
            FluxerSfxClip.sameChannelMessage,
          },
          SfxLane.presence: <FluxerSfxClip>{
            FluxerSfxClip.userJoin,
            FluxerSfxClip.userLeave,
            FluxerSfxClip.userMove,
            FluxerSfxClip.viewerJoin,
            FluxerSfxClip.viewerLeave,
          },
          SfxLane.ring: <FluxerSfxClip>{FluxerSfxClip.incomingRing},
        };

    test('the lanes partition every clip', () {
      final List<FluxerSfxClip> listed = <FluxerSfxClip>[
        for (final Set<FluxerSfxClip> clips in lanes.values) ...clips,
      ];
      expect(listed.toSet(), FluxerSfxClip.values.toSet());
      expect(listed, hasLength(FluxerSfxClip.values.length));
      expect(lanes.keys.toSet(), SfxLane.values.toSet());
    });

    test('each clip reports its lane', () {
      lanes.forEach((SfxLane lane, Set<FluxerSfxClip> clips) {
        for (final FluxerSfxClip clip in clips) {
          expect(clip.lane, lane, reason: clip.name);
        }
      });
    });
  });

  test('notification priority ranks mentions and DMs above chatter', () {
    expect(FluxerSfxClip.mention.notificationPriority, 3);
    expect(FluxerSfxClip.directMessage.notificationPriority, 3);
    expect(FluxerSfxClip.message.notificationPriority, 2);
    expect(FluxerSfxClip.sameChannelMessage.notificationPriority, 1);
    for (final FluxerSfxClip clip in FluxerSfxClip.values) {
      if (clip.lane != SfxLane.notification) {
        expect(clip.notificationPriority, 0, reason: clip.name);
      }
    }
  });

  group('assets', () {
    test('every clip points at a file under assets/sounds', () {
      for (final FluxerSfxClip clip in FluxerSfxClip.values) {
        expect(clip.assetKey, startsWith('assets/sounds/'), reason: clip.name);
        expect(File(clip.assetKey).existsSync(), isTrue, reason: clip.name);
      }
    });

    test('direct messages and mentions do not sound like a message', () {
      final List<int> message = File(
        FluxerSfxClip.message.assetKey,
      ).readAsBytesSync();
      final List<int> dm = File(
        FluxerSfxClip.directMessage.assetKey,
      ).readAsBytesSync();
      final List<int> mention = File(
        FluxerSfxClip.mention.assetKey,
      ).readAsBytesSync();
      expect(dm, isNot(equals(message)));
      expect(mention, isNot(equals(message)));
      expect(mention, isNot(equals(dm)));
    });

    test('voice lost and back are distinct clips', () {
      expect(
        File(FluxerSfxClip.voiceConnectionLost.assetKey).readAsBytesSync(),
        isNot(
          equals(
            File(FluxerSfxClip.voiceReconnected.assetKey).readAsBytesSync(),
          ),
        ),
      );
    });
  });
}

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/android/channels.dart';
import 'package:fluxer_app/core/push/notification/sound.dart';
import 'package:fluxer_app/party/push_sounds/party_push_channels.dart';

const String _raw = 'android/app/src/main/res/raw';

const List<String> _upstreamChannelIds = <String>[
  kAndroidPushMessageChannelId,
  kAndroidPushDirectMessageChannelId,
  kAndroidPushForumThreadCreatedChannelId,
  kAndroidPushSilentMessageChannelId,
  kAndroidPushSilentDirectMessageChannelId,
];

const List<String> _partyChannelIds = <String>[
  kPartyPushDirectMessageChannelId,
  kPartyPushMentionChannelId,
];

void main() {
  test('the raw sounds are byte copies of the in-app Party sounds', () {
    final Map<String, String> copies = <String, String>{
      '$_raw/$kPartyPushDirectMessageSoundRaw.mp3':
          'assets/sounds/party-direct-message.mp3',
      '$_raw/$kPartyPushMentionSoundRaw.mp3': 'assets/sounds/party-mention.mp3',
    };
    for (final MapEntry<String, String> copy in copies.entries) {
      final Uint8List raw = File(copy.key).readAsBytesSync();
      expect(raw, isNotEmpty, reason: copy.key);
      expect(
        listEquals(raw, File(copy.value).readAsBytesSync()),
        isTrue,
        reason: '${copy.key} differs from ${copy.value}',
      );
    }
  });

  test('keep.xml keeps the Party sounds and still keeps upstream entries', () {
    final String keep = File('$_raw/keep.xml').readAsStringSync();
    final RegExpMatch? match = RegExp('tools:keep="([^"]*)"').firstMatch(keep);
    expect(match, isNotNull);
    final List<String> kept = match!.group(1)!.split(',');
    expect(
      kept,
      containsAll(<String>[
        '@raw/$kPartyPushDirectMessageSoundRaw',
        '@raw/$kPartyPushMentionSoundRaw',
        '@raw/$kPushNotificationMessageSoundRaw',
        '@raw/$kPushNotificationDirectMessageSoundRaw',
        '@raw/incoming_ring',
        '@drawable/ic_stat_fluxer',
      ]),
    );
  });

  test('Party channel ids are prefixed and never collide with upstream', () {
    for (final String id in _partyChannelIds) {
      expect(id, startsWith('party_'));
      expect(_upstreamChannelIds, isNot(contains(id)));
    }
    expect(_partyChannelIds.toSet(), hasLength(_partyChannelIds.length));
  });

  test('retired ids are only earlier Party ids', () {
    for (final String id in kPartyRetiredPushChannelIds) {
      expect(id, startsWith('party_'));
      expect(_partyChannelIds, isNot(contains(id)));
      expect(_upstreamChannelIds, isNot(contains(id)));
    }
  });
}

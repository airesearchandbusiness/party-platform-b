import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/android/channels.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/party/push_sounds/party_push_android.dart';
import 'package:fluxer_app/party/push_sounds/party_push_channels.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_policy.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_snapshot.dart';

import '../../helpers/test_l10n.dart';

const MethodChannel _channel = MethodChannel(
  'dexterous.com/flutter/local_notifications',
);

const String _me = 'u1';
const Map<String, String> _dm = <String, String>{
  'guild_id': '@me',
  'target_user_id': _me,
};
const Map<String, String> _guild = <String, String>{
  'guild_id': 'g1',
  'target_user_id': _me,
};

const PartyPushCueSnapshot _snapshot = PartyPushCueSnapshot(
  userId: _me,
  partySounds: true,
  mentionSound: true,
  streamerMutesSounds: false,
  username: 'neo',
);

/// One channel as Android's getNotificationChannels reports it.
Map<String, Object?> _reported(
  String id, {
  int importance = 4,
  String? rawSound,
  bool enableVibration = true,
}) => <String, Object?>{
  'id': id,
  'name': id,
  'description': null,
  'groupId': null,
  'showBadge': true,
  'importance': importance,
  'playSound': rawSound != null,
  'sound': rawSound,
  // 0 is AndroidNotificationSoundSource.rawResource, which the plugin does
  // not export.
  'soundSource': rawSound == null ? null : 0,
  'bypassDnd': false,
  'enableVibration': enableVibration,
  'vibrationPattern': null,
  'enableLights': false,
  'ledColor': 0,
  'audioAttributesUsage': 5,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late List<MethodCall> calls;
  late List<Map<String, Object?>> reportedChannels;
  late PlatformException? channelsError;

  setUp(() {
    calls = <MethodCall>[];
    reportedChannels = <Map<String, Object?>>[
      _reported(kAndroidPushMessageChannelId, rawSound: 'message'),
      _reported(kAndroidPushDirectMessageChannelId, rawSound: 'direct_message'),
    ];
    channelsError = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, (MethodCall call) async {
          calls.add(call);
          switch (call.method) {
            case 'initialize':
              return true;
            case 'getNotificationChannels':
              if (channelsError case final PlatformException error) {
                throw error;
              }
              return reportedChannels;
            case 'getNotificationAppLaunchDetails':
              return null;
          }
          return null;
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(_channel, null),
    );
  });

  List<String> createdIds() => <String>[
    for (final MethodCall call in calls)
      if (call.method == 'createNotificationChannel')
        (call.arguments as Map<Object?, Object?>)['id']! as String,
  ];

  group('setUpPartyAndroidPushChannels', () {
    test('creates both Party channels with their sounds', () async {
      await setUpPartyAndroidPushChannels(
        AndroidFlutterLocalNotificationsPlugin(),
        testL10n,
      );
      expect(createdIds(), <String>[
        kPartyPushDirectMessageChannelId,
        kPartyPushMentionChannelId,
      ]);
      final Map<Object?, Object?> dm =
          calls.first.arguments as Map<Object?, Object?>;
      expect(dm['sound'], kPartyPushDirectMessageSoundRaw);
      expect(dm['playSound'], isTrue);
    });

    test('never throws', () async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            _channel,
            (MethodCall call) async => throw PlatformException(code: 'boom'),
          );
      await setUpPartyAndroidPushChannels(
        AndroidFlutterLocalNotificationsPlugin(),
        testL10n,
      );
    });
  });

  group('LocalPushNotifications on Android', () {
    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      AndroidFlutterLocalNotificationsPlugin.registerWith();
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
    });

    test('creates the Party channels after the upstream ones', () async {
      expect(await LocalPushNotifications().ensureInitialized(), isTrue);
      expect(createdIds(), <String>[
        kAndroidPushMessageChannelId,
        kAndroidPushDirectMessageChannelId,
        kAndroidPushForumThreadCreatedChannelId,
        kAndroidPushSilentMessageChannelId,
        kAndroidPushSilentDirectMessageChannelId,
        kPartyPushDirectMessageChannelId,
        kPartyPushMentionChannelId,
      ]);
    });
  });

  group('choosePartyAndroidPushChannel', () {
    Future<PartyPushChannelChoice> choose(
      Map<String, String> payload, {
      String body = 'hey @neo',
      bool soundEnabled = true,
      PartyPushCueSnapshot? snapshot = _snapshot,
      bool withPlugin = true,
    }) => choosePartyAndroidPushChannel(
      android: withPlugin ? AndroidFlutterLocalNotificationsPlugin() : null,
      payload: payload,
      body: body,
      soundEnabled: soundEnabled,
      readSnapshot: (String? userId) async =>
          userId == snapshot?.userId ? snapshot : null,
    );

    test('standard upstream channels give the Party channels', () async {
      expect(await choose(_dm), PartyPushChannelChoice.partyDirectMessage);
      expect(await choose(_guild), PartyPushChannelChoice.partyMention);
    });

    test(
      'a DM channel turned off in Android settings stays upstream',
      () async {
        reportedChannels = <Map<String, Object?>>[
          _reported(kAndroidPushMessageChannelId, rawSound: 'message'),
          _reported(
            kAndroidPushDirectMessageChannelId,
            importance: 0,
            rawSound: 'direct_message',
          ),
        ];
        expect(await choose(_dm), PartyPushChannelChoice.upstream);
        expect(await choose(_guild), PartyPushChannelChoice.partyMention);
      },
    );

    test(
      'a Messages channel set to no sound keeps mentions upstream',
      () async {
        reportedChannels = <Map<String, Object?>>[
          _reported(kAndroidPushMessageChannelId),
          _reported(
            kAndroidPushDirectMessageChannelId,
            rawSound: 'direct_message',
          ),
        ];
        expect(await choose(_guild), PartyPushChannelChoice.upstream);
      },
    );

    test('without a snapshot it never asks Android', () async {
      expect(
        await choose(_dm, snapshot: null),
        PartyPushChannelChoice.upstream,
      );
      expect(calls, isEmpty);
    });

    test('a failing channel read or no plugin gives upstream', () async {
      channelsError = PlatformException(code: 'boom');
      expect(await choose(_dm), PartyPushChannelChoice.upstream);
      channelsError = null;
      expect(
        await choose(_dm, withPlugin: false),
        PartyPushChannelChoice.upstream,
      );
    });

    test('a failing snapshot read gives upstream', () async {
      expect(
        await choosePartyAndroidPushChannel(
          android: AndroidFlutterLocalNotificationsPlugin(),
          payload: _dm,
          body: 'hi',
          soundEnabled: true,
          readSnapshot: (String? userId) => throw StateError('disk'),
        ),
        PartyPushChannelChoice.upstream,
      );
    });
  });
}

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/audio/fluxer_sfx.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_provider.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod/src/framework.dart' show Override;
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/message_realtime_test_helpers.dart';

class _TestNotificationPreferences extends NotificationPreferences {
  @override
  NotificationPreferencesState build() {
    return const NotificationPreferencesState();
  }
}

class _TestSoundPreferences extends SoundPreferences {
  @override
  SoundPreferencesState build() {
    return const SoundPreferencesState();
  }
}

class _RecordingSfx implements FluxerSFX {
  final List<FluxerSfxClip> played = <FluxerSfxClip>[];

  @override
  Future<void> playOneShot(
    FluxerSfxClip clip, {
    double volume = 0.4,
    bool ignoreRingerPolicy = false,
    bool bypassSuppression = false,
  }) async {
    played.add(clip);
  }

  @override
  Future<void> dispose() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

const MethodChannel _androidNotificationsChannel = MethodChannel(
  'fluxer_app/android_notifications',
);

const MessagePersistSnapshot _dmSnapshot = MessagePersistSnapshot(
  mentionsCurrentUser: false,
  isDm: true,
  acknowledgedByGateway: false,
);

ProviderContainer _container(
  _RecordingSfx sfx, {
  required bool foreground,
  String? activeChannelId,
  List<Override> extra = const <Override>[],
}) {
  final FluxerDatabase db = FluxerDatabase.forTesting(
    LazyDatabase(() => throw const CancellationException()),
  );
  final container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(db),
      fluxerSfxProvider.overrideWithValue(sfx),
      activeChannelIdProvider.overrideWithValue(activeChannelId),
      notificationPreferencesProvider.overrideWith(
        _TestNotificationPreferences.new,
      ),
      soundPreferencesProvider.overrideWith(_TestSoundPreferences.new),
      ...extra,
    ],
  );
  addTearDown(container.dispose);
  container.read(appUiForegroundProvider.notifier).setResumed(foreground);
  container.read(currentUserIdProvider.notifier).set('me');
  container.read(fluxerMessageSfxBindingProvider);
  return container;
}

void _mockAndroidSoundSuppressed({required bool suppressed}) {
  debugDefaultTargetPlatformOverride = TargetPlatform.android;
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(_androidNotificationsChannel, (
        MethodCall call,
      ) async {
        if (call.method == 'isNotificationSoundSuppressed') {
          return suppressed;
        }
        return null;
      });
  addTearDown(() {
    debugDefaultTargetPlatformOverride = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_androidNotificationsChannel, null);
  });
}

Future<void> _settle() async {
  await pumpEventQueue();
  await Future<void>.delayed(const Duration(milliseconds: 200));
}

MessageCreateEvent _createEvent(
  String id, {
  String channelId = 'c1',
  List<String> mentionedUserIds = const <String>[],
  String content = 'hello',
}) {
  return MessageCreateEvent(
    message: MessageResponseSchema.fromJson(<String, dynamic>{
      'id': id,
      'channel_id': channelId,
      'author': <String, dynamic>{
        'id': 'other',
        'username': 'user',
        'discriminator': '0001',
        'flags': 0,
      },
      'content': content,
      'timestamp': '2020-01-01T00:00:00.000Z',
      'type': 0,
      'flags': 0,
      'pinned': false,
      'mention_everyone': false,
      'tts': false,
      'mentions': <dynamic>[
        for (final String userId in mentionedUserIds)
          <String, dynamic>{
            'id': userId,
            'username': 'user-$userId',
            'discriminator': '0001',
            'flags': 0,
          },
      ],
      'mention_roles': <dynamic>[],
    }),
  );
}

/// A message whose first read of its channel id throws a drift
/// cancellation, which sends the binding down its best-effort fallback.
class _CancelOnceMessage extends MessageResponseSchema {
  _CancelOnceMessage(MessageResponseSchema m)
    : super(
        id: m.id,
        channelId: m.channelId,
        author: m.author,
        type: m.type,
        flags: m.flags,
        content: m.content,
        timestamp: m.timestamp,
        pinned: m.pinned,
        mentionEveryone: m.mentionEveryone,
        tts: m.tts,
        mentions: m.mentions,
        mentionRoles: m.mentionRoles,
      );

  bool _cancelled = false;

  @override
  String get channelId {
    if (!_cancelled) {
      _cancelled = true;
      throw const CancellationException();
    }
    return super.channelId;
  }
}

MessageCreated _cancelOnceCreated(
  String id, {
  String content = 'hello',
  MessagePersistSnapshot? snapshot,
}) => testMessageCreated(
  MessageCreateEvent(
    message: _CancelOnceMessage(_createEvent(id, content: content).message),
  ),
  snapshot: snapshot,
);

const MessagePersistSnapshot _onlyMentionsSnapshot = MessagePersistSnapshot(
  mentionsCurrentUser: false,
  isDm: false,
  acknowledgedByGateway: false,
  notificationLevel: UserNotificationSettings.onlyMentions,
);

void _highlightWords(ProviderContainer container, List<String> words) =>
    container.read(partySettingProvider(kHighlightWords).notifier).set(words);

/// Pass `activeChannelId: 'elsewhere'` with these: the binding then compares
/// the active channel with the message's, which is where
/// [_CancelOnceMessage] throws.
List<Override> _fallbackOverrides({
  Set<String> blocked = const <String>{},
  String status = 'online',
}) => <Override>[
  blockedUserIdsProvider.overrideWithValue(blocked),
  userSettingsStatusProvider.overrideWithValue(
    UserSettingsResponse.fromJson(<String, Object?>{
      'status': status,
      'theme': 'dark',
      'locale': 'en-US',
      'synced_preferences': '',
      'render_embeds': true,
      'profile_privacy': 0,
      'privacy_setup_version': 0,
      'restricted_guilds': <String>[],
    }),
  ),
];

class _InVoice extends VoiceSession {
  @override
  VoiceSessionState build() =>
      const VoiceSessionState(isConnected: true, channelId: 'squad');
}

void _gameModeOn(ProviderContainer container) =>
    container.read(partySettingProvider(kGameModeManual).notifier).set(true);

/// Game mode is desktop only, so it never turns on under the mobile form
/// factor that [main]'s setUp selects. The Game mode tests still check the
/// sfx gate, so they run as the desktop settings platform; the mobile form
/// factor stays on for the rest of the sound path.
void _asDesktopSettingsPlatform() {
  debugPartySettingsPlatformOverride = PartySettingsPlatform.desktop;
  addTearDown(() => debugPartySettingsPlatformOverride = null);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    debugSetFluxerRuntimeMobileFormFactor(value: true);
    addTearDown(() => debugSetFluxerRuntimeMobileFormFactor(value: null));
  });

  test(
    'message sfx binding survives a database cancellation mid-event',
    () async {
      final FluxerDatabase db = FluxerDatabase.forTesting(
        LazyDatabase(() => throw const CancellationException()),
      );
      final _RecordingSfx sfx = _RecordingSfx();
      final container = ProviderContainer(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(db),
          fluxerSfxProvider.overrideWithValue(sfx),
          activeChannelIdProvider.overrideWithValue(null),
          notificationPreferencesProvider.overrideWith(
            _TestNotificationPreferences.new,
          ),
          soundPreferencesProvider.overrideWith(_TestSoundPreferences.new),
        ],
      );
      addTearDown(container.dispose);
      container.read(appUiForegroundProvider.notifier).setResumed(true);
      container.read(currentUserIdProvider.notifier).set('me');
      container.read(fluxerMessageSfxBindingProvider);

      container
          .read(messageRealtimeBusProvider)
          .emit(testMessageCreated(_createEvent('1')));

      await pumpEventQueue();
      await Future<void>.delayed(const Duration(milliseconds: 200));

      expect(sfx.played, <FluxerSfxClip>[FluxerSfxClip.message]);
    },
  );
  test(
    'foreground message on another channel plays the message sound',
    () async {
      final _RecordingSfx sfx = _RecordingSfx();
      final ProviderContainer container = _container(sfx, foreground: true);

      container
          .read(messageRealtimeBusProvider)
          .emit(testMessageCreated(_createEvent('10')));
      await _settle();

      expect(sfx.played, <FluxerSfxClip>[FluxerSfxClip.message]);
    },
  );

  test('a server message that @mentions me plays the mention sound', () async {
    final _RecordingSfx sfx = _RecordingSfx();
    final ProviderContainer container = _container(sfx, foreground: true);

    container
        .read(messageRealtimeBusProvider)
        .emit(
          testMessageCreated(
            _createEvent('16', mentionedUserIds: const <String>['me']),
          ),
        );
    await _settle();

    expect(sfx.played, <FluxerSfxClip>[FluxerSfxClip.mention]);
  });

  test('an @me in the channel I have open plays the mention sound', () async {
    final _RecordingSfx sfx = _RecordingSfx();
    final ProviderContainer container = _container(
      sfx,
      foreground: true,
      activeChannelId: 'c1',
    );

    container
        .read(messageRealtimeBusProvider)
        .emit(
          testMessageCreated(
            _createEvent('17', mentionedUserIds: const <String>['me']),
          ),
        );
    await _settle();

    expect(sfx.played, <FluxerSfxClip>[FluxerSfxClip.mention]);
  });

  test('backgrounded app plays no message sound', () async {
    final _RecordingSfx sfx = _RecordingSfx();
    final ProviderContainer container = _container(sfx, foreground: false);

    container
        .read(messageRealtimeBusProvider)
        .emit(testMessageCreated(_createEvent('11')));
    await _settle();

    expect(sfx.played, isEmpty);
  });

  test(
    'a direct message delivered during a background push wake is silent',
    () async {
      final _RecordingSfx sfx = _RecordingSfx();
      final ProviderContainer container = _container(sfx, foreground: false);

      container
          .read(messageRealtimeBusProvider)
          .emit(testMessageCreated(_createEvent('12'), snapshot: _dmSnapshot));
      await _settle();

      expect(sfx.played, isEmpty);
    },
  );

  test('a queued sound is dropped when the app is backgrounded', () async {
    final _RecordingSfx sfx = _RecordingSfx();
    final ProviderContainer container = _container(sfx, foreground: true);

    container
        .read(messageRealtimeBusProvider)
        .emit(testMessageCreated(_createEvent('13')));
    await pumpEventQueue();
    container.read(appUiForegroundProvider.notifier).setResumed(false);
    await _settle();

    expect(sfx.played, isEmpty);
  });

  test(
    'android do not disturb or silent ringer mutes the foreground sound',
    () async {
      _mockAndroidSoundSuppressed(suppressed: true);
      final _RecordingSfx sfx = _RecordingSfx();
      final ProviderContainer container = _container(sfx, foreground: true);

      container
          .read(messageRealtimeBusProvider)
          .emit(testMessageCreated(_createEvent('14'), snapshot: _dmSnapshot));
      await _settle();

      expect(sfx.played, isEmpty);
    },
  );

  test('android with sound allowed plays the foreground sound', () async {
    _mockAndroidSoundSuppressed(suppressed: false);
    final _RecordingSfx sfx = _RecordingSfx();
    final ProviderContainer container = _container(sfx, foreground: true);

    container
        .read(messageRealtimeBusProvider)
        .emit(testMessageCreated(_createEvent('15'), snapshot: _dmSnapshot));
    await _settle();

    expect(sfx.played, <FluxerSfxClip>[FluxerSfxClip.directMessage]);
  });

  group('best-effort fallback after a cancellation', () {
    test('plays for an allowed author', () async {
      final _RecordingSfx sfx = _RecordingSfx();
      final ProviderContainer container = _container(
        sfx,
        foreground: true,
        activeChannelId: 'elsewhere',
        extra: _fallbackOverrides(),
      );
      container.read(messageRealtimeBusProvider).emit(_cancelOnceCreated('20'));
      await _settle();
      expect(sfx.played, <FluxerSfxClip>[FluxerSfxClip.message]);
    });

    test('stays silent for a blocked author', () async {
      final _RecordingSfx sfx = _RecordingSfx();
      final ProviderContainer container = _container(
        sfx,
        foreground: true,
        activeChannelId: 'elsewhere',
        extra: _fallbackOverrides(blocked: <String>{'other'}),
      );
      container.read(messageRealtimeBusProvider).emit(_cancelOnceCreated('21'));
      await _settle();
      expect(sfx.played, isEmpty);
    });

    test('stays silent in Do Not Disturb', () async {
      final _RecordingSfx sfx = _RecordingSfx();
      final ProviderContainer container = _container(
        sfx,
        foreground: true,
        activeChannelId: 'elsewhere',
        extra: _fallbackOverrides(status: 'dnd'),
      );
      container.read(messageRealtimeBusProvider).emit(_cancelOnceCreated('22'));
      await _settle();
      expect(sfx.played, isEmpty);
    });

    test('respects Game mode', () async {
      _asDesktopSettingsPlatform();
      final _RecordingSfx sfx = _RecordingSfx();
      final ProviderContainer container = _container(
        sfx,
        foreground: true,
        activeChannelId: 'elsewhere',
        extra: _fallbackOverrides(),
      );
      _gameModeOn(container);
      container.read(messageRealtimeBusProvider).emit(_cancelOnceCreated('23'));
      await _settle();
      expect(sfx.played, isEmpty);
    });
  });

  group('highlight words', () {
    test('in an "Only @mentions" channel a highlight word plays the mention '
        'sound', () async {
      final _RecordingSfx sfx = _RecordingSfx();
      final ProviderContainer container = _container(sfx, foreground: true);
      _highlightWords(container, <String>['tank']);
      container
          .read(messageRealtimeBusProvider)
          .emit(
            testMessageCreated(
              _createEvent('30', content: 'tank?'),
              snapshot: _onlyMentionsSnapshot,
            ),
          );
      await _settle();
      expect(sfx.played, <FluxerSfxClip>[FluxerSfxClip.mention]);
    });

    test('without the word the same channel stays silent', () async {
      final _RecordingSfx sfx = _RecordingSfx();
      final ProviderContainer container = _container(sfx, foreground: true);
      _highlightWords(container, <String>['tank']);
      container
          .read(messageRealtimeBusProvider)
          .emit(
            testMessageCreated(
              _createEvent('31', content: 'tanks?'),
              snapshot: _onlyMentionsSnapshot,
            ),
          );
      await _settle();
      expect(sfx.played, isEmpty);
    });

    test('the fallback after a cancellation plays the mention sound', () async {
      final _RecordingSfx sfx = _RecordingSfx();
      final ProviderContainer container = _container(
        sfx,
        foreground: true,
        activeChannelId: 'elsewhere',
        extra: _fallbackOverrides(),
      );
      _highlightWords(container, <String>['tank']);
      container
          .read(messageRealtimeBusProvider)
          .emit(
            _cancelOnceCreated(
              '32',
              content: 'tank?',
              snapshot: _onlyMentionsSnapshot,
            ),
          );
      await _settle();
      expect(sfx.played, <FluxerSfxClip>[FluxerSfxClip.mention]);
    });
  });

  group('Game mode', () {
    setUp(_asDesktopSettingsPlatform);

    test('a server message plays no sound', () async {
      final _RecordingSfx sfx = _RecordingSfx();
      final ProviderContainer container = _container(sfx, foreground: true);
      _gameModeOn(container);
      container
          .read(messageRealtimeBusProvider)
          .emit(testMessageCreated(_createEvent('30')));
      await _settle();
      expect(sfx.played, isEmpty);
    });

    test('a DM still plays', () async {
      final _RecordingSfx sfx = _RecordingSfx();
      final ProviderContainer container = _container(sfx, foreground: true);
      _gameModeOn(container);
      container
          .read(messageRealtimeBusProvider)
          .emit(testMessageCreated(_createEvent('31'), snapshot: _dmSnapshot));
      await _settle();
      expect(sfx.played, <FluxerSfxClip>[FluxerSfxClip.directMessage]);
    });

    test('a message in my voice channel still plays', () async {
      final _RecordingSfx sfx = _RecordingSfx();
      final ProviderContainer container = _container(
        sfx,
        foreground: true,
        extra: <Override>[voiceSessionProvider.overrideWith(_InVoice.new)],
      );
      _gameModeOn(container);
      container
          .read(messageRealtimeBusProvider)
          .emit(testMessageCreated(_createEvent('32', channelId: 'squad')));
      await _settle();
      expect(sfx.played, <FluxerSfxClip>[FluxerSfxClip.message]);
    });
  });

  test('a saved Game mode switch is ignored on the mobile platform', () async {
    final _RecordingSfx sfx = _RecordingSfx();
    final ProviderContainer container = _container(sfx, foreground: true);
    _gameModeOn(container);
    container
        .read(messageRealtimeBusProvider)
        .emit(testMessageCreated(_createEvent('33')));
    await _settle();
    expect(sfx.played, <FluxerSfxClip>[FluxerSfxClip.message]);
  });
}

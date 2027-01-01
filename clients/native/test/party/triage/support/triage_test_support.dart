import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

/// A voice session the test connects and disconnects by hand.
class FakeVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();

  void connect(String channelId) => state = VoiceSessionState(
    isConnected: true,
    channelId: channelId,
    guildId: 'g1',
  );

  /// The state LiveKit transport recovery sets while the player is still
  /// in [channelId] (voice_session_provider's _resetRecoveryConnectAttempt).
  void recover(String channelId) => state = VoiceSessionState(
    isConnecting: true,
    isReconnecting: true,
    channelId: channelId,
    guildId: 'g1',
  );

  /// The state while the app's recovery connects the replacement room:
  /// isReconnecting is cleared but the call is not back yet
  /// (voice_session_provider's room-created path).
  void recoverConnectingRoom(String channelId) => state = VoiceSessionState(
    isConnecting: true,
    reconnectKind: VoiceReconnectKind.appRecovery,
    channelId: channelId,
    guildId: 'g1',
  );

  void disconnect() => state = const VoiceSessionState();
}

/// A container with an in-memory database, a loaded settings store and a
/// [FakeVoiceSession].
Future<ProviderContainer> startTriageContainer({
  List<Override> overrides = const <Override>[],
}) async {
  final FluxerDatabase db = FluxerDatabase.forTesting(NativeDatabase.memory());
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(db),
      voiceSessionProvider.overrideWith(FakeVoiceSession.new),
      blockedUserIdsProvider.overrideWithValue(const <String>{}),
      ...overrides,
    ],
  );
  addTearDown(() async {
    container.dispose();
    await db.close();
  });
  await container.read(localSettingsStoreProvider).load();
  return container;
}

void setPartySetting<T>(
  ProviderContainer container,
  PartySetting<T> setting,
  T value,
) => container.read(partySettingProvider(setting).notifier).set(value);

FakeVoiceSession fakeVoice(ProviderContainer container) =>
    container.read(voiceSessionProvider.notifier) as FakeVoiceSession;

/// The signed-in user in these tests.
const String kTriageTestUid = 'me';

/// A message created in [channelId] by [authorId], optionally in a DM and
/// mentioning [mentions] by name.
MessageCreated triageMessage(
  String id, {
  String channelId = 'c1',
  String authorId = 'other',
  bool isDm = false,
  List<String> mentions = const <String>[],
  int type = 0,
  String content = 'hello',
}) => MessageCreated(
  event: MessageCreateEvent(
    message: MessageResponseSchema.fromJson(<String, Object?>{
      'id': id,
      'channel_id': channelId,
      'author': <String, Object?>{
        'id': authorId,
        'username': 'user-$authorId',
        'discriminator': '0001',
        'flags': 0,
      },
      'content': content,
      'timestamp': '2020-01-01T00:00:00.000Z',
      'type': type,
      'flags': 0,
      'pinned': false,
      'mention_everyone': false,
      'tts': false,
      'mentions': <Object?>[
        for (final String uid in mentions)
          <String, Object?>{
            'id': uid,
            'username': 'user-$uid',
            'discriminator': '0001',
            'flags': 0,
          },
      ],
      'mention_roles': <Object?>[],
    }),
  ),
  snapshot: MessagePersistSnapshot(
    mentionsCurrentUser: mentions.contains(kTriageTestUid),
    isDm: isDm,
    acknowledgedByGateway: false,
  ),
);

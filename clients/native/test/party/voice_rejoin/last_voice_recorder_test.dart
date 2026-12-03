import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/voice_rejoin/last_voice_channel.dart';
import 'package:fluxer_app/party/voice_rejoin/last_voice_recorder.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_account_user_id.dart';
import 'support/rejoin_fakes.dart';

const int _now = 1700000000000;

void main() {
  late FluxerDatabase db;
  late FakeVoiceSession session;
  late ProviderContainer container;
  late List<LastVoiceChannel?> writes;

  setUp(() async {
    db = openTestDatabase();
    await seedSquadChannel(db);
    session = FakeVoiceSession();
    container = ProviderContainer(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(db),
        currentUserIdProvider.overrideWithValue(kTestAccountUserId),
        voiceSessionProvider.overrideWith(() => session),
        partyRejoinClockProvider.overrideWithValue(() => _now),
      ],
    );
    addTearDown(container.dispose);
    writes = <LastVoiceChannel?>[];
    container
      ..listen<LastVoiceChannelMemory>(
        partyLastVoiceChannelProvider,
        (LastVoiceChannelMemory? _, LastVoiceChannelMemory next) =>
            writes.add(next.record),
      )
      ..listen<void>(partyLastVoiceRecorderProvider, (_, _) {});
  });

  Future<void> settle() async {
    for (int i = 0; i < 5; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  test('is a shell binding', () {
    expect(partyShellBindings, contains(partyLastVoiceRecorderProvider));
  });

  test('writes once when a guild voice channel becomes connected', () async {
    session.sessionState = const VoiceSessionState(
      isConnecting: true,
      guildId: kTestGuildId,
      channelId: kTestChannelId,
    );
    await settle();
    expect(writes, isEmpty);

    session.sessionState = const VoiceSessionState(
      isConnected: true,
      guildId: kTestGuildId,
      channelId: kTestChannelId,
      activeConnectionId: 'conn-1',
    );
    await settle();
    // Unrelated state changes of the same connection write nothing more.
    session.sessionState = const VoiceSessionState(
      isConnected: true,
      guildId: kTestGuildId,
      channelId: kTestChannelId,
      activeConnectionId: 'conn-1',
      voiceServerEndpoint: 'wss://voice.invalid',
    );
    await settle();

    const LastVoiceChannel expected = LastVoiceChannel(
      guildId: kTestGuildId,
      channelId: kTestChannelId,
      channelName: kTestChannelName,
      guildName: kTestGuildName,
      connectedAtMs: _now,
    );
    expect(writes, <LastVoiceChannel?>[expected]);
    expect(
      LastVoiceChannel.fromJson(
        container
            .read(localSettingsStoreProvider)
            .readAccount(kPartyLastVoiceChannelKey, userId: kTestAccountUserId),
      ),
      expected,
    );
  });

  test('a direct call writes nothing', () async {
    session.sessionState = const VoiceSessionState(
      isConnected: true,
      channelId: 'dm-channel',
    );
    await settle();
    session.sessionState = const VoiceSessionState(
      isConnected: true,
      guildId: '',
      channelId: 'dm-channel',
    );
    await settle();
    expect(writes, isEmpty);
    expect(container.read(partyLastVoiceChannelProvider).record, isNull);
  });

  test('a dismissal hides the record until the next connection', () {
    container.read(partyLastVoiceChannelProvider.notifier)
      ..remember(
        const LastVoiceChannel(
          guildId: kTestGuildId,
          channelId: kTestChannelId,
          channelName: kTestChannelName,
          guildName: kTestGuildName,
          connectedAtMs: _now - 10,
        ),
      )
      ..dismiss();
    expect(container.read(partyLastVoiceChannelProvider).dismissedAtMs, _now);
    // Re-read from the store, as after a restart.
    container.invalidate(partyLastVoiceChannelProvider);
    expect(container.read(partyLastVoiceChannelProvider).dismissedAtMs, _now);
  });
}

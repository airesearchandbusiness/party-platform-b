import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_provider.dart';
import 'package:fluxer_app/party/squad_alerts/squad_voice_snapshot_sink.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/core_test_provider_overrides.dart';
import '../../helpers/ready_guilds.dart';
import '../../helpers/test_account_user_id.dart';
import '../support/fake_gateway_connection.dart';
import 'support/squad_alert_fakes.dart';

class _Connection extends FakeGatewayConnection {
  // Closed by the test that makes the connection.
  // ignore: close_sinks
  final StreamController<GatewayEvent> controller =
      StreamController<GatewayEvent>.broadcast();

  @override
  Stream<GatewayEvent> get events => controller.stream;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  test('does nothing without a handler and never throws', () {
    final SquadVoiceSnapshotSink sink = SquadVoiceSnapshotSink();
    expect(() => sink(kGuildId, const <VoiceState>[]), returnsNormally);
    sink.handler = (_, _) => throw StateError('boom');
    expect(() => sink(kGuildId, const <VoiceState>[]), returnsNormally);
  });

  test('the gateway hands a snapshot over before the map changes', () async {
    final _Connection connection = _Connection();
    final ProviderContainer c = ProviderContainer(
      retry: (_, _) => null,
      overrides: coreTestProviderOverrides(
        extra: [gatewayConnectionProvider.overrideWithValue(connection)],
      ),
    );
    addTearDown(() async {
      c.dispose();
      await connection.controller.close();
    });
    Iterable<String> mapped() => c
        .read(voiceStatesMapProvider(kTestAccountUserId))
        .values
        .map((VoiceState s) => s.userId);

    c.read(voiceStatesMapProvider(kTestAccountUserId).notifier).updateBulk(
      <VoiceState>[voiceState(kSam)],
    );
    final List<(String, List<String>, List<String>)> seen =
        <(String, List<String>, List<String>)>[];
    c
        .read(squadVoiceSnapshotSinkProvider)
        .handler = (String guildId, List<VoiceState> states) => seen.add((
      guildId,
      <String>[for (final VoiceState s in states) s.userId],
      mapped().toList(),
    ));
    c.listen(gatewayEventListenerProvider, (_, _) {});

    final GuildCreateData guild = readyGuilds(<Map<String, dynamic>>[
      <String, dynamic>{
        'id': kGuildId,
        'name': 'Night Raid',
        'icon': null,
        'owner_id': 'owner',
        'channels': <Object?>[],
        'roles': <Object?>[],
        'emojis': <Object?>[],
        'stickers': <Object?>[],
        'members': <Object?>[],
        'voice_states': <Object?>[
          <String, dynamic>{
            'user_id': kAda,
            'guild_id': kGuildId,
            'channel_id': kSquadId,
            'connection_id': 'pc',
          },
        ],
      },
    ]).single;
    connection.controller.add(GuildCreateEvent(guild: guild));
    for (int i = 0; i < 100 && seen.isEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    expect(seen, hasLength(1));
    expect(seen.single.$1, kGuildId);
    expect(seen.single.$2, <String>[kAda]);
    expect(seen.single.$3, <String>[kSam], reason: 'the old map');
    expect(mapped(), <String>[kAda]);
    // Let the handler's follow-up work finish before the database closes.
    await Future<void>.delayed(const Duration(milliseconds: 300));
  });
}

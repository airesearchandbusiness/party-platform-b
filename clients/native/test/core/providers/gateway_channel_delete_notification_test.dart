import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/gateway/gateway_event_handler.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_provider.dart';
import 'package:fluxer_app/features/guilds/data/guild_repository.dart';
import 'package:fluxer_dart/export.dart' show FluxerClient;
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_dart/gateway_client/event_parser.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/core_test_provider_overrides.dart';
import '../../helpers/notification_clear_recorder.dart';
import '../../helpers/open_test_database.dart';
import '../../party/support/fake_gateway_connection.dart';

class _Connection extends FakeGatewayConnection {
  // Closed by the test that makes the connection.
  // ignore: close_sinks
  final StreamController<GatewayEvent> controller =
      StreamController<GatewayEvent>.broadcast();

  @override
  Stream<GatewayEvent> get events => controller.stream;
}

void main() {
  test('a deleted channel takes its notification with it', () async {
    final List<String> cleared = recordNotificationClears();
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final _Connection connection = _Connection();
    final ProviderContainer container = ProviderContainer(
      retry: (_, _) => null,
      overrides: coreTestProviderOverrides(
        extra: [gatewayConnectionProvider.overrideWithValue(connection)],
      ),
    );
    addTearDown(() async {
      container.dispose();
      await connection.controller.close();
    });
    container.listen(gatewayEventListenerProvider, (_, _) {});

    connection.controller.add(
      const EventParser().parse('CHANNEL_DELETE', <String, Object?>{
        'guild_id': '1558633981610557440',
        'id': '1558633981610557445',
      }),
    );
    for (int i = 0; i < 100 && cleared.isEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    expect(cleared, <String>['1558633981610557445']);
    // Let the handler's follow-up work finish before the database closes.
    await Future<void>.delayed(const Duration(milliseconds: 300));
  });

  group('a community with a notification', () {
    late List<String> cleared;
    late FluxerDatabase database;
    late GatewayEventHandler handler;

    setUp(() async {
      cleared = recordNotificationClears();
      database = openTestDatabase();
      await database.guildDao.upsertServer(
        ServersCompanion.insert(id: 'g1', name: 'Guild One'),
      );
      await database.channelDao.upsertChannel(
        ChannelsCompanion.insert(id: 'c1', guildId: 'g1', name: 'general'),
      );
      handler = GatewayEventHandler(
        database: database,
        currentUserId: '100',
        isCacheOwnedBy: (String userId) async => true,
      );
    });

    Future<void> settle() =>
        Future<void>.delayed(const Duration(milliseconds: 50));

    test('takes it along when it is removed', () async {
      await handler.handle(
        const EventParser().parse('GUILD_DELETE', <String, Object?>{
          'id': 'g1',
        }),
      );
      await settle();
      expect(cleared, <String>['c1']);
    });

    test('keeps it in an outage', () async {
      await handler.handle(
        const EventParser().parse('GUILD_DELETE', <String, Object?>{
          'id': 'g1',
          'unavailable': true,
        }),
      );
      await settle();
      expect(cleared, isEmpty);
    });

    test('takes it along when it was removed while offline', () async {
      await handler.handle(
        const EventParser().parse('READY', <String, Object?>{
          'session_id': 'session-1',
          'user': <String, Object?>{'id': '100', 'username': 'tester'},
          'guilds': <Object?>[],
        }),
      );
      await settle();
      expect(await database.guildDao.getServerById('g1'), isNull);
      expect(cleared, <String>['c1']);
    });

    test('takes it along when the player leaves it', () async {
      await GuildRepository(
        FluxerClient(Dio()),
        database,
      ).removeGuildLocally('g1');
      await settle();
      expect(cleared, <String>['c1']);
    });
  });
}

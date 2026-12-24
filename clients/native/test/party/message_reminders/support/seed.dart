import 'package:drift/drift.dart' show Value;
import 'package:fluxer_app/core/database/fluxer_database.dart';

/// The server channel #raid-plans of Night Raiders, which test reminders are in.
Future<void> seedChannel(FluxerDatabase database) async {
  await database.guildDao.upsertServer(
    ServersCompanion.insert(
      id: '700',
      name: 'Night Raiders',
      ownerId: const Value<String>('1'),
    ),
  );
  await database.channelDao.upsertChannel(
    ChannelsCompanion.insert(
      id: '500',
      guildId: '700',
      name: 'raid-plans',
      type: const Value<int>(0),
    ),
  );
}

/// The chat 600 with a person whose name is known, or not.
Future<void> seedDm(FluxerDatabase database, {String? name}) =>
    database.dmChannelDao.upsertDmChannels(<DmChannelsCompanion>[
      DmChannelsCompanion.insert(
        id: '600',
        recipientId: '42',
        type: const Value<int>(1),
        name: Value<String?>(name),
      ),
    ]);

Future<void> seedMessage(FluxerDatabase database, String id) =>
    database.messageDao.upsertMessage(
      MessagesCompanion.insert(
        id: id,
        channelId: '500',
        authorId: '42',
        content: 'message $id',
        timestamp: DateTime.utc(2026, 7, 15),
      ),
    );

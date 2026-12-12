import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/party/now_playing/now_playing_record.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_dart/export.dart' show CustomStatusResponse;

import '../../helpers/open_test_database.dart';

final DateTime _expires = DateTime.utc(2026, 12, 12, 23);

NowPlayingRecord _record({CustomStatusResponse? saved}) => NowPlayingRecord(
  userId: 'u1',
  ownedText: 'Playing ELDEN RING',
  expiresAt: _expires,
  savedPrevious: saved,
);

void main() {
  test('the setting is a Party setting with a null default', () {
    expect(kNowPlayingRecord.name, 'party_now_playing_record');
    expect(kNowPlayingRecord.defaultValue, isNull);
  });

  test('round trip with and without a saved status', () {
    for (final NowPlayingRecord record in <NowPlayingRecord>[
      _record(),
      _record(
        saved: CustomStatusResponse(
          text: 'raid at 9',
          emojiId: '123',
          emojiName: 'raid',
          expiresAt: DateTime.utc(2026, 12, 13),
          emojiAnimated: false,
        ),
      ),
    ]) {
      final NowPlayingRecord? decoded = kNowPlayingRecord.decode(
        kNowPlayingRecord.encode(record),
      );
      expect(decoded, record);
    }
  });

  test('an emoji-only saved status survives', () {
    final NowPlayingRecord record = _record(
      saved: const CustomStatusResponse(emojiName: '🎮', emojiAnimated: false),
    );
    final NowPlayingRecord decoded = kNowPlayingRecord.decode(
      kNowPlayingRecord.encode(record),
    )!;
    expect(decoded.savedPrevious!.emojiName, '🎮');
    expect(decoded.savedPrevious!.text, isNull);
    expect(decoded.savedPrevious!.expiresAt, isNull);
  });

  test('malformed rows and wrong types read as null', () {
    final Map<String, Object?> good =
        kNowPlayingRecord.encode(_record())! as Map<String, Object?>;
    for (final Object? json in <Object?>[
      null,
      'text',
      42,
      <Object?>[],
      <String, Object?>{},
      <String, Object?>{...good, 'userId': 7},
      <String, Object?>{...good, 'userId': ''},
      <String, Object?>{...good, 'ownedText': null},
      <String, Object?>{...good, 'ownedText': ''},
      <String, Object?>{...good, 'expiresAt': 'tomorrow'},
      <String, Object?>{...good, 'expiresAt': 123},
      <String, Object?>{...good, 'savedPrevious': 'x'},
      <String, Object?>{
        ...good,
        'savedPrevious': <String, Object?>{'text': 5},
      },
      <String, Object?>{
        ...good,
        'savedPrevious': <String, Object?>{'emoji_id': false},
      },
      <String, Object?>{
        ...good,
        'savedPrevious': <String, Object?>{'expires_at': 'soon'},
      },
    ]) {
      expect(kNowPlayingRecord.decode(json), isNull, reason: '$json');
    }
  });

  test('persists through the local settings store', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: [fluxerDatabaseProvider.overrideWithValue(openTestDatabase())],
    );
    addTearDown(container.dispose);
    container
        .read(partySettingProvider(kNowPlayingRecord).notifier)
        .set(_record());
    await container.read(localSettingsStoreProvider).flush();
    expect(
      kNowPlayingRecord.readFrom(container.read(localSettingsStoreProvider)),
      _record(),
    );
  });
}

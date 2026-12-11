import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_snapshot.dart';

const PartyPushCueSnapshot _base = PartyPushCueSnapshot(
  userId: 'u1',
  partySounds: true,
  mentionSound: true,
  streamerMutesSounds: false,
  username: 'neo',
  globalName: 'Thomas',
  guildNicknames: <String, String>{'g1': 'Chosen'},
);

PartyPushCueSnapshot _copy({
  String? userId,
  bool? partySounds,
  bool? mentionSound,
  bool? streamerMutesSounds,
  String? username,
  String? globalName,
  Map<String, String>? guildNicknames,
}) => PartyPushCueSnapshot(
  userId: userId ?? _base.userId,
  partySounds: partySounds ?? _base.partySounds,
  mentionSound: mentionSound ?? _base.mentionSound,
  streamerMutesSounds: streamerMutesSounds ?? _base.streamerMutesSounds,
  username: username ?? _base.username,
  globalName: globalName ?? _base.globalName,
  guildNicknames: guildNicknames ?? _base.guildNicknames,
);

void main() {
  group('PartyPushCueSnapshot JSON', () {
    PartyPushCueSnapshot? decode(PartyPushCueSnapshot s) =>
        PartyPushCueSnapshot.fromJson(
          account: jsonDecode(jsonEncode(s.accountToJson())),
          device: jsonDecode(jsonEncode(s.deviceToJson())),
        );

    test('round-trips, with and without a global name', () {
      expect(decode(_base), _base);
      const PartyPushCueSnapshot bare = PartyPushCueSnapshot(
        userId: 'u2',
        partySounds: false,
        mentionSound: false,
        streamerMutesSounds: true,
        username: 'x',
      );
      expect(decode(bare), bare);
      expect(
        decodePartyPushCueSnapshot(
          account: jsonEncode(_base.accountToJson()),
          device: jsonEncode(_base.deviceToJson()),
        ),
        _base,
      );
    });

    test('device-wide choices live only in the device part', () {
      expect(_base.deviceToJson().keys, <String>[
        'party_sounds',
        'streamer_mutes_sounds',
      ]);
      expect(_base.accountToJson().keys, <String>[
        'user_id',
        'mention_sound',
        'username',
        'global_name',
        'guild_nicknames',
      ]);
    });

    test('a missing or ill-typed field reads as null', () {
      for (final String key in _base.accountToJson().keys) {
        final Map<String, Object?> missing = _base.accountToJson()..remove(key);
        expect(
          PartyPushCueSnapshot.fromJson(
            account: missing,
            device: _base.deviceToJson(),
          ),
          isNull,
          reason: key,
        );
        final Map<String, Object?> wrong = _base.accountToJson()..[key] = 42;
        expect(
          PartyPushCueSnapshot.fromJson(
            account: wrong,
            device: _base.deviceToJson(),
          ),
          isNull,
          reason: key,
        );
      }
      for (final String key in _base.deviceToJson().keys) {
        final Map<String, Object?> missing = _base.deviceToJson()..remove(key);
        expect(
          PartyPushCueSnapshot.fromJson(
            account: _base.accountToJson(),
            device: missing,
          ),
          isNull,
          reason: key,
        );
        final Map<String, Object?> wrong = _base.deviceToJson()..[key] = 42;
        expect(
          PartyPushCueSnapshot.fromJson(
            account: _base.accountToJson(),
            device: wrong,
          ),
          isNull,
          reason: key,
        );
      }
      final Map<String, Object?> badNick = _base.accountToJson()
        ..['guild_nicknames'] = <String, Object?>{'g1': 7};
      expect(
        PartyPushCueSnapshot.fromJson(
          account: badNick,
          device: _base.deviceToJson(),
        ),
        isNull,
      );
      expect(
        PartyPushCueSnapshot.fromJson(
          account: <Object?>[],
          device: _base.deviceToJson(),
        ),
        isNull,
      );
      expect(
        PartyPushCueSnapshot.fromJson(
          account: _base.accountToJson(),
          device: null,
        ),
        isNull,
      );
      expect(
        PartyPushCueSnapshot.fromJson(
          account: null,
          device: _base.deviceToJson(),
        ),
        isNull,
      );
    });

    test('corrupt JSON and a wrong type decode as null', () {
      final String device = jsonEncode(_base.deviceToJson());
      final String account = jsonEncode(_base.accountToJson());
      for (final String? raw in <String?>[
        '{not json',
        '"text"',
        '[1, 2]',
        '',
        null,
      ]) {
        expect(
          decodePartyPushCueSnapshot(account: raw, device: device),
          isNull,
          reason: '$raw',
        );
        expect(
          decodePartyPushCueSnapshot(account: account, device: raw),
          isNull,
          reason: '$raw',
        );
      }
    });

    test('equality covers every field', () {
      expect(_copy(), _base);
      expect(_copy().hashCode, _base.hashCode);
      expect(_copy(userId: 'u2'), isNot(_base));
      expect(_copy(partySounds: false), isNot(_base));
      expect(_copy(mentionSound: false), isNot(_base));
      expect(_copy(streamerMutesSounds: true), isNot(_base));
      expect(_copy(username: 'trinity'), isNot(_base));
      expect(_copy(globalName: 'Anderson'), isNot(_base));
      expect(
        _copy(guildNicknames: const <String, String>{'g1': 'One'}),
        isNot(_base),
      );
    });
  });

  group('read and write', () {
    test(
      'write stores the account and device parts; read joins them',
      () async {
        final Map<String, String> store = <String, String>{};
        await writePartyPushCueSnapshot(
          _base,
          writeString: (String key, String value) async => store[key] = value,
        );
        expect(
          store.keys,
          unorderedEquals(<String>[
            'party_push_cue.u1',
            kPartyPushCueDeviceKey,
          ]),
        );
        expect(
          await readPartyPushCueSnapshot(
            'u1',
            readString: (String key) async => store[key],
          ),
          _base,
        );
      },
    );

    test('another account reads the device part as it is now', () async {
      final Map<String, String> store = <String, String>{};
      Future<void> write(String key, String value) async => store[key] = value;
      final PartyPushCueSnapshot other = _copy(userId: 'u2', username: 'smith');
      await writePartyPushCueSnapshot(other, writeString: write);
      await writePartyPushCueSnapshot(
        _copy(partySounds: false, streamerMutesSounds: true),
        writeString: write,
      );
      final PartyPushCueSnapshot? read = await readPartyPushCueSnapshot(
        'u2',
        readString: (String key) async => store[key],
      );
      expect(read?.username, 'smith');
      expect(read?.streamerMutesSounds, isTrue);
      expect(read?.partySounds, isFalse);
    });

    test(
      'a null or empty account reads as null without touching storage',
      () async {
        Future<String?> fail(String key) => throw StateError('read $key');
        expect(await readPartyPushCueSnapshot(null, readString: fail), isNull);
        expect(await readPartyPushCueSnapshot('', readString: fail), isNull);
      },
    );

    test(
      'corrupt data, a storage error or another account reads as null',
      () async {
        expect(
          await readPartyPushCueSnapshot(
            'u1',
            readString: (String key) async => key == kPartyPushCueDeviceKey
                ? jsonEncode(_base.deviceToJson())
                : '{"user_id": 1',
          ),
          isNull,
        );
        expect(
          await readPartyPushCueSnapshot(
            'u1',
            readString: (String key) async => key == kPartyPushCueDeviceKey
                ? jsonEncode(_base.deviceToJson())
                : '{"user_id": "u1"}',
          ),
          isNull,
        );
        expect(
          await readPartyPushCueSnapshot(
            'u1',
            readString: (String key) => throw StateError('disk'),
          ),
          isNull,
        );
        expect(
          await readPartyPushCueSnapshot(
            'u2',
            readString: (String key) async => key == kPartyPushCueDeviceKey
                ? jsonEncode(_base.deviceToJson())
                : jsonEncode(_base.accountToJson()),
          ),
          isNull,
        );
      },
    );

    test('the default storage never throws, even with no platform', () async {
      expect(await readPartyPushCueSnapshot('u1'), isNull);
      await writePartyPushCueSnapshot(_base);
    });

    test('a write error is swallowed', () async {
      await writePartyPushCueSnapshot(
        _base,
        writeString: (String key, String value) => throw StateError('disk'),
      );
    });
  });

  group('PartyPushCueSnapshotMirror', () {
    late List<PartyPushCueSnapshot> writes;
    late PartyPushCueSnapshotMirror mirror;

    setUp(() {
      writes = <PartyPushCueSnapshot>[];
      mirror = PartyPushCueSnapshotMirror((PartyPushCueSnapshot s) async {
        writes.add(s);
      });
    });

    test('writes nothing for null or an empty account', () {
      mirror
        ..sync(null)
        ..sync(_copy(userId: ''));
      expect(writes, isEmpty);
    });

    test('writes once for an unchanged snapshot', () {
      mirror
        ..sync(_base)
        ..sync(_copy());
      expect(writes, <PartyPushCueSnapshot>[_base]);
    });

    test('writes again for each field change', () {
      final List<PartyPushCueSnapshot> changes = <PartyPushCueSnapshot>[
        _copy(partySounds: false),
        _copy(partySounds: false, mentionSound: false),
        _copy(
          partySounds: false,
          mentionSound: false,
          streamerMutesSounds: true,
        ),
        _copy(username: 'trinity'),
        _copy(username: 'trinity', globalName: 'Anderson'),
        _copy(guildNicknames: const <String, String>{}),
      ];
      mirror.sync(_base);
      changes.forEach(mirror.sync);
      expect(writes, <PartyPushCueSnapshot>[_base, ...changes]);
    });

    test('writes on an account switch', () {
      mirror
        ..sync(_base)
        ..sync(_copy(userId: 'u2'));
      expect(writes.map((PartyPushCueSnapshot s) => s.userId), <String>[
        'u1',
        'u2',
      ]);
    });
  });
}

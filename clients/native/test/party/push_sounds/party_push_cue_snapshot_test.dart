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
    test('round-trips, with and without a global name', () {
      expect(PartyPushCueSnapshot.fromJson(_base.toJson()), _base);
      const PartyPushCueSnapshot bare = PartyPushCueSnapshot(
        userId: 'u2',
        partySounds: false,
        mentionSound: false,
        streamerMutesSounds: true,
        username: 'x',
      );
      expect(
        PartyPushCueSnapshot.fromJson(jsonDecode(jsonEncode(bare.toJson()))),
        bare,
      );
      expect(decodePartyPushCueSnapshot(jsonEncode(_base.toJson())), _base);
    });

    test('a missing or ill-typed field reads as null', () {
      for (final String key in _base.toJson().keys) {
        final Map<String, Object?> missing = _base.toJson()..remove(key);
        expect(PartyPushCueSnapshot.fromJson(missing), isNull, reason: key);
        final Map<String, Object?> wrong = _base.toJson()..[key] = 42;
        expect(PartyPushCueSnapshot.fromJson(wrong), isNull, reason: key);
      }
      final Map<String, Object?> badNick = _base.toJson()
        ..['guild_nicknames'] = <String, Object?>{'g1': 7};
      expect(PartyPushCueSnapshot.fromJson(badNick), isNull);
      expect(PartyPushCueSnapshot.fromJson(<Object?>[]), isNull);
      expect(PartyPushCueSnapshot.fromJson(null), isNull);
    });

    test('corrupt JSON and a wrong type decode as null', () {
      expect(decodePartyPushCueSnapshot('{not json'), isNull);
      expect(decodePartyPushCueSnapshot('"text"'), isNull);
      expect(decodePartyPushCueSnapshot('[1, 2]'), isNull);
      expect(decodePartyPushCueSnapshot(''), isNull);
      expect(decodePartyPushCueSnapshot(null), isNull);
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
    test('write stores JSON under the account key; read decodes it', () async {
      final Map<String, String> store = <String, String>{};
      await writePartyPushCueSnapshot(
        _base,
        writeString: (String key, String value) async => store[key] = value,
      );
      expect(store.keys, <String>['party_push_cue.u1']);
      expect(
        await readPartyPushCueSnapshot(
          'u1',
          readString: (String key) async => store[key],
        ),
        _base,
      );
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
            readString: (String key) async => '{"user_id": 1',
          ),
          isNull,
        );
        expect(
          await readPartyPushCueSnapshot(
            'u1',
            readString: (String key) async => '{"user_id": "u1"}',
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
            readString: (String key) async => jsonEncode(_base.toJson()),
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

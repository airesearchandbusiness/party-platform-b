import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/settings_backup/backup_catalogue.dart';
import 'package:fluxer_app/party/settings_backup/backup_document.dart';

import 'support/backup_test_support.dart';

Uint8List _json(Object? json) => utf8.encode(jsonEncode(json));

Map<String, Object?> _root({
  Object? format = kPartyBackupFormat,
  Object? version = 1,
  Object? settings = const <String, Object?>{},
  Object? savedAt = '2026-12-22',
}) => <String, Object?>{
  'format': format,
  'version': version,
  'saved_at': savedAt,
  'settings': settings,
};

void main() {
  test('writes readable JSON with a date and a trailing newline', () {
    final FakeBackupItem on = FakeBackupItem('party_a', value: true);
    final FakeBackupItem off = FakeBackupItem('party_b');
    final Uint8List bytes = encodePartyBackup(
      groups: <PartyBackupGroup>[
        backupGroup('party-one', <PartyBackupItem>[on, off]),
      ],
      currentJson: (PartyBackupItem item) => (item as FakeBackupItem).value,
      now: kBackupTestNow,
    );
    expect(utf8.decode(bytes), '''
{
  "format": "party-settings",
  "version": 1,
  "saved_at": "2026-12-22",
  "settings": {
    "party-one": {
      "party_a": true,
      "party_b": false
    }
  }
}
''');
    final PartyBackupDocument document = parsedOf(bytes);
    expect(document.savedOn, DateTime(2026, 12, 22));
    expect(document.settings, <String, Object?>{
      'party_a': true,
      'party_b': false,
    });
  });

  test('leaves out a damaged current value and an empty section', () {
    final Uint8List bytes = encodePartyBackup(
      groups: <PartyBackupGroup>[
        backupGroup('party-one', <PartyBackupItem>[FakeBackupItem('party_a')]),
      ],
      currentJson: (_) => 'not a bool',
      now: kBackupTestNow,
    );
    expect(parsedOf(bytes).settings, isEmpty);
    expect(utf8.decode(bytes), isNot(contains('party-one')));
  });

  test('the file name carries the day', () {
    expect(
      partyBackupFileName(DateTime(2026, 1, 5)),
      'party-settings-2026-01-05.json',
    );
  });

  test('reads a file with a byte order mark', () {
    final Uint8List bytes = Uint8List.fromList(<int>[
      0xEF,
      0xBB,
      0xBF,
      ...backupFile(<String, Object?>{'party_a': true}),
    ]);
    expect(parsedOf(bytes).settings, <String, Object?>{'party_a': true});
  });

  test('turns down what is not a settings file, without throwing', () {
    final String good = utf8.decode(
      backupFile(<String, Object?>{'party_a': true}),
    );
    final Map<String, Uint8List> files = <String, Uint8List>{
      'empty': Uint8List(0),
      'byte order mark only': Uint8List.fromList(<int>[0xEF, 0xBB, 0xBF]),
      'UTF-16': Uint8List.fromList(<int>[
        0xFF,
        0xFE,
        for (final int unit in good.codeUnits) ...<int>[unit, 0],
      ]),
      'UTF-16 without a mark': Uint8List.fromList(<int>[
        for (final int unit in good.codeUnits) ...<int>[unit, 0],
      ]),
      'bad UTF-8': Uint8List.fromList(<int>[...utf8.encode(good), 0xC3]),
      'truncated': utf8.encode(good.substring(0, good.length - 3)),
      'number': _json(5),
      'null': _json(null),
      'list': _json(<Object?>[_root()]),
      'no format': _json(<String, Object?>{'version': 1, 'settings': {}}),
      'other format': _json(_root(format: 'other')),
      'format of another type': _json(_root(format: 1)),
      'version 0': _json(_root(version: 0)),
      'negative version': _json(_root(version: -1)),
      'text version': _json(_root(version: '1')),
      'version 1.0': utf8.encode(
        good.replaceFirst('"version":1', '"version":1.0'),
      ),
      'version 1.5': _json(_root(version: 1.5)),
      'no version': _json(_root(version: null)),
      'huge version': utf8.encode(
        good.replaceFirst('"version":1', '"version":1e400'),
      ),
      'no settings': _json(_root(settings: null)),
      'settings as a list': _json(_root(settings: <Object?>[])),
      'section as a value': _json(
        _root(settings: <String, Object?>{'a': true}),
      ),
      'one name in two sections': _json(
        _root(
          settings: <String, Object?>{
            'a': <String, Object?>{'party_x': true},
            'b': <String, Object?>{'party_x': true},
          },
        ),
      ),
      'too many sections': _json(
        _root(
          settings: <String, Object?>{
            for (int i = 0; i < 101; i++) '$i': <String, Object?>{},
          },
        ),
      ),
      'too many names': _json(
        _root(
          settings: <String, Object?>{
            'a': <String, Object?>{for (int i = 0; i < 1001; i++) '$i': true},
          },
        ),
      ),
      'deep nesting': utf8.encode('[' * 200000),
      'deep nesting, closed': utf8.encode('${'[' * 100000}${']' * 100000}'),
    };
    for (final MapEntry<String, Uint8List>(key: name, value: bytes)
        in files.entries) {
      expect(
        parsePartyBackup(bytes),
        isA<PartyBackupNotABackup>(),
        reason: name,
      );
    }
  });

  test('accepts the most sections and names allowed', () {
    final PartyBackupDocument document = parsedOf(
      _json(
        _root(
          settings: <String, Object?>{
            for (int g = 0; g < 100; g++)
              'g$g': <String, Object?>{
                for (int i = 0; i < 10; i++) 'n$g-$i': true,
              },
          },
        ),
      ),
    );
    expect(document.settings, hasLength(1000));
  });

  test('a newer version is told apart, and nothing else is looked at', () {
    expect(
      parsePartyBackup(_json(_root(version: 2, settings: 'something new'))),
      isA<PartyBackupNewerVersion>(),
    );
    expect(
      parsePartyBackup(_json(_root(version: 2, format: 'other'))),
      isA<PartyBackupNotABackup>(),
    );
  });

  test('the size limit is on the bytes, and exact', () {
    final Uint8List file = backupFile(<String, Object?>{'party_a': true});
    Uint8List padded(int length) => Uint8List(length)
      ..fillRange(0, length, 0x20)
      ..setAll(0, file);
    expect(
      parsePartyBackup(padded(kPartyBackupMaxBytes)),
      isA<PartyBackupParsed>(),
    );
    expect(
      parsePartyBackup(padded(kPartyBackupMaxBytes + 1)),
      isA<PartyBackupTooLarge>(),
    );
  });

  test('the date is kept only when it is a real day', () {
    DateTime? savedOn(Object? json) =>
        parsedOf(_json(_root(savedAt: json))).savedOn;
    expect(savedOn('2024-02-29'), DateTime(2024, 2, 29));
    for (final Object? bad in <Object?>[
      null,
      20261222,
      '',
      'yesterday',
      '2026-02-31',
      '2026-13-01',
      '2026-1-1',
      '2026-12-22T10:00:00Z',
      '2026-12-22\n',
    ]) {
      expect(savedOn(bad), isNull, reason: '$bad');
    }
  });

  test('the largest file the policies allow fits the limit', () {
    useBackupPlatform(TargetPlatform.windows);
    // Three bytes per unit is the most UTF-8 needs for one UTF-16 unit.
    const String wide = '\u8a9e';
    final Map<String, Object?> largest = <String, Object?>{
      'party_highlight_words': <String>[
        for (int i = 10; i < 35; i++) '$i${wide * 30}',
      ],
      'party_now_playing_ignored': <String>[
        for (int i = 100; i < 300; i++) '$i${wide * 125}',
      ],
      'party_now_playing_renames': <String>[
        for (int i = 100; i < 200; i++)
          '$i${wide * 125}=${'$wide\u0302\u0302\u0302' * 64}',
      ],
      'party_quick_messages': <String>[
        for (int i = 10; i < 30; i++) '$i${'\u{1F3AE}' * 198}',
      ],
    };
    final Uint8List bytes = encodePartyBackup(
      groups: partyBackupGroups(),
      currentJson: (PartyBackupItem item) =>
          largest[item.name] ?? item.defaultJson,
      now: kBackupTestNow,
    );
    final PartyBackupDocument document = parsedOf(bytes);
    for (final String name in largest.keys) {
      expect(document.settings[name], largest[name], reason: name);
    }
    expect(bytes.length, greaterThan(150 * 1024));
    expect(bytes.length, lessThan(kPartyBackupMaxBytes));
  });
}

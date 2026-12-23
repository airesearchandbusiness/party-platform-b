import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/lobby_codes/party_code.dart';
import 'package:fluxer_app/party/lobby_codes/party_code_detector.dart';

const PartyCodeKind _code = PartyCodeKind.code;
const PartyCodeKind _address = PartyCodeKind.address;
const PartyCodeKind _connect = PartyCodeKind.connect;

/// The single result for [content], as (kind, copyText).
(PartyCodeKind, String)? _one(String content) {
  final List<PartyCode> found = detectPartyCodes(content);
  expect(found.length, lessThan(2), reason: content);
  return found.isEmpty ? null : (found.single.kind, found.single.copyText);
}

const String _ip = r'\d{1,3}(\.\d{1,3}){3}(:\d{1,5})?';
const String _host = r'[A-Za-z0-9.-]+:\d{4,5}';
const String _value = '([^\\s;"\'`|\\\\]{1,64}|"[^;"\'`|\\\\]{1,64}")';

/// The only three forms a copied connect line may take.
final RegExp _connectForm = RegExp(
  '^(connect ($_ip|$_host)(; password $_value)?'
  '|password $_value; connect ($_ip|$_host))\$',
);

void main() {
  group('codes', () {
    const Map<String, String> positives = <String, String>{
      'code ABX-291': 'ABX-291',
      '**code: ABX-291**': 'ABX-291',
      "here's the code ABX-291": 'ABX-291',
      'gg. Code: ABX-291': 'ABX-291',
      '<@123456789> code ABX-291': 'ABX-291',
      'code ABX-291 EU': 'ABX-291',
      // A region or a word of talk is not the other half of the code.
      'code ABX-291 USA': 'ABX-291',
      'lobby code ABCDEF EUW': 'ABCDEF',
      'lobby code ABCDEF (EUNE)': 'ABCDEF',
      'lobby code **ABCDEF** LATAM, hurry': 'ABCDEF',
      'lobby code 4821 ASAP': '4821',
      'lobby code: ABCD12 NOW!!': 'ABCD12',
      'lobby code 4821 JOIN': '4821',
      'code `ABX-291`': 'ABX-291',
      'lobby code 4821': '4821',
      'lobby code: 4821.': '4821',
      'Lobby code is 4821!': '4821',
      'lobby-code = 4821': '4821',
      'lobbycode → 4821': '4821',
      'the lobby code – a1b2c3': 'a1b2c3',
      'lobby code: QWERTY': 'QWERTY',
      'lobby code ABCDEF': 'ABCDEF',
      'LOBBY CODE: **ABCDEF**': 'ABCDEF',
      'LOBBY CODE: ABX291': 'ABX291',
      'lobby code SHADOW': 'SHADOW',
      'lobby code IS-1234': 'IS-1234',
      'lobby code:\nABX-291': 'ABX-291',
      'code:\r\n  `ABX-291`\r\nhurry': 'ABX-291',
      'map code 1234-5678-9012': '1234-5678-9012',
      'join code (ABCD12)': 'ABCD12',
      'lobby code 4821\u200b': '4821',
      'lobby code **4821**\u2060, hurry': '4821',
      'lobby code:\n4821\ufeff\ngl': '4821',
      'lobby code 4821!!': '4821',
      'lobby code 4821 - ranked': '4821',
      'lobby code \u2212 4821': '4821',
      '_room code ABX-291_': 'ABX-291',
      // One or more rows per language.
      'Raumcode: 4821': '4821',
      'Spielcode ist ABX291': 'ABX291',
      'le code du salon est ABX291': 'ABX291',
      'código de la sala: 482193': '482193',
      'codigo de sala es ABX291': 'ABX291',
      'Código da sala é ABX291': 'ABX291',
      'codice stanza è ABX291': 'ABX291',
      'kod pokoju ABX291': 'ABX291',
      'Код лобби: 48213': '48213',
      'КОД ЛОББИ: 48213': '48213',
      'код кімнати ABX291': 'ABX291',
      'Oda kodu: 4821': '4821',
      'ルームコード：ABX291': 'ABX291',
      '今日の部屋コードABX291です': 'ABX291',
      '방 코드 4821입니다': '4821',
      '房间号123456': '123456',
      '房间号：123456，快来': '123456',
      '房號 123456': '123456',
    };
    for (final MapEntry<String, String> row in positives.entries) {
      test(row.key, () => expect(_one(row.key), (_code, row.value)));
    }

    test('the offset is the place in the source', () {
      const String content = 'gl 🎮 İİ lobby code ABX-291';
      final PartyCode code = detectPartyCodes(content).single;
      expect(code.start, content.indexOf('ABX'));
      expect(code.displayText, 'ABX-291');
      expect(code.hasPassword, isFalse);
    });
  });

  group('addresses', () {
    const Map<String, String> positives = <String, String>{
      '203.0.113.5:27015': '203.0.113.5:27015',
      'we are on 203.0.113.5:27015.': '203.0.113.5:27015',
      'connect to 192.168.1.20:7777 now': '192.168.1.20:7777',
      'ip: 203.0.113.5': '203.0.113.5',
      '**Server:** 203.0.113.5': '203.0.113.5',
      'server: play.example.net:25565': 'play.example.net:25565',
      'IP = play.example.net:25565.': 'play.example.net:25565',
      'server address: `play.example.net:25565`': 'play.example.net:25565',
      'Serveradresse: play.example.net:25565': 'play.example.net:25565',
      'serveur: play.example.net:25565': 'play.example.net:25565',
      'servidor: play.example.net:25565': 'play.example.net:25565',
      'endereço: play.example.net:25565': 'play.example.net:25565',
      'indirizzo ip: play.example.net:25565': 'play.example.net:25565',
      'serwer: play.example.net:25565': 'play.example.net:25565',
      'сервер: play.example.net:25565': 'play.example.net:25565',
      'адреса сервера: 203.0.113.5': '203.0.113.5',
      'sunucu: play.example.net:25565': 'play.example.net:25565',
      'サーバー：play.example.net:25565': 'play.example.net:25565',
      '서버: play.example.net:25565': 'play.example.net:25565',
      '服务器：203.0.113.5': '203.0.113.5',
      '伺服器: 203.0.113.5': '203.0.113.5',
      '203.0.113.5:27015\u200b': '203.0.113.5:27015',
      '**203.0.113.5:27015**: join': '203.0.113.5:27015',
    };
    for (final MapEntry<String, String> row in positives.entries) {
      test(row.key, () => expect(_one(row.key), (_address, row.value)));
    }
  });

  group('connect lines', () {
    const Map<String, String> positives = <String, String>{
      'connect 203.0.113.5:27015': 'connect 203.0.113.5:27015',
      'Connect 203.0.113.5': 'connect 203.0.113.5',
      'connect play.example.net:27015': 'connect play.example.net:27015',
      'connect "203.0.113.5:27015"': 'connect 203.0.113.5:27015',
      'connect 203.0.113.5:27015; password scrim':
          'connect 203.0.113.5:27015; password scrim',
      'connect 203.0.113.5:27015;password p+w!d_9':
          'connect 203.0.113.5:27015; password p+w!d_9',
      'password scrim; connect 203.0.113.5:27015':
          'password scrim; connect 203.0.113.5:27015',
      'connect 203.0.113.5; password "two words"':
          'connect 203.0.113.5; password "two words"',
      '`connect 203.0.113.5:27015; password scrim`':
          'connect 203.0.113.5:27015; password scrim',
      'paste `connect 203.0.113.5:27015; password scrim`, gl':
          'connect 203.0.113.5:27015; password scrim',
      '```\nconnect 203.0.113.5:27015; password scrim\n```':
          'connect 203.0.113.5:27015; password scrim',
      '```connect 203.0.113.5:27015; password scrim```':
          'connect 203.0.113.5:27015; password scrim',
      '**connect 203.0.113.5:27015; password scrim**':
          'connect 203.0.113.5:27015; password scrim',
      '**`password scrim; connect 203.0.113.5:27015`**':
          'password scrim; connect 203.0.113.5:27015',
      '"connect 203.0.113.5:27015; password scrim"':
          'connect 203.0.113.5:27015; password scrim',
      '**connect 203.0.113.5:27015**; password scrim**':
          'connect 203.0.113.5:27015; password scrim**',
      'connect 203.0.113.5; password a_b_':
          'connect 203.0.113.5; password a_b_',
      'connect 203.0.113.5; password _a_b':
          'connect 203.0.113.5; password _a_b',
      'connect 203.0.113.5; password **': 'connect 203.0.113.5; password **',
      'connect 203.0.113.5; password *a': 'connect 203.0.113.5; password *a',
      'connect 203.0.113.5:27015; password scrim good luck':
          'connect 203.0.113.5:27015; password scrim',
    };
    for (final MapEntry<String, String> row in positives.entries) {
      test(row.key.replaceAll('\n', r'\n'), () {
        expect(_one(row.key), (_connect, row.value));
        expect(row.value, matches(_connectForm));
      });
    }

    test('the password is known about but never displayed or printed', () {
      final PartyCode code = detectPartyCodes(
        'go: connect 203.0.113.5:27015; password scrim',
      ).single;
      expect(code.displayText, '203.0.113.5:27015');
      expect(code.hasPassword, isTrue);
      expect(code.start, 4);
      expect(code.toString(), isNot(contains('scrim')));
      expect(code.toString(), isNot(contains('203')));
    });

    test('other commands on the line are never copied', () {
      const String a = 'connect 203.0.113.5';
      for (final String line in <String>[
        '$a; bind w kill',
        '$a; exec x',
        '$a; rcon_password secret',
        '$a;bind w "say hi"; unbindall',
        'exec x; $a',
      ]) {
        expect(_one(line), (_connect, a), reason: line);
      }
      expect(_one('$a; exec x; password scrim; quit'), (
        _connect,
        '$a; password scrim',
      ));
    });

    test('a password that cannot be copied leaves the address', () {
      const String a = '203.0.113.5:27015';
      final String long = 'x' * (kPartyPasswordMaxLength + 1);
      for (final String line in <String>[
        'connect $a; password',
        'connect $a; password: scrim',
        'connect $a; password is scrim',
        'connect $a password scrim',
        r'connect ADDR; password a\_b',
        'connect $a; password a\u0007b',
        'connect $a; password ||scrim||',
        'connect $a; ||password scrim||',
        'connect $a ||; password scrim||',
        '||password scrim||; connect $a',
        'connect $a; password $long',
        'connect $a; password ${long * 4}',
        'connect $a; password "$long"',
        'connect $a; password "scrim',
        'connect $a; password ""',
        'connect $a; password "scrim"x',
        'connect $a; password pässe',
        'connect $a; password "a\u00a0b"',
        "connect $a; password it's",
        'connect $a; password https://x.example',
        // The chat shows these as a formatted scrim, without the marks.
        'connect $a; password **scrim**',
        'connect $a; password __scrim__',
        'connect $a; password *scrim*',
        'connect $a; password _scrim_',
        'connect $a; password ~~scrim~~',
        'connect $a; password **scrim**!',
        'connect $a; password "**two words**"',
        '**connect $a; password *scrim***',
        'password **scrim**; connect $a',
        '**password scrim**; connect $a',
        'connect $a; say "x; password y"',
        'password a; connect $a; password b',
        'password $long; connect $a',
        'the password is scrim, connect $a',
      ]) {
        final String content = line.replaceAll('ADDR', a);
        expect(_one(content), (_address, a), reason: content);
      }
      expect(_one('connect $a; password ${'x' * kPartyPasswordMaxLength}'), (
        _connect,
        'connect $a; password ${'x' * kPartyPasswordMaxLength}',
      ));
    });

    test('a line break ends the command', () {
      expect(_one('connect 203.0.113.5; password a\nexec x'), (
        _connect,
        'connect 203.0.113.5; password a',
      ));
    });

    test('each command keeps its own password', () {
      expect(
        detectPartyCodes(
          'connect 203.0.113.5:1; password a; '
          'connect 203.0.113.6:2; password b',
        ).map((PartyCode c) => c.copyText),
        <String>[
          'connect 203.0.113.5:1; password a',
          'connect 203.0.113.6:2; password b',
        ],
      );
    });

    test('whatever is on the line, only the three forms come out', () {
      final Random random = Random(7);
      const List<String> pieces = <String>[
        'connect ',
        'password ',
        '203.0.113.5:27015',
        '203.0.113.5',
        'a.example.net:27015',
        '; ',
        ';',
        '"',
        ' ',
        '**',
        '`',
        '||',
        'bind w kill',
        'rcon_password x',
        'scrim',
        r'\',
        '\n',
        "'",
        '\u0001',
        '_',
      ];
      int connects = 0;
      for (int i = 0; i < 6000; i++) {
        final String content = List<String>.generate(
          3 + random.nextInt(9),
          (_) => pieces[random.nextInt(pieces.length)],
        ).join();
        for (final PartyCode code in detectPartyCodes(content)) {
          if (code.kind == _connect) {
            connects++;
            expect(code.copyText, matches(_connectForm), reason: content);
          }
          expect(code.copyText, isNot(contains('bind w')), reason: content);
          expect(code.copyText, isNot(contains('rcon')), reason: content);
        }
      }
      expect(connects, greaterThan(50));
    });
  });

  group('not a code', () {
    const List<String> negatives = <String>[
      '',
      'use code SAVE20',
      'open it in VS Code',
      'source code',
      'the source code ABX-291',
      'code review PR-1234',
      'your code is 123456',
      'code: 123456',
      'Code E1002',
      'code UTF-8',
      'the code SHA256',
      'code CVE-2024-1234',
      'LOBBY CODE PLEASE',
      'LOBBY CODE: BROKEN',
      '**LOBBY CODE:** BROKEN',
      'lobby code PLEASE',
      'lobby code changed',
      'lobby codes ABX-291',
      'lobby code: ABCD 1234',
      'lobby code: ABCD WXYZ',
      'lobby code: ABCD EUW1',
      'lobby code: ABCD EUW-1234',
      'lobby code JOIN',
      'lobby code: **ABCD 1234**',
      'lobby code 1234 5678',
      'lobby code\nABX-291',
      'lobby code:\nABX-291 is old',
      'lobby code:\n\nABX-291',
      'lobby code ABCDEFGHIJKLM1',
      'lobby code 1-2-3-4-5a',
      'lobby code 2024-12-22',
      'lobby code ABX-291.5',
      'lobby code ABX291é',
      'lobby code ABX||291||',
      // The token goes on after something that looks like its end.
      'lobby code ABX1\u2011291',
      'map code 1234\u20105678\u20109012',
      'map code 1234\u20125678',
      'map code 1234\u22125678',
      'map code 1234\u30fc5678',
      'map code 1234\uff0d5678',
      'map code 1234 - 5678 - 9012',
      'map code 1234\u2011 5678',
      'lobby code IS\u20111234',
      'lobby code IS\u20131234',
      'lobby code 4821\u200b99',
      'lobby code 4821\u00ad99',
      'lobby code 4821\u206099',
      'lobby code 4821\ufeff99',
      'lobby code 4821\u202c99',
      'lobby code 4821\u200b 9900',
      'map code 1234\u200b-5678',
      'lobby code 4821\u000199',
      'lobby code 4821!99',
      'lobby code 4821!!99',
      'lobby code 4821;99',
      'lobby code 4821|99',
      'lobby code 4821(2)',
      'lobby code 4821\u00b799',
      'lobby code 4821!||99||',
      '203.0.113.5:2701\u200b5',
      '203.0.113.5:2701\u00015',
      '203.0.113.5:2701\u20115',
      '**203.0.113.5:2701**5',
      '1\u200b203.0.113.5:80',
      'ip: 203.0.113.5\u200b7',
      'ip: 203.0.113.5\u200b:27015',
      'connect 203.0.113.5:2701\u200b5',
      'error code ABX-291',
      'exit code 1234',
      'zip code 12345',
      'area code 0151',
      'promo code ABX-291',
      'version 1.2.3.4',
      '256.1.1.1:80',
      '1.2.3.4:0',
      '1.2.3.4:70000',
      '01.2.3.4:80',
      '1.2.3.4:80/x',
      'v1.2.3.4:80',
      '1.2.3.4.5:80',
      '1.2.3.4:270||15||',
      '127.0.0.1:3000',
      'ip: 169.254.1.1',
      'ip: 0.0.0.0',
      'ip: 224.0.0.1',
      'connect 127.0.0.1:27015',
      'main.dart:120',
      'server: main.dart:120',
      'server: example.net',
      'server play.example.net:25565',
      'server: -a.example.net:25565',
      'server: a.example.123:25565',
      'at 20:30',
      r'it costs $1.234,56',
      'call +49 151 23456789',
      'mail me at bob@203.0.113.5:80',
      'mail bob@example.net',
      'http://203.0.113.5:8080',
      '[lobby code ABX-291](https://example.net)',
      'www.example.net:8080',
      'steam://connect/203.0.113.5:27015/scrim',
      '<steam://connect/203.0.113.5:27015>',
      '||lobby code ABX-291||',
      '||||lobby code ABX-291||||',
      'lobby code ||ABX-291||',
      '> lobby code ABX-291',
      '>>> new\nlobby code ABX-291',
      'lobby code <@123456>',
      'lobby code <:ABX291:123456>',
      'lobby code <t:1700000000:R>',
      '```\nlobby code ABX-291\n203.0.113.5:27015\n```',
      '+connect 203.0.113.5',
      'disconnect 203.0.113.5',
      // Ordinary sentences with each language's word for "code".
      'Der Code ist gut, ABX291 auch',
      'Ich habe den Code 482193 bekommen',
      'Le code est cassé depuis 2024',
      'Ton code promo SAVE2024',
      'El código es muy largo',
      'Tu código 482193 caduca hoy',
      'O código tem 1200 linhas',
      'Seu código é 482193',
      'Il codice non funziona 2024',
      'Il tuo codice 482193',
      'Ten kod nie działa 2024',
      'Twój kod 482193',
      'Код не работает 2024',
      'Твой код 482193',
      'Код не працює 2024',
      'Твій код 482193',
      'Bu kod bozuk 2024',
      'Senin kodun 482193',
      'このコードは2024年',
      'コード482193を入力',
      '이 코드는 이상해 2024',
      '인증 코드 482193',
      '这个代码有1200行',
      '验证码482193',
      '這個代碼有1200行',
      '驗證碼482193',
    ];
    for (final String content in negatives) {
      test(content.replaceAll('\n', r'\n'), () {
        expect(
          detectPartyCodes(
            content,
          ).map((PartyCode c) => (c.kind, c.copyText)).toList(),
          isEmpty,
        );
      });
    }
  });

  group('robustness', () {
    test('at most three, in text order, without repeats', () {
      final List<PartyCode> found = detectPartyCodes(
        'lobby code AAA1, lobby code AAA1, lobby code BBB2, '
        'connect 203.0.113.5:80, 203.0.113.6:80',
      );
      expect(found.map((PartyCode c) => c.copyText), <String>[
        'AAA1',
        'BBB2',
        'connect 203.0.113.5:80',
      ]);
      expect(() => found.add(found.first), throwsUnsupportedError);
    });

    test('text around ignored parts never joins', () {
      expect(_one('lobby code AB<@1>12'), isNull);
      expect(_one('||x|| lobby code ABX-291'), (_code, 'ABX-291'));
      expect(_one('> old ABC-111\nlobby code ABX-291'), (_code, 'ABX-291'));
    });

    test('a marker that never closes hides nothing', () {
      expect(_one('|| lobby code ABX-291'), (_code, 'ABX-291'));
      expect(_one('``` lobby code ABX-291'), (_code, 'ABX-291'));
    });

    test('a long message is cut without copying half a token', () {
      String padded(String tail, int visible) =>
          '${'x ' * ((kPartyCodeScanLimit - visible) ~/ 2)}$tail';
      expect(_one(padded('lobby code 48213355 x', 16)), isNull);
      expect(_one(padded('lobby code 4821 9999', 16)), isNull);
      expect(_one(padded('connect 203.0.113.5:80 ; password scrim', 24)), (
        _address,
        '203.0.113.5:80',
      ));
      expect(_one(padded('||lobby code 4821 x y z ||', 22)), isNull);
      expect(_one(padded('lobby code 4821 ok', 18)), (_code, '4821'));
    });

    test('odd characters do not break offsets or throw', () {
      expect(_one('🎮lobby code ABX-291🎮'), (_code, 'ABX-291'));
      expect(_one('\ud800 lobby code ABX-291 \udc00'), (_code, 'ABX-291'));
      expect(_one('İ lobby code ABX-291'), (_code, 'ABX-291'));
      expect(_one('lobby code ABX-291\u0301'), isNull);
    });

    test('floods are scanned in bounded time', () {
      final Stopwatch watch = Stopwatch()..start();
      for (final String unit in <String>[
        '|',
        '|| ',
        'lobby code 1234!',
        '\u200b',
        '1\u200b',
        '`',
        '``` ',
        '<',
        '<@',
        '_',
        '_1',
        '(',
        'code ',
        'code:',
        'lobby code ',
        '1.',
        '1.2.3.4',
        'a-',
        'a.',
        'server: ',
        'connect ',
        'password ',
        'password x;',
        'connect 1.2.3.4 "',
        'connect 1.2.3.4;x;',
        ' ',
        '> ',
        '://',
      ]) {
        detectPartyCodes(unit * (kPartyCodeScanLimit ~/ unit.length + 1));
        detectPartyCodes(unit * (20 * kPartyCodeScanLimit ~/ unit.length));
      }
      expect(watch.elapsed, lessThan(const Duration(seconds: 5)));
    });

    test('random text never throws', () {
      final Random random = Random(42);
      const String alphabet =
          'code lobbyconnectpassword 0123456789.:;-=|`*_~<>"\'()[]\n\r\t/\\@ '
          'ABXé房间号ルーム코드İ\u200b\u202e';
      for (int i = 0; i < 2000; i++) {
        final String content = String.fromCharCodes(<int>[
          for (int k = random.nextInt(120); k > 0; k--)
            if (random.nextInt(12) == 0)
              random.nextInt(0x10000)
            else
              alphabet.codeUnitAt(random.nextInt(alphabet.length)),
        ]);
        for (final PartyCode code in detectPartyCodes(content)) {
          expect(code.start, inInclusiveRange(0, content.length));
        }
      }
    });

    test('no regular expressions in this folder', () {
      final List<File> sources = Directory(
        'lib/party/lobby_codes',
      ).listSync().whereType<File>().toList();
      expect(sources, hasLength(7));
      for (final File file in sources) {
        expect(
          file.readAsStringSync(),
          isNot(contains('RegExp(')),
          reason: file.path,
        );
      }
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/profile/domain/custom_status_utils.dart';
import 'package:fluxer_app/party/now_playing/now_playing_names.dart';

String _playing(String game) => 'Playing $game';

void main() {
  group('friendlyGameName', () {
    final List<
      ({
        String label,
        String exe,
        String? product,
        Map<String, String> renames,
        Set<String> ignored,
        String? expected,
      })
    >
    cases =
        <
          ({
            String label,
            String exe,
            String? product,
            Map<String, String> renames,
            Set<String> ignored,
            String? expected,
          })
        >[
          (
            label: 'product name',
            exe: 'eldenring.exe',
            product: 'ELDEN RING',
            renames: const <String, String>{},
            ignored: const <String>{},
            expected: 'ELDEN RING',
          ),
          (
            label: 'no product name gives the exe stem',
            exe: 'Game-Win64-Shipping.exe',
            product: null,
            renames: const <String, String>{},
            ignored: const <String>{},
            expected: 'Game-Win64-Shipping',
          ),
          (
            label: 'blank product name',
            exe: 'hades.exe',
            product: '   ',
            renames: const <String, String>{},
            ignored: const <String>{},
            expected: 'hades',
          ),
          (
            label: 'generic product name, any case',
            exe: 'foo.EXE',
            product: 'application',
            renames: const <String, String>{},
            ignored: const <String>{},
            expected: 'foo',
          ),
          (
            label: '"Unknown" product name',
            exe: 'bar.exe',
            product: 'Unknown',
            renames: const <String, String>{},
            ignored: const <String>{},
            expected: 'bar',
          ),
          (
            label: '"Game" product name',
            exe: 'baz.exe',
            product: 'GAME',
            renames: const <String, String>{},
            ignored: const <String>{},
            expected: 'baz',
          ),
          (
            label: 'product equal to the stem',
            exe: 'Celeste.exe',
            product: 'celeste',
            renames: const <String, String>{},
            ignored: const <String>{},
            expected: 'Celeste',
          ),
          (
            label: 'ignored, by lower-case exe',
            exe: 'Chrome.EXE',
            product: 'Google Chrome',
            renames: const <String, String>{},
            ignored: const <String>{'chrome.exe'},
            expected: null,
          ),
          (
            label: 'a rename wins',
            exe: 'Game-Win64-Shipping.exe',
            product: 'Unreal',
            renames: const <String, String>{
              'game-win64-shipping.exe': 'Satisfactory',
            },
            ignored: const <String>{},
            expected: 'Satisfactory',
          ),
          (
            label: 'ignore beats a rename',
            exe: 'x.exe',
            product: null,
            renames: const <String, String>{'x.exe': 'X'},
            ignored: const <String>{'x.exe'},
            expected: null,
          ),
          (
            label: 'control characters and whitespace',
            exe: 'y.exe',
            product: '  Half\u0000\tLife \u202E 2\n',
            renames: const <String, String>{},
            ignored: const <String>{},
            expected: 'Half Life 2',
          ),
        ];
    for (final c in cases) {
      test(c.label, () {
        expect(
          friendlyGameName(
            exeName: c.exe,
            productName: c.product,
            renames: c.renames,
            ignored: c.ignored,
          ),
          c.expected,
        );
      });
    }
  });

  test('the default ignore list is lower case and covers the frame host', () {
    for (final String exe in kNowPlayingDefaultIgnored) {
      expect(exe, exe.toLowerCase());
      expect(exe, endsWith('.exe'));
    }
    expect(kNowPlayingDefaultIgnored, contains('applicationframehost.exe'));
    expect(kNowPlayingDefaultIgnored, contains('chrome.exe'));
    expect(kNowPlayingDefaultIgnored, contains('vlc.exe'));
  });

  group('nowPlayingStatusText', () {
    test('a short name is untouched', () {
      expect(nowPlayingStatusText(_playing, 'Hades'), 'Playing Hades');
    });

    test('a 200-character name is shortened with an ellipsis', () {
      final String name = 'A' * 200;
      final String text = nowPlayingStatusText(_playing, name);
      expect(text.length, kCustomStatusTextLimit);
      expect(text, startsWith('Playing AAA'));
      expect(text, endsWith('…'));
    });

    test('never splits an emoji surrogate pair', () {
      final String name = '🎮' * 100;
      final String text = nowPlayingStatusText(_playing, name);
      expect(text.length, lessThanOrEqualTo(kCustomStatusTextLimit));
      expect(text, endsWith('🎮…'));
      final int beforeEllipsis = text.codeUnitAt(text.length - 2);
      expect(beforeEllipsis >= 0xDC00 && beforeEllipsis <= 0xDFFF, isTrue);
    });

    test('CJK names fit', () {
      final String name = '原神' * 80;
      final String text = nowPlayingStatusText(_playing, name);
      expect(text.length, kCustomStatusTextLimit);
      expect(text, endsWith('…'));
    });

    test('a name that just fits is untouched', () {
      final String name = 'B' * (kCustomStatusTextLimit - 'Playing '.length);
      expect(nowPlayingStatusText(_playing, name), 'Playing $name');
    });
  });

  group('renames', () {
    test('parse splits on the first "=" and skips malformed rows', () {
      expect(
        parseRenames(<String>[
          'Game.exe=Deep Rock = Galactic',
          'noequals',
          '=No exe',
          'empty.exe=',
          'blank.exe=   ',
          'x.exe=X',
        ]),
        <String, String>{'game.exe': 'Deep Rock = Galactic', 'x.exe': 'X'},
      );
    });

    test('format and parse round trip', () {
      final Map<String, String> renames = <String, String>{
        'a.exe': 'A = 1',
        'b.exe': 'Bee',
      };
      expect(parseRenames(formatRenames(renames)), renames);
      expect(formatRenames(renames), <String>['a.exe=A = 1', 'b.exe=Bee']);
    });
  });

  group('recordSeen', () {
    test('most recent first, deduplicated by exe', () {
      List<String> seen = <String>[];
      seen = recordSeen(seen, 'a.exe', 'A');
      seen = recordSeen(seen, 'b.exe', null);
      seen = recordSeen(seen, 'a.exe', 'A2');
      expect(seen, <String>['a.exe=A2', 'b.exe']);
      expect(parseSeen(seen), <NowPlayingSeenApp>[
        (exe: 'a.exe', productName: 'A2'),
        (exe: 'b.exe', productName: null),
      ]);
    });

    test('keeps at most max entries', () {
      List<String> seen = <String>[];
      for (int i = 0; i < 25; i++) {
        seen = recordSeen(seen, 'g$i.exe', null);
      }
      expect(seen, hasLength(20));
      expect(seen.first, 'g24.exe');
      expect(recordSeen(seen, 'x.exe', null, max: 3), hasLength(3));
    });

    test('recording the front entry again gives an equal list', () {
      final List<String> seen = recordSeen(<String>[], 'a.exe', 'A');
      expect(recordSeen(seen, 'a.exe', 'A'), seen);
    });
  });
}

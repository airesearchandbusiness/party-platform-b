import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';
import 'package:fluxer_app/party/now_playing/now_playing_names.dart';
import 'package:fluxer_app/party/quick_messages/quick_message.dart';
import 'package:fluxer_app/party/settings_backup/backup_list_policies.dart';

/// Records compare their lists by identity, so this looks inside.
Matcher _result(List<String> values, {int dropped = 0}) =>
    isA<PartyBackupListResult>()
        .having((PartyBackupListResult r) => r.values, 'values', values)
        .having((PartyBackupListResult r) => r.dropped, 'dropped', dropped);

void main() {
  test('finds halves of surrogate pairs, not whole ones', () {
    expect(hasUnpairedSurrogate('plain'), isFalse);
    expect(hasUnpairedSurrogate('game \u{1F3AE} on'), isFalse);
    for (final String bad in <String>[
      '\ud800',
      'a\udc00',
      '\ud83c',
      '\udc00\ud800',
      'x\ud800y',
    ]) {
      expect(hasUnpairedSurrogate(bad), isTrue);
    }
  });

  test('every policy turns down lists and rows past the limits', () {
    for (final PartyBackupListPolicy policy
        in kPartyBackupListPolicies.values) {
      expect(policy(List<String>.filled(1001, 'a.exe=b')), isNull);
      expect(policy(List<String>.filled(1000, 'a.exe=b')), isNotNull);
      expect(policy(<String>['a' * 1025]), isNull);
      expect(policy(<String>['a' * 1024]), isNotNull);
      expect(policy(<String>['\ud800'])!.dropped, 1);
      expect(policy(const <String>[]), _result(<String>[]));
    }
  });

  group('highlight words', () {
    List<String> clean(List<String> raw) =>
        sanitizeBackupHighlightWords(raw)!.values;

    test('drop entries with control or direction characters', () {
      expect(
        clean(<String>['ta\u0000nk', 'he\u202Eal', '\u200Eraid', 'medic']),
        <String>['medic'],
      );
    });

    test('keep tabs and double spaces, collapsed as the editor does', () {
      expect(clean(<String>['raid\tlead', '  main   tank ']), <String>[
        'raid lead',
        'main tank',
      ]);
    });

    test('drop duplicates, bad lengths and what is over the limit', () {
      final PartyBackupListResult result = sanitizeBackupHighlightWords(
        <String>[
          'Tank',
          'tank',
          'x',
          'y' * 33,
          for (int i = 0; i < 30; i++) 'word$i',
        ],
      )!;
      expect(result.values, hasLength(kHighlightWordsMax));
      expect(result.values.first, 'Tank');
      expect(result.dropped, 34 - kHighlightWordsMax);
    });
  });

  group('ignored apps', () {
    test('are lower-case file names, each once', () {
      expect(
        sanitizeBackupIgnoredApps(<String>[
          ' Chrome.EXE ',
          'chrome.exe',
          '',
          r'c:\games\cs2.exe',
          'a/b.exe',
          'a=b.exe',
          'a\u0007.exe',
          'a\u202E.exe',
          '${'z' * 124}.exe',
          '${'z' * 125}.exe',
        ]),
        _result(<String>['chrome.exe', '${'z' * 124}.exe'], dropped: 8),
      );
    });

    test('stop at 200', () {
      final PartyBackupListResult result = sanitizeBackupIgnoredApps(<String>[
        for (int i = 0; i < 250; i++) 'app$i.exe',
      ])!;
      expect(result.values, hasLength(200));
      expect(result.values.last, 'app199.exe');
      expect(result.dropped, 50);
    });

    test('keep the built-in list as it is', () {
      expect(
        sanitizeBackupIgnoredApps(kNowPlayingDefaultIgnored),
        _result(kNowPlayingDefaultIgnored),
      );
    });
  });

  group('renames', () {
    List<String> clean(List<String> raw) => sanitizeBackupRenames(raw)!.values;

    test('keep "=" in names, drop bad programs and rows without a name', () {
      expect(
        clean(<String>[
          'CS2.exe=a=b',
          'no name',
          'x.exe=  ',
          r'c:\x.exe=Bad',
          '=Nothing',
        ]),
        <String>['cs2.exe=a=b'],
      );
    });

    test('cap a name at 64 graphemes, as the rename field does', () {
      // Two units each: a cap in units would cut the name in half.
      const String pad = '\u{1F3AE}';
      expect(clean(<String>['a.exe=${pad * 64}']), <String>[
        'a.exe=${pad * 64}',
      ]);
      expect(clean(<String>['a.exe=${pad * 65}']), <String>[
        'a.exe=${pad * 64}',
      ]);
    });

    test('cap a name at 256 units without splitting an emoji', () {
      const String family =
          '\u{1F468}\u200D\u{1F469}\u200D\u{1F467}\u200D\u{1F466}';
      final String name = clean(<String>['a.exe=${family * 40}']).single;
      const int kept = 256 ~/ family.length;
      expect(name, 'a.exe=${family * kept}');
    });

    test('stop at 100', () {
      expect(
        clean(<String>[for (int i = 0; i < 120; i++) 'a$i.exe=Game $i']),
        hasLength(100),
      );
    });
  });

  group('quick messages', () {
    test('are held to the rules of their editor', () {
      const String family =
          '\u{1F468}\u200D\u{1F469}\u200D\u{1F467}\u200D\u{1F466}';
      expect(
        sanitizeBackupQuickMessages(<String>[
          '  on \t my\nway ',
          'ON MY WAY',
          '',
          '\u200b',
          '/nick me',
          's/a/b',
          'be\u0007ll',
          'gg \u202Ekcab',
          '\u{1F3AE}' * 200,
          '\u{1F3AE}' * 201,
          'gg $family',
          // The editor takes these too: the ping goes when it is sent.
          '@everyone up?',
        ]),
        _result(<String>[
          'on my way',
          '\u{1F3AE}' * 200,
          'gg $family',
          '@everyone up?',
        ], dropped: 8),
      );
    });

    test('stop at the most the editor takes', () {
      final PartyBackupListResult result = sanitizeBackupQuickMessages(<String>[
        for (int i = 0; i < 25; i++) 'message $i',
      ])!;
      expect(result.values, hasLength(kQuickMessagesMax));
      expect(result.values.last, 'message ${kQuickMessagesMax - 1}');
      expect(result.dropped, 25 - kQuickMessagesMax);
    });
  });

  test('cleaning twice changes nothing more', () {
    const List<String> messy = <String>[
      ' Raid\tLead ',
      '__tank__',
      '@healer',
      'CS2.exe=  Counter   Strike ',
      'İ.exe',
      'b.exe=\u200Ename',
    ];
    for (final PartyBackupListPolicy policy
        in kPartyBackupListPolicies.values) {
      final List<String> once = policy(messy)!.values;
      expect(policy(once), _result(once));
    }
  });
}

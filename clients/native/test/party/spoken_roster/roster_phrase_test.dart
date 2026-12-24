import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/spoken_roster/roster_phrase.dart';
import 'package:fluxer_app/party/spoken_roster/roster_tracker.dart';

import '../../helpers/test_l10n.dart';

void main() {
  final List<String> crowd = <String>[for (int i = 0; i < 25; i++) 'P$i'];
  final List<(List<String?>, bool, String?, String?)>
  cases = <(List<String?>, bool, String?, String?)>[
    (<String?>[], false, null, null),
    (<String?>['Ada'], false, 'Ada joined', 'Ada left'),
    (<String?>['Ada', 'Sam'], false, 'Ada and Sam joined', 'Ada and Sam left'),
    (
      <String?>['Ada', 'Sam', 'Kim'],
      false,
      'Ada and 2 others joined',
      'Ada and 2 others left',
    ),
    (crowd, false, 'P0 and 24 others joined', 'P0 and 24 others left'),
    (
      <String?>[null, 'Ada'],
      false,
      'Ada and one other joined',
      'Ada and one other left',
    ),
    (
      <String?>[null, 'Ada', 'Sam'],
      false,
      'Ada and 2 others joined',
      'Ada and 2 others left',
    ),
    (<String?>[null], false, 'Someone joined', 'Someone left'),
    (<String?>[null, null, null], false, '3 people joined', '3 people left'),
    (<String?>['Ada'], true, 'Someone joined', 'Someone left'),
    (<String?>['Ada', 'Sam'], true, '2 people joined', '2 people left'),
    (<String?>[], true, null, null),
  ];
  for (final (List<String?> names, bool hide, String? joined, String? left)
      in cases) {
    test('$joined (hide names: $hide, ${names.length} people)', () {
      String? phrase(RosterDirection direction) => rosterPhrase(
        testL10n,
        direction: direction,
        names: names,
        hideNames: hide,
      );
      expect(phrase(RosterDirection.joined), joined);
      expect(phrase(RosterDirection.left), left);
    });
  }

  test('the voice speaks the language the sentences are in', () {
    expect(testL10n.partySpokenRosterVoiceLanguage, 'en');
    expect(
      rosterSpeechLanguage(
        stringsLanguage: 'en',
        appLocale: const Locale('en', 'GB'),
      ),
      'en-GB',
    );
    // Not translated yet: the sentences are English.
    expect(
      rosterSpeechLanguage(
        stringsLanguage: 'en',
        appLocale: const Locale('de'),
      ),
      'en',
    );
    expect(
      rosterSpeechLanguage(
        stringsLanguage: 'pt',
        appLocale: const Locale('pt', 'BR'),
      ),
      'pt-BR',
    );
  });
}

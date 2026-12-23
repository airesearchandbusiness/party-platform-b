import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_directory.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_text.dart';

import '../../helpers/test_l10n.dart';

SquadAlertNames _names(
  List<String> people, {
  List<String> stored = const <String>[],
  String channel = 'squad',
  String storedChannel = '',
  String guild = 'Night Raid',
  String storedGuild = '',
}) => SquadAlertNames(
  people: <SquadAlertPerson>[
    for (final (int i, String name) in people.indexed)
      (
        userId: 'u$i',
        name: name,
        storedName: i < stored.length ? stored[i] : '',
      ),
  ],
  channelName: channel,
  guildName: guild,
  storedChannelName: storedChannel,
  storedGuildName: storedGuild,
);

String _sentence(SquadAlertNames names) => squadAlertSentence(testL10n, names);

void main() {
  test('one, two and many names', () {
    expect(_sentence(_names(<String>['Ada'])), 'Ada is in #squad');
    expect(
      _sentence(_names(<String>['Ada', 'Sam'])),
      'Ada and Sam are in #squad',
    );
    expect(
      _sentence(_names(<String>['Ada', 'Sam', 'Zed'])),
      'Ada, Sam and 1 other are in #squad',
    );
    expect(
      _sentence(_names(<String>['Ada', 'Sam', 'C', 'D', 'E'])),
      'Ada, Sam and 3 others are in #squad',
    );
  });

  test('people without a name are counted, not named', () {
    expect(
      _sentence(_names(<String>['', 'Sam', ''])),
      'Sam and 2 others are in #squad',
    );
    expect(
      _sentence(_names(<String>['', 'Sam'])),
      'Sam and 1 other are in #squad',
    );
    expect(_sentence(_names(<String>[''])), 'Someone is in #squad');
  });

  test('control and direction characters go, spaces collapse', () {
    expect(
      _sentence(
        _names(<String>['\u202EAda\u0007\n  B\u2066'], channel: 'squad\u202E'),
      ),
      'Ada B is in #squad',
    );
  });

  test('a name with nothing visible falls back to the stored one', () {
    expect(
      _sentence(_names(<String>['\u200B\u3164'], stored: <String>['Ada'])),
      'Ada is in #squad',
    );
    expect(
      _sentence(
        _names(<String>['Ada'], channel: '\u202E', storedChannel: 'old'),
      ),
      'Ada is in #old',
    );
    expect(_sentence(_names(<String>['Ada'], channel: '')), 'Ada is in #voice');
  });

  test('long names are cut by code point', () {
    final String cut = cleanSquadName(
      '\u{1F600}' * 40,
      max: kSquadPersonNameMax,
    );
    expect(cut.runes.length, kSquadPersonNameMax);
    expect(cut, endsWith('\u{1F600}…'));
    expect(cleanSquadName('a' * 32, max: 32), 'a' * 32);
    final String sentence = _sentence(
      _names(<String>['Ada'], channel: 'c' * 90),
    );
    expect(sentence, 'Ada is in #${'c' * 59}…');
  });

  test('the notification has the sentence and the server', () {
    SquadAlertText text(SquadAlertNames names, {bool redact = false}) =>
        squadAlertDesktopText(
          testL10n,
          names,
          redact: redact,
          productName: 'Party',
        );
    expect(text(_names(<String>['Ada'])), (
      title: 'Ada is in #squad',
      body: 'Night Raid',
    ));
    expect(
      text(_names(<String>['Ada'], guild: '', storedGuild: 'Old')).body,
      'Old',
    );
    expect(
      text(_names(<String>['Ada'], guild: '')).body,
      testL10n.partySquadAlertUnknownServer,
    );
    expect(text(_names(<String>['Ada']), redact: true), (
      title: 'Party',
      body: 'Someone you follow is in voice',
    ));
  });

  test('the toast has a line per alert, one when redacted', () {
    final List<SquadAlertNames> alerts = <SquadAlertNames>[
      _names(<String>['Ada']),
      _names(<String>['Sam'], channel: 'other'),
    ];
    expect(
      squadAlertInAppText(testL10n, alerts, redact: false),
      'Ada is in #squad\nSam is in #other',
    );
    expect(
      squadAlertInAppText(testL10n, alerts, redact: true),
      'Someone you follow is in voice',
    );
  });
}

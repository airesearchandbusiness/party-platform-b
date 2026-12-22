import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_text.dart';

/// Room for the " (2)" that tells two people with one name apart.
const int _kNumberedNameCharacters = kTeamPickerMaxNameCharacters + 8;

/// The message "Post to chat" sends and "Copy" copies: plain text in the
/// poster's language. Names and entries are escaped, so nobody is pinged and
/// nothing is formatted. No line starts with a name.
String buildTeamPickerMessage(FluxerLocalizations l10n, TeamPickerRoll roll) =>
    _lines(l10n, roll, escapePickerMarkdown).join('\n');

/// The same text without the escaping, for a screen reader.
String describeTeamPickerRoll(FluxerLocalizations l10n, TeamPickerRoll roll) =>
    _lines(l10n, roll, (String text) => text).join('\n');

/// Whether [message] is longer than [maxLength]; counted the way the message
/// composer counts.
bool isTeamPickerMessageTooLong(String message, int maxLength) =>
    message.trim().length > maxLength;

List<String> _lines(
  FluxerLocalizations l10n,
  TeamPickerRoll roll,
  String Function(String) escape,
) {
  final int number = roll.rollNumber;
  String name(TeamPickerPerson person) => escape(person.name);
  switch (roll.result) {
    case TeamsResult(:final List<List<TeamPickerPerson>> teams):
      final List<TeamPickerPerson> everyone = _named(<TeamPickerPerson>[
        for (final List<TeamPickerPerson> team in teams) ...team,
      ]);
      int next = 0;
      return <String>[
        l10n.partyTeamPickerPostTeamsTitle(number),
        for (int i = 0; i < teams.length; i++)
          l10n.partyTeamPickerPostTeamLine(
            i + 1,
            <String>[
              for (int j = 0; j < teams[i].length; j++) name(everyone[next++]),
            ].join(', '),
          ),
      ];
    case OrderResult(:final List<TeamPickerOrderEntry> entries):
      final List<TeamPickerPerson> everyone = _named(<TeamPickerPerson>[
        for (final TeamPickerOrderEntry entry in entries) entry.person,
      ]);
      return <String>[
        l10n.partyTeamPickerPostOrderTitle(number),
        for (int i = 0; i < entries.length; i++)
          switch (entries[i].role) {
            null => l10n.partyTeamPickerPostOrderLine(i + 1, name(everyone[i])),
            final String role => l10n.partyTeamPickerPostOrderRoleLine(
              i + 1,
              name(everyone[i]),
              escape(_item(role)),
            ),
          },
      ];
    case PersonResult(:final TeamPickerPerson person, :final int outOf):
      return <String>[
        l10n.partyTeamPickerPostPersonTitle(outOf, number),
        l10n.partyTeamPickerPostPersonLine(
          name(_named(<TeamPickerPerson>[person]).single),
        ),
      ];
    case ListResult(:final String item, :final int outOf):
      return <String>[
        l10n.partyTeamPickerPostListTitle(number),
        l10n.partyTeamPickerPostListLine(outOf, escape(_item(item))),
      ];
  }
}

List<TeamPickerPerson> _named(List<TeamPickerPerson> people) =>
    disambiguateNames(<TeamPickerPerson>[
      for (final TeamPickerPerson person in people)
        person.withName(
          cleanPickerText(person.name, maxCharacters: _kNumberedNameCharacters),
        ),
    ]);

String _item(String raw) =>
    cleanPickerText(raw, maxCharacters: kTeamPickerMaxItemCharacters);

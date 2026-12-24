import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/now_playing/now_playing_names.dart'
    show cleanAppName;
import 'package:fluxer_app/party/squad_alerts/squad_alert_directory.dart';

/// Longest person name in an alert, in code points.
const int kSquadPersonNameMax = 32;

/// Longest channel or server name in an alert, in code points.
const int kSquadPlaceNameMax = 60;

/// Characters that draw nothing. They stay inside a name (emoji are built
/// with them), but a name made of nothing else would leave a hole.
final RegExp _invisible = RegExp(
  r'[\s\u00AD\u034F\u061C\u115F\u1160\u17B4\u17B5\u180E\u200B-\u200D\u2060-\u2064\u3164\uFE00-\uFE0F\uFEFF\uFFA0]',
);

/// [raw] as one short line: no control or direction-override characters,
/// single spaces, at most [max] code points. Empty when nothing visible is
/// left.
String cleanSquadName(String raw, {required int max}) {
  final String cleaned = cleanAppName(raw);
  if (cleaned.replaceAll(_invisible, '').isEmpty) {
    return '';
  }
  final List<int> points = cleaned.runes.toList(growable: false);
  if (points.length <= max) {
    return cleaned;
  }
  return '${String.fromCharCodes(points.take(max - 1)).trimRight()}…';
}

String _firstName(Iterable<String> candidates, {required int max}) {
  for (final String candidate in candidates) {
    final String cleaned = cleanSquadName(candidate, max: max);
    if (cleaned.isNotEmpty) {
      return cleaned;
    }
  }
  return '';
}

/// "Ada is in #squad", "Ada and Sam are in #squad" or "Ada, Sam and 3 others
/// are in #squad". People without a usable name are counted, not named.
String squadAlertSentence(FluxerLocalizations l10n, SquadAlertNames names) {
  final List<String> known = <String>[
    for (final SquadAlertPerson p in names.people)
      if (_firstName(<String>[p.name, p.storedName], max: kSquadPersonNameMax)
          case final String name when name.isNotEmpty)
        name,
  ];
  final String channel = _firstName(<String>[
    names.channelName,
    names.storedChannelName,
    l10n.partySquadAlertUnknownChannel,
  ], max: kSquadPlaceNameMax);
  final int total = names.people.length;
  if (known.isEmpty) {
    known.add(l10n.partySquadAlertUnknownPerson);
  }
  if (total <= 1) {
    return l10n.partySquadAlertOne(known.first, channel);
  }
  if (known.length == 1) {
    return l10n.partySquadAlertOneAndOthers(known.first, total - 1, channel);
  }
  return total == 2
      ? l10n.partySquadAlertTwo(known[0], known[1], channel)
      : l10n.partySquadAlertMany(known[0], known[1], total - 2, channel);
}

/// The two lines of a desktop notification.
typedef SquadAlertText = ({String title, String body});

/// The notification for [names]. With [redact] it says only that someone is
/// on: no person, channel or server.
SquadAlertText squadAlertDesktopText(
  FluxerLocalizations l10n,
  SquadAlertNames names, {
  required bool redact,
  required String productName,
}) => redact
    ? (title: productName, body: l10n.partySquadAlertRedacted)
    : (
        title: squadAlertSentence(l10n, names),
        body: _firstName(<String>[
          names.guildName,
          names.storedGuildName,
          l10n.partySquadAlertUnknownServer,
        ], max: kSquadPlaceNameMax),
      );

/// The text of the one toast inside Party for everything in [alerts], a line
/// each. With [redact] there is nothing to tell apart, so it is one line.
String squadAlertInAppText(
  FluxerLocalizations l10n,
  Iterable<SquadAlertNames> alerts, {
  required bool redact,
}) => redact
    ? l10n.partySquadAlertRedacted
    : <String>[
        for (final SquadAlertNames names in alerts)
          squadAlertSentence(l10n, names),
      ].join('\n');

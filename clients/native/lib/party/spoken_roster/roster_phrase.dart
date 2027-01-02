import 'dart:ui' show Locale;

import 'package:fluxer_app/features/voice/tts/tts_locale_utils.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/spoken_roster/roster_tracker.dart';

/// The sentence for [names], one entry per person and null where no name can
/// be said. Named people come first, in the order they came or went. With
/// [hideNames] (streamer mode hides personal information) only how many is
/// said. Null when there is nobody to announce.
String? rosterPhrase(
  FluxerLocalizations l10n, {
  required RosterDirection direction,
  required List<String?> names,
  required bool hideNames,
}) {
  final int people = names.length;
  if (people == 0) {
    return null;
  }
  final bool joined = direction == RosterDirection.joined;
  final List<String> known = hideNames
      ? const <String>[]
      : names.nonNulls.toList();
  if (known.isEmpty) {
    if (people == 1) {
      return joined
          ? l10n.partySpokenRosterJoinedSomeone
          : l10n.partySpokenRosterLeftSomeone;
    }
    return joined
        ? l10n.partySpokenRosterJoinedPeople(people)
        : l10n.partySpokenRosterLeftPeople(people);
  }
  final String first = known.first;
  if (people == 1) {
    return joined
        ? l10n.partySpokenRosterJoinedOne(first)
        : l10n.partySpokenRosterLeftOne(first);
  }
  if (people == 2 && known.length == 2) {
    return joined
        ? l10n.partySpokenRosterJoinedTwo(first, known[1])
        : l10n.partySpokenRosterLeftTwo(first, known[1]);
  }
  if (people == 2) {
    return joined
        ? l10n.partySpokenRosterJoinedOneMore(first)
        : l10n.partySpokenRosterLeftOneMore(first);
  }
  return joined
      ? l10n.partySpokenRosterJoinedMany(first, people - 1)
      : l10n.partySpokenRosterLeftMany(first, people - 1);
}

/// The language a voice needs for these sentences: the app's own locale when
/// they are translated into its language, else [stringsLanguage], the
/// language they are really in. Until a locale translates them they are
/// English, and only an English voice reads English.
String rosterSpeechLanguage({
  required String stringsLanguage,
  required Locale appLocale,
}) => appLocale.languageCode == stringsLanguage
    ? formatTtsLocaleTag(appLocale)
    : stringsLanguage;

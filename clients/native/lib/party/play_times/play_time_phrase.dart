// Finds a time the player typed in words ("tonight at 9", "fri 20:30",
// "in 30 min") just before the caret. Pure: the clock, the zone and the
// locale's weekday names come from the caller.

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/play_times/play_time_mask.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';
import 'package:intl/intl.dart';

/// How far before the caret a phrase may start.
const int kPlayTimePhraseLookback = 300;

/// How much text after the caret is read, only to see that the phrase does
/// not go on ("tonight at 9|:30").
const int _kLookahead = 16;

const int _kMinInMinutes = 5;
const int _kMaxInMinutes = 48 * 60;

/// The hour "tonight" starts, and the hour it is over the next morning.
const int _kTonightFrom = 17;
const int _kTonightUntil = 5;

/// A time found in the text: `[start, end)` is the range that says it and
/// `source` the text there.
typedef PlayTimePhrase = ({
  int start,
  int end,
  String source,
  ResolvedPlayTime time,
});

const Map<String, int> _englishWeekdays = <String, int>{
  'monday': DateTime.monday,
  'mon': DateTime.monday,
  'tuesday': DateTime.tuesday,
  'tues': DateTime.tuesday,
  'tue': DateTime.tuesday,
  'wednesday': DateTime.wednesday,
  'wed': DateTime.wednesday,
  'thursday': DateTime.thursday,
  'thurs': DateTime.thursday,
  'thur': DateTime.thursday,
  'thu': DateTime.thursday,
  'friday': DateTime.friday,
  'fri': DateTime.friday,
  'saturday': DateTime.saturday,
  'sat': DateTime.saturday,
  'sunday': DateTime.sunday,
  'sun': DateTime.sunday,
};

/// The full and short weekday names of [localeName], in lower case without a
/// trailing dot, with their [DateTime.weekday]. Empty when the locale has no
/// date data.
Map<String, int> playTimeWeekdayNames(String localeName) {
  final Map<String, int> names = <String, int>{};
  try {
    final symbols = DateFormat.E(localeName).dateSymbols;
    for (final List<String> list in <List<String>>[
      symbols.WEEKDAYS,
      symbols.STANDALONEWEEKDAYS,
      symbols.SHORTWEEKDAYS,
      symbols.STANDALONESHORTWEEKDAYS,
    ]) {
      for (int i = 0; i < list.length && i < 7; i++) {
        final String name = list[i].toLowerCase().replaceFirst(
          RegExp(r'\.$'),
          '',
        );
        if (name.length >= 2) {
          // The list starts on Sunday, which is 7 for DateTime.
          names.putIfAbsent(name, () => i == 0 ? DateTime.sunday : i);
        }
      }
    }
  } on Object {
    // A locale without date data only loses its own weekday names.
    return const <String, int>{};
  }
  return names;
}

typedef _Grammar = ({
  Map<String, int> weekdays,
  RegExp dayThenTime,
  RegExp timeThenDay,
});

Map<String, int>? _grammarNames;
_Grammar? _grammar;

const String _wordStart = r'(?<![\p{L}\p{N}_])';

// A clock number must not be the tail of a larger one, a price or a range.
const String _numberStart = r'(?<![\p{L}\p{N}_:.,/$€£#+\-–—])';

// Ends a phrase: no more word, no further digits (":30", ".5", "-10") and no
// "pm" that was left out.
const String _phraseEnd =
    r'(?![\p{L}\p{N}_]|[:.,/\-–—]\p{N}|\s?[ap]\.?m(?![\p{L}\p{N}]))';

const String _gap = r'[ \t\u00a0]{1,3}';

String _clock(String prefix) =>
    '(?<${prefix}at>at$_gap)?'
    '(?<${prefix}h>[0-9]{1,2})'
    '(?:(?<${prefix}sep>[:.])(?<${prefix}m>[0-9]{2}))?'
    '(?:[ \\t\\u00a0]?(?<${prefix}ap>[ap])(?:m|\\.m\\.?))?';

final RegExp _inPhrase = RegExp(
  '${_wordStart}in$_gap(?:'
  r'(?<h>[0-9]{1,2})[ \t\u00a0]?(?:h|hr|hrs|hour|hours)[ \t\u00a0]?'
  r'(?<hm>[0-9]{1,2})[ \t\u00a0]?(?:m|min|mins|minute|minutes)'
  r'|(?<n>[0-9]{1,4})[ \t\u00a0]?'
  '(?:(?<minutes>m|min|mins|minute|minutes)|h|hr|hrs|hour|hours)'
  ')$_phraseEnd',
  caseSensitive: false,
  unicode: true,
);

_Grammar _grammarFor(Map<String, int> weekdayNames) {
  final _Grammar? cached = _grammar;
  if (cached != null && mapEquals(_grammarNames, weekdayNames)) {
    return cached;
  }
  final Map<String, int> weekdays = <String, int>{
    ..._englishWeekdays,
    ...weekdayNames,
  };
  final List<String> words =
      <String>['today', 'tonight', 'tomorrow', 'tmrw', ...weekdays.keys]
        // Longer words first, so "friday" is not read as "fri".
        ..sort((String a, String b) => b.length.compareTo(a.length));
  final String day = '(?<day>${words.map(RegExp.escape).join('|')})';
  final _Grammar built = (
    weekdays: weekdays,
    dayThenTime: RegExp(
      '$_wordStart$day\\.?$_gap${_clock('')}$_phraseEnd',
      caseSensitive: false,
      unicode: true,
    ),
    timeThenDay: RegExp(
      '$_numberStart${_clock('')}$_gap$day(?![\\p{L}\\p{N}_])',
      caseSensitive: false,
      unicode: true,
    ),
  );
  _grammarNames = Map<String, int>.of(weekdayNames);
  return _grammar = built;
}

/// The last time phrase on the caret's line that ends at or before [caret],
/// or null when there is none, it is ambiguous, or its time has passed.
PlayTimePhrase? findPlayTimePhrase({
  required String text,
  required int caret,
  required DateTime nowUtc,
  required UtcOffsetAt offsetAt,
  required Map<String, int> weekdayNames,
}) {
  if (caret <= 0 || caret > text.length) {
    return null;
  }
  final int lineStart = text.lastIndexOf('\n', caret - 1) + 1;
  final int from = lineStart > caret - kPlayTimePhraseLookback
      ? lineStart
      : caret - kPlayTimePhraseLookback;
  // Cheap way out while somebody types a long message without any number.
  if (!text.substring(from, caret).contains(RegExp('[0-9]'))) {
    return null;
  }
  // The whole text decides what is code: a fence may have opened lines ago.
  final String masked = maskPlayTimeText(text, maskTokens: true);
  int to = masked.indexOf('\n', caret);
  if (to < 0) {
    to = masked.length;
  }
  if (to > caret + _kLookahead) {
    to = caret + _kLookahead;
  }
  // One unit before the window stays in, so a word cut by it is not read as
  // a whole word.
  final int base = from > lineStart ? from - 1 : from;
  final String window = masked.substring(base, to);
  final _Grammar grammar = _grammarFor(weekdayNames);
  final CivilTime now = CivilTime.at(nowUtc, offsetAt);
  final int nowUnix = unixSecondsOf(nowUtc);

  PlayTimePhrase? best;
  void consider(
    RegExp pattern,
    ResolvedPlayTime? Function(RegExpMatch match) resolve,
  ) {
    for (final RegExpMatch match in pattern.allMatches(window, from - base)) {
      final int start = base + match.start;
      final int end = base + match.end;
      if (end > caret) {
        return;
      }
      final PlayTimePhrase? current = best;
      if (current != null &&
          (end < current.end ||
              (end == current.end && start >= current.start))) {
        continue;
      }
      final ResolvedPlayTime? time = resolve(match);
      if (time != null && time.unixSeconds > nowUnix) {
        best = (
          start: start,
          end: end,
          source: text.substring(start, end),
          time: time,
        );
      }
    }
  }

  ResolvedPlayTime? onDay(RegExpMatch match) => _resolveDay(
    match,
    grammar.weekdays,
    now: now,
    nowUnix: nowUnix,
    offsetAt: offsetAt,
  );
  consider(_inPhrase, (RegExpMatch match) => _resolveIn(match, nowUtc));
  consider(grammar.dayThenTime, onDay);
  consider(grammar.timeThenDay, onDay);
  return best;
}

ResolvedPlayTime? _resolveIn(RegExpMatch match, DateTime nowUtc) {
  final String? hours = match.namedGroup('h');
  final int minutes;
  if (hours != null) {
    final int extra = int.parse(match.namedGroup('hm')!);
    if (extra > 59) {
      return null;
    }
    minutes = int.parse(hours) * 60 + extra;
  } else {
    final int count = int.parse(match.namedGroup('n')!);
    minutes = match.namedGroup('minutes') != null ? count : count * 60;
  }
  if (minutes < _kMinInMinutes || minutes > _kMaxInMinutes) {
    return null;
  }
  final int milliseconds =
      nowUtc.millisecondsSinceEpoch + minutes * Duration.millisecondsPerMinute;
  final int wholeMinutes = (milliseconds / Duration.millisecondsPerMinute)
      .ceil();
  return (unixSeconds: wholeMinutes * 60, shifted: false);
}

/// A clock time as written: `explicit` when am/pm, minutes or a 24-hour
/// value settle which half of the day is meant.
typedef _Clock = ({int hour, int minute, bool explicit, bool marked});

_Clock? _readClock(RegExpMatch match) {
  final int hour = int.parse(match.namedGroup('h')!);
  final String? minuteText = match.namedGroup('m');
  final int minute = minuteText == null ? 0 : int.parse(minuteText);
  final String? half = match.namedGroup('ap')?.toLowerCase();
  if (minute > 59) {
    return null;
  }
  if (half != null) {
    if (hour < 1 || hour > 12) {
      return null;
    }
    return (
      hour: hour % 12 + (half == 'p' ? 12 : 0),
      minute: minute,
      explicit: true,
      marked: true,
    );
  }
  if (hour > 23) {
    return null;
  }
  if (minuteText != null) {
    // "20.30" without am or pm could be a version or a score.
    return match.namedGroup('sep') == '.'
        ? null
        : (hour: hour, minute: minute, explicit: true, marked: false);
  }
  return (
    hour: hour,
    minute: 0,
    explicit: hour >= 13 && match.namedGroup('at') != null,
    marked: false,
  );
}

bool _isTonight(int hour) => hour >= _kTonightFrom || hour < _kTonightUntil;

ResolvedPlayTime? _resolveDay(
  RegExpMatch match,
  Map<String, int> weekdays, {
  required CivilTime now,
  required int nowUnix,
  required UtcOffsetAt offsetAt,
}) {
  final _Clock? clock = _readClock(match);
  if (clock == null) {
    return null;
  }
  final String day = match.namedGroup('day')!.toLowerCase();
  ResolvedPlayTime at(int days, int hour) =>
      resolveCivil(now.onDay(days, hour: hour, minute: clock.minute), offsetAt);

  if (day == 'tonight') {
    int hour = clock.hour;
    if (!clock.explicit) {
      // "tonight at 9" is the evening; 12 and a bare 13 to 23 stay unclear.
      if (hour < 1 || hour > 11) {
        return null;
      }
      hour += 12;
    } else if (!clock.marked && !_isTonight(hour) && hour < 12) {
      hour += 12;
    }
    if (!_isTonight(hour)) {
      return null;
    }
    if (hour >= _kTonightFrom) {
      return at(0, hour);
    }
    // After midnight: the coming night, or what is left of this one.
    final ResolvedPlayTime today = at(0, hour);
    return now.hour < _kTonightUntil && today.unixSeconds > nowUnix
        ? today
        : at(1, hour);
  }
  if (!clock.explicit) {
    return null;
  }
  switch (day) {
    case 'today':
      return at(0, clock.hour);
    case 'tomorrow' || 'tmrw':
      return at(1, clock.hour);
  }
  final int? weekday = weekdays[day];
  if (weekday == null) {
    return null;
  }
  final int days = (weekday - now.weekday) % 7;
  final ResolvedPlayTime next = at(days, clock.hour);
  return next.unixSeconds > nowUnix ? next : at(days + 7, clock.hour);
}

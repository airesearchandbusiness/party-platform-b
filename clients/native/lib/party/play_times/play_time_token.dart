// The `<t:unix:style>` text that every client draws in its reader's own time
// zone: writing it, and finding it in a message. Pure.

import 'package:fluxer_app/party/play_times/play_time_mask.dart';

/// How far ahead a time in a message may be to get a reminder.
const int kPlayTimeHorizonSeconds = 366 * 24 * 60 * 60;

/// How many times of one message are offered.
const int kPlayTimesPerMessage = 5;

/// The largest value the message parser accepts.
const int _kParserMaximum = 8640000000000;

/// What the picker inserts: the full date and time, and how long until then.
String playTimeToken(int unixSeconds) =>
    '<t:$unixSeconds:F> (<t:$unixSeconds:R>)';

/// What a typed phrase becomes, inside its sentence.
String playTimeInlineToken(int unixSeconds) => '<t:$unixSeconds:f>';

/// The parser's rules: digits only, an optional style of which only the
/// first character counts, and no third part.
final RegExp _token = RegExp('<t:([0-9]+)(?::[tTdDfFsSR][^:>]*)?>');

/// The distinct times in [content] that lie after [nowUnix] and within
/// [kPlayTimeHorizonSeconds], in message order, at most
/// [kPlayTimesPerMessage]. Code and spoilers are skipped.
List<int> futurePlayTimes(String content, {required int nowUnix}) {
  if (!content.contains('<t:')) {
    return const <int>[];
  }
  final Set<int> times = <int>{};
  final String visible = maskPlayTimeText(content, maskTokens: false);
  for (final RegExpMatch match in _token.allMatches(visible)) {
    // Null when the digits do not fit an integer.
    final int? unix = int.tryParse(match.group(1)!);
    if (unix == null ||
        unix > _kParserMaximum ||
        unix <= nowUnix ||
        unix > nowUnix + kPlayTimeHorizonSeconds) {
      continue;
    }
    times.add(unix);
    if (times.length == kPlayTimesPerMessage) {
      break;
    }
  }
  return times.toList(growable: false);
}

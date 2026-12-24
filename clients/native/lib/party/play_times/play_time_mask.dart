// Blanks out the parts of a message where a time is not plain text, keeping
// every offset: each masked UTF-16 unit becomes one space.

import 'dart:typed_data';

const int _backslash = 0x5C;
const int _backtick = 0x60;
const int _pipe = 0x7C;
const int _space = 0x20;
const int _newline = 0x0A;

final RegExp _url = RegExp(
  r'(?:[a-z][a-z0-9+.-]{1,20}://|www\.)[^\s<>]+',
  caseSensitive: false,
);
final RegExp _linkTarget = RegExp(r'\]\([^)\n]*\)?');
final RegExp _angleToken = RegExp(r'<[^<>\n]*>');

/// [text] with code spans, code fences (an open one runs to the end of the
/// text), spoilers and escaped characters replaced by spaces of the same
/// length. With [maskTokens], also URLs, link targets and `<...>` tokens.
/// Line breaks are kept.
String maskPlayTimeText(String text, {required bool maskTokens}) {
  final Uint16List units = Uint16List.fromList(text.codeUnits);

  void blank(int start, int end) {
    for (int i = start; i < end; i++) {
      if (units[i] != _newline) {
        units[i] = _space;
      }
    }
  }

  // An unmatched marker is ordinary text. Remembering that none is left
  // keeps the scan linear however many unmatched markers there are.
  final List<bool> noMoreSpans = <bool>[false, false, false];
  bool noMoreSpoilers = false;
  int i = 0;
  while (i < units.length) {
    final int unit = units[i];
    if (unit == _backslash && i + 1 < units.length) {
      blank(i, i + 2);
      i += 2;
    } else if (unit == _backtick) {
      final int run = _runLength(units, i);
      if (run >= 3) {
        final int close = _findRun(units, i + run, atLeast: 3);
        final int end = close < 0
            ? units.length
            : close + _runLength(units, close);
        blank(i, end);
        i = end;
      } else {
        final int close = noMoreSpans[run]
            ? -1
            : _findRun(units, i + run, exactly: run);
        if (close < 0) {
          noMoreSpans[run] = true;
          i += run;
        } else {
          blank(i, close + run);
          i = close + run;
        }
      }
    } else if (unit == _pipe &&
        !noMoreSpoilers &&
        i + 1 < units.length &&
        units[i + 1] == _pipe) {
      final int close = text.indexOf('||', i + 2);
      if (close < 0) {
        noMoreSpoilers = true;
        i += 2;
      } else {
        blank(i, close + 2);
        i = close + 2;
      }
    } else {
      i++;
    }
  }
  final String masked = String.fromCharCodes(units);
  if (!maskTokens) {
    return masked;
  }
  String spaces(Match match) => ' ' * (match.end - match.start);
  return masked
      .replaceAllMapped(_linkTarget, spaces)
      .replaceAllMapped(_angleToken, spaces)
      .replaceAllMapped(_url, spaces);
}

int _runLength(List<int> units, int start) {
  int end = start;
  while (end < units.length && units[end] == _backtick) {
    end++;
  }
  return end - start;
}

int _findRun(List<int> units, int from, {int? exactly, int atLeast = 1}) {
  int i = from;
  while (i < units.length) {
    if (units[i] != _backtick) {
      i++;
      continue;
    }
    final int run = _runLength(units, i);
    if (exactly == null ? run >= atLeast : run == exactly) {
      return i;
    }
    i += run;
  }
  return -1;
}

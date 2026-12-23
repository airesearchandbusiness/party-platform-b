import 'dart:math' as math;
import 'dart:typed_data';

import 'package:fluxer_app/party/lobby_codes/party_code.dart';
import 'package:fluxer_app/party/lobby_codes/party_code_labels.dart';

/// The lobby codes, server addresses and console connect lines in a
/// message, in text order, at most [kPartyCodesPerMessage].
///
/// Pure and never throws. [content] is written by other people, so this is a
/// forward scanner with bounded work per position and no regular
/// expressions: nothing a message holds can make it backtrack. It prefers a
/// miss to a wrong code: the player can always copy the message text.
List<PartyCode> detectPartyCodes(String content) => content.isEmpty
    ? const <PartyCode>[]
    : List<PartyCode>.unmodifiable(_Scanner(content).run());

const int _kTab = 0x09;
const int _kNewline = 0x0A;
const int _kSpace = 0x20;
const int _kQuote = 0x22;
const int _kStar = 0x2A;
const int _kPlus = 0x2B;
const int _kComma = 0x2C;
const int _kHyphen = 0x2D;
const int _kDot = 0x2E;
const int _kSlash = 0x2F;
const int _kZero = 0x30;
const int _kColon = 0x3A;
const int _kSemicolon = 0x3B;
const int _kLess = 0x3C;
const int _kEquals = 0x3D;
const int _kGreater = 0x3E;
const int _kAt = 0x40;
const int _kBackslash = 0x5C;
const int _kUnderscore = 0x5F;
const int _kBacktick = 0x60;
const int _kPipe = 0x7C;
const int _kTilde = 0x7E;
const int _kWideColon = 0xFF1A;

/// Ignored text is replaced by these before the scan. They match nothing,
/// so nothing joins across it. Real control characters become [_kIgnored].
const int _kIgnored = 0;
const int _kIgnoredSpoiler = 1;
const int _kIgnoredAngle = 2;

/// Longest angle token that is recognised (`<a:emoji_name:id>`).
const int _kMaxAngleToken = 80;

/// Longest token looked at as a code, just past the longest valid one.
const int _kMaxCodeToken = 20;
const int _kMinHostPort = 1024;
const int _kMaxPort = 65535;

typedef _Address = ({int end, bool hasPort});
typedef _Label = ({Uint16List units, bool spaceless, _LabelKind kind});
typedef _Password = ({String? value, int end});

enum _LabelKind { strong, weak, server }

final Map<int, List<_Label>> _labels = _buildLabels();

/// First code unit to the labels that start with it, longest first.
Map<int, List<_Label>> _buildLabels() {
  final Map<int, List<_Label>> map = <int, List<_Label>>{};
  void add(Iterable<String> texts, _LabelKind kind, {required bool spaceless}) {
    for (final String text in texts) {
      map.putIfAbsent(text.codeUnitAt(0), () => <_Label>[]).add((
        units: Uint16List.fromList(text.codeUnits),
        spaceless: spaceless,
        kind: kind,
      ));
    }
  }

  add(kLobbyCodeLabels, _LabelKind.strong, spaceless: false);
  add(kSpacelessLobbyCodeLabels, _LabelKind.strong, spaceless: true);
  add(<String>[kWeakCodeLabel], _LabelKind.weak, spaceless: false);
  add(kServerLabels, _LabelKind.server, spaceless: false);
  add(kSpacelessServerLabels, _LabelKind.server, spaceless: true);
  for (final List<_Label> labels in map.values) {
    labels.sort((_Label a, _Label b) => b.units.length - a.units.length);
  }
  return map;
}

final Uint16List _connectWord = Uint16List.fromList('connect'.codeUnits);
final Uint16List _passwordWord = Uint16List.fromList('password'.codeUnits);

bool _isDigit(int c) => c >= 0x30 && c <= 0x39;
bool _isUpper(int c) => c >= 0x41 && c <= 0x5A;
bool _isAsciiLetter(int c) => _isUpper(c) || (c >= 0x61 && c <= 0x7A);
bool _isAsciiAlnum(int c) => _isDigit(c) || _isAsciiLetter(c);

bool _isSpaceUnit(int c) =>
    c == _kSpace ||
    c == _kTab ||
    c == 0x0D ||
    c == 0xA0 ||
    c == 0x1680 ||
    (c >= 0x2000 && c <= 0x200A) ||
    c == 0x202F ||
    c == 0x205F ||
    c == 0x3000;

bool _isNewlineUnit(int c) =>
    c == _kNewline || c == 0x0B || c == 0x0C || c == 0x2028 || c == 0x2029;

/// Characters that show as nothing: soft hyphen, zero width space, word
/// joiner, direction marks and the like. Phones, office apps and web pages
/// leave them in pasted text. They never end a token: "4821", one of these,
/// "99" looks like 482199.
bool _isInvisible(int c) =>
    c == 0xAD ||
    c == 0x180E ||
    c == 0x200B ||
    c == 0x200E ||
    c == 0x200F ||
    (c >= 0x202A && c <= 0x202E) ||
    (c >= 0x2060 && c <= 0x206F) ||
    c == 0xFEFF;

/// The ASCII hyphen and what is typed or pasted in its place: Unicode,
/// non-breaking and figure hyphens, en and em dash, minus.
bool _isDash(int c) =>
    c == _kHyphen || (c >= 0x2010 && c <= 0x2014) || c == 0x2212;

/// Markdown marks that may be gone from the shown text.
bool _isMark(int c) =>
    c == _kStar || c == _kUnderscore || c == _kTilde || c == _kBacktick;

/// Han, kana and hangul, which are written against a code without a space.
bool _isEastAsian(int c) =>
    (c >= 0x3041 && c <= 0x30FF) ||
    (c >= 0x3400 && c <= 0x9FFF) ||
    (c >= 0xAC00 && c <= 0xD7AF) ||
    (c >= 0xF900 && c <= 0xFAFF);

/// Whether [c] is part of a word. Beyond ASCII this is a coarse split:
/// punctuation, symbol and emoji blocks are not, everything else (letters,
/// combining marks, joiners) is, so an unknown unit makes a token longer and
/// the match fails instead of cutting a code short.
bool _isWord(int c) {
  if (c < 0x80) {
    return _isAsciiAlnum(c);
  }
  if (c < 0xC0) {
    return c == 0xAA || c == 0xB5 || c == 0xBA;
  }
  if (c == 0xD7 || c == 0xF7 || _isInvisible(c)) {
    return false;
  }
  if (c >= 0x2000 && c <= 0x2BFF) {
    return c == 0x200C || c == 0x200D || (c >= 0x20D0 && c <= 0x20FF);
  }
  return !((c >= 0x2E00 && c <= 0x2E7F) ||
      (c >= 0x3000 && c <= 0x303F) ||
      c == 0x30FB ||
      (c >= 0xD800 && c <= 0xDFFF) ||
      (c >= 0xFF00 && c <= 0xFF0F) ||
      (c >= 0xFF1A && c <= 0xFF20) ||
      (c >= 0xFF3B && c <= 0xFF40) ||
      (c >= 0xFF5B && c <= 0xFF65));
}

/// The closing counterpart of a quote, bracket or Markdown mark that can
/// stand directly before a token, or 0 when [c] is not one.
int _closerOf(int c) => switch (c) {
  _kStar || _kUnderscore || _kTilde || _kBacktick || _kQuote || 0x27 => c,
  0x28 => 0x29, // ( )
  0x5B => 0x5D, // [ ]
  0x7B => 0x7D, // { }
  0xAB => 0xBB, // « »
  0x201C => 0x201D, // “ ”
  0x2018 => 0x2019, // ‘ ’
  0x201E => 0x201C, // „ “
  0x300C => 0x300D, // 「 」
  0x300E => 0x300F, // 『 』
  0x3010 => 0x3011, // 【 】
  0xFF08 => 0xFF09, // （ ）
  _ => 0,
};

bool _isCloser(int c) => switch (c) {
  _kStar || _kUnderscore || _kTilde || _kBacktick || _kQuote || 0x27 => true,
  0x29 || 0x5D || 0x7D || 0xBB || 0x201C || 0x201D || 0x2019 => true,
  0x300D || 0x300F || 0x3011 || 0xFF09 => true,
  _ => false,
};

bool _isOpener(int c) => _closerOf(c) != 0;

/// A password character that means the same in the message, in the chip's
/// copy and in a game console.
bool _isPasswordUnit(int c) =>
    c > _kSpace &&
    c <= _kTilde &&
    c != _kSemicolon &&
    c != _kQuote &&
    c != 0x27 &&
    c != _kBacktick &&
    c != _kPipe &&
    c != _kBackslash;

class _Scanner {
  _Scanner(this.content)
    : cut = content.length > kPartyCodeScanLimit,
      n = math.min(content.length, kPartyCodeScanLimit);

  final String content;

  /// Whether the message goes on past [n].
  final bool cut;

  /// End of the scanned text.
  int n;

  /// The text with ignored parts, line breaks and spaces normalised.
  late final Uint16List _u = Uint16List(n);

  /// [_u] in lower case.
  late final Uint16List _f = Uint16List(n);

  /// 1 inside a fenced block, where only connect lines count.
  late final Uint8List _fenced = Uint8List(n);

  final List<PartyCode> _found = <PartyCode>[];
  final Set<String> _copyTexts = <String>{};

  /// What the current line held before a connect command: a usable
  /// `password x;`, or a sign that a password cannot be copied.
  _Password? _before;
  int _beforeStart = -1;
  bool _passwordLost = false;

  int _at(int i) => i >= 0 && i < n ? _u[i] : _kIgnored;
  int _raw(int i) =>
      i >= 0 && i < content.length ? content.codeUnitAt(i) : _kIgnored;

  List<PartyCode> run() {
    if (cut) {
      while (n > 0 &&
          !_isSpaceUnit(_raw(n - 1)) &&
          !_isNewlineUnit(_raw(n - 1))) {
        n--;
      }
      if (n == 0) {
        return _found;
      }
    }
    _normalise();
    _ignoreLinks();
    _ignoreMarkup();
    for (int i = 0; i < n; i++) {
      _f[i] = _fold(_u[i]);
    }
    int p = 0;
    while (p < n && _found.length < kPartyCodesPerMessage) {
      p = _step(p);
    }
    return _found;
  }

  /// Lower case, unless that changes the length and so every offset after
  /// it (the Turkish dotted capital I).
  int _fold(int c) {
    if (c < 0x80) {
      return _isUpper(c) ? c + 0x20 : c;
    }
    if (!_isWord(c)) {
      return c;
    }
    final String lower = String.fromCharCode(c).toLowerCase();
    return lower.length == 1 ? lower.codeUnitAt(0) : c;
  }

  // ---------------------------------------------------------------------
  // Text that never counts

  void _normalise() {
    for (int i = 0; i < n; i++) {
      final int c = content.codeUnitAt(i);
      _u[i] = _isSpaceUnit(c)
          ? _kSpace
          : _isNewlineUnit(c)
          ? _kNewline
          : c < _kSpace || c == 0x7F
          ? _kIgnored
          : c;
    }
  }

  void _ignore(int from, int to, int marker) {
    for (int i = from; i < to && i < n; i++) {
      _u[i] = marker;
    }
  }

  /// Whole words with "://" in them or starting with "www.".
  void _ignoreLinks() {
    int i = 0;
    while (i < n) {
      if (_u[i] == _kSpace || _u[i] == _kNewline) {
        i++;
        continue;
      }
      final int start = i;
      bool link = false;
      while (i < n && _u[i] != _kSpace && _u[i] != _kNewline) {
        if (_u[i] == _kColon &&
            _at(i + 1) == _kSlash &&
            _at(i + 2) == _kSlash) {
          link = true;
        }
        i++;
      }
      int first = start;
      while (first < i && _isOpener(_u[first])) {
        first++;
      }
      if (link || _isWww(first)) {
        _ignore(start, i, _kIgnored);
      }
    }
  }

  bool _isWww(int i) {
    for (int k = 0; k < 3; k++) {
      if (_at(i + k) | 0x20 != 0x77) {
        return false;
      }
    }
    return _at(i + 3) == _kDot;
  }

  /// Spoilers, mentions and other angle tokens, quoted lines and the edges
  /// of fenced blocks.
  ///
  /// A closing marker that is not found once is never searched for again.
  /// The search goes past the cut, so a spoiler that ends there stays one.
  void _ignoreMarkup() {
    bool spoilerCloses = true;
    bool fenceCloses = true;
    bool lineStart = true;
    int i = 0;
    while (i < n) {
      final int c = _raw(i);
      if (_isNewlineUnit(c)) {
        lineStart = true;
        i++;
        continue;
      }
      if (lineStart && _isSpaceUnit(c)) {
        i++;
        continue;
      }
      if (lineStart && c == _kGreater) {
        if (_raw(i + 1) == _kGreater &&
            _raw(i + 2) == _kGreater &&
            _isSpaceUnit(_raw(i + 3))) {
          _ignore(i, n, _kIgnored);
          return;
        }
        if (_isSpaceUnit(_raw(i + 1))) {
          while (i < n && !_isNewlineUnit(_raw(i))) {
            _u[i++] = _kIgnored;
          }
          continue;
        }
      }
      lineStart = false;
      if (c == _kPipe && _raw(i + 1) == _kPipe) {
        final int open = _runEnd(i, _kPipe);
        final int close = spoilerCloses ? content.indexOf('||', open) : -1;
        if (close >= 0) {
          final int end = _runEnd(close, _kPipe);
          _ignore(i, end, _kIgnoredSpoiler);
          i = end;
        } else {
          spoilerCloses = false;
          i = open;
        }
        continue;
      }
      if (c == _kBacktick) {
        final int open = _runEnd(i, _kBacktick);
        final int close = fenceCloses && open - i >= 3
            ? content.indexOf('```', open)
            : -1;
        if (close >= 0) {
          final int end = _runEnd(close, _kBacktick);
          // The fence ends a line, whether or not one is there.
          _ignore(i, open, _kNewline);
          _ignore(close, end, _kNewline);
          for (int k = open; k < close && k < n; k++) {
            _fenced[k] = 1;
          }
          i = end;
        } else {
          fenceCloses = fenceCloses && open - i < 3;
          i = open;
        }
        continue;
      }
      if (c == _kLess) {
        final int end = _angleTokenEnd(i);
        if (end > 0) {
          _ignore(i, end, _kIgnoredAngle);
          i = end;
          continue;
        }
      }
      i++;
    }
  }

  int _runEnd(int i, int unit) {
    int end = i;
    while (end < content.length && content.codeUnitAt(end) == unit) {
      end++;
    }
    return end;
  }

  /// The end of a mention, emoji, timestamp or link in angle brackets that
  /// starts at [i], or -1.
  int _angleTokenEnd(int i) {
    final int first = _raw(i + 1);
    final int second = _raw(i + 2);
    final bool known =
        first == _kAt ||
        first == 0x23 || // <#channel>
        first == _kColon ||
        first == _kSlash ||
        ((first == 0x61 || first == 0x74) && second == _kColon) || // a: t:
        (first == 0x69 && second == 0x64 && _raw(i + 3) == _kColon); // id:
    if (!known) {
      return -1;
    }
    for (int k = i + 1; k < i + _kMaxAngleToken; k++) {
      final int c = _raw(k);
      if (c == _kGreater) {
        return k + 1;
      }
      if (c <= _kSpace || c == _kLess || _isSpaceUnit(c)) {
        return -1;
      }
    }
    return -1;
  }

  // ---------------------------------------------------------------------
  // The scan

  /// Looks at [p] and returns where to look next, always past [p].
  int _step(int p) {
    final int c = _u[p];
    if (c == _kNewline) {
      _startCommand();
      return p + 1;
    }
    if (c == _kIgnoredSpoiler) {
      // It may hide the password of a connect line.
      _passwordLost = true;
      return p + 1;
    }
    if (!_isWord(c)) {
      return p + 1;
    }
    final bool boundary = _wordStartsAt(p);
    if (boundary) {
      if (_wordAt(p, _connectWord)) {
        final int end = _connect(p);
        if (end > p) {
          return end;
        }
      } else if (_wordAt(p, _passwordWord)) {
        return _passwordBefore(p);
      }
    }
    if (_fenced[p] != 0) {
      return p + 1;
    }
    if (boundary && _isDigit(c)) {
      final _Address? address = _ipv4(p);
      if (address != null && address.hasPort) {
        _addAddress(p, address.end);
        return address.end;
      }
    }
    for (final _Label label in _labels[_f[p]] ?? const <_Label>[]) {
      if (!label.spaceless && !boundary) {
        continue;
      }
      final int labelEnd = _labelEnd(p, label);
      if (labelEnd < 0) {
        continue;
      }
      final int end = switch (label.kind) {
        _LabelKind.server => _labelledAddress(labelEnd),
        _LabelKind.strong => _lobbyCode(p, labelEnd, strong: true),
        _LabelKind.weak =>
          _weakLabelCounts(p) ? _lobbyCode(p, labelEnd, strong: false) : -1,
      };
      if (end > p) {
        return end;
      }
    }
    return p + 1;
  }

  void _add(PartyCode code) {
    if (_copyTexts.add(code.copyText)) {
      _found.add(code);
    }
  }

  void _addAddress(int start, int end) {
    final String text = content.substring(start, end);
    _add(
      PartyCode(
        kind: PartyCodeKind.address,
        copyText: text,
        displayText: text,
        start: start,
      ),
    );
  }

  /// Whether a word, address or label may start at [p]. Underscores before
  /// it are italics unless a word stands before them.
  bool _wordStartsAt(int p) {
    int q = p - 1;
    while (q >= 0 && (_u[q] == _kUnderscore || _isInvisible(_u[q]))) {
      q--;
    }
    final int c = _at(q);
    return !_isWord(c) &&
        c != _kDot &&
        c != _kHyphen &&
        c != _kAt &&
        c != _kSlash &&
        c != _kPlus &&
        c != _kBackslash;
  }

  bool _unitsAt(int p, Uint16List units) {
    if (p + units.length > n) {
      return false;
    }
    for (int k = 0; k < units.length; k++) {
      if (_f[p + k] != units[k]) {
        return false;
      }
    }
    return true;
  }

  bool _wordAt(int p, Uint16List word) {
    if (!_unitsAt(p, word)) {
      return false;
    }
    final int next = _at(p + word.length);
    return !_isWord(next) && next != _kUnderscore;
  }

  /// The end of [label] at [p], or -1. A space in it matches up to three
  /// spaces, one hyphen or nothing.
  int _labelEnd(int p, _Label label) {
    int q = p;
    for (final int unit in label.units) {
      if (unit == _kSpace) {
        if (_at(q) == _kHyphen) {
          q++;
        } else {
          for (int k = 0; k < 3 && _at(q) == _kSpace; k++) {
            q++;
          }
        }
      } else if (q < n && _f[q] == unit) {
        q++;
      } else {
        return -1;
      }
    }
    return label.spaceless || !_isWord(_at(q)) ? q : -1;
  }

  int _skipSpaces(int p) {
    int q = p;
    while (_at(q) == _kSpace) {
      q++;
    }
    return q;
  }

  // ---------------------------------------------------------------------
  // Addresses

  /// Whether the token that ended at [end] really ends there. A full stop
  /// at the end of a sentence is fine.
  bool _addressEndsAt(int end) {
    final int q = _skipWrapped(end, _isInvisible, spaces: false);
    final int next = _at(q);
    if (_isWord(next)) {
      return _isEastAsian(next);
    }
    if (next == _kDot || next == _kIgnored || _isDash(next)) {
      return next != _kHyphen &&
          !_isWord(_at(_skipWrapped(q + 1, _isInvisible, spaces: false)));
    }
    if (_isMark(next)) {
      final int after = _at(
        _skipWrapped(
          q,
          (int c) => _isMark(c) || _isInvisible(c),
          spaces: false,
        ),
      );
      return !_isWord(after) || _isEastAsian(after);
    }
    return switch (next) {
      _kSlash || _kColon || _kAt || _kBackslash || _kIgnoredSpoiler => false,
      _ => true,
    };
  }

  /// An IPv4 address with an optional port at [p]. A port that is there but
  /// wrong makes the whole address wrong.
  _Address? _ipv4(int p) {
    int q = p;
    int first = 0;
    int second = 0;
    for (int octet = 0; octet < 4; octet++) {
      if (octet > 0) {
        if (_at(q) != _kDot) {
          return null;
        }
        q++;
      }
      final int start = q;
      int value = 0;
      while (q - start < 3 && _isDigit(_at(q))) {
        value = value * 10 + _at(q) - _kZero;
        q++;
      }
      if (q == start ||
          value > 255 ||
          (q - start > 1 && _at(start) == _kZero)) {
        return null;
      }
      if (octet == 0) {
        first = value;
      } else if (octet == 1) {
        second = value;
      }
    }
    // Unusable for a server: this network, loopback, link-local, multicast
    // and reserved. Private ranges stay, for LAN parties.
    if (first == 0 ||
        first == 127 ||
        first >= 224 ||
        (first == 169 && second == 254)) {
      return null;
    }
    final int portEnd = _port(q, min: 1);
    if (portEnd > 0) {
      return (end: portEnd, hasPort: true);
    }
    return _addressEndsAt(q) ? (end: q, hasPort: false) : null;
  }

  /// The end of a valid `:port` at [p] that ends the token, or -1.
  int _port(int p, {required int min}) {
    if (_at(p) != _kColon) {
      return -1;
    }
    int q = p + 1;
    int value = 0;
    while (q - p <= 5 && _isDigit(_at(q))) {
      value = value * 10 + _at(q) - _kZero;
      q++;
    }
    return q > p + 1 &&
            _at(p + 1) != _kZero &&
            value >= min &&
            value <= _kMaxPort &&
            _addressEndsAt(q)
        ? q
        : -1;
  }

  /// A host name with a port at [p].
  _Address? _host(int p) {
    int q = p;
    int labelStart = p;
    int dots = 0;
    bool lettersOnly = true;
    while (q - p <= kPartyHostMaxLength) {
      final int c = _at(q);
      if (_isAsciiAlnum(c) || c == _kHyphen) {
        lettersOnly = lettersOnly && _isAsciiLetter(c);
        q++;
        continue;
      }
      if (q == labelStart ||
          q - labelStart > 63 ||
          _at(labelStart) == _kHyphen ||
          _at(q - 1) == _kHyphen) {
        return null;
      }
      if (c == _kDot) {
        dots++;
        q++;
        labelStart = q;
        lettersOnly = true;
        continue;
      }
      if (dots == 0 || !lettersOnly) {
        return null;
      }
      final int end = _port(q, min: _kMinHostPort);
      return end > 0 ? (end: end, hasPort: true) : null;
    }
    return null;
  }

  _Address? _addressAt(int p) => _ipv4(p) ?? _host(p);

  /// The address after a server label that ended at [p], or -1. Needs ':'
  /// or '=' between them.
  int _labelledAddress(int p) {
    int q = _skipWrapped(p, _isCloser);
    final int separator = _at(q);
    if (separator != _kColon &&
        separator != _kWideColon &&
        separator != _kEquals) {
      return -1;
    }
    q = _skipWrapped(q + 1, (int c) => _isOpener(c) || _isCloser(c));
    final _Address? address = _addressAt(q);
    if (address == null) {
      return -1;
    }
    _addAddress(q, address.end);
    return address.end;
  }

  int _skipWrapped(int p, bool Function(int) isWrapper, {bool spaces = true}) {
    int q = p;
    while ((spaces && _at(q) == _kSpace) || isWrapper(_at(q))) {
      q++;
    }
    return q;
  }

  // ---------------------------------------------------------------------
  // Connect lines

  void _startCommand() {
    _before = null;
    _beforeStart = -1;
    _passwordLost = false;
  }

  /// The connect command at [p], or -1. What is copied is rebuilt from the
  /// checked address and password alone: in a game console ';' starts
  /// another command, so nothing else on the line may come along.
  int _connect(int p) {
    int q = p + _connectWord.length;
    if (_at(q) != _kSpace) {
      return -1;
    }
    q = _skipSpaces(q);
    final bool quoted = _at(q) == _kQuote;
    if (quoted) {
      q++;
    }
    final int addressStart = q;
    final _Address? address = _addressAt(q);
    if (address == null) {
      return -1;
    }
    q = address.end;
    if (quoted) {
      if (_at(q) != _kQuote || !_addressEndsAt(q + 1)) {
        return -1;
      }
      q++;
    }
    final String host = content.substring(addressStart, address.end);
    final _Password? before = _before;
    final int start = before == null ? p : _beforeStart;
    final _Password? after = _passwordAfter(q, _closersBefore(start));
    final bool lost =
        _passwordLost ||
        (after != null && after.value == null) ||
        (before != null && after != null);
    _startCommand();
    if (lost) {
      // Half a line would fail in the game with a confusing message.
      _addAddress(addressStart, address.end);
      return after?.value != null ? after!.end : q;
    }
    final String? password = (before ?? after)?.value;
    _add(
      PartyCode(
        kind: PartyCodeKind.connect,
        copyText: password == null
            ? 'connect $host'
            : before != null
            ? 'password $password; connect $host'
            : 'connect $host; password $password',
        displayText: host,
        hasPassword: password != null,
        start: start,
      ),
    );
    return after?.end ?? q;
  }

  /// Remembers a `password x;` for the connect command after it, and
  /// returns where to go on.
  int _passwordBefore(int p) {
    final int end = p + _passwordWord.length;
    if (_before == null && !_passwordLost && _isCommandStart(p)) {
      final _Password password = _passwordValue(end, <List<int>>[
        _closersBefore(p),
      ]);
      final int next = _skipSpaces(password.end);
      if (password.value != null && _at(next) == _kSemicolon) {
        _before = password;
        _beforeStart = p;
        return next + 1;
      }
    }
    _passwordLost = true;
    return end;
  }

  bool _isCommandStart(int p) {
    int q = p - 1;
    while (q >= 0 && (_u[q] == _kSpace || _isOpener(_u[q]))) {
      q--;
    }
    return q < 0 || _u[q] == _kNewline || _u[q] == _kSemicolon;
  }

  /// What closes the quotes, brackets and Markdown marks directly before
  /// [p], innermost first.
  List<int> _closersBefore(int p) {
    final List<int> closers = <int>[];
    for (int q = p - 1; closers.length < 8 && _isOpener(_at(q)); q--) {
      closers.add(_closerOf(_u[q]));
    }
    return closers;
  }

  bool _closersAt(int p, List<int> closers) {
    for (int k = 0; k < closers.length; k++) {
      if (_at(p + k) != closers[k]) {
        return false;
      }
    }
    return closers.isNotEmpty;
  }

  /// The password that belongs to a connect command whose address ended at
  /// [p]: null when the rest of the line has none, a null value when there
  /// is one that cannot be copied.
  _Password? _passwordAfter(int p, List<int> closers) {
    int q = p;
    List<int> open = closers;
    if (_closersAt(q, open)) {
      q += open.length;
      open = const <int>[];
    }
    bool commandStart = false;
    bool inQuotes = false;
    while (q < n && _u[q] != _kNewline) {
      final int c = _u[q];
      if (c == _kIgnoredSpoiler) {
        return (value: null, end: q);
      }
      if (c == _kSemicolon) {
        commandStart = true;
        q++;
        continue;
      }
      if (c == _kQuote) {
        inQuotes = !inQuotes;
      }
      if (c == _kSpace || _isOpener(c)) {
        q++;
        continue;
      }
      if (!_isWord(c)) {
        commandStart = false;
        q++;
        continue;
      }
      if (_wordAt(q, _connectWord)) {
        return null;
      }
      if (_wordAt(q, _passwordWord)) {
        return commandStart && !inQuotes
            ? _passwordValue(q + _passwordWord.length, <List<int>>[
                _closersBefore(q),
                open,
              ], endsLine: true)
            : (value: null, end: q);
      }
      commandStart = false;
      while (_isWord(_at(q)) || _at(q) == _kUnderscore) {
        q++;
      }
    }
    // The part past the cut may hold the password.
    return cut && q >= n ? (value: null, end: q) : null;
  }

  /// The password after the keyword that ended at [p]. [closers] are marks
  /// that belong to the text around the line, not to the password. With
  /// [endsLine] other words may follow it.
  _Password _passwordValue(
    int p,
    List<List<int>> closers, {
    bool endsLine = false,
  }) {
    final _Password bad = (value: null, end: p);
    if (_at(p) != _kSpace) {
      return bad;
    }
    final int start = _skipSpaces(p);
    int end;
    String value;
    if (_at(start) == _kQuote) {
      end = start + 1;
      while (end - start - 1 <= kPartyPasswordMaxLength &&
          (_raw(end) == _kSpace || _isPasswordUnit(_raw(end))) &&
          _at(end) == _raw(end)) {
        end++;
      }
      final int length = end - start - 1;
      if (_at(end) != _kQuote ||
          length == 0 ||
          length > kPartyPasswordMaxLength) {
        return bad;
      }
      end++;
      value = content.substring(start, end);
      if (_isMarkdown(value.substring(1, value.length - 1))) {
        return bad;
      }
      final int next = _at(end);
      final bool ends =
          end >= n ||
          next == _kSpace ||
          next == _kNewline ||
          next == _kSemicolon ||
          closers.any((List<int> marks) => _closersAt(end, marks));
      return ends ? (value: value, end: end) : bad;
    }
    end = start;
    // Past the longest password and its closing marks there is no need to
    // look: it is too long either way.
    while (end - start <= kPartyPasswordMaxLength + 8 &&
        end < n &&
        _u[end] != _kSpace &&
        _u[end] != _kNewline &&
        _u[end] != _kSemicolon) {
      end++;
    }
    final int tokenEnd = end;
    end = _withoutClosers(start, tokenEnd, closers);
    if (end == start || end - start > kPartyPasswordMaxLength) {
      return bad;
    }
    for (int k = start; k < end; k++) {
      if (!_isPasswordUnit(_raw(k)) || _u[k] != _raw(k)) {
        return bad;
      }
    }
    value = content.substring(start, end);
    if (_isMarkdown(value)) {
      return bad;
    }
    if (endsLine) {
      // "password is x" and "password = x" are sentences, not commands.
      final int next = _at(_skipSpaces(tokenEnd));
      final bool more =
          tokenEnd < n &&
          next != _kIgnored &&
          next != _kNewline &&
          next != _kSemicolon;
      if (more &&
          (value == '=' ||
              value == ':' ||
              value == '-' ||
              kCodeFillerWords.contains(value.toLowerCase()))) {
        return bad;
      }
    }
    return (value: value, end: end);
  }

  /// Whether the chat shows [value] without the marks it starts with
  /// (`**foo**` as a bold foo). Which of the two is the password is a guess,
  /// so neither is copied. A mark that never closes is part of it.
  static bool _isMarkdown(String value) {
    for (final String mark in const <String>['**', '__', '~~', '*', '_']) {
      if (value.length <= mark.length || !value.startsWith(mark)) {
        continue;
      }
      final int close = value.indexOf(mark, mark.length + 1);
      final int after = close + mark.length;
      // Underscores inside a word stay visible: _a_b.
      if (close > 0 &&
          (mark[0] != '_' ||
              after >= value.length ||
              !_isAsciiAlnum(value.codeUnitAt(after)))) {
        return true;
      }
    }
    return false;
  }

  /// [end] moved before the marks that close the text around a password.
  int _withoutClosers(int start, int end, List<List<int>> closers) {
    for (final List<int> marks in closers) {
      if (marks.isEmpty) {
        continue;
      }
      if (end - marks.length >= start &&
          _closersAt(end - marks.length, marks)) {
        return end - marks.length;
      }
      if (marks.first == _kBacktick || marks.first == _kQuote) {
        // These cannot be in a password, so punctuation may follow them.
        for (int k = start; k < end; k++) {
          if (_u[k] == marks.first) {
            return _closersAt(k, marks) ? k : end;
          }
        }
      }
    }
    return end;
  }

  // ---------------------------------------------------------------------
  // Lobby codes

  /// Whether a bare "code" at [p] is likely to introduce one: at the start
  /// of a line, after punctuation or a mention, or after "the", "my" ...
  bool _weakLabelCounts(int p) {
    int q = p - 1;
    while (q >= 0 && (_u[q] == _kSpace || _isOpener(_u[q]))) {
      q--;
    }
    if (q < 0) {
      return true;
    }
    switch (_u[q]) {
      case _kNewline ||
          _kIgnoredAngle ||
          _kComma ||
          _kDot ||
          0x21 || // !
          0x3F || // ?
          0x3001 ||
          0x3002 ||
          0xFF01 ||
          0xFF0C ||
          0xFF1F:
        return true;
    }
    final int end = q + 1;
    while (q >= 0 &&
        end - q <= 7 &&
        (_isAsciiLetter(_u[q]) || _u[q] == 0x27 || _u[q] == 0x2019)) {
      q--;
    }
    final int start = q + 1;
    return start < end &&
        _wordStartsAt(start) &&
        kWeakCodeLeadIns.contains(String.fromCharCodes(_f, start, end));
  }

  /// The code after the label from [labelStart] to [labelEnd], or -1.
  int _lobbyCode(int labelStart, int labelEnd, {required bool strong}) {
    int q = labelEnd;
    bool separated = false;
    bool colon = false;
    bool filled = false;
    bool nextLine = false;
    while (q < n) {
      final int c = _u[q];
      if (c == _kSpace) {
        q++;
      } else if (!separated && _isSeparator(c)) {
        separated = true;
        colon = c == _kColon || c == _kWideColon;
        q++;
      } else if (c == _kNewline && colon && !nextLine) {
        nextLine = true;
        q++;
      } else if (_isWord(c)) {
        final int filler = filled ? -1 : _fillerEnd(q);
        if (filler < 0) {
          break;
        }
        filled = true;
        q = filler;
      } else if (_isOpener(c) || _isCloser(c)) {
        q++;
      } else {
        return -1;
      }
    }
    if (q >= n || _fenced[q] != 0) {
      return -1;
    }
    final int end = _tokenEnd(q);
    if (end < 0) {
      return -1;
    }
    if (nextLine && !_isLineRestEmpty(end)) {
      return -1;
    }
    final bool wrapped = _isOpener(_at(q - 1)) && _isCloser(_at(end));
    final bool accepted = strong
        ? _strongToken(
            q,
            end,
            allowCapitals: wrapped || !_isAllCapitals(labelStart, labelEnd),
          )
        : _weakToken(q, end);
    if (!accepted || _hasRejectedPrefix(q, end) || _isSplit(end)) {
      return -1;
    }
    final String text = content.substring(q, end);
    _add(
      PartyCode(
        kind: PartyCodeKind.code,
        copyText: text,
        displayText: text,
        start: q,
      ),
    );
    return end;
  }

  static bool _isSeparator(int c) =>
      c == _kColon ||
      c == _kWideColon ||
      c == _kEquals ||
      _isDash(c) ||
      c == 0x2192; // arrow

  int _fillerEnd(int p) {
    int q = p;
    while (q - p < 4 && _isWord(_at(q))) {
      q++;
    }
    // "IS-1234" is a code, not "is" and half a code.
    return !_isDash(_at(q)) &&
            kCodeFillerWords.contains(String.fromCharCodes(_f, p, q))
        ? q
        : -1;
  }

  /// The end of the ASCII token at [p]: letters and digits in up to four
  /// groups joined by single hyphens. -1 when that is not the whole token.
  int _tokenEnd(int p) {
    int q = p;
    int groups = 1;
    while (q - p <= _kMaxCodeToken) {
      if (_isAsciiAlnum(_at(q))) {
        q++;
      } else if (q > p && _at(q) == _kHyphen && _isAsciiAlnum(_at(q + 1))) {
        groups++;
        q++;
      } else {
        break;
      }
    }
    if (q == p || groups > 4 || q - p > _kMaxCodeToken) {
      return -1;
    }
    // Marks and punctuation after the token are fine, unless the word goes on
    // after them: whatever is not known to end a code may be part of it.
    int next = _skipWrapped(
      q,
      (int c) => _isCloser(c) || _isInvisible(c),
      spaces: false,
    );
    final int c = _at(next);
    if (c == _kBackslash ||
        c == 0x24 || // $
        c == 0x25 || // %
        c == 0x20AC || // €
        (c == _kHyphen && _at(next + 1) == _kHyphen)) {
      return -1;
    }
    while (next < n) {
      final int c = _u[next];
      if (c == _kSpace || c == _kNewline || c == _kIgnoredAngle) {
        return q;
      }
      if (c == _kIgnoredSpoiler) {
        return -1;
      }
      if (_isWord(c)) {
        // The long vowel mark is typed as a dash.
        return _isEastAsian(c) && c != 0x30FC ? q : -1;
      }
      next++;
    }
    return q;
  }

  bool _isLineRestEmpty(int p) {
    final int q = _skipWrapped(p, (int c) => _isCloser(c) || _isInvisible(c));
    return q >= n ? !cut : _u[q] == _kNewline;
  }

  bool _isAllCapitals(int start, int end) {
    bool cased = false;
    for (int i = start; i < end; i++) {
      final int c = _u[i];
      if (c != _f[i]) {
        cased = true;
      } else if (_isWord(c) &&
          String.fromCharCode(c).toUpperCase() != String.fromCharCode(c)) {
        return false;
      }
    }
    return cased;
  }

  ({int letters, int lower, int digits, int hyphens}) _count(
    int start,
    int end,
  ) {
    int letters = 0;
    int lower = 0;
    int digits = 0;
    int hyphens = 0;
    for (int i = start; i < end; i++) {
      final int c = _u[i];
      if (_isDigit(c)) {
        digits++;
      } else if (c == _kHyphen) {
        hyphens++;
      } else {
        letters++;
        if (!_isUpper(c)) {
          lower++;
        }
      }
    }
    return (letters: letters, lower: lower, digits: digits, hyphens: hyphens);
  }

  bool _strongToken(int start, int end, {required bool allowCapitals}) {
    final (:int letters, :int lower, :int digits, :int hyphens) = _count(
      start,
      end,
    );
    final int length = letters + digits;
    if (letters > 0 && digits > 0) {
      return length >= 4 && length <= 12;
    }
    if (digits > 0) {
      return hyphens == 0
          ? digits >= 4 && digits <= 9
          : digits <= 12 && _isGroupsOfFour(start, end);
    }
    return allowCapitals &&
        lower == 0 &&
        length >= 4 &&
        length <= 8 &&
        !kCodeStopWords.contains(content.substring(start, end));
  }

  bool _isGroupsOfFour(int start, int end) {
    for (int i = start; i < end; i++) {
      if ((_u[i] == _kHyphen) != ((i - start) % 5 == 4)) {
        return false;
      }
    }
    return (end - start) % 5 == 4;
  }

  bool _weakToken(int start, int end) {
    final (:int letters, :int lower, :int digits, hyphens: _) = _count(
      start,
      end,
    );
    final int length = letters + digits;
    return lower == 0 &&
        letters >= 2 &&
        digits >= 1 &&
        length >= 6 &&
        length <= 10;
  }

  /// UTF-8, SHA256 and the like. A letter after the prefix makes it another
  /// word, so a code such as SHADOW stays one.
  bool _hasRejectedPrefix(int start, int end) {
    final String token = content.substring(start, end).toUpperCase();
    for (final String prefix in kCodeRejectedPrefixes) {
      if (token.startsWith(prefix) &&
          (token.length == prefix.length ||
              !_isAsciiLetter(token.codeUnitAt(prefix.length)))) {
        return true;
      }
    }
    return false;
  }

  /// Whether the code that ended at [p] seems to go on after a space
  /// ("ABCD 1234"), or in digits after a loose dash ("1234 - 5678"). Half a
  /// code is worse than none. A region or a word of talk ("ABCDEF EUW",
  /// "4821 ASAP") is no second half.
  bool _isSplit(int p) {
    final int first = _skipWrapped(p, _isInvisible, spaces: false);
    int start = _skipWrapped(first, _isInvisible);
    final bool dash = _isDash(_at(start));
    if (dash) {
      start = _skipWrapped(start + 1, _isInvisible);
    }
    if (start == first) {
      return false;
    }
    if (cut && start >= n) {
      return true;
    }
    int q = start;
    bool digit = false;
    while (_isUpper(_at(q)) || _isDigit(_at(q))) {
      digit = digit || _isDigit(_at(q));
      q++;
    }
    if (q - start < 3 || _isWord(_at(q))) {
      return false;
    }
    if (digit) {
      return true;
    }
    if (dash) {
      return false;
    }
    final String word = content.substring(start, q);
    return _isDash(_at(q)) ||
        !(kCodeRegionTags.contains(word) || kCodeStopWords.contains(word));
  }
}

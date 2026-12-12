import 'package:fluxer_app/features/profile/domain/custom_status_utils.dart'
    show kCustomStatusTextLimit;

/// Longest name a player may type when renaming an app.
const int kNowPlayingNameMaxLength = 64;

/// Apps that go full screen without being games: browsers and video
/// players (a full-screen video looks like a game), presentation and
/// meeting apps, the Steam client and the Windows shell. Lower-case exe
/// names. `applicationframehost.exe` hosts full-screen Windows Store video
/// apps and is never a game's own exe.
const List<String> kNowPlayingDefaultIgnored = <String>[
  'chrome.exe',
  'msedge.exe',
  'firefox.exe',
  'opera.exe',
  'brave.exe',
  'vlc.exe',
  'mpc-hc64.exe',
  'mpv.exe',
  'potplayermini64.exe',
  'powerpnt.exe',
  'ms-teams.exe',
  'zoom.exe',
  'steam.exe',
  'steamwebhelper.exe',
  'explorer.exe',
  'applicationframehost.exe',
];

/// Product names that say nothing about the game.
const Set<String> _kGenericProductNames = <String>{
  'unknown',
  'application',
  'game',
};

final RegExp _controlCharacters = RegExp(
  // C0 and C1 controls, plus the invisible direction marks and overrides
  // that could make a status read differently from what it is.
  r'[\x00-\x1F\x7F-\x9F\u200E\u200F\u202A-\u202E\u2066-\u2069]',
);
final RegExp _whitespaceRun = RegExp(r'\s+');

/// [raw] without control characters, trimmed, with every run of whitespace
/// turned into one space.
String cleanAppName(String raw) => raw
    .replaceAll(_controlCharacters, ' ')
    .replaceAll(_whitespaceRun, ' ')
    .trim();

/// The key under which an app is ignored, renamed and remembered: its exe
/// name in lower case.
String nowPlayingAppKey(String exeName) => exeName.trim().toLowerCase();

/// [exeName] without a trailing ".exe" (any case).
String exeStem(String exeName) {
  final String name = exeName.trim();
  return name.toLowerCase().endsWith('.exe')
      ? name.substring(0, name.length - 4)
      : name;
}

/// The name friends see for an app, or null when the app is ignored.
///
/// A rename (keyed by the lower-case exe name) wins. Otherwise the product
/// name from the exe's version resource, unless it is blank or generic
/// ("Unknown", "Application", "Game"), in which case the exe name without
/// ".exe". Control characters are removed and whitespace is collapsed.
String? friendlyGameName({
  required String exeName,
  required Map<String, String> renames,
  required Set<String> ignored,
  String? productName,
}) {
  final String key = nowPlayingAppKey(exeName);
  if (key.isEmpty || ignored.contains(key)) {
    return null;
  }
  final String? rename = renames[key];
  if (rename != null) {
    final String cleaned = cleanAppName(rename);
    if (cleaned.isNotEmpty) {
      return cleaned;
    }
  }
  final String stem = cleanAppName(exeStem(exeName));
  final String product = cleanAppName(productName ?? '');
  if (product.isEmpty ||
      _kGenericProductNames.contains(product.toLowerCase()) ||
      product.toLowerCase() == stem.toLowerCase()) {
    return stem.isEmpty ? null : stem;
  }
  return product;
}

/// The status text for [game], built with [template] (for example
/// "Playing {game}"), at most [kCustomStatusTextLimit] UTF-16 units long.
/// A name that does not fit is shortened with "…", never between the two
/// halves of a surrogate pair.
String nowPlayingStatusText(
  String Function(String game) template,
  String game,
) {
  final String full = template(game);
  if (full.length <= kCustomStatusTextLimit) {
    return full;
  }
  final int overhead = full.length - game.length;
  int keep = kCustomStatusTextLimit - overhead - 1;
  while (keep > 0) {
    final String text = template('${_cutUtf16(game, keep).trimRight()}…');
    if (text.length <= kCustomStatusTextLimit) {
      return text;
    }
    keep--;
  }
  return _cutUtf16(full, kCustomStatusTextLimit);
}

/// The first [length] UTF-16 units of [value], one fewer when the cut would
/// split a surrogate pair.
String _cutUtf16(String value, int length) {
  if (value.length <= length) {
    return value;
  }
  int end = length;
  if (end > 0) {
    final int last = value.codeUnitAt(end - 1);
    if (last >= 0xD800 && last <= 0xDBFF) {
      end--;
    }
  }
  return value.substring(0, end);
}

/// Splits "key=value" rows on the first "=". Rows without a key or value
/// are skipped; values may contain "=".
List<({String key, String value})> _parsePairs(List<String> rows) =>
    <({String key, String value})>[
      for (final String row in rows)
        if (row.indexOf('=') case final int cut when cut > 0)
          (key: row.substring(0, cut), value: row.substring(cut + 1)),
    ];

/// Renames stored as "exe=Name" rows, keyed by lower-case exe name. Rows
/// without an exe or a name are skipped; names may contain "=".
Map<String, String> parseRenames(List<String> rows) {
  final Map<String, String> renames = <String, String>{};
  for (final ({String key, String value}) pair in _parsePairs(rows)) {
    final String key = nowPlayingAppKey(pair.key);
    final String name = cleanAppName(pair.value);
    if (key.isEmpty || name.isEmpty) {
      continue;
    }
    renames[key] = name;
  }
  return renames;
}

/// [renames] as the "exe=Name" rows [parseRenames] reads.
List<String> formatRenames(Map<String, String> renames) => <String>[
  for (final MapEntry<String, String> entry in renames.entries)
    '${entry.key}=${entry.value}',
];

/// One app Party has seen full screen.
typedef NowPlayingSeenApp = ({String exe, String? productName});

/// The seen list stored as "exe" or "exe=Product name" rows, most recent
/// first. Malformed rows are skipped.
List<NowPlayingSeenApp> parseSeen(List<String> rows) {
  final List<NowPlayingSeenApp> apps = <NowPlayingSeenApp>[];
  final Set<String> keys = <String>{};
  for (final String row in rows) {
    final int cut = row.indexOf('=');
    final String key = nowPlayingAppKey(cut < 0 ? row : row.substring(0, cut));
    if (key.isEmpty || !keys.add(key)) {
      continue;
    }
    final String product = cut < 0 ? '' : cleanAppName(row.substring(cut + 1));
    apps.add((exe: key, productName: product.isEmpty ? null : product));
  }
  return apps;
}

/// [seen] with [exeLower] moved to the front (most recent first), recorded
/// with [productName], without duplicates and at most [max] long.
List<String> recordSeen(
  List<String> seen,
  String exeLower,
  String? productName, {
  int max = 20,
}) {
  final String key = nowPlayingAppKey(exeLower);
  if (key.isEmpty) {
    return seen;
  }
  final String product = cleanAppName(productName ?? '');
  return <String>[
    _seenRow(key, product.isEmpty ? null : product),
    for (final NowPlayingSeenApp app in parseSeen(seen))
      if (app.exe != key) _seenRow(app.exe, app.productName),
  ].take(max).toList(growable: false);
}

String _seenRow(String exe, String? productName) =>
    productName == null ? exe : '$exe=$productName';

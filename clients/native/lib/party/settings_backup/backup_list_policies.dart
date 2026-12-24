import 'package:flutter/widgets.dart' show StringCharacters;
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';
import 'package:fluxer_app/party/now_playing/now_playing_names.dart';
import 'package:fluxer_app/party/quick_messages/quick_message.dart';

/// Longest list read from a settings file or from the store. A longer one is
/// damaged or hostile, so the whole setting is left out.
const int kPartyBackupMaxListRows = 1000;

/// Longest row, in UTF-16 units. A longer one makes the setting invalid.
const int kPartyBackupMaxRowLength = 1024;

/// At most this many ignored apps are kept.
const int kPartyBackupMaxIgnoredApps = 200;

/// At most this many renamed apps are kept.
const int kPartyBackupMaxRenames = 100;

/// Longest program file name, in UTF-16 units.
const int kPartyBackupMaxExeLength = 128;

/// Longest chosen app name, in UTF-16 units. The rename field counts
/// graphemes ([kNowPlayingNameMaxLength]) and one emoji may be a dozen
/// units, so this bounds the size without cutting an ordinary name.
const int kPartyBackupMaxAppNameUnits = 256;

/// What a policy kept of a list, and how many entries it left out.
typedef PartyBackupListResult = ({List<String> values, int dropped});

/// Cleans a list for a settings file. Used when saving and when loading, so
/// neither side trusts the other. Null means the whole list is invalid.
typedef PartyBackupListPolicy =
    PartyBackupListResult? Function(List<String> raw);

/// The policy of every list setting that may go into a settings file, by
/// storage name. A list without one is never saved or loaded.
const Map<String, PartyBackupListPolicy> kPartyBackupListPolicies =
    <String, PartyBackupListPolicy>{
      'party_highlight_words': sanitizeBackupHighlightWords,
      'party_now_playing_ignored': sanitizeBackupIgnoredApps,
      'party_now_playing_renames': sanitizeBackupRenames,
      'party_quick_messages': sanitizeBackupQuickMessages,
    };

final RegExp _whitespaceRun = RegExp(r'\s+');

/// Characters that cannot be in a Windows file name, the "=" that splits a
/// rename row, control characters and invisible direction marks.
final RegExp _notInExeName = RegExp(
  r'[\\/:*?"<>|=\x00-\x1F\x7F-\x9F\u200E\u200F\u202A-\u202E\u2066-\u2069]',
);

/// Whether [value] holds half of a surrogate pair on its own. JSON such as
/// `"\ud800"` decodes to one, and Flutter's text layout throws on it.
bool hasUnpairedSurrogate(String value) {
  for (int i = 0; i < value.length; i++) {
    final int unit = value.codeUnitAt(i);
    if (unit >= 0xD800 && unit <= 0xDBFF) {
      final int next = i + 1 < value.length ? value.codeUnitAt(i + 1) : 0;
      if (next < 0xDC00 || next > 0xDFFF) {
        return true;
      }
      i++;
    } else if (unit >= 0xDC00 && unit <= 0xDFFF) {
      return true;
    }
  }
  return false;
}

/// Highlight words as the editor would store them. An entry that held
/// control or direction characters is left out rather than repaired: nobody
/// typed it.
PartyBackupListResult? sanitizeBackupHighlightWords(List<String> raw) => _apply(
  raw,
  (List<String> rows) => sanitizeStoredHighlightWords(<String>[
    for (final String row in rows)
      if (cleanAppName(row) == row.trim().replaceAll(_whitespaceRun, ' ')) row,
  ]),
);

/// Lower-case program names, each once.
PartyBackupListResult? sanitizeBackupIgnoredApps(List<String> raw) => _apply(
  raw,
  (List<String> rows) => <String>{
    for (final String row in rows) ?_exeKey(row),
  }.take(kPartyBackupMaxIgnoredApps).toList(),
);

/// "exe=Name" rows, one per program, with names no longer than the rename
/// field allows.
PartyBackupListResult? sanitizeBackupRenames(List<String> raw) =>
    _apply(raw, (List<String> rows) {
      final Map<String, String> renames = <String, String>{};
      for (final MapEntry<String, String> entry in parseRenames(rows).entries) {
        final String? exe = _exeKey(entry.key);
        final String name = _capAppName(entry.value);
        if (exe != null && name.isNotEmpty) {
          renames[exe] = name;
        }
        if (renames.length >= kPartyBackupMaxRenames) {
          break;
        }
      }
      return formatRenames(renames);
    });

/// Texts of quick messages, held to every rule of their editor. As with
/// highlight words, a text with control characters is left out, not
/// repaired.
PartyBackupListResult? sanitizeBackupQuickMessages(List<String> raw) => _apply(
  raw,
  (List<String> rows) => <String>[
    for (final QuickMessage message in sanitizeQuickMessages(<QuickMessage>[
      for (final (int i, String row) in rows.indexed)
        if (!hasQuickMessageControls(row)) QuickMessage(id: '$i', text: row),
    ]))
      message.text,
  ],
);

/// The checks every list shares, then [clean] on the rows that are left.
PartyBackupListResult? _apply(
  List<String> raw,
  List<String> Function(List<String> rows) clean,
) {
  if (raw.length > kPartyBackupMaxListRows ||
      raw.any((String row) => row.length > kPartyBackupMaxRowLength)) {
    return null;
  }
  final List<String> values = List<String>.unmodifiable(
    clean(<String>[
      for (final String row in raw)
        if (!hasUnpairedSurrogate(row)) row,
    ]),
  );
  return (values: values, dropped: raw.length - values.length);
}

String? _exeKey(String raw) {
  final String key = nowPlayingAppKey(raw);
  return key.isEmpty ||
          key.length > kPartyBackupMaxExeLength ||
          _notInExeName.hasMatch(key)
      ? null
      : key;
}

/// [name] cut to [kNowPlayingNameMaxLength] graphemes and
/// [kPartyBackupMaxAppNameUnits] units, never inside a grapheme.
String _capAppName(String name) {
  final StringBuffer kept = StringBuffer();
  for (final String grapheme in name.characters.take(
    kNowPlayingNameMaxLength,
  )) {
    if (kept.length + grapheme.length > kPartyBackupMaxAppNameUnits) {
      break;
    }
    kept.write(grapheme);
  }
  return cleanAppName(kept.toString());
}

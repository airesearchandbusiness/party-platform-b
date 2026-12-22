import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/settings_backup/backup_catalogue.dart';

// The settings file: readable JSON. No IO and no widgets here, and nothing
// here may be logged: the file holds words the player typed.

/// Value of `format`, which tells a settings file from any other JSON.
const String kPartyBackupFormat = 'party-settings';

/// Raised only when an older build could misread the file. Adding a setting
/// does not raise it.
const int kPartyBackupVersion = 1;

/// Largest file read, in bytes. The largest one this build writes is
/// smaller (see the test).
const int kPartyBackupMaxBytes = 256 * 1024;

const int _maxGroups = 100;
const int _maxNames = 1000;

/// What a settings file says, before any value is checked.
@immutable
final class PartyBackupDocument {
  const PartyBackupDocument({required this.settings, this.savedOn});

  /// The day it was saved, when the file names a real one.
  final DateTime? savedOn;

  /// Raw JSON values by storage name.
  final Map<String, Object?> settings;
}

/// The outcome of [parsePartyBackup].
sealed class PartyBackupParseResult {
  const PartyBackupParseResult();
}

final class PartyBackupParsed extends PartyBackupParseResult {
  const PartyBackupParsed(this.document);

  final PartyBackupDocument document;
}

/// Above [kPartyBackupMaxBytes].
final class PartyBackupTooLarge extends PartyBackupParseResult {
  const PartyBackupTooLarge();
}

/// Not a settings file, or a damaged one.
final class PartyBackupNotABackup extends PartyBackupParseResult {
  const PartyBackupNotABackup();
}

/// Made by a build that knows a newer format. Nothing of it was read.
final class PartyBackupNewerVersion extends PartyBackupParseResult {
  const PartyBackupNewerVersion();
}

String _dateOnly(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';

/// The suggested file name for a file saved at [now].
String partyBackupFileName(DateTime now) =>
    'party-settings-${_dateOnly(now)}.json';

/// The settings file for the current values of [groups]. Defaults are
/// written too, so a second PC ends up the same. A stored value that is
/// itself damaged is left out.
Uint8List encodePartyBackup({
  required List<PartyBackupGroup> groups,
  required Object? Function(PartyBackupItem item) currentJson,
  required DateTime now,
}) {
  final Map<String, Object?> sections = <String, Object?>{};
  for (final PartyBackupGroup group in groups) {
    final Map<String, Object?> values = <String, Object?>{};
    for (final PartyBackupItem item in group.items) {
      final PartyBackupValue? value = item.validate(currentJson(item));
      if (value != null) {
        values[item.name] = value.json;
      }
    }
    if (values.isNotEmpty) {
      sections[group.id] = values;
    }
  }
  final String text = const JsonEncoder.withIndent('  ')
      .convert(<String, Object?>{
        'format': kPartyBackupFormat,
        'version': kPartyBackupVersion,
        'saved_at': _dateOnly(now),
        'settings': sections,
      });
  return utf8.encode('$text\n');
}

/// Reads the bytes of a file somebody picked. Never throws.
PartyBackupParseResult parsePartyBackup(Uint8List bytes) {
  if (bytes.length > kPartyBackupMaxBytes) {
    return const PartyBackupTooLarge();
  }
  final Object? root;
  try {
    // The decoder is strict and skips one byte order mark.
    root = jsonDecode(utf8.decode(bytes));
  } on FormatException {
    return const PartyBackupNotABackup();
  }
  if (root is! Map<String, Object?> || root['format'] != kPartyBackupFormat) {
    return const PartyBackupNotABackup();
  }
  final Object? version = root['version'];
  if (version is! int || version < 1) {
    return const PartyBackupNotABackup();
  }
  if (version > kPartyBackupVersion) {
    return const PartyBackupNewerVersion();
  }
  final Object? sections = root['settings'];
  if (sections is! Map<String, Object?> || sections.length > _maxGroups) {
    return const PartyBackupNotABackup();
  }
  final Map<String, Object?> settings = <String, Object?>{};
  for (final Object? section in sections.values) {
    if (section is! Map<String, Object?>) {
      return const PartyBackupNotABackup();
    }
    for (final MapEntry<String, Object?> entry in section.entries) {
      // Two values for one setting: no way to tell which is meant.
      if (settings.containsKey(entry.key) || settings.length >= _maxNames) {
        return const PartyBackupNotABackup();
      }
      settings[entry.key] = entry.value;
    }
  }
  return PartyBackupParsed(
    PartyBackupDocument(
      savedOn: _parseDate(root['saved_at']),
      settings: settings,
    ),
  );
}

final RegExp _datePattern = RegExp(r'^\d{4}-\d{2}-\d{2}$');

/// A real calendar day written as YYYY-MM-DD, or null.
DateTime? _parseDate(Object? json) {
  if (json is! String || !_datePattern.hasMatch(json)) {
    return null;
  }
  final DateTime? date = DateTime.tryParse(json);
  // DateTime turns February 31 into March 3.
  return date != null && _dateOnly(date) == json ? date : null;
}

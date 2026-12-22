import 'package:fluxer_app/material_ui.dart' show StringCharacters;
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';

const int _kReplacement = 0xFFFD;

bool _isSpaceLike(int rune) =>
    // Tab, LF, VT, FF, CR, NEL, line and paragraph separators.
    (rune >= 0x09 && rune <= 0x0D) ||
    rune == 0x85 ||
    rune == 0x2028 ||
    rune == 0x2029;

bool _isRemoved(int rune) =>
    // C0 and C1 controls.
    rune < 0x20 ||
    (rune >= 0x7F && rune <= 0x9F) ||
    // Marks that change the reading direction of the text after them.
    rune == 0x061C ||
    rune == 0x200E ||
    rune == 0x200F ||
    (rune >= 0x202A && rune <= 0x202E) ||
    (rune >= 0x2066 && rune <= 0x2069) ||
    // Zero-width space and byte order mark.
    rune == 0x200B ||
    rune == 0xFEFF;

/// Kept where they mean something, such as a joiner inside an emoji, but a
/// name of nothing else would show as blank.
bool _isInvisible(int rune) =>
    // Spaces of every width.
    String.fromCharCode(rune).trim().isEmpty ||
    // Joiners, variation selectors and other zero-width marks.
    rune == 0x200C ||
    rune == 0x200D ||
    rune == 0x00AD ||
    rune == 0x034F ||
    (rune >= 0x2060 && rune <= 0x2064) ||
    (rune >= 0xFE00 && rune <= 0xFE0F) ||
    (rune >= 0xE0000 && rune <= 0xE0FFF) ||
    // Hangul fillers and the empty braille pattern.
    rune == 0x115F ||
    rune == 0x1160 ||
    rune == 0x3164 ||
    rune == 0xFFA0 ||
    rune == 0x2800;

final RegExp _whitespaceRun = RegExp(r'\s+');

/// Makes a name or list entry safe to show on one line: no line breaks,
/// control characters or direction overrides, no broken surrogates, single
/// spaces, and at most [maxCharacters] characters as the player sees them,
/// the last one an ellipsis when it was cut. Empty when nothing visible is
/// left.
String cleanPickerText(String raw, {required int maxCharacters}) {
  final StringBuffer out = StringBuffer();
  bool visible = false;
  for (final int rune in raw.runes) {
    if (_isSpaceLike(rune)) {
      out.write(' ');
    } else if (rune >= 0xD800 && rune <= 0xDFFF) {
      out.writeCharCode(_kReplacement);
      visible = true;
    } else if (!_isRemoved(rune)) {
      out.writeCharCode(rune);
      visible = visible || !_isInvisible(rune);
    }
  }
  if (!visible) {
    return '';
  }
  final String text = out.toString().replaceAll(_whitespaceRun, ' ').trim();
  if (text.characters.length <= maxCharacters) {
    return text;
  }
  return '${text.characters.take(maxCharacters - 1).toString().trimRight()}…';
}

/// The characters the message parser lets a backslash escape
/// (`is_escapable_character` in its text.rs). Nothing else is escaped, or the
/// backslash would show.
const Set<String> _kEscapable = <String>{
  '[',
  ']',
  '(',
  ')',
  r'\',
  '*',
  '_',
  '~',
  '`',
  '@',
  '#',
  '-',
  '|',
  ':',
  '<',
  '>',
};

/// Escapes [cleaned] so a posted name is plain text: it cannot ping, link,
/// format or turn into an emoji. Call it last, after cleaning and cutting.
String escapePickerMarkdown(String cleaned) {
  final StringBuffer out = StringBuffer();
  for (int i = 0; i < cleaned.length; i++) {
    final String unit = cleaned[i];
    if (_kEscapable.contains(unit)) {
      out.write(r'\');
    }
    out.write(unit);
  }
  return out.toString();
}

/// A stable order for people: call members before guests, then by id, with
/// shorter ids first so numeric ids sort by value.
int comparePickerIds(String a, String b) {
  final bool aGuest = a.startsWith('guest:');
  final bool bGuest = b.startsWith('guest:');
  if (aGuest != bGuest) {
    return aGuest ? 1 : -1;
  }
  final int byLength = a.length.compareTo(b.length);
  return byLength != 0 ? byLength : a.compareTo(b);
}

/// Tells people with the same name apart: ignoring case, the first by
/// [comparePickerIds] keeps "Alex" and the others become "Alex (2)",
/// "Alex (3)", skipping names someone already has. The list order is kept.
List<TeamPickerPerson> disambiguateNames(List<TeamPickerPerson> people) {
  final Set<String> taken = <String>{
    for (final TeamPickerPerson person in people) person.name.toLowerCase(),
  };
  final Set<String> given = <String>{};
  final Map<String, String> nameById = <String, String>{};
  final List<TeamPickerPerson> byId = List<TeamPickerPerson>.of(people)
    ..sort((TeamPickerPerson a, TeamPickerPerson b) {
      return comparePickerIds(a.id, b.id);
    });
  for (final TeamPickerPerson person in byId) {
    String name = person.name;
    if (person.hasName && !given.add(name.toLowerCase())) {
      int number = 2;
      do {
        name = '${person.name} ($number)';
        number++;
      } while (!taken.add(name.toLowerCase()));
    }
    nameById[person.id] = name;
  }
  return <TeamPickerPerson>[
    for (final TeamPickerPerson person in people)
      person.withName(nameById[person.id]!),
  ];
}

enum ListInputRejection { tooFew, tooMany, tooLong }

typedef ParsedListInput = ({List<String> items, ListInputRejection? rejection});

final RegExp _lineBreak = RegExp('\r\n|[\n\r\u0085\u2028\u2029]');

/// Reads a typed or pasted list: one entry per line, or separated by commas
/// when there is only one line. Empty entries are dropped, and so are repeats
/// unless [keepRepeats] is set. On a rejection the items are empty.
ParsedListInput parseListInput(
  String raw, {
  int minItems = kTeamPickerMinListItems,
  bool keepRepeats = false,
}) {
  const List<String> none = <String>[];
  if (raw.length > kTeamPickerMaxListText) {
    return (items: none, rejection: ListInputRejection.tooLong);
  }
  List<String> parts = raw
      .split(_lineBreak)
      .where((String line) => line.trim().isNotEmpty)
      .toList();
  if (parts.length == 1) {
    parts = parts.single.split(',');
  }
  final List<String> items = <String>[];
  final Set<String> seen = <String>{};
  for (final String part in parts) {
    final String item = cleanPickerText(
      part,
      maxCharacters: kTeamPickerMaxItemCharacters,
    );
    if (item.isEmpty || (!seen.add(item.toLowerCase()) && !keepRepeats)) {
      continue;
    }
    items.add(item);
  }
  if (items.length < minItems) {
    return (items: none, rejection: ListInputRejection.tooFew);
  }
  if (items.length > kTeamPickerMaxListItems) {
    return (items: none, rejection: ListInputRejection.tooMany);
  }
  return (items: List<String>.unmodifiable(items), rejection: null);
}

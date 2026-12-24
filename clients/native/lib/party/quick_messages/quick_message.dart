import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_command.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart' show hasVisibleContent;
import 'package:uuid/uuid.dart';

/// At most this many quick messages: enough for callouts, few enough to scan
/// in a list between rounds.
const int kQuickMessagesMax = 20;

/// Longest quick message, in Unicode code points.
const int kQuickMessageMaxLength = 200;

/// How many messages can sit on a key. Slots are numbered from 1.
const int kQuickMessageKeySlots = 5;

/// A short message the player keeps on this device to insert or send.
@immutable
final class QuickMessage {
  const QuickMessage({required this.id, required this.text, this.keySlot});

  /// Reads a stored item; null when it has no usable id or text. A key slot
  /// of the wrong shape is dropped and the text kept: the text is what the
  /// player typed, the slot is one choice to make again.
  static QuickMessage? fromJson(Object? json) {
    if (json is! Map<Object?, Object?>) {
      return null;
    }
    final Object? id = json['id'];
    final Object? text = json['text'];
    if (id is! String || id.isEmpty || text is! String) {
      return null;
    }
    final Object? slot = json['keySlot'];
    return QuickMessage(id: id, text: text, keySlot: slot is int ? slot : null);
  }

  /// Stable for the life of the message; never shown.
  final String id;

  /// The text as the player wrote it, after [normalizeQuickMessageInput].
  final String text;

  /// The key this message sits on, 1 to [kQuickMessageKeySlots], or null.
  final int? keySlot;

  QuickMessage copyWith({String? text}) =>
      QuickMessage(id: id, text: text ?? this.text, keySlot: keySlot);

  /// This message on [slot]; null takes it off its key.
  QuickMessage withKeySlot(int? slot) =>
      QuickMessage(id: id, text: text, keySlot: slot);

  Map<String, Object?> toJson() => <String, Object?>{
    'id': id,
    'text': text,
    'keySlot': ?keySlot,
  };

  @override
  bool operator ==(Object other) =>
      other is QuickMessage &&
      other.id == id &&
      other.text == text &&
      other.keySlot == keySlot;

  @override
  int get hashCode => Object.hash(id, text, keySlot);

  // Never the text: this may end up in a log.
  @override
  String toString() => 'QuickMessage($id, slot: $keySlot)';
}

/// The player's quick messages, in list order.
///
/// Device-local and never synced. Empty by default, and an empty list
/// changes nothing outside Settings.
const QuickMessagesSetting kQuickMessages = QuickMessagesSetting(
  'party_quick_messages',
  defaultValue: <QuickMessage>[],
);

/// A list of [QuickMessage]s. Items that cannot be read are dropped one by
/// one; only a value that is not a list reads as the default.
final class QuickMessagesSetting extends PartySetting<List<QuickMessage>> {
  const QuickMessagesSetting(super.name, {required super.defaultValue});

  @override
  List<QuickMessage>? decode(Object? json) {
    if (json is! List<Object?>) {
      return null;
    }
    return <QuickMessage>[
      for (final Object? item in json) ?QuickMessage.fromJson(item),
    ];
  }

  @override
  Object? encode(List<QuickMessage> value) => <Map<String, Object?>>[
    for (final QuickMessage message in value) message.toJson(),
  ];

  @override
  List<QuickMessage> normalize(List<QuickMessage> value) =>
      sanitizeQuickMessages(value);

  @override
  bool valueEquals(List<QuickMessage> a, List<QuickMessage> b) =>
      listEquals(a, b);
}

/// Makes the id of a new quick message; replaced in tests.
final Provider<String Function()> quickMessageIdProvider =
    Provider<String Function()>(
      (Ref ref) => const Uuid().v4,
      name: 'quickMessageIdProvider',
    );

/// Why [normalizeQuickMessageInput] turned a text down.
enum QuickMessageRejection {
  /// Nothing visible to send.
  empty,

  /// Longer than [kQuickMessageMaxLength].
  tooLong,

  /// Already in the list, ignoring case.
  duplicate,

  /// The list already has [kQuickMessagesMax] messages.
  listFull,

  /// The message box would run it as a command (`/nick`, `s/a/b`,
  /// `+:emoji:`) instead of sending it.
  command,
}

/// The outcome of [normalizeQuickMessageInput]: the cleaned text, or why it
/// was turned down.
@immutable
final class QuickMessageEdit {
  const QuickMessageEdit.accepted(String this.text) : rejection = null;

  const QuickMessageEdit.rejected(QuickMessageRejection this.rejection)
    : text = null;

  final String? text;
  final QuickMessageRejection? rejection;

  @override
  bool operator ==(Object other) =>
      other is QuickMessageEdit &&
      other.text == text &&
      other.rejection == rejection;

  @override
  int get hashCode => Object.hash(text, rejection);

  @override
  String toString() => rejection == null
      ? 'QuickMessageEdit.accepted($text)'
      : 'QuickMessageEdit.rejected(${rejection!.name})';
}

final RegExp _whitespace = RegExp(r'\s+');

/// Control characters, and the direction overrides that make a text read
/// differently from what is sent. Joiners stay: emoji are built with them.
final RegExp _controls = RegExp(
  r'[\x00-\x1F\x7F-\x9F\u202A-\u202E\u2066-\u2069]',
);

/// Whether [normalizeQuickMessageInput] would take a control character out
/// of [raw]; tabs and line breaks count as spaces.
bool hasQuickMessageControls(String raw) =>
    _controls.hasMatch(raw.replaceAll(_whitespace, ' '));

/// Cleans [raw] for [existing]: one line, single spaces, no control
/// characters, no command, no duplicate. [editingId] names the message being
/// edited, which neither counts as its own duplicate nor needs a free place
/// in the list.
QuickMessageEdit normalizeQuickMessageInput(
  String raw, {
  required List<QuickMessage> existing,
  String? editingId,
}) {
  final String text = raw
      .replaceAll(_whitespace, ' ')
      .replaceAll(_controls, '')
      .replaceAll(_whitespace, ' ')
      .trim();
  if (!hasVisibleContent(text)) {
    return const QuickMessageEdit.rejected(QuickMessageRejection.empty);
  }
  if (text.startsWith('/') ||
      parseComposerCommand(text) is! ComposerContentSend) {
    return const QuickMessageEdit.rejected(QuickMessageRejection.command);
  }
  if (text.runes.length > kQuickMessageMaxLength) {
    return const QuickMessageEdit.rejected(QuickMessageRejection.tooLong);
  }
  final String folded = text.toLowerCase();
  if (existing.any(
    (QuickMessage other) =>
        other.id != editingId && other.text.toLowerCase() == folded,
  )) {
    return const QuickMessageEdit.rejected(QuickMessageRejection.duplicate);
  }
  if (editingId == null && existing.length >= kQuickMessagesMax) {
    return const QuickMessageEdit.rejected(QuickMessageRejection.listFull);
  }
  return QuickMessageEdit.accepted(text);
}

/// The list as it may be used: every text cleaned by the input rules (so a
/// corrupt row can never carry a command), ids and texts unique, slots 1 to
/// [kQuickMessageKeySlots] with the first claim kept, at most
/// [kQuickMessagesMax] messages, in the stored order.
List<QuickMessage> sanitizeQuickMessages(List<QuickMessage> stored) {
  final List<QuickMessage> kept = <QuickMessage>[];
  final Set<String> ids = <String>{};
  final Set<int> slots = <int>{};
  for (final QuickMessage message in stored) {
    if (kept.length >= kQuickMessagesMax) {
      break;
    }
    final String? text = normalizeQuickMessageInput(
      message.text,
      existing: kept,
    ).text;
    if (text == null || !ids.add(message.id)) {
      continue;
    }
    final int? slot = message.keySlot;
    final bool slotOk =
        slot != null &&
        slot >= 1 &&
        slot <= kQuickMessageKeySlots &&
        slots.add(slot);
    kept.add(
      QuickMessage(id: message.id, text: text, keySlot: slotOk ? slot : null),
    );
  }
  return List<QuickMessage>.unmodifiable(kept);
}

/// Puts the message [id] on [slot], taking the slot from any other message
/// and the message off its old slot. A null [id] empties the slot.
List<QuickMessage> assignQuickMessageSlot(
  List<QuickMessage> list,
  int slot,
  String? id,
) => <QuickMessage>[
  for (final QuickMessage message in list)
    if (message.id == id)
      message.withKeySlot(slot)
    else if (message.keySlot == slot)
      message.withKeySlot(null)
    else
      message,
];

/// Moves the message [id] by [delta] places, stopping at the ends.
List<QuickMessage> moveQuickMessage(
  List<QuickMessage> list,
  String id,
  int delta,
) {
  final int from = list.indexWhere((QuickMessage m) => m.id == id);
  if (from == -1) {
    return list;
  }
  final int to = (from + delta).clamp(0, list.length - 1);
  if (to == from) {
    return list;
  }
  final List<QuickMessage> next = List<QuickMessage>.of(list);
  next.insert(to, next.removeAt(from));
  return next;
}

/// The message on key [slot], or null.
QuickMessage? quickMessageForSlot(List<QuickMessage> list, int slot) {
  for (final QuickMessage message in list) {
    if (message.keySlot == slot) {
      return message;
    }
  }
  return null;
}

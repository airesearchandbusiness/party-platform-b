import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings_backup/backup_catalogue.dart';
import 'package:fluxer_app/party/settings_backup/backup_document.dart';

// What loading a file would change, decided from plain values.

/// Reads the current value of an item as JSON, not cleaned.
typedef PartyBackupCurrentJson = Object? Function(PartyBackupItem item);

/// One value to make live.
typedef PartyBackupWrite = ({PartyBackupItem item, Object? json});

/// One value a load replaced, for the undo. Both values as the device holds
/// them ([PartyBackupItem.readRaw]).
typedef PartyBackupApplied = ({
  PartyBackupItem item,
  Object? before,
  Object? after,
});

/// One setting the file would change.
@immutable
final class PartyBackupChange {
  const PartyBackupChange({
    required this.item,
    required this.current,
    required this.next,
    this.review,
    this.added = const <String>[],
    this.removed = const <String>[],
  });

  final PartyBackupItem item;

  /// The value now: cleaned for a list, null when it is itself damaged.
  final Object? current;

  /// The checked value from the file.
  final Object? next;

  /// Why the player should look at this one first, or null.
  final PartyBackupReviewReason? review;

  /// For lists: entries only the file has, and only the current list has.
  final List<String> added;
  final List<String> removed;

  bool get isList => next is List<Object?>;
}

/// A section of the preview.
@immutable
final class PartyBackupPlanGroup {
  const PartyBackupPlanGroup({
    required this.id,
    required this.title,
    required this.changes,
  });

  final String id;
  final PartySettingsText title;
  final List<PartyBackupChange> changes;

  /// Why this group starts unticked; empty when it starts ticked.
  Set<PartyBackupReviewReason> get review => <PartyBackupReviewReason>{
    for (final PartyBackupChange change in changes) ?change.review,
  };
}

/// What loading a file would do here.
@immutable
final class PartyBackupPlan {
  const PartyBackupPlan({
    required this.groups,
    required this.unchanged,
    required this.invalid,
    required this.droppedEntries,
    required this.notUsedHere,
  });

  /// Only sections with a change.
  final List<PartyBackupPlanGroup> groups;

  /// Settings that already have the file's value.
  final int unchanged;

  /// Settings whose value in the file is not valid.
  final int invalid;

  /// Entries left out of the file's lists.
  final int droppedEntries;

  /// Names that are unknown, never loaded from a file, or not available on
  /// this device.
  final int notUsedHere;

  /// The sections ticked when the preview opens.
  Set<String> get initiallySelected => <String>{
    for (final PartyBackupPlanGroup group in groups)
      if (group.review.isEmpty) group.id,
  };
}

/// Compares [document] with the current values. Settings the file does not
/// name are left alone.
PartyBackupPlan buildImportPlan({
  required List<PartyBackupGroup> groups,
  required PartyBackupDocument document,
  required PartyBackupCurrentJson currentJson,
}) {
  final List<PartyBackupPlanGroup> planned = <PartyBackupPlanGroup>[];
  int found = 0;
  int unchanged = 0;
  int invalid = 0;
  int droppedEntries = 0;
  for (final PartyBackupGroup group in groups) {
    final List<PartyBackupChange> changes = <PartyBackupChange>[];
    for (final PartyBackupItem item in group.items) {
      if (!document.settings.containsKey(item.name)) {
        continue;
      }
      found++;
      final PartyBackupValue? next = item.validate(
        document.settings[item.name],
      );
      if (next == null) {
        invalid++;
        continue;
      }
      droppedEntries += next.droppedEntries;
      // Null when the stored value is damaged; loading then repairs it.
      final Object? current = item.validate(currentJson(item))?.json;
      if (partyBackupJsonEquals(current, next.json)) {
        unchanged++;
      } else {
        changes.add(_change(item, current, next.json));
      }
    }
    if (changes.isNotEmpty) {
      planned.add(
        PartyBackupPlanGroup(
          id: group.id,
          title: group.title,
          changes: changes,
        ),
      );
    }
  }
  return PartyBackupPlan(
    groups: planned,
    unchanged: unchanged,
    invalid: invalid,
    droppedEntries: droppedEntries,
    notUsedHere: document.settings.length - found,
  );
}

PartyBackupChange _change(PartyBackupItem item, Object? current, Object? next) {
  final List<String> before = _entries(current);
  final List<String> after = _entries(next);
  final Set<String> beforeSet = before.toSet();
  final Set<String> afterSet = after.toSet();
  return PartyBackupChange(
    item: item,
    current: current,
    next: next,
    review: next == false || next == kPartyBackupReviewOffValues[item.name]
        ? null
        : kPartyBackupReview[item.name],
    added: <String>[
      for (final String entry in after)
        if (!beforeSet.contains(entry)) entry,
    ],
    removed: <String>[
      for (final String entry in before)
        if (!afterSet.contains(entry)) entry,
    ],
  );
}

List<String> _entries(Object? json) =>
    json is List<Object?> ? json.cast<String>() : const <String>[];

/// The order to write in: switches turning off, lists, numbers and choices,
/// then switches turning on. Listeners react to each write at once, so
/// What I'm playing is off before its hidden apps change, and its hidden
/// apps are in place before it turns on.
List<PartyBackupWrite> applyOrder(Iterable<PartyBackupWrite> writes) =>
    <PartyBackupWrite>[
      for (int rank = 0; rank < 4; rank++)
        for (final PartyBackupWrite write in writes)
          if (_rank(write.json) == rank) write,
    ];

int _rank(Object? json) => switch (json) {
  false => 0,
  List<Object?>() => 1,
  true => 3,
  _ => 2,
};

/// The writes that take a load back. A setting that no longer has the value
/// the load gave it was changed by the player since, and is left alone.
List<PartyBackupWrite> undoWrites({
  required Iterable<PartyBackupApplied> applied,
  required PartyBackupCurrentJson currentJson,
}) {
  // Reads every value first, so a watching caller watches all of them.
  final List<PartyBackupWrite> writes = <PartyBackupWrite>[
    for (final PartyBackupApplied change in applied)
      if (partyBackupJsonEquals(currentJson(change.item), change.after))
        (item: change.item, json: change.before),
  ];
  return applyOrder(writes);
}

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_resolution.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo_format.dart';
import 'package:fluxer_app/features/input/domain/keybind_resolution.dart';
import 'package:fluxer_app/party/keybinds/reserved_keys.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_key_policy.dart';

/// Why a bind may not do what the player expects.
enum KeybindIssueKind {
  /// Another bind uses the same keys.
  sameKeys,

  /// A modifier-only hold bind (push-to-talk on Ctrl) that also fires while
  /// the player presses another shortcut with that modifier.
  partOfShortcut,

  /// The system keeps the key, so it may never reach the app.
  systemTakesKey,

  /// A game overlay acts on the same key, and the bind works in games.
  otherAppAlsoActs,

  /// A key games use (movement, jump, menu) on a bind that works in games.
  gameKey,

  /// A key that may not send a quick message or a ready check, so the bind
  /// does nothing.
  quickMessageKey,
}

/// One warning about one bind. Carries data only; the text is made by
/// `keybindIssueText`, so this layer formats nothing locale-specific.
@immutable
class KeybindIssue {
  const KeybindIssue({
    required this.kind,
    this.otherAction,
    this.otherChips,
    this.owner,
  });

  final KeybindIssueKind kind;

  /// The other bind's action, for [KeybindIssueKind.sameKeys] (null for an
  /// unassigned custom) and [KeybindIssueKind.partOfShortcut].
  final KeybindAction? otherAction;

  /// The other shortcut's keys, for [KeybindIssueKind.partOfShortcut].
  final List<String>? otherChips;

  /// Who else uses the key, for [KeybindIssueKind.systemTakesKey] and
  /// [KeybindIssueKind.otherAppAlsoActs].
  final ReservedKeyOwner? owner;

  @override
  bool operator ==(Object other) =>
      other is KeybindIssue &&
      other.kind == kind &&
      other.otherAction == otherAction &&
      listEquals(other.otherChips, otherChips) &&
      other.owner == owner;

  @override
  int get hashCode => Object.hash(
    kind,
    otherAction,
    otherChips == null ? null : Object.hashAll(otherChips!),
    owner,
  );

  @override
  String toString() =>
      'KeybindIssue($kind, otherAction: $otherAction, '
      'otherChips: $otherChips, owner: $owner)';
}

/// Every warning, keyed by custom bind id and by the built-in action a
/// custom shadows.
@immutable
class KeybindIssueReport {
  const KeybindIssueReport({
    this.byCustomId = const <String, List<KeybindIssue>>{},
    this.byDefaultAction = const <KeybindAction, List<KeybindIssue>>{},
  });

  final Map<String, List<KeybindIssue>> byCustomId;
  final Map<KeybindAction, List<KeybindIssue>> byDefaultAction;

  static const KeybindIssueReport empty = KeybindIssueReport();

  bool get isEmpty => byCustomId.isEmpty && byDefaultAction.isEmpty;

  /// Warnings for the custom bind [id]; empty when there are none.
  List<KeybindIssue> forCustom(String id) =>
      byCustomId[id] ?? const <KeybindIssue>[];

  /// Warnings for the built-in [action]; empty when there are none.
  List<KeybindIssue> forDefault(KeybindAction action) =>
      byDefaultAction[action] ?? const <KeybindIssue>[];
}

/// Whether two stored binds fire on the same input. Moved unchanged from
/// the settings section's private `_combosConflict`, so the existing
/// "Conflicts with" text stays exactly as it was.
bool combosShareTrigger(StoredKeybindCombo a, StoredKeybindCombo b) {
  if (!a.hasTriggerInput || !b.hasTriggerInput) {
    return false;
  }
  final bool sameTrigger = a.mouseButton != null || b.mouseButton != null
      ? a.mouseButton == b.mouseButton
      : (a.code != null && a.code!.isNotEmpty && a.code == b.code) ||
            (a.key.isNotEmpty && a.key.toLowerCase() == b.key.toLowerCase());
  return sameTrigger &&
      a.ctrlOrMeta == b.ctrlOrMeta &&
      a.ctrl == b.ctrl &&
      a.alt == b.alt &&
      a.shift == b.shift &&
      a.meta == b.meta;
}

/// Keys that games use for movement, jumping and menus.
const Set<String> kGameKeyCodes = <String>{
  'KeyW',
  'KeyA',
  'KeyS',
  'KeyD',
  'Space',
  'Tab',
  'Escape',
  'Enter',
};

typedef _Chord = ({
  KeybindAction action,
  NormalizedChord chord,
  List<String> chips,
});

/// Finds the binds that may not do what the player expects.
///
/// Only the player's own binds are judged; a pair of built-in defaults is
/// never reported (upstream layers Escape through `conflictPriority` on
/// purpose, and message letters only act on a focused message).
///
/// [canReportGlobally] answers whether the system-wide listener can hear a
/// bind; the provider passes `globalInputCanReport`. It is a parameter so
/// the detector never reads the host platform.
KeybindIssueReport detectKeybindIssues({
  required List<DefaultKeybind> defaults,
  required List<CustomKeybindEntry> customs,
  required bool disableBuiltinKeybinds,
  required KeybindPlatform platform,
  required bool globalInputAvailable,
  required bool Function(StoredKeybindCombo combo, KeybindAction action)
  canReportGlobally,
}) {
  final Map<String, List<KeybindIssue>> byCustomId =
      <String, List<KeybindIssue>>{};
  final Map<KeybindAction, List<KeybindIssue>> byDefaultAction =
      <KeybindAction, List<KeybindIssue>>{};

  void addCustom(String id, KeybindIssue issue) {
    final List<KeybindIssue> list = byCustomId.putIfAbsent(
      id,
      () => <KeybindIssue>[],
    );
    if (!list.contains(issue)) {
      list.add(issue);
    }
  }

  void addDefault(KeybindAction action, KeybindIssue issue) {
    final List<KeybindIssue> list = byDefaultAction.putIfAbsent(
      action,
      () => <KeybindIssue>[],
    );
    if (!list.contains(issue)) {
      list.add(issue);
    }
  }

  // A bind on a key that may not post to others is skipped everywhere, so
  // nothing else about it can go wrong and it clashes with nothing.
  bool refused(CustomKeybindEntry entry) {
    final KeybindAction? action = entry.resolvedAction;
    return entry.isActive &&
        action != null &&
        !partyQuickMessageBindAllowed(
          action,
          entry.combo,
          isMacOS: platform == KeybindPlatform.macos,
        );
  }

  final List<CustomKeybindEntry> listed = <CustomKeybindEntry>[];
  for (final CustomKeybindEntry entry in customs) {
    if (entry.isBuiltinDisableMarker) {
      continue;
    }
    if (refused(entry)) {
      addCustom(
        entry.id,
        const KeybindIssue(kind: KeybindIssueKind.quickMessageKey),
      );
    } else {
      listed.add(entry);
    }
  }

  // (a) Two of the player's own binds on the same keys. Same loop and
  // first-match order as the settings section had.
  for (final CustomKeybindEntry target in listed) {
    if (!target.enabled) {
      continue;
    }
    for (final CustomKeybindEntry other in listed) {
      if (identical(other, target) || !other.enabled) {
        continue;
      }
      if (combosShareTrigger(target.combo, other.combo)) {
        addCustom(
          target.id,
          KeybindIssue(
            kind: KeybindIssueKind.sameKeys,
            otherAction: other.resolvedAction,
          ),
        );
        break;
      }
    }
  }

  // Built-ins a custom or a disable marker overrides never fire.
  final Set<KeybindAction> overridden = <KeybindAction>{
    for (final CustomKeybindEntry entry in customs)
      if (entry.resolvedAction case final KeybindAction action
          when entry.isBuiltinDisableMarker ||
              (entry.isActive && !refused(entry)))
        action,
  };
  final List<_Chord> candidates = <_Chord>[
    if (!disableBuiltinKeybinds)
      for (final DefaultKeybind entry in defaults)
        if (!entry.informationalOnly && !overridden.contains(entry.action))
          if (normalizeDefaultChord(entry.combo, platform)
              case final NormalizedChord chord)
            (
              action: entry.action,
              chord: chord,
              chips: formatKeybindComboChips(entry.combo),
            ),
  ];

  final List<(CustomKeybindEntry, KeybindAction, NormalizedChord?)> active =
      <(CustomKeybindEntry, KeybindAction, NormalizedChord?)>[
        for (final CustomKeybindEntry entry in listed)
          if (entry.isActive)
            if (entry.resolvedAction case final KeybindAction action)
              (entry, action, normalizeStoredChord(entry.combo, platform)),
      ];

  for (final (
        CustomKeybindEntry entry,
        KeybindAction action,
        NormalizedChord? chord,
      )
      in active) {
    if (chord == null) {
      continue;
    }

    // (b) A custom on the keys of a built-in of another action: the custom
    // wins, so the built-in silently stops working.
    for (final _Chord candidate in candidates) {
      if (candidate.action == action || candidate.chord != chord) {
        continue;
      }
      addCustom(
        entry.id,
        KeybindIssue(
          kind: KeybindIssueKind.sameKeys,
          otherAction: candidate.action,
        ),
      );
      addDefault(
        candidate.action,
        KeybindIssue(kind: KeybindIssueKind.sameKeys, otherAction: action),
      );
    }

    // (c) Push-to-talk on a bare modifier also fires on every shortcut that
    // uses that modifier.
    if (chord.modifierOnly && kHoldKeybindActions.contains(action)) {
      final _Chord? hit = _firstUsingModifier(chord, <_Chord>[
        ...candidates,
        for (final (
              CustomKeybindEntry other,
              KeybindAction otherAction,
              NormalizedChord? otherChord,
            )
            in active)
          if (!identical(other, entry) && otherChord != null)
            (
              action: otherAction,
              chord: otherChord,
              chips: formatKeybindComboChips(other.combo.toKeybindCombo()),
            ),
      ]);
      if (hit != null) {
        addCustom(
          entry.id,
          KeybindIssue(
            kind: KeybindIssueKind.partOfShortcut,
            otherAction: hit.action,
            otherChips: hit.chips,
          ),
        );
      }
    }

    final ReservedChord? reserved = reservedChordFor(chord, platform);
    final bool global =
        isGlobalCustomKeybind(entry) &&
        globalInputAvailable &&
        canReportGlobally(entry.combo, action);

    // (d) The system keeps the key, global or not.
    if (reserved != null &&
        reserved.effect == ReservedKeyEffect.systemTakesKey) {
      addCustom(
        entry.id,
        KeybindIssue(
          kind: KeybindIssueKind.systemTakesKey,
          owner: reserved.owner,
        ),
      );
    }

    // (e) An overlay acts on the key too, which matters only in a game.
    if (global &&
        reserved != null &&
        reserved.effect == ReservedKeyEffect.otherAppAlsoActs) {
      addCustom(
        entry.id,
        KeybindIssue(
          kind: KeybindIssueKind.otherAppAlsoActs,
          owner: reserved.owner,
        ),
      );
    }

    // (f) A bare game key on a bind that works in games.
    if (global &&
        !chord.modifierOnly &&
        !chord.hasModifiers &&
        kGameKeyCodes.contains(chord.code)) {
      addCustom(entry.id, const KeybindIssue(kind: KeybindIssueKind.gameKey));
    }
  }

  if (byCustomId.isEmpty && byDefaultAction.isEmpty) {
    return KeybindIssueReport.empty;
  }
  return KeybindIssueReport(
    byCustomId: byCustomId,
    byDefaultAction: byDefaultAction,
  );
}

bool _usesModifierOf(NormalizedChord modifier, NormalizedChord other) {
  if (other.modifierOnly) {
    return false;
  }
  return (modifier.ctrl && other.ctrl) ||
      (modifier.alt && other.alt) ||
      (modifier.shift && other.shift) ||
      (modifier.meta && other.meta);
}

_Chord? _firstUsingModifier(NormalizedChord modifier, List<_Chord> others) {
  for (final _Chord other in others) {
    if (_usesModifierOf(modifier, other.chord)) {
      return other;
    }
  }
  return null;
}

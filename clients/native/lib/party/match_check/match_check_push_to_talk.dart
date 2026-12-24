import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_binding.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/party/global_keys/global_input_support.dart';
import 'package:fluxer_app/party/global_keys/global_keys_settings.dart';
import 'package:fluxer_app/party/keybinds/keybind_issues.dart';

/// Whether a push-to-talk key reaches Party while a game has the keyboard.
enum PushToTalkReach {
  worksInGames,

  /// The player set the key to work only inside Party.
  notGlobal,

  /// The system-wide listener has no way to report this key.
  keyNotReportable,

  /// The key could work, but the listener is off or could not start, or
  /// does not read mouse buttons.
  listenerOff,

  /// Party has no system-wide keys on this system.
  focusedOnlyPlatform,

  /// The listener has not said yet.
  unknown;

  /// Whether the key is known to work only while Party has the keyboard.
  bool get isFocusedOnly => switch (this) {
    notGlobal || keyNotReportable || listenerOff || focusedOnlyPlatform => true,
    worksInGames || unknown => false,
  };
}

/// One active push-to-talk key and what is known about it.
@immutable
class MatchCheckPushToTalkKey {
  const MatchCheckPushToTalkKey({
    required this.combo,
    required this.reach,
    this.issues = const <KeybindIssue>[],
  });

  final StoredKeybindCombo combo;
  final PushToTalkReach reach;
  final List<KeybindIssue> issues;

  @override
  bool operator ==(Object other) =>
      other is MatchCheckPushToTalkKey &&
      other.combo == combo &&
      other.reach == reach &&
      listEquals(other.issues, issues);

  @override
  int get hashCode => Object.hash(combo, reach, Object.hashAll(issues));

  @override
  String toString() =>
      'MatchCheckPushToTalkKey(${reach.name}, issues: $issues)';
}

/// What is wrong with a key, worst first.
enum PushToTalkProblem {
  systemTakesKey,
  sameKeys,
  focusedOnly,
  partOfShortcut,
  otherAppAlsoActs,
  gameKey,
  reachUnknown,
  none,
}

/// The judgement on one key: its worst problem, with the issue behind it.
@immutable
class PushToTalkVerdict {
  const PushToTalkVerdict({
    required this.key,
    required this.problem,
    this.issue,
  });

  final MatchCheckPushToTalkKey key;
  final PushToTalkProblem problem;

  /// Set when [problem] comes from a keybind issue.
  final KeybindIssue? issue;

  @override
  bool operator ==(Object other) =>
      other is PushToTalkVerdict &&
      other.key == key &&
      other.problem == problem &&
      other.issue == issue;

  @override
  int get hashCode => Object.hash(key, problem, issue);

  @override
  String toString() =>
      'PushToTalkVerdict(${problem.name}, $key, issue: $issue)';
}

PushToTalkProblem _problemOf(KeybindIssueKind kind) => switch (kind) {
  KeybindIssueKind.systemTakesKey => PushToTalkProblem.systemTakesKey,
  KeybindIssueKind.sameKeys => PushToTalkProblem.sameKeys,
  KeybindIssueKind.partOfShortcut => PushToTalkProblem.partOfShortcut,
  KeybindIssueKind.otherAppAlsoActs => PushToTalkProblem.otherAppAlsoActs,
  KeybindIssueKind.gameKey => PushToTalkProblem.gameKey,
  // About binds that send a quick message, which must need a modifier. Push
  // to talk may sit on any key, a plain letter included, so this says
  // nothing against one.
  KeybindIssueKind.quickMessageKey => PushToTalkProblem.none,
};

/// The worst thing known about [key].
PushToTalkVerdict judgePushToTalkKey(MatchCheckPushToTalkKey key) {
  PushToTalkProblem worst = key.reach.isFocusedOnly
      ? PushToTalkProblem.focusedOnly
      : key.reach == PushToTalkReach.unknown
      ? PushToTalkProblem.reachUnknown
      : PushToTalkProblem.none;
  KeybindIssue? worstIssue;
  for (final KeybindIssue issue in key.issues) {
    final PushToTalkProblem problem = _problemOf(issue.kind);
    if (problem.index < worst.index) {
      worst = problem;
      worstIssue = issue;
    }
  }
  return PushToTalkVerdict(key: key, problem: worst, issue: worstIssue);
}

/// The judgement on the best of [keys], because one good push-to-talk key is
/// enough to talk; null without any key. Of two equally good keys the first
/// is reported.
PushToTalkVerdict? judgePushToTalk(List<MatchCheckPushToTalkKey> keys) {
  PushToTalkVerdict? best;
  for (final MatchCheckPushToTalkKey key in keys) {
    final PushToTalkVerdict verdict = judgePushToTalkKey(key);
    if (best == null || verdict.problem.index > best.problem.index) {
      best = verdict;
    }
  }
  return best;
}

/// Where a bind reaches, from what the system-wide key listener reports.
///
/// [windowsStatus] is `globalKeybindStatus`, which gives the same null for
/// "not global" and "not started yet"; [global] and [binding] tell those
/// apart here. It only reads: checking never starts the listener.
PushToTalkReach resolvePushToTalkReach({
  required TargetPlatform platform,
  required bool global,
  required GlobalShortcutBinding? binding,
  required GlobalKeybindStatus? windowsStatus,
  required GlobalShortcutsState shortcuts,
}) {
  switch (platform) {
    case TargetPlatform.windows:
      if (!global) {
        return PushToTalkReach.notGlobal;
      }
      // Asked as if mouse buttons were on: a mouse button that only waits
      // for that switch can be fixed there, not by choosing another key.
      if (binding == null ||
          !windowsCanListenFor(binding, mouseButtons: true)) {
        return PushToTalkReach.keyNotReportable;
      }
      return switch (windowsStatus) {
        GlobalKeybindStatus.focusedOnly => PushToTalkReach.listenerOff,
        // A mouse button works only once Windows confirmed it.
        GlobalKeybindStatus.worksInGames =>
          binding.trigger is MouseShortcutTrigger && !shortcuts.mouseConfirmed
              ? PushToTalkReach.unknown
              : PushToTalkReach.worksInGames,
        GlobalKeybindStatus.askToUseInGames || null => PushToTalkReach.unknown,
      };
    case TargetPlatform.macOS:
      if (!global) {
        return PushToTalkReach.notGlobal;
      }
      return binding != null && shortcuts.running
          ? PushToTalkReach.worksInGames
          : PushToTalkReach.listenerOff;
    case TargetPlatform.linux ||
        TargetPlatform.android ||
        TargetPlatform.iOS ||
        TargetPlatform.fuchsia:
      return PushToTalkReach.focusedOnlyPlatform;
  }
}

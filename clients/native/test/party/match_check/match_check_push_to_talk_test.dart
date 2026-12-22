import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_binding.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/party/global_keys/global_keys_settings.dart';
import 'package:fluxer_app/party/keybinds/keybind_issues.dart';
import 'package:fluxer_app/party/match_check/match_check_push_to_talk.dart';

const StoredKeybindCombo _v = StoredKeybindCombo(key: 'v', code: 'KeyV');
const StoredKeybindCombo _b = StoredKeybindCombo(key: 'b', code: 'KeyB');

MatchCheckPushToTalkKey _key({
  StoredKeybindCombo combo = _v,
  PushToTalkReach reach = PushToTalkReach.worksInGames,
  List<KeybindIssueKind> issues = const <KeybindIssueKind>[],
}) => MatchCheckPushToTalkKey(
  combo: combo,
  reach: reach,
  issues: <KeybindIssue>[
    for (final KeybindIssueKind kind in issues) KeybindIssue(kind: kind),
  ],
);

GlobalShortcutBinding? _binding(StoredKeybindCombo combo) =>
    GlobalShortcutBinding.fromStored(
      sourceId: 'id',
      action: KeybindAction.voicePushToTalk,
      combo: combo,
      isMacOS: false,
    );

PushToTalkReach _reach({
  TargetPlatform platform = TargetPlatform.windows,
  bool global = true,
  StoredKeybindCombo combo = _v,
  GlobalKeybindStatus? status,
  GlobalShortcutsState shortcuts = const GlobalShortcutsState(),
}) => resolvePushToTalkReach(
  platform: platform,
  global: global,
  binding: _binding(combo),
  windowsStatus: status,
  shortcuts: shortcuts,
);

void main() {
  group('judgePushToTalkKey', () {
    test('each issue kind maps to its own problem', () {
      const Map<KeybindIssueKind, PushToTalkProblem> expected =
          <KeybindIssueKind, PushToTalkProblem>{
            KeybindIssueKind.systemTakesKey: PushToTalkProblem.systemTakesKey,
            KeybindIssueKind.sameKeys: PushToTalkProblem.sameKeys,
            KeybindIssueKind.partOfShortcut: PushToTalkProblem.partOfShortcut,
            KeybindIssueKind.otherAppAlsoActs:
                PushToTalkProblem.otherAppAlsoActs,
            KeybindIssueKind.gameKey: PushToTalkProblem.gameKey,
          };
      for (final KeybindIssueKind kind in KeybindIssueKind.values) {
        final PushToTalkVerdict verdict = judgePushToTalkKey(
          _key(issues: <KeybindIssueKind>[kind]),
        );
        expect(verdict.problem, expected[kind], reason: kind.name);
        expect(verdict.issue?.kind, kind);
      }
    });

    test('the severity order is the one the brief fixes', () {
      expect(PushToTalkProblem.values, <PushToTalkProblem>[
        PushToTalkProblem.systemTakesKey,
        PushToTalkProblem.sameKeys,
        PushToTalkProblem.focusedOnly,
        PushToTalkProblem.partOfShortcut,
        PushToTalkProblem.otherAppAlsoActs,
        PushToTalkProblem.gameKey,
        PushToTalkProblem.reachUnknown,
        PushToTalkProblem.none,
      ]);
    });

    test('the worst of several issues wins, whatever their order', () {
      for (final List<KeybindIssueKind> issues in <List<KeybindIssueKind>>[
        KeybindIssueKind.values,
        KeybindIssueKind.values.reversed.toList(),
      ]) {
        expect(
          judgePushToTalkKey(_key(issues: issues)).issue?.kind,
          KeybindIssueKind.systemTakesKey,
        );
      }
    });

    test('a focused-only reach beats a mild issue but not a taken key', () {
      for (final PushToTalkReach reach in <PushToTalkReach>[
        PushToTalkReach.notGlobal,
        PushToTalkReach.keyNotReportable,
        PushToTalkReach.listenerOff,
        PushToTalkReach.focusedOnlyPlatform,
      ]) {
        final PushToTalkVerdict mild = judgePushToTalkKey(
          _key(
            reach: reach,
            issues: <KeybindIssueKind>[KeybindIssueKind.gameKey],
          ),
        );
        expect(mild.problem, PushToTalkProblem.focusedOnly);
        expect(mild.issue, isNull);
        expect(
          judgePushToTalkKey(
            _key(
              reach: reach,
              issues: <KeybindIssueKind>[KeybindIssueKind.sameKeys],
            ),
          ).problem,
          PushToTalkProblem.sameKeys,
        );
      }
    });

    test('unknown reach is worse than clean and better than any issue', () {
      expect(
        judgePushToTalkKey(_key(reach: PushToTalkReach.unknown)).problem,
        PushToTalkProblem.reachUnknown,
      );
      expect(
        judgePushToTalkKey(
          _key(
            reach: PushToTalkReach.unknown,
            issues: <KeybindIssueKind>[KeybindIssueKind.gameKey],
          ),
        ).problem,
        PushToTalkProblem.gameKey,
      );
      expect(judgePushToTalkKey(_key()).problem, PushToTalkProblem.none);
    });
  });

  group('judgePushToTalk', () {
    test('is null without a key', () {
      expect(judgePushToTalk(const <MatchCheckPushToTalkKey>[]), isNull);
    });

    test('the best key is reported, in either order', () {
      final MatchCheckPushToTalkKey bad = _key(
        reach: PushToTalkReach.notGlobal,
      );
      final MatchCheckPushToTalkKey good = _key(combo: _b);
      expect(judgePushToTalk(<MatchCheckPushToTalkKey>[bad, good])?.key, good);
      expect(judgePushToTalk(<MatchCheckPushToTalkKey>[good, bad])?.key, good);
    });

    test('of two equally good keys the first is reported', () {
      final MatchCheckPushToTalkKey first = _key();
      expect(
        judgePushToTalk(<MatchCheckPushToTalkKey>[first, _key(combo: _b)])?.key,
        first,
      );
    });
  });

  group('resolvePushToTalkReach on Windows', () {
    test('not global and not started are told apart', () {
      // Upstream's status is null for both.
      expect(_reach(global: false), PushToTalkReach.notGlobal);
      expect(_reach(), PushToTalkReach.unknown);
    });

    test('running, and switched off or failed', () {
      expect(
        _reach(status: GlobalKeybindStatus.worksInGames),
        PushToTalkReach.worksInGames,
      );
      expect(
        _reach(status: GlobalKeybindStatus.focusedOnly),
        PushToTalkReach.listenerOff,
      );
    });

    test('a key Windows cannot report, and a gamepad button', () {
      expect(
        _reach(
          combo: const StoredKeybindCombo(key: 'x', code: 'NoSuchCode'),
          status: GlobalKeybindStatus.focusedOnly,
        ),
        PushToTalkReach.keyNotReportable,
      );
      expect(
        _reach(combo: const StoredKeybindCombo(gamepadButton: 4)),
        PushToTalkReach.keyNotReportable,
      );
    });

    test('a mouse button waits for its switch, then for Windows', () {
      const StoredKeybindCombo side = StoredKeybindCombo(mouseButton: 4);
      expect(
        _reach(combo: side, status: GlobalKeybindStatus.focusedOnly),
        PushToTalkReach.listenerOff,
      );
      expect(
        _reach(
          combo: side,
          status: GlobalKeybindStatus.worksInGames,
          shortcuts: const GlobalShortcutsState(
            running: true,
            mouseOptIn: true,
          ),
        ),
        PushToTalkReach.unknown,
      );
      expect(
        _reach(
          combo: side,
          status: GlobalKeybindStatus.worksInGames,
          shortcuts: const GlobalShortcutsState(
            running: true,
            mouseOptIn: true,
            mouseConfirmed: true,
          ),
        ),
        PushToTalkReach.worksInGames,
      );
    });
  });

  test('macOS follows the listener', () {
    const TargetPlatform mac = TargetPlatform.macOS;
    expect(_reach(platform: mac, global: false), PushToTalkReach.notGlobal);
    expect(_reach(platform: mac), PushToTalkReach.listenerOff);
    expect(
      _reach(
        platform: mac,
        shortcuts: const GlobalShortcutsState(running: true),
      ),
      PushToTalkReach.worksInGames,
    );
  });

  test('Linux and phones have no keys in games', () {
    for (final TargetPlatform platform in <TargetPlatform>[
      TargetPlatform.linux,
      TargetPlatform.android,
      TargetPlatform.iOS,
    ]) {
      expect(
        _reach(
          platform: platform,
          shortcuts: const GlobalShortcutsState(running: true),
        ),
        PushToTalkReach.focusedOnlyPlatform,
      );
    }
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/party/keybinds/keybind_issues.dart';
import 'package:fluxer_app/party/keybinds/reserved_keys.dart';

const StoredKeybindCombo _ctrlAltJ = StoredKeybindCombo(
  key: 'j',
  code: 'KeyJ',
  ctrl: true,
  alt: true,
);

CustomKeybindEntry _custom(
  String id,
  KeybindAction? action,
  StoredKeybindCombo combo, {
  bool enabled = true,
}) => CustomKeybindEntry(
  id: id,
  action: action == null ? null : keybindActionId(action),
  combo: combo,
  enabled: enabled,
);

CustomKeybindEntry _disableMarker(KeybindAction action) => CustomKeybindEntry(
  id: 'off-${action.name}',
  action: keybindActionId(action),
  combo: const StoredKeybindCombo(enabled: false),
);

KeybindIssueReport _detect(
  List<CustomKeybindEntry> customs, {
  KeybindPlatform platform = KeybindPlatform.windows,
  bool disableBuiltinKeybinds = false,
  bool globalInputAvailable = true,
  bool canReport = true,
}) => detectKeybindIssues(
  defaults: buildDefaultKeybinds(),
  customs: customs,
  disableBuiltinKeybinds: disableBuiltinKeybinds,
  platform: platform,
  globalInputAvailable: globalInputAvailable,
  canReportGlobally: (StoredKeybindCombo combo, KeybindAction action) =>
      canReport,
);

const StoredKeybindCombo _ctrlShiftS = StoredKeybindCombo(
  key: 'S',
  code: 'KeyS',
  ctrl: true,
  shift: true,
);

void main() {
  test('Ctrl+Alt+J is not a built-in default on any platform', () {
    for (final KeybindPlatform platform in KeybindPlatform.values) {
      final NormalizedChord? chord = normalizeStoredChord(_ctrlAltJ, platform);
      for (final DefaultKeybind entry in buildDefaultKeybinds()) {
        expect(
          normalizeDefaultChord(entry.combo, platform),
          isNot(chord),
          reason: '${entry.action} on $platform',
        );
      }
    }
  });

  group("same keys between the player's own binds", () {
    test('two customs on one chord warn both ways', () {
      final KeybindIssueReport report = _detect(<CustomKeybindEntry>[
        _custom('a', KeybindAction.voiceToggleMute, _ctrlAltJ),
        _custom('b', KeybindAction.voiceToggleDeafen, _ctrlAltJ),
      ]);
      expect(report.forCustom('a'), <KeybindIssue>[
        const KeybindIssue(
          kind: KeybindIssueKind.sameKeys,
          otherAction: KeybindAction.voiceToggleDeafen,
        ),
      ]);
      expect(report.forCustom('b'), <KeybindIssue>[
        const KeybindIssue(
          kind: KeybindIssueKind.sameKeys,
          otherAction: KeybindAction.voiceToggleMute,
        ),
      ]);
      expect(report.byDefaultAction, isEmpty);
    });

    test('a disabled duplicate warns nobody', () {
      final KeybindIssueReport report = _detect(<CustomKeybindEntry>[
        _custom('a', KeybindAction.voiceToggleMute, _ctrlAltJ),
        _custom(
          'b',
          KeybindAction.voiceToggleDeafen,
          _ctrlAltJ,
          enabled: false,
        ),
      ]);
      expect(report.isEmpty, isTrue);
    });

    test('a Mouse 4 duplicate warns', () {
      const StoredKeybindCombo mouse4 = StoredKeybindCombo(mouseButton: 3);
      final KeybindIssueReport report = _detect(<CustomKeybindEntry>[
        _custom('a', KeybindAction.voiceToggleMute, mouse4),
        _custom('b', KeybindAction.voicePushToTalk, mouse4),
      ]);
      expect(
        report.forCustom('a').single.otherAction,
        KeybindAction.voicePushToTalk,
      );
      expect(
        report.forCustom('b').single.otherAction,
        KeybindAction.voiceToggleMute,
      );
    });

    test('an unassigned custom is named by a null action', () {
      final KeybindIssueReport report = _detect(<CustomKeybindEntry>[
        _custom('a', KeybindAction.voiceToggleMute, _ctrlAltJ),
        _custom('b', null, _ctrlAltJ),
      ]);
      expect(report.forCustom('a'), <KeybindIssue>[
        const KeybindIssue(kind: KeybindIssueKind.sameKeys),
      ]);
      expect(
        report.forCustom('b').single.otherAction,
        KeybindAction.voiceToggleMute,
      );
    });

    test('only the first clash is named, as before', () {
      final KeybindIssueReport report = _detect(<CustomKeybindEntry>[
        _custom('a', KeybindAction.voiceToggleMute, _ctrlAltJ),
        _custom('b', KeybindAction.voiceToggleDeafen, _ctrlAltJ),
        _custom('c', KeybindAction.voicePushToTalk, _ctrlAltJ),
      ]);
      expect(
        report.forCustom('a').single.otherAction,
        KeybindAction.voiceToggleDeafen,
      );
      expect(
        report.forCustom('c').single.otherAction,
        KeybindAction.voiceToggleMute,
      );
    });
  });

  group('a custom that takes over a built-in', () {
    test('custom Mute on Ctrl+Shift+S warns on both rows', () {
      final KeybindIssueReport report = _detect(<CustomKeybindEntry>[
        _custom('m', KeybindAction.voiceToggleMute, _ctrlShiftS),
      ]);
      expect(report.forCustom('m'), <KeybindIssue>[
        const KeybindIssue(
          kind: KeybindIssueKind.sameKeys,
          otherAction: KeybindAction.voiceToggleScreenShare,
        ),
      ]);
      expect(
        report.forDefault(KeybindAction.voiceToggleScreenShare),
        <KeybindIssue>[
          const KeybindIssue(
            kind: KeybindIssueKind.sameKeys,
            otherAction: KeybindAction.voiceToggleMute,
          ),
        ],
      );
    });

    test('with built-ins turned off there is nothing to take over', () {
      expect(
        _detect(<CustomKeybindEntry>[
          _custom('m', KeybindAction.voiceToggleMute, _ctrlShiftS),
        ], disableBuiltinKeybinds: true).isEmpty,
        isTrue,
      );
    });

    test('a disabled built-in is not taken over', () {
      expect(
        _detect(<CustomKeybindEntry>[
          _custom('m', KeybindAction.voiceToggleMute, _ctrlShiftS),
          _disableMarker(KeybindAction.voiceToggleScreenShare),
        ]).isEmpty,
        isTrue,
      );
    });

    test('a custom for the same action is not a clash', () {
      expect(
        _detect(<CustomKeybindEntry>[
          _custom('s', KeybindAction.voiceToggleScreenShare, _ctrlShiftS),
        ]).isEmpty,
        isTrue,
      );
    });

    test('a hidden live default (Ctrl+, settings) counts', () {
      final KeybindIssueReport report = _detect(<CustomKeybindEntry>[
        _custom(
          'm',
          KeybindAction.voiceToggleMute,
          const StoredKeybindCombo(key: ',', ctrlOrMeta: true),
        ),
      ]);
      expect(
        report.forCustom('m').single.otherAction,
        KeybindAction.systemToggleSettings,
      );
      expect(
        report.forDefault(KeybindAction.systemToggleSettings).single.kind,
        KeybindIssueKind.sameKeys,
      );
    });

    test('defaults alone never warn, on every platform', () {
      for (final KeybindPlatform platform in KeybindPlatform.values) {
        expect(
          _detect(const <CustomKeybindEntry>[], platform: platform).isEmpty,
          isTrue,
          reason: '$platform',
        );
      }
    });
  });

  test('modifier-only push-to-talk on Ctrl is part of other shortcuts', () {
    final KeybindIssueReport report = _detect(<CustomKeybindEntry>[
      _custom(
        'ptt',
        KeybindAction.voicePushToTalk,
        const StoredKeybindCombo(
          key: 'Control',
          code: 'ControlLeft',
          ctrl: true,
          modifierOnly: true,
          global: false,
        ),
      ),
    ]);
    final KeybindIssue issue = report.forCustom('ptt').single;
    expect(issue.kind, KeybindIssueKind.partOfShortcut);
    // The first built-in with Ctrl, in defaults order.
    expect(issue.otherAction, KeybindAction.systemToggleShortcutsOverlay);
    expect(issue.otherChips, isNotEmpty);
    expect(issue.otherChips!.first, 'Ctrl');
  });

  test('modifier-only push-to-talk on Shift with built-ins off and no '
      'other Shift bind is fine', () {
    expect(
      _detect(<CustomKeybindEntry>[
        _custom(
          'ptt',
          KeybindAction.voicePushToTalk,
          const StoredKeybindCombo(
            key: 'Shift',
            code: 'ShiftLeft',
            shift: true,
            modifierOnly: true,
            global: false,
          ),
        ),
      ], disableBuiltinKeybinds: true).isEmpty,
      isTrue,
    );
  });

  group('overlays and the system', () {
    const StoredKeybindCombo shiftTab = StoredKeybindCombo(
      key: 'Tab',
      code: 'Tab',
      shift: true,
    );

    test('global push-to-talk on Shift+Tab: the Steam overlay acts too', () {
      expect(
        _detect(<CustomKeybindEntry>[
          _custom('ptt', KeybindAction.voicePushToTalk, shiftTab),
        ]).forCustom('ptt'),
        <KeybindIssue>[
          const KeybindIssue(
            kind: KeybindIssueKind.otherAppAlsoActs,
            owner: ReservedKeyOwner.steamOverlay,
          ),
        ],
      );
    });

    test('not global, no listener, or a key it cannot hear: no overlay '
        'warning', () {
      expect(
        _detect(<CustomKeybindEntry>[
          _custom(
            'ptt',
            KeybindAction.voicePushToTalk,
            shiftTab.copyWith(global: false),
          ),
        ]).isEmpty,
        isTrue,
      );
      expect(
        _detect(<CustomKeybindEntry>[
          _custom('ptt', KeybindAction.voicePushToTalk, shiftTab),
        ], globalInputAvailable: false).isEmpty,
        isTrue,
      );
      expect(
        _detect(<CustomKeybindEntry>[
          _custom('ptt', KeybindAction.voicePushToTalk, shiftTab),
        ], canReport: false).isEmpty,
        isTrue,
      );
    });

    test('Linux has no overlay rows', () {
      expect(
        _detect(
          <CustomKeybindEntry>[
            _custom('ptt', KeybindAction.voicePushToTalk, shiftTab),
          ],
          platform: KeybindPlatform.linux,
          globalInputAvailable: false,
        ).isEmpty,
        isTrue,
      );
    });

    test('global Mute on Win+G: Game Bar keeps the key', () {
      expect(
        _detect(<CustomKeybindEntry>[
          _custom(
            'm',
            KeybindAction.voiceToggleMute,
            const StoredKeybindCombo(key: 'g', code: 'KeyG', meta: true),
          ),
        ]).forCustom('m'),
        <KeybindIssue>[
          const KeybindIssue(
            kind: KeybindIssueKind.systemTakesKey,
            owner: ReservedKeyOwner.xboxGameBar,
          ),
        ],
      );
    });

    test('non-global Mute on Alt+Tab: Windows keeps the key', () {
      expect(
        _detect(<CustomKeybindEntry>[
          _custom(
            'm',
            KeybindAction.voiceToggleMute,
            const StoredKeybindCombo(
              key: 'Tab',
              code: 'Tab',
              alt: true,
              global: false,
            ),
          ),
        ]).forCustom('m'),
        <KeybindIssue>[
          const KeybindIssue(
            kind: KeybindIssueKind.systemTakesKey,
            owner: ReservedKeyOwner.windows,
          ),
        ],
      );
    });
  });

  group('game keys', () {
    test('global Mute on bare W', () {
      expect(
        _detect(<CustomKeybindEntry>[
          _custom(
            'm',
            KeybindAction.voiceToggleMute,
            const StoredKeybindCombo(key: 'w'),
          ),
        ]).forCustom('m'),
        <KeybindIssue>[const KeybindIssue(kind: KeybindIssueKind.gameKey)],
      );
    });

    test('global push-to-talk on Space', () {
      expect(
        _detect(<CustomKeybindEntry>[
          _custom(
            'ptt',
            KeybindAction.voicePushToTalk,
            const StoredKeybindCombo(key: ' ', code: 'Space'),
          ),
        ]).forCustom('ptt'),
        <KeybindIssue>[const KeybindIssue(kind: KeybindIssueKind.gameKey)],
      );
    });

    test('global push-to-talk on bare V is fine', () {
      expect(
        _detect(<CustomKeybindEntry>[
          _custom(
            'ptt',
            KeybindAction.voicePushToTalk,
            const StoredKeybindCombo(key: 'v', code: 'KeyV'),
          ),
        ]).isEmpty,
        isTrue,
      );
    });

    test('a key that only works in the app is not a game key', () {
      expect(
        _detect(<CustomKeybindEntry>[
          _custom(
            'm',
            KeybindAction.voiceToggleMute,
            const StoredKeybindCombo(key: 'w', global: false),
          ),
        ]).isEmpty,
        isTrue,
      );
    });
  });

  group('a key that may not send a quick message', () {
    const StoredKeybindCombo j = StoredKeybindCombo(key: 'j', code: 'KeyJ');

    test('says it does nothing, and only that', () {
      final KeybindIssueReport report = _detect(<CustomKeybindEntry>[
        _custom('q', KeybindAction.partyQuickMessage1, j),
        _custom('m', KeybindAction.voiceToggleMute, j),
      ]);
      expect(report.forCustom('q'), <KeybindIssue>[
        const KeybindIssue(kind: KeybindIssueKind.quickMessageKey),
      ]);
      expect(
        report
            .forCustom('m')
            .where((KeybindIssue i) => i.kind == KeybindIssueKind.sameKeys),
        isEmpty,
        reason: 'a key that never fires conflicts with nothing',
      );
    });

    test('a Mac key that types with Option posts nothing', () {
      const StoredKeybindCombo optionL = StoredKeybindCombo(
        key: '@',
        code: 'KeyL',
        alt: true,
      );
      for (final KeybindPlatform platform in KeybindPlatform.values) {
        expect(
          _detect(<CustomKeybindEntry>[
                _custom('q', KeybindAction.partyQuickMessage1, optionL),
              ], platform: platform)
              .forCustom('q')
              .map((KeybindIssue i) => i.kind)
              .contains(KeybindIssueKind.quickMessageKey),
          platform == KeybindPlatform.macos,
          reason: platform.name,
        );
        expect(
          _detect(<CustomKeybindEntry>[
                _custom('r', KeybindAction.partyReadyCheck, optionL),
              ], platform: platform)
              .forCustom('r')
              .map((KeybindIssue i) => i.kind)
              .contains(KeybindIssueKind.quickMessageKey),
          platform == KeybindPlatform.macos,
          reason: platform.name,
        );
      }
    });

    test('an allowed key has no such line', () {
      expect(
        _detect(<CustomKeybindEntry>[
          _custom('q', KeybindAction.partyQuickMessage1, _ctrlAltJ),
        ]).isEmpty,
        isTrue,
      );
    });
  });

  test('combosShareTrigger is the old rule', () {
    expect(
      combosShareTrigger(
        const StoredKeybindCombo(key: 'J', ctrl: true),
        const StoredKeybindCombo(key: 'j', ctrl: true),
      ),
      isTrue,
    );
    expect(
      combosShareTrigger(
        const StoredKeybindCombo(key: 'j', ctrl: true),
        const StoredKeybindCombo(key: 'j', ctrlOrMeta: true),
      ),
      isFalse,
    );
    expect(
      combosShareTrigger(
        const StoredKeybindCombo(),
        const StoredKeybindCombo(),
      ),
      isFalse,
    );
  });
}

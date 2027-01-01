import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/editable_focus_behavior.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_resolution.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_resolution.dart';
import 'package:fluxer_app/features/input/utils/default_shortcuts_display.dart';
import 'package:fluxer_app/features/input/utils/keybind_action_labels.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_key_policy.dart';

import '../../helpers/test_l10n.dart';

const StoredKeybindCombo _f6 = StoredKeybindCombo(key: 'F6', code: 'F6');
const StoredKeybindCombo _j = StoredKeybindCombo(key: 'j', code: 'KeyJ');

CustomKeybindEntry _bind(
  KeybindAction action,
  StoredKeybindCombo combo, {
  String id = 'bind',
}) => CustomKeybindEntry(id: id, action: keybindActionId(action), combo: combo);

List<DefaultKeybind> _resolve(List<CustomKeybindEntry> customs) =>
    resolveEffectiveKeybinds(
      defaults: buildDefaultKeybinds(),
      customKeybinds: customs,
      disableBuiltinKeybinds: false,
    );

void main() {
  group('keys', () {
    const Map<String, (StoredKeybindCombo, QuickMessageKeyProblem?)>
    cases = <String, (StoredKeybindCombo, QuickMessageKeyProblem?)>{
      'nothing': (StoredKeybindCombo(), null),
      'F6': (_f6, null),
      'F24': (StoredKeybindCombo(key: 'F24', code: 'F24'), null),
      'Shift+F1': (
        StoredKeybindCombo(key: 'F1', code: 'F1', shift: true),
        null,
      ),
      'F6 without a code': (StoredKeybindCombo(key: 'F6'), null),
      'Ctrl+J': (StoredKeybindCombo(key: 'j', code: 'KeyJ', ctrl: true), null),
      'Alt+1': (StoredKeybindCombo(key: '1', code: 'Digit1', alt: true), null),
      'Meta+J': (StoredKeybindCombo(key: 'j', meta: true), null),
      'Ctrl or Cmd+J': (StoredKeybindCombo(key: 'j', ctrlOrMeta: true), null),
      'J': (_j, QuickMessageKeyProblem.needsModifier),
      'Shift+J': (
        StoredKeybindCombo(key: 'J', code: 'KeyJ', shift: true),
        QuickMessageKeyProblem.needsModifier,
      ),
      'F': (
        StoredKeybindCombo(key: 'f', code: 'KeyF'),
        QuickMessageKeyProblem.needsModifier,
      ),
      'Space': (
        StoredKeybindCombo(key: ' ', code: 'Space'),
        QuickMessageKeyProblem.needsModifier,
      ),
      'Numpad 5': (
        StoredKeybindCombo(key: '5', code: 'Numpad5'),
        QuickMessageKeyProblem.needsModifier,
      ),
      'a letter on a remapped F6': (
        StoredKeybindCombo(key: 'F6', code: 'KeyJ'),
        QuickMessageKeyProblem.needsModifier,
      ),
      'Ctrl alone': (
        StoredKeybindCombo(
          key: 'Control',
          code: 'ControlLeft',
          ctrl: true,
          modifierOnly: true,
        ),
        QuickMessageKeyProblem.modifierOnly,
      ),
      'Alt alone, not marked': (
        StoredKeybindCombo(key: 'Alt', alt: true),
        QuickMessageKeyProblem.modifierOnly,
      ),
      'Mouse 4': (
        StoredKeybindCombo(mouseButton: 3),
        QuickMessageKeyProblem.notKeyboard,
      ),
      'Ctrl+Mouse 4': (
        StoredKeybindCombo(mouseButton: 3, ctrl: true),
        QuickMessageKeyProblem.notKeyboard,
      ),
      'a gamepad button': (
        StoredKeybindCombo(gamepadButton: 1),
        QuickMessageKeyProblem.notKeyboard,
      ),
    };
    cases.forEach((
      String name,
      (StoredKeybindCombo, QuickMessageKeyProblem?) expected,
    ) {
      test('$name: ${expected.$2?.name ?? 'allowed'}', () {
        final (StoredKeybindCombo combo, QuickMessageKeyProblem? problem) =
            expected;
        expect(quickMessageKeyProblem(combo), problem);
        expect(
          partyQuickMessageBindAllowed(KeybindAction.partyQuickMessage3, combo),
          problem == null,
        );
        expect(
          partyQuickMessageBindAllowed(KeybindAction.voiceToggleMute, combo),
          isTrue,
          reason: 'other actions are not judged',
        );
      });
    });
  });

  group('Option keys type a character on a Mac', () {
    const Map<String, (StoredKeybindCombo, bool)>
    cases = <String, (StoredKeybindCombo, bool)>{
      'Option+L': (
        StoredKeybindCombo(key: '@', code: 'KeyL', alt: true),
        false,
      ),
      'Option+Shift+7': (
        StoredKeybindCombo(key: '/', code: 'Digit7', alt: true, shift: true),
        false,
      ),
      'Option+Space': (
        StoredKeybindCombo(key: ' ', code: 'Space', alt: true),
        false,
      ),
      'Option+ł without a code': (
        StoredKeybindCombo(key: 'ł', alt: true),
        false,
      ),
      'Option+F5': (StoredKeybindCombo(key: 'F5', code: 'F5', alt: true), true),
      'Option+Left': (
        StoredKeybindCombo(key: 'ArrowLeft', code: 'ArrowLeft', alt: true),
        true,
      ),
      'Ctrl+Option+L': (
        StoredKeybindCombo(key: 'l', code: 'KeyL', ctrl: true, alt: true),
        true,
      ),
      'Cmd+Option+L': (
        StoredKeybindCombo(key: 'l', code: 'KeyL', ctrlOrMeta: true, alt: true),
        true,
      ),
      'Ctrl+Q': (StoredKeybindCombo(key: 'q', code: 'KeyQ', ctrl: true), true),
    };
    cases.forEach((String name, (StoredKeybindCombo, bool) expected) {
      test('$name: ${expected.$2 ? 'allowed' : 'refused'}', () {
        for (final (TargetPlatform platform, bool allowed)
            in <(TargetPlatform, bool)>[
              (TargetPlatform.macOS, expected.$2),
              (TargetPlatform.windows, true),
              (TargetPlatform.linux, true),
            ]) {
          debugDefaultTargetPlatformOverride = platform;
          addTearDown(() => debugDefaultTargetPlatformOverride = null);
          for (final KeybindAction action in <KeybindAction>[
            KeybindAction.partyQuickMessage1,
            KeybindAction.partyReadyCheck,
          ]) {
            expect(
              isGlobalCustomKeybind(_bind(action, expected.$1)),
              allowed,
              reason: '${platform.name} ${action.name}',
            );
          }
          expect(
            isGlobalCustomKeybind(
              _bind(KeybindAction.voiceToggleMute, expected.$1),
            ),
            isTrue,
            reason: 'other actions are not judged',
          );
        }
      });
    });
  });

  group('actions', () {
    test('sit before Game mode, without default keys, in Chat', () {
      final List<DefaultKeybind> defaults = buildDefaultKeybinds();
      for (final KeybindAction action in <KeybindAction>[
        KeybindAction.partyQuickMessages,
        ...kQuickMessageSendActions,
      ]) {
        final DefaultKeybind entry = defaults.singleWhere(
          (DefaultKeybind e) => e.action == action,
        );
        expect(entry.combo.key, isEmpty);
        expect(entry.hideFromDefaults, isTrue);
        expect(kShortcutSectionDisplayOrder[entry.section], contains(action));
      }
      expect(KeybindAction.values.last, KeybindAction.partyToggleGameMode);
      expect(kQuickMessageSendActions, hasLength(5));
    });

    test('are named', () {
      expect(
        keybindActionLabel(testL10n, KeybindAction.partyQuickMessages),
        'Open quick messages',
      );
      expect(
        keybindActionLabel(testL10n, KeybindAction.partyQuickMessage4),
        'Send quick message 4',
      );
    });

    test('only sending works behind a game', () {
      expect(
        isGlobalCustomKeybind(_bind(KeybindAction.partyQuickMessage1, _f6)),
        isTrue,
      );
      expect(
        isGlobalCustomKeybind(_bind(KeybindAction.partyQuickMessages, _f6)),
        isFalse,
      );
      expect(
        isGlobalCustomKeybind(_bind(KeybindAction.partyQuickMessage1, _j)),
        isFalse,
      );
      expect(
        isGlobalCustomKeybind(_bind(KeybindAction.voiceToggleMute, _j)),
        isTrue,
      );
    });
  });

  group('resolution', () {
    test('a refused key is skipped; a good one on the same slot works', () {
      final List<DefaultKeybind> resolved = _resolve(<CustomKeybindEntry>[
        _bind(KeybindAction.partyQuickMessage1, _j, id: 'bad'),
        _bind(KeybindAction.partyQuickMessage1, _f6, id: 'good'),
      ]);
      expect(
        resolved
            .where(
              (DefaultKeybind e) =>
                  e.action == KeybindAction.partyQuickMessage1 &&
                  e.combo.key.isNotEmpty,
            )
            .map((DefaultKeybind e) => e.combo.key),
        <String>['F6'],
      );
    });

    EditableFocusBehavior? typing(
      KeybindAction action,
      StoredKeybindCombo combo,
    ) => _resolve(<CustomKeybindEntry>[_bind(action, combo)])
        .firstWhere(
          (DefaultKeybind e) => e.action == action && e.combo.key.isNotEmpty,
        )
        .editableFocusBehavior;

    test('F-keys also work from the message box, letters do not', () {
      expect(
        typing(KeybindAction.partyQuickMessage1, _f6),
        EditableFocusBehavior.allow,
      );
      expect(
        typing(KeybindAction.partyQuickMessages, _f6),
        EditableFocusBehavior.allow,
      );
      expect(
        typing(KeybindAction.partyQuickMessages, _j),
        isNot(EditableFocusBehavior.allow),
        reason: 'typing a j must type a j',
      );
      expect(
        typing(KeybindAction.voiceToggleMute, _f6),
        isNot(EditableFocusBehavior.allow),
        reason: 'other actions keep their rule',
      );
    });
  });
}

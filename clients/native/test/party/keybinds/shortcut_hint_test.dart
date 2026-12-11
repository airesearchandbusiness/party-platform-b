import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/custom_keybind_chips.dart';
import 'package:fluxer_app/party/keybinds/reserved_keys.dart';
import 'package:fluxer_app/party/keybinds/shortcut_hint.dart';

import '../../helpers/test_l10n.dart';

CustomKeybindEntry _custom(KeybindAction action, StoredKeybindCombo combo) =>
    CustomKeybindEntry(
      id: 'c-${action.name}',
      action: keybindActionId(action),
      combo: combo,
    );

List<String> _chips(KeybindCombo? combo) => combo == null
    ? const <String>[]
    : formatCustomKeybindChips(testL10n, combo);

void main() {
  group('withShortcutHint', () {
    test('no keys leave the label alone', () {
      expect(withShortcutHint(testL10n, 'Mute', const <String>[]), 'Mute');
    });

    test('keys follow the label in brackets', () {
      expect(
        withShortcutHint(testL10n, 'Mute', const <String>[
          'Ctrl',
          'Shift',
          'M',
        ]),
        'Mute (Ctrl+Shift+M)',
      );
      expect(
        withShortcutHint(testL10n, 'Disconnect', const <String>['F8']),
        'Disconnect (F8)',
      );
    });

    test('a label of several lines gets the keys on its first line', () {
      expect(
        withShortcutHint(testL10n, 'Mute\nMuted by the server', const <String>[
          'F8',
        ]),
        'Mute (F8)\nMuted by the server',
      );
    });
  });

  group('effectiveComboFor', () {
    test('default Mute is Ctrl+Shift+M', () {
      expect(
        _chips(
          effectiveComboFor(
            KeybindAction.voiceToggleMute,
            const KeybindPreferencesState(),
          ),
        ),
        <String>['Ctrl', 'Shift', 'M'],
      );
    });

    test('a custom Mute replaces the default', () {
      expect(
        _chips(
          effectiveComboFor(
            KeybindAction.voiceToggleMute,
            KeybindPreferencesState(
              customKeybinds: <CustomKeybindEntry>[
                _custom(
                  KeybindAction.voiceToggleMute,
                  const StoredKeybindCombo(key: 'F8', code: 'F8'),
                ),
              ],
            ),
          ),
        ),
        <String>['F8'],
      );
    });

    test('a disabled built-in has no keys', () {
      expect(
        effectiveComboFor(
          KeybindAction.voiceToggleMute,
          KeybindPreferencesState(
            customKeybinds: <CustomKeybindEntry>[
              CustomKeybindEntry(
                id: 'off',
                action: keybindActionId(KeybindAction.voiceToggleMute),
                combo: const StoredKeybindCombo(enabled: false),
              ),
            ],
          ),
        ),
        isNull,
      );
    });

    test('built-ins turned off: screen share has no keys', () {
      expect(
        effectiveComboFor(
          KeybindAction.voiceToggleScreenShare,
          const KeybindPreferencesState(disableBuiltinKeybinds: true),
        ),
        isNull,
      );
    });

    test('no default and no bind: no keys', () {
      expect(
        effectiveComboFor(
          KeybindAction.voiceDisconnect,
          const KeybindPreferencesState(),
        ),
        isNull,
      );
    });

    test('a code-only custom counts', () {
      expect(
        _chips(
          effectiveComboFor(
            KeybindAction.voiceDisconnect,
            KeybindPreferencesState(
              customKeybinds: <CustomKeybindEntry>[
                _custom(
                  KeybindAction.voiceDisconnect,
                  const StoredKeybindCombo(code: 'KeyQ', ctrl: true, alt: true),
                ),
              ],
            ),
          ),
        ),
        <String>['Ctrl', 'Alt', 'Q'],
      );
    });

    test('a mouse custom counts', () {
      expect(
        _chips(
          effectiveComboFor(
            KeybindAction.voicePushToTalk,
            KeybindPreferencesState(
              customKeybinds: <CustomKeybindEntry>[
                _custom(
                  KeybindAction.voicePushToTalk,
                  const StoredKeybindCombo(mouseButton: 3),
                ),
              ],
            ),
          ),
        ),
        <String>[testL10n.keybindMouseButtonBack],
      );
    });
  });

  group('isDefaultShadowed', () {
    const StoredKeybindCombo ctrlShiftS = StoredKeybindCombo(
      key: 'S',
      code: 'KeyS',
      ctrl: true,
      shift: true,
    );

    test('no customs: no built-in is shadowed', () {
      for (final KeybindPlatform platform in KeybindPlatform.values) {
        expect(
          isDefaultShadowed(
            KeybindAction.voiceToggleScreenShare,
            const KeybindPreferencesState(),
            platform,
          ),
          isFalse,
        );
      }
    });

    test('a custom Mute on Ctrl+Shift+S takes the screen share key', () {
      final KeybindPreferencesState prefs = KeybindPreferencesState(
        customKeybinds: <CustomKeybindEntry>[
          _custom(KeybindAction.voiceToggleMute, ctrlShiftS),
        ],
      );
      expect(
        isDefaultShadowed(
          KeybindAction.voiceToggleScreenShare,
          prefs,
          KeybindPlatform.windows,
        ),
        isTrue,
      );
      expect(
        isDefaultShadowed(
          KeybindAction.voiceToggleMute,
          prefs,
          KeybindPlatform.windows,
        ),
        isFalse,
        reason: 'Mute runs from its own custom bind',
      );
    });

    test('a custom of the same action does not shadow it', () {
      expect(
        isDefaultShadowed(
          KeybindAction.voiceToggleScreenShare,
          KeybindPreferencesState(
            customKeybinds: <CustomKeybindEntry>[
              _custom(KeybindAction.voiceToggleScreenShare, ctrlShiftS),
            ],
          ),
          KeybindPlatform.windows,
        ),
        isFalse,
      );
    });
  });
}

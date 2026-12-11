import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/party/keybinds/cheatsheet_extras.dart';

List<KeybindAction> _extras(List<CustomKeybindEntry> customs) =>
    partyCheatsheetExtraEntries(
      buildDefaultKeybinds(),
      KeybindPreferencesState(customKeybinds: customs),
    ).map((DefaultKeybind entry) => entry.action).toList();

CustomKeybindEntry _custom(KeybindAction action, {bool enabled = true}) =>
    CustomKeybindEntry(
      id: 'c-${action.name}',
      action: keybindActionId(action),
      combo: const StoredKeybindCombo(key: 'F7', code: 'F7'),
      enabled: enabled,
    );

void main() {
  test('no binds of the player: nothing extra', () {
    expect(_extras(const <CustomKeybindEntry>[]), isEmpty);
  });

  test('a custom push-to-talk adds the push-to-talk entry', () {
    final List<DefaultKeybind> extras = partyCheatsheetExtraEntries(
      buildDefaultKeybinds(),
      KeybindPreferencesState(
        customKeybinds: <CustomKeybindEntry>[
          _custom(KeybindAction.voicePushToTalk),
        ],
      ),
    );
    expect(extras, hasLength(1));
    expect(extras.single.action, KeybindAction.voicePushToTalk);
    // Unchanged: the same entry as the built-in list.
    expect(extras.single.hideFromDefaults, isTrue);
    expect(extras.single.informationalOnly, isTrue);
  });

  test('a disabled custom push-to-talk adds nothing', () {
    expect(
      _extras(<CustomKeybindEntry>[
        _custom(KeybindAction.voicePushToTalk, enabled: false),
      ]),
      isEmpty,
    );
  });

  test('a custom Disconnect adds the Disconnect entry', () {
    expect(
      _extras(<CustomKeybindEntry>[_custom(KeybindAction.voiceDisconnect)]),
      <KeybindAction>[KeybindAction.voiceDisconnect],
    );
  });

  test('a custom zoom-in adds the zoom-in entry', () {
    expect(
      _extras(<CustomKeybindEntry>[_custom(KeybindAction.systemZoomIn)]),
      <KeybindAction>[KeybindAction.systemZoomIn],
    );
  });

  test('a custom for a listed action adds nothing', () {
    expect(
      _extras(<CustomKeybindEntry>[_custom(KeybindAction.voiceToggleMute)]),
      isEmpty,
    );
  });
}

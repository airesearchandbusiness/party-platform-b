import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_resolution.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';

void main() {
  test('a key for the account switcher works only in Party', () {
    // Behind a game the switcher would open unseen, once per press.
    final CustomKeybindEntry entry = CustomKeybindEntry(
      id: 'switcher',
      action: keybindActionId(KeybindAction.systemOpenAccountSwitcher),
      combo: const StoredKeybindCombo(key: 'F8', code: 'F8', global: true),
    );

    expect(isGlobalCustomKeybind(entry), isFalse);
  });
}

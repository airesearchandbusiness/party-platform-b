import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_resolution.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_section.dart';
import 'package:fluxer_app/features/input/providers/keybind_handler_registry.dart';
import 'package:fluxer_app/features/input/services/keybind_handlers.dart';
import 'package:fluxer_app/features/input/utils/default_shortcuts_display.dart';
import 'package:fluxer_app/features/input/utils/keybind_action_labels.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/narrow_shell/channel_panel_state.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'support/narrow_shell_fakes.dart';

DefaultKeybind _entry() => buildDefaultKeybinds().singleWhere(
  (DefaultKeybind e) => e.action == KeybindAction.partyToggleChannelPanel,
);

void main() {
  test('has a label', () {
    expect(
      keybindActionLabel(testL10n, KeybindAction.partyToggleChannelPanel),
      'Show or hide the channel list',
    );
  });

  test('round-trips through its stored id', () {
    final String id = keybindActionId(KeybindAction.partyToggleChannelPanel);
    expect(id, 'party_toggle_channel_panel');
    expect(keybindActionFromId(id), KeybindAction.partyToggleChannelPanel);
    final CustomKeybindEntry? entry = CustomKeybindEntry.fromJson(
      CustomKeybindEntry(
        id: 'custom-1',
        action: id,
        combo: const StoredKeybindCombo(key: 'F9', code: 'F9'),
      ).toJson(),
    );
    expect(entry?.resolvedAction, KeybindAction.partyToggleChannelPanel);
  });

  test('sits after the member list toggle, so Game mode stays last', () {
    expect(
      KeybindAction.values[KeybindAction.chatToggleMemberList.index + 1],
      KeybindAction.partyToggleChannelPanel,
    );
    expect(KeybindAction.values.last, KeybindAction.partyToggleGameMode);
  });

  test('defaults to Ctrl+Backslash under chat, also while typing', () {
    final DefaultKeybind entry = _entry();
    expect(entry.combo.code, 'Backslash');
    expect(entry.combo.key, r'\');
    expect(entry.combo.ctrlOrMeta, isTrue);
    expect(entry.combo.shift || entry.combo.alt, isFalse);
    expect(entry.section, KeybindSection.chat);
    expect(entry.global, isFalse);
    expect(kGlobalKeybindActions, isNot(contains(entry.action)));
    final List<KeybindAction> chat =
        kShortcutSectionDisplayOrder[KeybindSection.chat]!;
    expect(
      chat.indexOf(KeybindAction.partyToggleChannelPanel),
      chat.indexOf(KeybindAction.chatToggleMemberList) + 1,
    );
  });

  test('no other default uses Ctrl+Backslash', () {
    final Iterable<DefaultKeybind> clashes = buildDefaultKeybinds().where(
      (DefaultKeybind e) =>
          e.action != KeybindAction.partyToggleChannelPanel &&
          (e.combo.code == 'Backslash' || e.combo.key == r'\'),
    );
    expect(clashes, isEmpty);
  });

  testWidgets('the handler hides the docked list and toggles the drawer', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          ...narrowShellOverrides(),
        ],
        child: Consumer(
          builder: (BuildContext context, WidgetRef ref, Widget? child) {
            registerKeybindHandlers(ref: ref, context: context);
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    final ProviderContainer c = ProviderScope.containerOf(
      tester.element(find.byType(Consumer)),
    );
    Future<bool> invoke() async {
      bool? handled;
      await tester.runAsync(() async {
        handled = await c
            .read(keybindHandlerRegistryProvider)
            .invoke(KeybindAction.partyToggleChannelPanel);
      });
      return handled!;
    }

    final PartyChannelDrawerController drawer = c.read(
      partyChannelDrawerProvider.notifier,
    );
    expect(await invoke(), isFalse, reason: 'no desktop shell');

    final Object shell = Object();
    drawer.reportShellMode(ChannelPanelMode.docked, owner: shell);
    expect(await invoke(), isTrue);
    expect(c.read(partySettingProvider(kPartyChannelPanelHidden)), isTrue);

    drawer.reportShellMode(ChannelPanelMode.drawer, owner: shell);
    expect(await invoke(), isTrue);
    expect(c.read(partyChannelDrawerProvider), isTrue);
    expect(await invoke(), isTrue);
    expect(c.read(partyChannelDrawerProvider), isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}

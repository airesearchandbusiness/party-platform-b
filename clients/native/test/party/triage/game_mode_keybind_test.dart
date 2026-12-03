import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_section.dart';
import 'package:fluxer_app/features/input/providers/keybind_handler_registry.dart';
import 'package:fluxer_app/features/input/services/keybind_handlers.dart';
import 'package:fluxer_app/features/input/utils/default_shortcuts_display.dart';
import 'package:fluxer_app/features/input/utils/keybind_action_labels.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';

void main() {
  test('has a label', () {
    expect(
      keybindActionLabel(testL10n, KeybindAction.partyToggleGameMode),
      testL10n.partyGameModeKeybindLabel,
    );
    expect(testL10n.partyGameModeKeybindLabel, 'Toggle Game mode');
  });

  test('is the last action, so stored ids of the others do not move', () {
    expect(KeybindAction.values.last, KeybindAction.partyToggleGameMode);
  });

  test('round-trips through its stored id', () {
    final String id = keybindActionId(KeybindAction.partyToggleGameMode);
    expect(id, 'party_toggle_game_mode');
    expect(keybindActionFromId(id), KeybindAction.partyToggleGameMode);
  });

  test('is unassigned, window-local and listed under misc', () {
    final DefaultKeybind entry = buildDefaultKeybinds().singleWhere(
      (DefaultKeybind e) => e.action == KeybindAction.partyToggleGameMode,
    );
    expect(entry.combo.hasTrigger, isFalse);
    expect(entry.global, isFalse);
    expect(entry.section, KeybindSection.misc);
    expect(
      kShortcutSectionDisplayOrder[KeybindSection.misc],
      contains(KeybindAction.partyToggleGameMode),
    );
  });

  testWidgets('the registered handler toggles Game mode', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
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
    final KeybindHandlerRegistry registry = c.read(
      keybindHandlerRegistryProvider,
    );
    expect(await registry.invoke(KeybindAction.partyToggleGameMode), isTrue);
    expect(c.read(gameModeStateProvider).active, isTrue);
    expect(await registry.invoke(KeybindAction.partyToggleGameMode), isTrue);
    expect(c.read(gameModeStateProvider).active, isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}

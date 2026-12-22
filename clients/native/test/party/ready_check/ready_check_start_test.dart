import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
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
import 'package:fluxer_app/party/global_keys/global_mouse_policy.dart';
import 'package:fluxer_app/party/ready_check/ready_check_controller.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';
import 'package:fluxer_app/party/ready_check/ready_check_start.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'support/ready_check_test_support.dart';

const KeybindAction _action = KeybindAction.partyReadyCheck;

Future<ReadyCheckHarness> _pump(
  WidgetTester tester,
  Widget child, {
  ReadyCheckCall? call = squadCall,
  List<String> people = const <String>[me, ana],
}) async {
  final ReadyCheckHarness h = ReadyCheckHarness(call: call, people: people);
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        ...h.overrides,
        inputModalityOverride(touch: false),
      ],
      child: Scaffold(
        body: Center(child: SizedBox(width: 360, child: child)),
      ),
    ),
  );
  h.container = ProviderScope.containerOf(
    tester.element(find.byType(Scaffold)),
  );
  h.container.listen<void>(readyCheckBindingProvider, (_, _) {});
  await tester.pump();
  await tester.pump();
  return h;
}

void main() {
  group('entries', () {
    int closed = 0;
    final Map<String, Widget> entries = <String, Widget>{
      'button': const PartyReadyCheckButton(),
      'menu item': PartyReadyCheckMenuItem(onClose: () => closed++),
      'list row': const PartyReadyCheckListRow(),
    };
    for (final MapEntry<String, Widget>(key: String name, value: Widget entry)
        in entries.entries) {
      testWidgets('$name starts a check', (WidgetTester tester) async {
        closed = 0;
        final ReadyCheckHarness h = await _pump(tester, entry);
        await tester.tap(find.byType(entry.runtimeType));
        await tester.pump();
        await tester.pump();
        expect(h.api.count('send'), 1);
        expect(closed, name == 'menu item' ? 1 : 0);
      });

      testWidgets('$name says why it cannot, also to a screen reader', (
        WidgetTester tester,
      ) async {
        final SemanticsHandle semantics = tester.ensureSemantics();
        final ReadyCheckHarness h = await _pump(
          tester,
          entry,
          people: <String>[me],
        );
        final Finder reason = find.bySemanticsLabel(
          RegExp(RegExp.escape(testL10n.partyReadyCheckBlockedAlone)),
        );
        expect(reason, findsOneWidget);
        expect(
          tester.getSemantics(reason),
          isSemantics(isButton: true, hasEnabledState: true, isEnabled: false),
        );
        await tester.tap(find.byType(entry.runtimeType), warnIfMissed: false);
        await tester.pump();
        expect(h.api.calls, isEmpty);

        h.setPeople(<String>[me, ana]);
        await tester.pump();
        expect(reason, findsNothing);
        h.receive();
        await tester.pump();
        expect(
          find.bySemanticsLabel(
            RegExp(
              RegExp.escape(testL10n.partyReadyCheckBlockedAlreadyRunning),
            ),
          ),
          findsOneWidget,
        );
        semantics.dispose();
      });

      testWidgets('$name is disabled before the call connects', (
        WidgetTester tester,
      ) async {
        final SemanticsHandle semantics = tester.ensureSemantics();
        await _pump(tester, entry, call: null);
        expect(
          find.bySemanticsLabel(
            RegExp(RegExp.escape(testL10n.partyReadyCheckBlockedNotInCall)),
          ),
          findsOneWidget,
        );
        semantics.dispose();
      });
    }
  });

  group('key', () {
    test('is stored as party_ready_check', () {
      expect(keybindActionId(_action), 'party_ready_check');
      expect(keybindActionFromId('party_ready_check'), _action);
      expect(
        keybindActionLabel(testL10n, _action),
        testL10n.partyReadyCheckKeybindLabel,
      );
    });

    test('has no key and is listed under voice', () {
      final DefaultKeybind entry = buildDefaultKeybinds().singleWhere(
        (DefaultKeybind e) => e.action == _action,
      );
      expect(entry.combo.hasTrigger, isFalse);
      expect(entry.hideFromDefaults, isTrue);
      expect(entry.global, isFalse);
      expect(entry.section, KeybindSection.voiceAndVideo);
      expect(
        kShortcutSectionDisplayOrder[KeybindSection.voiceAndVideo],
        contains(_action),
      );
    });

    test('works in games only when chosen, and never by mouse', () {
      expect(kGlobalKeybindActions, contains(_action));
      expect(kGlobalDefaultKeybindActions, isNot(contains(_action)));
      expect(kWindowsGlobalMouseActions, isNot(contains(_action)));
    });

    final Widget handlers = Consumer(
      builder: (BuildContext context, WidgetRef ref, Widget? child) {
        registerKeybindHandlers(ref: ref, context: context);
        return const SizedBox.shrink();
      },
    );
    Future<bool> press(ReadyCheckHarness h) =>
        h.container.read(keybindHandlerRegistryProvider).invoke(_action);

    testWidgets('starts, and a second press does nothing more', (
      WidgetTester tester,
    ) async {
      final ReadyCheckHarness h = await _pump(tester, handlers);
      expect(await press(h), isTrue);
      await tester.pump();
      await tester.pump();
      expect(h.check?.startedByThisDevice, isTrue);
      expect(await press(h), isTrue);
      await tester.pump();
      expect(h.api.count('send'), 1);
      expect(h.toasts.messages, isEmpty);
    });

    testWidgets("answers Ready to someone else's check", (
      WidgetTester tester,
    ) async {
      final ReadyCheckHarness h = await _pump(tester, handlers);
      h.receive();
      expect(await press(h), isTrue);
      await tester.pump();
      expect(h.answerOf(me), ReadyAnswer.ready);
      expect(await press(h), isTrue);
      await tester.pump();
      expect(h.api.calls, <String>['react ready']);
    });

    testWidgets('after hiding a running check it posts nothing and says so', (
      WidgetTester tester,
    ) async {
      final ReadyCheckHarness h = await _pump(tester, handlers);
      h.receive();
      h.controller.hide();
      expect(await press(h), isTrue);
      await tester.pump();
      expect(h.api.calls, isEmpty);
      expect(h.toasts.messages, <String>[testL10n.partyReadyCheckKeyHidden]);
      h.now = h.now.add(kReadyCheckTimeout);
      expect(await press(h), isTrue);
      await tester.pump();
      await tester.pump();
      expect(h.api.count('send'), 1);
    });

    testWidgets('is not handled outside a call', (WidgetTester tester) async {
      final ReadyCheckHarness h = await _pump(tester, handlers, call: null);
      expect(await press(h), isFalse);
      expect(h.toasts.messages, isEmpty);
    });
  });
}

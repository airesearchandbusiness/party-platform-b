// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies -- family providers are overridden at the test root on purpose
import 'package:flutter/rendering.dart' show RenderParagraph, RendererBinding;
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/presentation/keybind_scope.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_handler_registry.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/providers/viewed_channel_history_provider.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/overlay/fluxer_layer_stack.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_pip_providers.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/call_time/break_reminder_card.dart';
import 'package:fluxer_app/party/call_time/break_reminder_controller.dart';
import 'package:fluxer_app/party/theme/contrast.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/test_l10n.dart';
import '../support/recording_fluxer_sfx.dart';
import '../voice_status_chip/support/chip_test_support.dart'
    show chipTestApp, chipTestTheme;
import 'support/call_time_fakes.dart';

/// Records the answers; every answer takes the card down.
class _Controller extends BreakReminderController {
  final List<String> answers = <String>[];

  @override
  BreakReminderView build() => BreakReminderView.hidden;

  void suggest([Duration played = const Duration(hours: 2)]) =>
      state = BreakReminderView(visible: true, played: played);

  void _answer(String answer) {
    answers.add(answer);
    state = BreakReminderView.hidden;
  }

  @override
  void gotIt() => _answer('gotIt');

  @override
  void snooze() => _answer('snooze');

  @override
  void turnOff() => _answer('turnOff');
}

class _NoHistory extends ViewedChannelHistoryNotifier {
  @override
  ViewedChannelHistoryState build() => const ViewedChannelHistoryState();
}

class _Keybinds extends KeybindPreferences {
  @override
  KeybindPreferencesState build() => const KeybindPreferencesState();
}

class _NoGlobalShortcuts extends GlobalShortcuts {
  @override
  GlobalShortcutsState build() => const GlobalShortcutsState();

  @override
  void attach(GlobalShortcutListener listener) {}

  @override
  void detach(GlobalShortcutListener listener) {}
}

class _Registry extends KeybindHandlerRegistry {
  final List<KeybindAction> invoked = <KeybindAction>[];

  @override
  Future<bool> invoke(KeybindAction action) async {
    invoked.add(action);
    return true;
  }
}

class _Rig {
  _Rig(this.tester, this.controller, this.registry, this.textFocus);

  final WidgetTester tester;
  final _Controller controller;
  final _Registry registry;
  final FocusNode textFocus;
  int pageTaps = 0;

  Future<void> suggest([Duration played = const Duration(hours: 2)]) async {
    controller.suggest(played);
    await tester.pump();
  }

  Future<void> key(LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key);
    await tester.pump();
    await tester.pump();
  }
}

Finder _button(String label) =>
    find.ancestor(of: find.text(label), matching: find.byType(FluxerButton));

final Finder _sentence = find.textContaining('Good moment for a short break');
final Finder _card = find.ancestor(
  of: _sentence,
  matching: find.byType(DecoratedBox),
);

bool _focused(WidgetTester tester, String label) {
  final BuildContext? focus = FocusManager.instance.primaryFocus?.context;
  final Element button = tester.element(_button(label));
  bool inside = false;
  focus?.visitAncestorElements((Element element) {
    inside = identical(element, button);
    return !inside;
  });
  return inside;
}

Future<_Rig> _pump(
  WidgetTester tester, {
  Size size = const Size(1200, 800),
  double textScale = 1,
  bool touch = false,
  bool phoneCallPage = false,
  FluxerColorTheme? colors,
}) async {
  await loadAppFont();
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final _Controller controller = _Controller();
  final _Registry registry = _Registry();
  final FocusNode textFocus = FocusNode();
  addTearDown(textFocus.dispose);
  final _Rig rig = _Rig(tester, controller, registry, textFocus);
  await tester.pumpWidget(
    chipTestApp(
      theme: chipTestTheme(colors),
      overrides: <Override>[
        ...CallTimeRig().overrides,
        breakReminderProvider.overrideWith(() => controller),
        inputModalityOverride(touch: touch),
        handheldVoiceImmersiveProvider.overrideWithValue(phoneCallPage),
        keybindPreferencesProvider.overrideWith(_Keybinds.new),
        viewedChannelHistoryProvider.overrideWith(_NoHistory.new),
        globalShortcutsProvider.overrideWith(_NoGlobalShortcuts.new),
        keybindHandlerRegistryProvider.overrideWithValue(registry),
        activeSelfVoiceStateProvider.overrideWithValue(null),
        // Escape marks the active channel read while it has unread messages.
        activeChannelIdProvider.overrideWithValue('unread-1'),
        activeGuildIdProvider.overrideWithValue(null),
        channelUnreadProvider('unread-1').overrideWith(
          (Ref ref) => Stream<UnreadState>.value(
            const UnreadState(hasUnreadMessages: true),
          ),
        ),
        fluxerSfxProvider.overrideWithValue(RecordingFluxerSfx()),
      ],
      child: Builder(
        builder: (BuildContext context) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          // As in AppLayout.
          child: Stack(
            fit: StackFit.passthrough,
            children: <Widget>[
              KeybindScope(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => rig.pageTaps++,
                  child: Column(
                    children: <Widget>[
                      const Spacer(),
                      TextField(focusNode: textFocus),
                    ],
                  ),
                ),
              ),
              const PartyBreakReminderLayer(),
            ],
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  // As the channel list does: without a listener nothing is loaded.
  containerOf(
    tester,
    find.byType(PartyBreakReminderLayer),
  ).listen(channelUnreadProvider('unread-1'), (_, _) {});
  await tester.pump();
  return rig;
}

void main() {
  // Desktop pointer, Windows keys, and the Material text field of a desktop.
  final TargetPlatformVariant windows = TargetPlatformVariant.only(
    TargetPlatform.windows,
  );

  testWidgets('is empty until there is a suggestion', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester);
    expect(_sentence, findsNothing);
    expect(find.byType(FluxerButton), findsNothing);
    await tester.tapAt(const Offset(600, 100));
    expect(rig.pageTaps, 1);
    await unmount(tester);
  }, variant: windows);

  testWidgets('names the time, rounded down to five minutes', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester);
    await rig.suggest(const Duration(hours: 2, minutes: 4, seconds: 59));
    expect(
      find.text(
        "You've been going for about 2 hours. Good moment for a short break, "
        'if you want one.',
      ),
      findsOneWidget,
    );
    await rig.suggest(const Duration(hours: 1, minutes: 37));
    expect(find.textContaining('about 1 hour 35 minutes.'), findsOneWidget);
    await unmount(tester);
  }, variant: windows);

  for (final double scale in <double>[1, 1.5]) {
    testWidgets('fits a 400x420 window at text ${scale}x', (
      WidgetTester tester,
    ) async {
      final _Rig rig = await _pump(
        tester,
        size: const Size(400, 420),
        textScale: scale,
      );
      await rig.suggest(const Duration(hours: 12, minutes: 55));
      expect(tester.takeException(), isNull);
      final Rect card = tester.getRect(_card.first);
      expect(card.left, greaterThanOrEqualTo(kBreakCardSideGap));
      expect(card.right, lessThanOrEqualTo(400 - kBreakCardSideGap));
      expect(card.bottom, lessThanOrEqualTo(420));
      for (final String label in <String>[
        testL10n.partyBreakGotIt,
        testL10n.partyBreakSnooze,
        testL10n.partyBreakTurnOff,
      ]) {
        expect(_button(label).hitTestable(), findsOneWidget);
      }
      await unmount(tester);
    }, variant: windows);
  }

  testWidgets('a very short window scrolls inside the card', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(
      tester,
      size: const Size(400, 200),
      textScale: 2,
    );
    await rig.suggest();
    expect(tester.takeException(), isNull);
    expect(tester.getRect(_card.first).bottom, lessThanOrEqualTo(200));
    await tester.ensureVisible(_button(testL10n.partyBreakTurnOff));
    await tester.pump();
    await tester.tap(_button(testL10n.partyBreakTurnOff));
    expect(rig.controller.answers, <String>['turnOff']);
    await unmount(tester);
    await tester.pump(const Duration(seconds: 6));
  }, variant: windows);

  testWidgets('wide: top centre under the channel header, and clicks beside '
      'it reach the page', (WidgetTester tester) async {
    final _Rig rig = await _pump(tester);
    await rig.suggest();
    final Rect card = tester.getRect(_card.first);
    expect(card.width, lessThanOrEqualTo(kBreakCardMaxWidth));
    expect(card.center.dx, closeTo(600, 0.5));
    final FluxerLayoutTheme layout = FluxerLayoutTheme.scaled();
    expect(card.top, closeTo(layout.headerHeight + layout.s2, 0.5));

    await tester.tapAt(Offset(card.left - 10, card.center.dy));
    await tester.tapAt(Offset(card.center.dx, card.bottom + 10));
    await tester.tapAt(Offset(card.center.dx, card.top - 10));
    expect(rig.pageTaps, 3);
    await unmount(tester);
  }, variant: windows);

  testWidgets('the buttons answer; Turn off says where to turn it back on', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester);
    for (final String label in <String>[
      testL10n.partyBreakGotIt,
      testL10n.partyBreakSnooze,
      testL10n.partyBreakTurnOff,
    ]) {
      await rig.suggest();
      await tester.tap(_button(label));
      await tester.pump();
      expect(_sentence, findsNothing);
    }
    expect(rig.controller.answers, <String>['gotIt', 'snooze', 'turnOff']);
    final FluxerToast toast = containerOf(
      tester,
      find.byType(PartyBreakReminderLayer),
    ).read(toastProvider).single.toast;
    expect(toast.message, testL10n.partyBreakTurnedOffToast);
    expect(toast.variant, FluxerToastVariant.info);
    expect(toast.displayDuration, const Duration(seconds: 5));
    await unmount(tester);
    await tester.pump(const Duration(seconds: 6));
  }, variant: windows);

  testWidgets('never takes focus; Tab goes through the buttons in order; a '
      'press hands focus back', (WidgetTester tester) async {
    final _Rig rig = await _pump(tester);
    rig.textFocus.requestFocus();
    await tester.pump();
    await rig.suggest();
    await tester.pump();
    expect(rig.textFocus.hasPrimaryFocus, isTrue);

    // From the page into the card, wherever the page's own order ends.
    for (int i = 0; i < 3 && !_focused(tester, 'Got it'); i++) {
      await rig.key(LogicalKeyboardKey.tab);
    }
    expect(_focused(tester, 'Got it'), isTrue);
    await rig.key(LogicalKeyboardKey.tab);
    expect(_focused(tester, 'In 15 minutes'), isTrue);
    await rig.key(LogicalKeyboardKey.tab);
    expect(_focused(tester, 'Turn off'), isTrue);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shift);
    await rig.key(LogicalKeyboardKey.tab);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shift);
    expect(_focused(tester, 'In 15 minutes'), isTrue);

    await rig.key(LogicalKeyboardKey.enter);
    expect(rig.controller.answers, <String>['snooze']);
    expect(_sentence, findsNothing);
    expect(rig.textFocus.hasPrimaryFocus, isTrue);
    await unmount(tester);
  }, variant: windows);

  testWidgets('Escape inside answers and does not mark the channel read', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester);
    rig.textFocus.requestFocus();
    await tester.pump();
    await rig.suggest();
    for (int i = 0; i < 3 && !_focused(tester, 'Got it'); i++) {
      await rig.key(LogicalKeyboardKey.tab);
    }
    expect(_focused(tester, 'Got it'), isTrue);
    await rig.key(LogicalKeyboardKey.escape);
    expect(rig.controller.answers, <String>['gotIt']);
    expect(
      rig.registry.invoked,
      isNot(contains(KeybindAction.chatMarkChannelRead)),
    );
    expect(rig.textFocus.hasPrimaryFocus, isTrue);
    expect(FluxerLayerStack.instance.hasLayers, isFalse);
    await unmount(tester);
  }, variant: windows);

  testWidgets('switching to the game and back with focus in the card still '
      'hands focus back', (WidgetTester tester) async {
    final _Rig rig = await _pump(tester);
    rig.textFocus.requestFocus();
    await tester.pump();
    await rig.suggest();
    for (int i = 0; i < 3 && !_focused(tester, 'Got it'); i++) {
      await rig.key(LogicalKeyboardKey.tab);
    }
    expect(_focused(tester, 'Got it'), isTrue);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pump();
    expect(
      FocusManager.instance.primaryFocus,
      FocusManager.instance.rootScope,
      reason: 'Flutter parks focus while the window has none',
    );
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(_focused(tester, 'Got it'), isTrue);

    await rig.key(LogicalKeyboardKey.escape);
    expect(rig.controller.answers, <String>['gotIt']);
    expect(rig.textFocus.hasPrimaryFocus, isTrue);
    await unmount(tester);
  }, variant: windows);

  testWidgets('Escape elsewhere keeps its meaning and leaves the card', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester);
    await rig.suggest();
    await rig.key(LogicalKeyboardKey.escape);
    expect(rig.controller.answers, isEmpty);
    expect(_sentence, findsOneWidget);
    expect(rig.registry.invoked, contains(KeybindAction.chatMarkChannelRead));
    await unmount(tester);
  }, variant: windows);

  testWidgets('one live region, on the sentence; the buttons have names', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final _Rig rig = await _pump(tester);
    await rig.suggest();
    final List<String> live = <String>[];
    void visit(SemanticsNode node) {
      if (node.flagsCollection.isLiveRegion) {
        live.add(node.label);
      }
      node.visitChildren((SemanticsNode child) {
        visit(child);
        return true;
      });
    }

    visit(
      RendererBinding
          .instance
          .renderViews
          .single
          .owner!
          .semanticsOwner!
          .rootSemanticsNode!,
    );
    expect(live, <Matcher>[startsWith("You've been going for about 2 hours.")]);
    for (final String label in <String>[
      'Got it',
      'In 15 minutes',
      'Turn off',
    ]) {
      expect(
        tester.getSemantics(find.bySemanticsLabel(label)),
        isSemantics(label: label, isButton: true, hasTapAction: true),
      );
    }
    handle.dispose();
    await unmount(tester);
  }, variant: windows);

  testWidgets("waits behind the phone's call page", (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(
      tester,
      size: const Size(400, 800),
      touch: true,
      phoneCallPage: true,
    );
    await rig.suggest();
    expect(_sentence, findsNothing);
    await unmount(tester);
  });

  testWidgets('shows on a phone elsewhere, with touch-sized buttons', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(
      tester,
      size: const Size(400, 800),
      touch: true,
    );
    await rig.suggest();
    expect(_sentence, findsOneWidget);
    expect(tester.getSize(_button('Got it')).height, greaterThanOrEqualTo(44));
    await unmount(tester);
  });

  testWidgets('shows on the desktop call page', (WidgetTester tester) async {
    final _Rig rig = await _pump(tester, phoneCallPage: true);
    await rig.suggest();
    expect(_sentence, findsOneWidget);
    await unmount(tester);
  }, variant: windows);

  for (final (String name, FluxerColorTheme colors)
      in <(String, FluxerColorTheme)>[
        ('dark', buildDarkColorTheme()),
        ('light', buildLightColorTheme()),
      ]) {
    testWidgets('$name: every word is readable', (WidgetTester tester) async {
      final _Rig rig = await _pump(tester, colors: colors);
      await rig.suggest();
      Color ink(Finder text) =>
          tester.renderObject<RenderParagraph>(text).text.style!.color!;
      expect(
        contrastRatio(ink(_sentence), colors.backgroundPrimary),
        greaterThanOrEqualTo(kWcagMinimumTextContrast),
      );
      for (final String label in <String>[
        'Got it',
        'In 15 minutes',
        'Turn off',
      ]) {
        final BoxDecoration fill =
            tester
                    .widget<AnimatedContainer>(
                      find.descendant(
                        of: _button(label),
                        matching: find.byType(AnimatedContainer),
                      ),
                    )
                    .decoration!
                as BoxDecoration;
        expect(
          contrastRatio(
            ink(find.text(label)),
            compositeOver(fill.color!, colors.backgroundPrimary),
          ),
          greaterThanOrEqualTo(kWcagMinimumTextContrast),
          reason: label,
        );
      }
      await unmount(tester);
    }, variant: windows);
  }
}

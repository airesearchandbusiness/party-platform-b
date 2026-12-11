import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_matcher.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_dom_codes.dart';
import 'package:fluxer_app/features/input/domain/keybind_resolution.dart';
import 'package:fluxer_app/features/input/presentation/keybind_recorder.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/global_keys/global_defaults_consent.dart';
import 'package:fluxer_app/party/global_keys/global_input_source.dart';
import 'package:fluxer_app/party/global_keys/global_input_support.dart';
import 'package:fluxer_app/party/global_keys/global_keys_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import 'support/fake_global_input_source.dart';

class _Preferences extends KeybindPreferences {
  _Preferences(this._initial);

  final KeybindPreferencesState _initial;

  @override
  KeybindPreferencesState build() => _initial;

  KeybindPreferencesState get current => state;

  set current(KeybindPreferencesState next) => state = next;
}

CustomKeybindEntry _ptt(StoredKeybindCombo combo, {String id = 'ptt'}) =>
    CustomKeybindEntry(
      id: id,
      action: keybindActionId(KeybindAction.voicePushToTalk),
      combo: combo,
    );

const StoredKeybindCombo _kV = StoredKeybindCombo(
  key: 'v',
  code: 'KeyV',
  global: true,
);

/// Push-to-talk on DOM mouse button 4 (forward, "Mouse 5"), Global.
const StoredKeybindCombo _kMouse = StoredKeybindCombo(
  mouseButton: 4,
  global: true,
);

const Set<KeybindModifier> _kCtrlShift = <KeybindModifier>{
  KeybindModifier.ctrl,
  KeybindModifier.shift,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeGlobalInputSource source;
  late List<String> log;

  void listener(GlobalShortcutTransition transition) =>
      log.add(transition.toString());

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    SharedPreferences.setMockInitialValues(<String, Object>{});
    source = FakeGlobalInputSource();
    log = <String>[];
  });

  tearDown(() => debugDefaultTargetPlatformOverride = null);

  Future<ProviderContainer> start({
    List<CustomKeybindEntry> custom = const <CustomKeybindEntry>[],
    bool confirmed = false,
    bool mouseOptIn = false,
  }) async {
    final FluxerDatabase db = openTestDatabase();
    final ProviderContainer container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(db),
        globalInputSourceProvider.overrideWithValue(source),
        keybindPreferencesProvider.overrideWith(
          () => _Preferences(KeybindPreferencesState(customKeybinds: custom)),
        ),
      ],
    );
    addTearDown(container.dispose);
    await container.read(localSettingsStoreProvider).load();
    if (confirmed) {
      container
          .read(partySettingProvider(kPartyGlobalDefaultsConfirmed).notifier)
          .set(true);
    }
    if (mouseOptIn) {
      container
          .read(partySettingProvider(kPartyGlobalMouseButtons).notifier)
          .set(true);
    }
    container.read(globalShortcutsProvider.notifier).attach(listener);
    await pumpEventQueue();
    return container;
  }

  void setSetting(
    ProviderContainer container,
    PartyBoolSetting setting, {
    required bool value,
  }) => container.read(partySettingProvider(setting).notifier).set(value);

  test('starts only with a listener and an effective binding', () async {
    final ProviderContainer container = await start();
    expect(source.starts, 0, reason: 'only unconfirmed defaults are bound');
    expect(container.read(globalShortcutsProvider).running, isFalse);

    (container.read(keybindPreferencesProvider.notifier) as _Preferences)
        .current = KeybindPreferencesState(
      customKeybinds: [_ptt(_kV)],
    );
    await pumpEventQueue();
    expect(source.starts, 1);
    expect(container.read(globalShortcutsProvider).running, isTrue);

    (container.read(keybindPreferencesProvider.notifier) as _Preferences)
            .current =
        const KeybindPreferencesState();
    await pumpEventQueue();
    expect(source.stops, 1);
    expect(container.read(globalShortcutsProvider).running, isFalse);
  });

  test(
    'a mouse-button Global bind alone does not start the listener',
    () async {
      final ProviderContainer container = await start(
        custom: [_ptt(const StoredKeybindCombo(mouseButton: 4, global: true))],
      );
      expect(source.starts, 0);
      expect(container.read(globalShortcutsProvider).running, isFalse);

      // Confirmed defaults are keys: now it starts, without the mouse button.
      setSetting(container, kPartyGlobalDefaultsConfirmed, value: true);
      await pumpEventQueue();
      expect(source.starts, 1);
      expect(source.filter!.mouseButtons, isEmpty);
    },
  );

  test('detaching the listener stops the source', () async {
    final ProviderContainer container = await start(custom: [_ptt(_kV)]);
    expect(source.running, isTrue);
    container.read(globalShortcutsProvider.notifier).detach(listener);
    await pumpEventQueue();
    expect(source.running, isFalse);
  });

  test('default chords stay out of the filter until confirmed', () async {
    final ProviderContainer container = await start(custom: [_ptt(_kV)]);
    expect(source.filter!.keyCodes, <String>['KeyV']);
    expect(container.read(globalShortcutsProvider).pendingDefaultConsent, true);

    setSetting(container, kPartyGlobalDefaultsConfirmed, value: true);
    await pumpEventQueue();
    expect(
      source.filter!.keyCodes,
      unorderedEquals(<String>['KeyV', 'KeyM', 'KeyD']),
    );
    expect(
      container.read(globalShortcutsProvider).pendingDefaultConsent,
      isFalse,
    );
  });

  test('a custom bind marked Global needs no confirmation', () async {
    await start(
      custom: <CustomKeybindEntry>[
        CustomKeybindEntry(
          id: 'mute',
          action: keybindActionId(KeybindAction.voiceToggleMute),
          combo: const StoredKeybindCombo(
            key: 'F13',
            code: 'F13',
            global: true,
          ),
        ),
      ],
    );
    expect(source.filter!.keyCodes, <String>['F13']);
    expect(source.filter!.modifiers, isFalse);
  });

  test('asks for modifiers only for a modifier-only bind', () async {
    await start(
      custom: <CustomKeybindEntry>[
        _ptt(
          const StoredKeybindCombo(
            key: 'Control',
            code: 'ControlRight',
            modifierOnly: true,
            global: true,
          ),
        ),
      ],
    );
    expect(source.filter!.keyCodes, isEmpty);
    expect(source.filter!.modifiers, isTrue);
  });

  test('press, release, repeats and release-all', () async {
    await start(custom: [_ptt(_kV)]);
    source
      ..key('KeyV', down: true)
      ..key('KeyV', down: false);
    expect(log, <String>['ptt:press', 'ptt:release']);

    log.clear();
    for (int i = 0; i < 40; i++) {
      source.key('KeyV', down: true);
    }
    expect(log, <String>['ptt:press']);
    source.releaseAll();
    expect(log, <String>['ptt:press', 'ptt:release']);
  });

  test('Ctrl+Shift+M matches Ctrl on Windows once confirmed', () async {
    await start(confirmed: true);
    expect(source.starts, 1);
    source
      ..key('KeyM', down: true, modifiers: _kCtrlShift)
      ..key('KeyM', down: false, modifiers: _kCtrlShift);
    expect(log, <String>[
      'default:voiceToggleMute:press',
      'default:voiceToggleMute:release',
    ]);
  });

  test('a failed start is reported', () async {
    source.result = GlobalInputStartResult.failed;
    final ProviderContainer container = await start(custom: [_ptt(_kV)]);
    final GlobalShortcutsState state = container.read(globalShortcutsProvider);
    expect(state.startFailed, isTrue);
    expect(state.running, isFalse);
    expect(state.supported, isTrue);
  });

  test('the kill switch stops and restarts the source', () async {
    final ProviderContainer container = await start(custom: [_ptt(_kV)]);
    source
      ..key('KeyV', down: true)
      ..key('KeyV', down: true);
    setSetting(container, kPartyGlobalVoiceKeys, value: false);
    await pumpEventQueue();
    expect(source.running, isFalse);
    expect(log, <String>['ptt:press', 'ptt:release']);
    expect(container.read(globalShortcutsProvider).supported, isFalse);

    setSetting(container, kPartyGlobalVoiceKeys, value: true);
    await pumpEventQueue();
    expect(source.running, isTrue);
    expect(source.starts, 2);
  });

  group('mouse buttons in games', () {
    GlobalShortcutsState stateOf(ProviderContainer container) =>
        container.read(globalShortcutsProvider);

    test('with the opt-in off, a mouse bind stays out of the filter', () async {
      final ProviderContainer container = await start(custom: [_ptt(_kMouse)]);
      expect(source.starts, 0);
      expect(source.filters, isEmpty);
      expect(stateOf(container).mouseOptIn, isFalse);
      expect(stateOf(container).mouseButtonsActive, isFalse);
    });

    test('with the opt-in on, a mouse bind starts the listener and reports '
        'press and release', () async {
      final ProviderContainer container = await start(
        custom: [_ptt(_kMouse)],
        mouseOptIn: true,
      );
      expect(source.starts, 1);
      expect(source.filters, hasLength(2), reason: 'sent again after start');
      expect(source.filters.first.mouseButtons, <int>[4]);
      expect(source.filters.last.mouseButtons, <int>[4]);
      expect(stateOf(container).running, isTrue);
      expect(stateOf(container).mouseOptIn, isTrue);
      expect(stateOf(container).mouseButtonsActive, isTrue);

      source
        ..mouse(4, down: true)
        ..mouse(4, down: true)
        ..mouse(4, down: false);
      expect(log, <String>['ptt:press', 'ptt:release']);
    });

    test('only allowed actions reach the listener on a mouse button', () async {
      await start(
        custom: <CustomKeybindEntry>[
          CustomKeybindEntry(
            id: 'vad',
            action: keybindActionId(KeybindAction.voiceToggleVad),
            combo: _kMouse,
          ),
          _ptt(_kV),
        ],
        mouseOptIn: true,
      );
      expect(source.filter!.mouseButtons, isEmpty);
      expect(source.filters, hasLength(1), reason: 'no buttons, no re-send');
    });

    test('release-all releases a mouse hold', () async {
      await start(custom: [_ptt(_kMouse)], mouseOptIn: true);
      source
        ..mouse(4, down: true)
        ..releaseAll();
      expect(log, <String>['ptt:press', 'ptt:release']);
    });

    test('a new mouse bind is not global until the runner answers', () async {
      final ProviderContainer container = await start(
        custom: [_ptt(_kV)],
        mouseOptIn: true,
      );
      expect(source.running, isTrue);
      expect(stateOf(container).mouseButtonsActive, isFalse);

      final Completer<void> gate = Completer<void>();
      source.filterGate = gate;
      final _Preferences preferences =
          container.read(keybindPreferencesProvider.notifier) as _Preferences
            ..current = KeybindPreferencesState(
              customKeybinds: [
                _ptt(_kV),
                _ptt(_kMouse, id: 'ptt-mouse'),
              ],
            );
      await pumpEventQueue();
      expect(source.filter!.mouseButtons, <int>[4], reason: 'asked');
      expect(stateOf(container).mouseOptIn, isTrue);
      expect(
        stateOf(container).mouseButtonsActive,
        isFalse,
        reason: 'no answer yet: the window keeps the mouse bind',
      );

      gate.complete();
      await pumpEventQueue();
      expect(stateOf(container).mouseButtonsActive, isTrue);

      // An unrelated change with the same buttons keeps the confirmation
      // while the runner answers again.
      final Completer<void> second = Completer<void>();
      source.filterGate = second;
      setSetting(container, kPartyGlobalDefaultsConfirmed, value: true);
      await pumpEventQueue();
      expect(stateOf(container).mouseButtonsActive, isTrue);

      // A different button set drops it until the answer.
      preferences.current = KeybindPreferencesState(
        customKeybinds: [
          _ptt(_kV),
          _ptt(
            const StoredKeybindCombo(mouseButton: 3, global: true),
            id: 'ptt-mouse',
          ),
        ],
      );
      second.complete();
      await pumpEventQueue();
      final Completer<void> third = Completer<void>();
      source.filterGate = third;
      preferences.current = KeybindPreferencesState(
        customKeybinds: [
          _ptt(_kV),
          _ptt(_kMouse, id: 'ptt-mouse'),
        ],
      );
      await pumpEventQueue();
      expect(source.filter!.mouseButtons, <int>[4]);
      expect(stateOf(container).mouseButtonsActive, isFalse);
      source.filterResult = GlobalInputFilterResult.mouseButtonsFailed;
      third.complete();
      await pumpEventQueue();
      expect(stateOf(container).mouseButtonsActive, isFalse);
      expect(stateOf(container).mouseButtonsFailed, isTrue);
    });

    test('a refused mouse listener fails closed to the window', () async {
      source.filterResult = GlobalInputFilterResult.mouseButtonsFailed;
      final ProviderContainer container = await start(
        custom: [
          _ptt(_kMouse),
          _ptt(_kV, id: 'ptt-key'),
        ],
        mouseOptIn: true,
      );
      final GlobalShortcutsState state = stateOf(container);
      expect(state.running, isTrue, reason: 'keys still work');
      expect(state.startFailed, isFalse);
      expect(state.mouseButtonsFailed, isTrue);
      expect(state.mouseButtonsActive, isFalse);

      // The in-window dispatcher keeps the mouse push-to-talk.
      final bool global =
          resolveEffectiveKeybinds(
                defaults: buildDefaultKeybinds(),
                customKeybinds: [
                  CustomKeybindEntry(
                    id: 'ptt',
                    action: keybindActionId(KeybindAction.voicePushToTalk),
                    combo: _kMouse,
                  ),
                ],
                disableBuiltinKeybinds: false,
                globalMouseButtons: state.mouseButtonsActive,
              )
              .firstWhere(
                (DefaultKeybind e) => e.action == KeybindAction.voicePushToTalk,
              )
              .global;
      expect(global, isFalse);

      // And the bind says so.
      expect(
        globalKeybindStatus(
          global: true,
          builtInDefault: false,
          listenable: true,
          enabled: true,
          defaultsConfirmed: true,
          shortcuts: state,
          mouseFailed: state.mouseButtonsFailed,
        ),
        GlobalKeybindStatus.focusedOnly,
      );
    });

    test('an answer that does not confirm the buttons fails closed to the '
        'window', () async {
      // A null reply or a missing channel maps to plain ok: it says nothing
      // about the mouse buttons, so they must not count as global.
      source.filterResult = GlobalInputFilterResult.ok;
      final ProviderContainer container = await start(
        custom: [_ptt(_kMouse)],
        mouseOptIn: true,
      );
      final GlobalShortcutsState state = stateOf(container);
      expect(state.running, isTrue);
      expect(source.filter!.mouseButtons, <int>[4]);
      expect(state.mouseButtonsFailed, isFalse);
      expect(state.mouseConfirmed, isFalse);
      expect(state.mouseButtonsActive, isFalse);

      final bool global =
          resolveEffectiveKeybinds(
                defaults: buildDefaultKeybinds(),
                customKeybinds: [
                  CustomKeybindEntry(
                    id: 'ptt',
                    action: keybindActionId(KeybindAction.voicePushToTalk),
                    combo: _kMouse,
                  ),
                ],
                disableBuiltinKeybinds: false,
                globalMouseButtons: state.mouseButtonsActive,
              )
              .firstWhere(
                (DefaultKeybind e) => e.action == KeybindAction.voicePushToTalk,
              )
              .global;
      expect(global, isFalse);

      // An explicit confirmation on a later sync turns it on.
      source.filterResult = null;
      setSetting(container, kPartyGlobalDefaultsConfirmed, value: true);
      await pumpEventQueue();
      expect(stateOf(container).mouseConfirmed, isTrue);
      expect(stateOf(container).mouseButtonsActive, isTrue);
    });

    test('turning the opt-in off mid-hold releases it and clears the '
        'failure', () async {
      final ProviderContainer container = await start(
        custom: [
          _ptt(_kMouse),
          _ptt(_kV, id: 'ptt-key'),
        ],
        mouseOptIn: true,
      );
      source.mouse(4, down: true);
      expect(log, <String>['ptt:press']);
      source.filterResult = GlobalInputFilterResult.mouseButtonsFailed;
      // A later sync learns of a failure.
      setSetting(container, kPartyGlobalDefaultsConfirmed, value: true);
      await pumpEventQueue();
      expect(stateOf(container).mouseButtonsFailed, isTrue);

      source.filterResult = GlobalInputFilterResult.ok;
      setSetting(container, kPartyGlobalMouseButtons, value: false);
      await pumpEventQueue();
      expect(log, <String>['ptt:press', 'ptt:release']);
      expect(source.filter!.mouseButtons, isEmpty);
      expect(stateOf(container).mouseButtonsFailed, isFalse);
      expect(stateOf(container).mouseOptIn, isFalse);
      expect(source.running, isTrue, reason: 'the key bind still listens');
    });

    test('turning voice keys off stops the listener and asks for no '
        'buttons', () async {
      final ProviderContainer container = await start(
        custom: [_ptt(_kMouse)],
        mouseOptIn: true,
      );
      source.mouse(4, down: true);
      final int filters = source.filters.length;
      setSetting(container, kPartyGlobalVoiceKeys, value: false);
      await pumpEventQueue();
      expect(source.running, isFalse);
      expect(source.stops, 1);
      expect(source.filters, hasLength(filters));
      expect(log, <String>['ptt:press', 'ptt:release']);
      expect(stateOf(container).mouseOptIn, isFalse);
      expect(stateOf(container).mouseButtonsActive, isFalse);
    });

    testWidgets('while a bind is being recorded, mouse buttons only '
        'release', (WidgetTester tester) async {
      // testWidgets checks foundation debug variables before the group's
      // tearDown runs; a tearDown added here runs before that check.
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await tester.runAsync(
        () => start(custom: [_ptt(_kMouse)], mouseOptIn: true),
      );
      source.mouse(4, down: true);
      expect(log, <String>['ptt:press']);

      await tester.pumpWidget(
        pumpFluxerApp(
          child: Scaffold(
            body: KeybindRecorder(
              combo: const StoredKeybindCombo(),
              onChanged: (_) {},
            ),
          ),
        ),
      );
      await tester.tap(find.byType(KeybindRecorder));
      await tester.pump();
      expect(KeybindRecorder.isRecording, isTrue);

      source
        ..mouse(4, down: false)
        ..mouse(4, down: true);
      expect(log, <String>['ptt:press', 'ptt:release']);
      await tester.pumpWidget(const SizedBox.shrink());
      expect(KeybindRecorder.isRecording, isFalse);
    });
  });
}

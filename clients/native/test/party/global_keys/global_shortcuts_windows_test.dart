import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_matcher.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_dom_codes.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/party/global_keys/global_defaults_consent.dart';
import 'package:fluxer_app/party/global_keys/global_input_source.dart';
import 'package:fluxer_app/party/global_keys/global_input_support.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_database.dart';
import 'support/fake_global_input_source.dart';

class _Preferences extends KeybindPreferences {
  _Preferences(this._initial);

  final KeybindPreferencesState _initial;

  @override
  KeybindPreferencesState build() => _initial;

  KeybindPreferencesState get current => state;

  set current(KeybindPreferencesState next) => state = next;
}

CustomKeybindEntry _ptt(StoredKeybindCombo combo) => CustomKeybindEntry(
  id: 'ptt',
  action: keybindActionId(KeybindAction.voicePushToTalk),
  combo: combo,
);

const StoredKeybindCombo _kV = StoredKeybindCombo(
  key: 'v',
  code: 'KeyV',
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
}

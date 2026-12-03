import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/global_keys/global_defaults_consent.dart';
import 'package:fluxer_app/party/global_keys/global_keys_first_join_prompt.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';

class _Voice extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();

  void connected({required bool value}) =>
      state = VoiceSessionState(isConnected: value);
}

class _Shortcuts extends GlobalShortcuts {
  _Shortcuts({required this.pending});

  final bool pending;

  @override
  GlobalShortcutsState build() =>
      GlobalShortcutsState(supported: true, pendingDefaultConsent: pending);
}

class _Preferences extends KeybindPreferences {
  _Preferences(this._initial);

  final KeybindPreferencesState _initial;

  @override
  KeybindPreferencesState build() => _initial;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  tearDown(() => debugDefaultTargetPlatformOverride = null);

  Future<ProviderContainer> start({
    bool pending = true,
    KeybindPreferencesState preferences = const KeybindPreferencesState(),
  }) async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        voiceSessionProvider.overrideWith(_Voice.new),
        globalShortcutsProvider.overrideWith(
          () => _Shortcuts(pending: pending),
        ),
        keybindPreferencesProvider.overrideWith(
          () => _Preferences(preferences),
        ),
        appLocalizationsProvider.overrideWithValue(testL10n),
      ],
    );
    addTearDown(container.dispose);
    await container.read(localSettingsStoreProvider).load();
    container.listen<void>(globalKeysFirstJoinPromptProvider, (_, _) {});
    return container;
  }

  void connect(ProviderContainer container, {bool value = true}) =>
      (container.read(voiceSessionProvider.notifier) as _Voice).connected(
        value: value,
      );

  List<ToastEntry> toasts(ProviderContainer container) =>
      container.read(toastProvider);

  bool setting(ProviderContainer container, PartyBoolSetting s) =>
      container.read(partySettingProvider(s));

  test(
    'asks once on the first connected edge; Use in games confirms',
    () async {
      final ProviderContainer container = await start();
      expect(toasts(container), isEmpty);

      connect(container);
      final ToastEntry entry = toasts(container).single;
      expect(
        entry.toast.message,
        testL10n.partyGlobalKeysPromptBoth('Ctrl+Shift+M', 'Ctrl+Shift+D'),
      );
      expect(entry.toast.action!.label, testL10n.partyGlobalKeysUseInGames);
      expect(setting(container, kPartyGlobalDefaultsPromptShown), isTrue);
      expect(setting(container, kPartyGlobalDefaultsConfirmed), isFalse);

      entry.toast.action!.onPressed();
      expect(setting(container, kPartyGlobalDefaultsConfirmed), isTrue);
    },
  );

  test('letting it go is not now, and it never comes back', () async {
    final ProviderContainer container = await start();
    connect(container);
    expect(toasts(container), hasLength(1));
    container.read(toastProvider.notifier).hide(toasts(container).single.toast);

    connect(container, value: false);
    connect(container);
    expect(toasts(container).where((ToastEntry e) => e.isVisible), isEmpty);
    expect(setting(container, kPartyGlobalDefaultsConfirmed), isFalse);
  });

  test('says nothing without default chords waiting for consent', () async {
    final ProviderContainer container = await start(pending: false);
    connect(container);
    expect(toasts(container), isEmpty);
  });

  test('says nothing when the player rebound both actions', () async {
    final ProviderContainer container = await start(
      preferences: KeybindPreferencesState(
        customKeybinds: <CustomKeybindEntry>[
          for (final KeybindAction action in <KeybindAction>[
            KeybindAction.voiceToggleMute,
            KeybindAction.voiceToggleDeafen,
          ])
            CustomKeybindEntry(
              id: action.name,
              action: keybindActionId(action),
              combo: const StoredKeybindCombo(key: 'F13', code: 'F13'),
            ),
        ],
      ),
    );
    connect(container);
    expect(toasts(container), isEmpty);
  });

  test('names only the chord that waits', () {
    expect(
      globalKeysPromptMessage(testL10n, <KeybindAction>[
        KeybindAction.voiceToggleDeafen,
      ]),
      testL10n.partyGlobalKeysPromptDeafen('Ctrl+Shift+D'),
    );
    expect(globalKeysPromptMessage(testL10n, <KeybindAction>[]), isNull);
  });

  test('never asks on other platforms', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    final ProviderContainer container = await start();
    connect(container);
    expect(toasts(container), isEmpty);
  });
}

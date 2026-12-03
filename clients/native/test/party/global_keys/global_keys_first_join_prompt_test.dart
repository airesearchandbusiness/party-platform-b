import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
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

class _Attention extends WindowAttentionNotifier {
  _Attention(this._initial);

  final WindowAttention _initial;

  @override
  WindowAttention build() => _initial;

  // ignore: use_setters_to_change_properties -- test control, not a property.
  void set(WindowAttention next) => state = next;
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
    WindowAttention attention = WindowAttention.focused,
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
        windowAttentionProvider.overrideWith(() => _Attention(attention)),
      ],
    );
    addTearDown(container.dispose);
    // The store is not loaded, so settings stay in memory and no database
    // write is left running when fake time ends.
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

  bool visible(ProviderContainer container, {String? message}) =>
      toasts(container).any(
        (ToastEntry e) =>
            e.isVisible && (message == null || e.toast.message == message),
      );

  int attempts(ProviderContainer container) =>
      container.read(partySettingProvider(kPartyGlobalDefaultsPromptAttempts));

  final String question = testL10n.partyGlobalKeysPromptBoth(
    'Ctrl+Shift+M',
    'Ctrl+Shift+D',
  );

  /// Runs [body] in fake time, then lets its timers run out.
  void inFakeTime(void Function(FakeAsync async) body) =>
      fakeAsync((FakeAsync async) {
        body(async);
        async
          ..elapse(const Duration(seconds: 30))
          ..flushMicrotasks();
      });

  void attend(ProviderContainer container, WindowAttention next) =>
      (container.read(windowAttentionProvider.notifier) as _Attention).set(
        next,
      );

  void rejoin(ProviderContainer container) {
    connect(container, value: false);
    connect(container);
  }

  test('asks on the first connected edge; Use in games answers', () async {
    final ProviderContainer container = await start();
    expect(toasts(container), isEmpty);

    connect(container);
    final ToastEntry entry = toasts(container).single;
    expect(entry.toast.message, question);
    expect(entry.toast.action!.label, testL10n.partyGlobalKeysUseInGames);
    expect(setting(container, kPartyGlobalDefaultsPromptShown), isFalse);
    expect(setting(container, kPartyGlobalDefaultsConfirmed), isFalse);

    entry.toast.action!.onPressed();
    expect(setting(container, kPartyGlobalDefaultsConfirmed), isTrue);
    expect(setting(container, kPartyGlobalDefaultsPromptShown), isTrue);
  });

  test('closing it is "not now", and it never comes back', () async {
    final ProviderContainer container = await start();
    inFakeTime((FakeAsync async) {
      connect(container);
      async.elapse(const Duration(seconds: 2));
      container
          .read(toastProvider.notifier)
          .hide(toasts(container).single.toast);
      async.elapse(const Duration(seconds: 1));
      expect(setting(container, kPartyGlobalDefaultsPromptShown), isTrue);

      rejoin(container);
      async.elapse(const Duration(seconds: 1));
      expect(visible(container), isFalse);
      expect(setting(container, kPartyGlobalDefaultsConfirmed), isFalse);
    });
  });

  test('a timeout is no answer: asked again, up to the cap', () async {
    final ProviderContainer container = await start();
    inFakeTime((FakeAsync async) {
      connect(container);
      async.elapse(kGlobalKeysPromptDuration + const Duration(seconds: 1));
      expect(visible(container), isFalse);
      expect(setting(container, kPartyGlobalDefaultsPromptShown), isFalse);
      expect(attempts(container), 1);

      rejoin(container);
      expect(visible(container, message: question), isTrue);
      async.elapse(kGlobalKeysPromptDuration + const Duration(seconds: 1));
      expect(attempts(container), kGlobalKeysPromptMaxAttempts);

      rejoin(container);
      async.elapse(const Duration(seconds: 1));
      expect(visible(container), isFalse);
    });
  });

  test('a notice that replaces it leaves the question pending', () async {
    final ProviderContainer container = await start();
    inFakeTime((FakeAsync async) {
      connect(container);
      async.elapse(const Duration(seconds: 1));
      container
          .read(toastProvider.notifier)
          .show(const FluxerToast(message: 'other'));
      async.elapse(const Duration(seconds: 1));
      expect(visible(container, message: 'other'), isTrue);
      expect(setting(container, kPartyGlobalDefaultsPromptShown), isFalse);
      expect(attempts(container), 0);

      async.elapse(const Duration(seconds: 5));
      rejoin(container);
      expect(visible(container, message: question), isTrue);
    });
  });

  test(
    'waits for a notice already on screen instead of replacing it',
    () async {
      final ProviderContainer container = await start();
      inFakeTime((FakeAsync async) {
        container
            .read(toastProvider.notifier)
            .show(const FluxerToast(message: 'other'));
        connect(container);
        expect(visible(container, message: 'other'), isTrue);
        expect(visible(container, message: question), isFalse);

        async.elapse(const Duration(seconds: 3));
        expect(visible(container, message: 'other'), isFalse);
        expect(visible(container, message: question), isTrue);
      });
    },
  );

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

  for (final WindowAttention away in <WindowAttention>[
    WindowAttention.visibleUnfocused,
    WindowAttention.hidden,
  ]) {
    test('a connect while Party is ${away.name} waits for focus and uses '
        'no attempt', () async {
      final ProviderContainer container = await start(attention: away);
      inFakeTime((FakeAsync async) {
        connect(container);
        async.elapse(kGlobalKeysPromptDuration * 3);
        expect(visible(container), isFalse, reason: 'behind the game');
        expect(attempts(container), 0);

        attend(container, WindowAttention.focused);
        async.flushMicrotasks();
        expect(visible(container, message: question), isTrue);
      });
    });
  }

  test('a timeout during which Party lost focus uses no attempt and asks '
      'again on refocus', () async {
    final ProviderContainer container = await start();
    inFakeTime((FakeAsync async) {
      connect(container);
      expect(visible(container, message: question), isTrue);
      async.elapse(const Duration(seconds: 1));
      attend(container, WindowAttention.visibleUnfocused);
      async.elapse(kGlobalKeysPromptDuration + const Duration(seconds: 1));
      expect(visible(container), isFalse);
      expect(attempts(container), 0);
      expect(setting(container, kPartyGlobalDefaultsPromptShown), isFalse);

      attend(container, WindowAttention.focused);
      async.flushMicrotasks();
      expect(visible(container, message: question), isTrue);
    });
  });

  test('repeated focus loss during the question stays bounded by the '
      'attempt cap', () async {
    final ProviderContainer container = await start();
    inFakeTime((FakeAsync async) {
      int prompts = 0;
      container.listen<List<ToastEntry>>(toastProvider, (
        List<ToastEntry>? previous,
        List<ToastEntry> next,
      ) {
        final bool before =
            previous?.any((ToastEntry e) => e.toast.message == question) ??
            false;
        if (!before &&
            next.any((ToastEntry e) => e.toast.message == question)) {
          prompts++;
        }
      });

      // A player who glances at Party and alt-tabs back while it is up,
      // over and over, across several calls.
      for (int call = 0; call < 4; call++) {
        if (call == 0) {
          connect(container);
        } else {
          rejoin(container);
        }
        for (int focus = 0; focus < 5; focus++) {
          async
            ..flushMicrotasks()
            ..elapse(const Duration(seconds: 11));
          attend(container, WindowAttention.visibleUnfocused);
          async.elapse(const Duration(seconds: 2));
          attend(container, WindowAttention.focused);
          async.flushMicrotasks();
        }
        async.elapse(kGlobalKeysPromptDuration * 2);
      }

      expect(attempts(container), kGlobalKeysPromptMaxAttempts);
      // One free re-ask in each call that counted an attempt.
      expect(prompts, 2 * kGlobalKeysPromptMaxAttempts);
      expect(setting(container, kPartyGlobalDefaultsPromptShown), isFalse);
    });
  });
}

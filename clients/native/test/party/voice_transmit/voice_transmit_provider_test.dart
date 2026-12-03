import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/voice_push_to_talk_settings.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_transmit/ptt_no_key_notice.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';

CustomKeybindEntry _bind(KeybindAction action, String key) =>
    CustomKeybindEntry(
      id: action.name,
      action: keybindActionId(action),
      combo: StoredKeybindCombo(key: key, code: 'Key${key.toUpperCase()}'),
    );

class _Preferences extends KeybindPreferences {
  _Preferences(this.initial);

  final KeybindPreferencesState initial;

  @override
  KeybindPreferencesState build() => initial;
}

Override _preferences({
  VoiceTransmitMode mode = VoiceTransmitMode.pushToTalk,
  List<CustomKeybindEntry> binds = const <CustomKeybindEntry>[],
}) => keybindPreferencesProvider.overrideWith(
  () => _Preferences(
    KeybindPreferencesState(transmitMode: mode, customKeybinds: binds),
  ),
);

ProviderContainer _container(List<Override> overrides) {
  final ProviderContainer container = ProviderContainer(overrides: overrides);
  addTearDown(container.dispose);
  // Keep the keep-alive gate listened, as VoiceSession does in production.
  container.listen<bool>(voiceMicrophoneGateOpenProvider, (_, _) {});
  return container;
}

void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  group('on Windows', () {
    setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.windows);

    test('a touch event keeps push-to-talk and the gate closed', () {
      final ProviderContainer container = _container(<Override>[
        _preferences(
          binds: <CustomKeybindEntry>[
            _bind(KeybindAction.voicePushToTalk, 'v'),
          ],
        ),
        inputModalityOverride(touch: true),
      ]);

      expect(
        container.read(voiceTransmitModeProvider),
        TransmitMode.pushToTalk,
      );
      expect(container.read(voicePushToTalkActiveProvider), isTrue);
      expect(container.read(voiceMicrophoneGateOpenProvider), isFalse);

      container.read(voiceTransmitHoldProvider.notifier).pressPushToTalk();
      expect(container.read(voiceMicrophoneGateOpenProvider), isTrue);
    });

    test('push-to-talk with no key keeps the gate closed', () {
      final ProviderContainer container = _container(<Override>[
        _preferences(),
        inputModalityOverride(touch: false),
      ]);

      expect(
        container.read(voiceTransmitModeProvider),
        TransmitMode.pushToTalkNoKey,
      );
      expect(container.read(voiceMicrophoneGateOpenProvider), isFalse);
    });

    test('a priority key alone gives push-to-talk', () {
      final ProviderContainer container = _container(<Override>[
        _preferences(
          binds: <CustomKeybindEntry>[
            _bind(KeybindAction.voicePushToTalkPriority, 'b'),
          ],
        ),
        inputModalityOverride(touch: false),
      ]);

      expect(
        container.read(voiceTransmitModeProvider),
        TransmitMode.pushToTalk,
      );
      expect(container.read(voiceMicrophoneGateOpenProvider), isFalse);
    });

    test('a mode change drops a held push-to-talk key', () async {
      final ProviderContainer container = _container(<Override>[
        _preferences(
          binds: <CustomKeybindEntry>[
            _bind(KeybindAction.voicePushToTalk, 'v'),
          ],
        ),
        inputModalityOverride(touch: false),
      ]);
      container.read(voiceTransmitHoldProvider.notifier).pressPushToTalk();
      expect(container.read(voiceMicrophoneGateOpenProvider), isTrue);

      await container
          .read(keybindPreferencesProvider.notifier)
          .setTransmitMode(VoiceTransmitMode.voiceActivity);
      await container.pump();
      await container
          .read(keybindPreferencesProvider.notifier)
          .setTransmitMode(VoiceTransmitMode.pushToTalk);
      await container.pump();

      expect(container.read(voiceTransmitHoldProvider).pushToTalkHeld, isFalse);
      expect(container.read(voiceMicrophoneGateOpenProvider), isFalse);
    });
  });

  test('on Android, touch falls back to voice activity', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final ProviderContainer container = _container(<Override>[
      _preferences(
        binds: <CustomKeybindEntry>[_bind(KeybindAction.voicePushToTalk, 'v')],
      ),
      inputModalityOverride(touch: true),
    ]);

    expect(
      container.read(voiceTransmitModeProvider),
      TransmitMode.voiceActivity,
    );
    expect(container.read(voicePushToTalkActiveProvider), isFalse);
    expect(container.read(voiceMicrophoneGateOpenProvider), isTrue);
  });

  group('the transmit-mode toggle shortcut', () {
    setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.windows);

    test('to push-to-talk with no key: switches, gate closed, toast', () async {
      final ProviderContainer container = _container(<Override>[
        _preferences(mode: VoiceTransmitMode.voiceActivity),
        inputModalityOverride(touch: false),
      ]);
      int bindTaps = 0;

      await toggleTransmitModeWithNoKeyNotice(
        read: container.read,
        onBindKey: () => bindTaps++,
      );

      expect(container.read(keybindPreferencesProvider).isPushToTalk, isTrue);
      expect(container.read(voiceMicrophoneGateOpenProvider), isFalse);
      final List<ToastEntry> toasts = container.read(toastProvider);
      expect(toasts, hasLength(1));
      expect(toasts.single.toast.message, testL10n.partyPttNoKeyToast);
      expect(toasts.single.toast.action!.label, testL10n.partyPttBindKeyAction);
      toasts.single.toast.action!.onPressed();
      expect(bindTaps, 1);
    });

    test('to push-to-talk with a key: no toast', () async {
      final ProviderContainer container = _container(<Override>[
        _preferences(
          mode: VoiceTransmitMode.voiceActivity,
          binds: <CustomKeybindEntry>[
            _bind(KeybindAction.voicePushToTalk, 'v'),
          ],
        ),
        inputModalityOverride(touch: false),
      ]);

      await toggleTransmitModeWithNoKeyNotice(
        read: container.read,
        onBindKey: () {},
      );

      expect(
        container.read(voiceTransmitModeProvider),
        TransmitMode.pushToTalk,
      );
      expect(container.read(toastProvider), isEmpty);
    });
  });

  group('push-to-talk settings warning', () {
    Future<void> pumpSettings(
      WidgetTester tester, {
      required List<CustomKeybindEntry> binds,
    }) async {
      await tester.pumpWidget(
        pumpFluxerApp(
          overrides: <Override>[
            _preferences(binds: binds),
            inputModalityOverride(touch: false),
          ],
          child: const SingleChildScrollView(child: VoicePushToTalkSettings()),
        ),
      );
      await tester.pump();
    }

    testWidgets('is shown without a key', (WidgetTester tester) async {
      await pumpSettings(tester, binds: const <CustomKeybindEntry>[]);
      expect(find.text(testL10n.partyPttNoKeyWarning), findsOneWidget);
    });

    testWidgets('is hidden with a key', (WidgetTester tester) async {
      await pumpSettings(
        tester,
        binds: <CustomKeybindEntry>[_bind(KeybindAction.voicePushToTalk, 'v')],
      );
      expect(find.text(testL10n.partyPttNoKeyWarning), findsNothing);
    });
  });
}

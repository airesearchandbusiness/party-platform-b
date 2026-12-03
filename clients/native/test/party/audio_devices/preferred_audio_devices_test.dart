// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/limits/limit_key.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_audio_and_video.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_prompts_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/video_quality_caps.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_device_menu.dart';
import 'package:fluxer_app/features/voice/providers/voice_media_devices_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/services/voice_settings_applicator.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_binding.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_notices.dart';
import 'package:fluxer_app/party/audio_devices/device_change_plan.dart';
import 'package:fluxer_app/party/audio_devices/preferred_audio_devices.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';

const List<VoiceMediaDeviceOption> _inputs = <VoiceMediaDeviceOption>[
  VoiceMediaDeviceOption(deviceId: kDefaultVoiceDeviceId, label: ''),
  VoiceMediaDeviceOption(deviceId: 'usb-mic', label: 'USB Mic'),
  VoiceMediaDeviceOption(deviceId: 'webcam-mic', label: 'Webcam Mic'),
];

const List<VoiceMediaDeviceOption> _outputs = <VoiceMediaDeviceOption>[
  VoiceMediaDeviceOption(deviceId: kDefaultVoiceDeviceId, label: ''),
  VoiceMediaDeviceOption(deviceId: 'speakers', label: 'Speakers'),
];

class _Devices extends VoiceMediaDevices {
  @override
  VoiceMediaDevicesState build() => const VoiceMediaDevicesState(
    audioInputs: _inputs,
    audioOutputs: _outputs,
  );

  @override
  Future<void> refresh() async {}
}

class _Session extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

class _Settings extends VoiceSettings {
  _Settings(this.initial);

  final VoiceSettingsState initial;

  @override
  VoiceSettingsState build() => initial;
}

List<Override> _overrides({
  VoiceSettingsState settings = const VoiceSettingsState(),
}) => <Override>[
  voiceMediaDevicesProvider.overrideWith(_Devices.new),
  voiceSessionProvider.overrideWith(_Session.new),
  voiceSettingsProvider.overrideWith(() => _Settings(settings)),
  selfAudioStateProvider.overrideWithValue(const SelfAudioState()),
];

PreferredAudioDevices _stored(ProviderContainer c) =>
    c.read(preferredAudioDevicesProvider);

void main() {
  group('recordUserDevicePick', () {
    test('stores the id and the label the picker showed', () {
      final ProviderContainer c = ProviderContainer();
      addTearDown(c.dispose);

      recordUserDevicePick(
        c.read,
        role: PreferredAudioRole.input,
        deviceId: 'usb-mic',
        connected: _inputs,
      );
      recordUserDevicePick(
        c.read,
        role: PreferredAudioRole.output,
        deviceId: 'speakers',
        connected: _outputs,
      );

      expect(
        _stored(c),
        const PreferredAudioDevices(
          inputId: 'usb-mic',
          inputLabel: 'USB Mic',
          outputId: 'speakers',
          outputLabel: 'Speakers',
        ),
      );
      expect(c.read(partySettingProvider(kPreferredAudioDevices)), <String>[
        'usb-mic',
        'USB Mic',
        'speakers',
        'Speakers',
      ]);
    });

    test('ignores camera picks and devices that are not connected', () {
      final ProviderContainer c = ProviderContainer();
      addTearDown(c.dispose);

      recordUserDevicePick(
        c.read,
        role: null,
        deviceId: 'usb-mic',
        connected: _inputs,
      );
      recordUserDevicePick(
        c.read,
        role: PreferredAudioRole.input,
        deviceId: 'gone-mic',
        connected: _inputs,
      );

      expect(_stored(c), PreferredAudioDevices.none);
    });

    test('recovery-driven setter calls never write it', () async {
      final ProviderContainer c = ProviderContainer(
        overrides: <Override>[
          voiceMediaDevicesProvider.overrideWith(_Devices.new),
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          appLocalizationsProvider.overrideWithValue(testL10n),
          audioDeviceAnnouncerProvider.overrideWithValue((String _) {}),
        ],
      );
      addTearDown(c.dispose);
      recordUserDevicePick(
        c.read,
        role: PreferredAudioRole.input,
        deviceId: 'usb-mic',
        connected: _inputs,
      );
      final PreferredAudioDevices before = _stored(c);

      // What the recovery hook does after an unplug and a replug.
      c.read(audioDeviceRecoveryHookProvider)(
        const DeviceChangePlan(
          effectiveInputId: 'webcam-mic',
          inputToSelect: 'webcam-mic',
          outputToSelect: 'speakers',
          lostInputId: 'usb-mic',
        ),
      );
      final VoiceSettings settings = c.read(voiceSettingsProvider.notifier);
      await settings.setInputDeviceId(kDefaultVoiceDeviceId);
      await settings.setOutputDeviceId('speakers');

      expect(c.read(voiceSettingsProvider).outputDeviceId, 'speakers');
      expect(_stored(c), before);
    });
  });

  testWidgets('a pick in the call HUD device menu is recorded', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: _overrides(),
        child: Scaffold(
          body: VoiceHudDeviceMenu(
            kind: VoiceHudDeviceKind.input,
            onClose: () {},
            onOpenSettings: () {},
          ),
        ),
      ),
    );
    await tester.pump();
    final ProviderContainer c = ProviderScope.containerOf(
      tester.element(find.byType(VoiceHudDeviceMenu)),
    );

    tester
        .widget<FluxerMenuRadioItem>(
          find.widgetWithText(FluxerMenuRadioItem, 'Webcam Mic'),
        )
        .onPressed();
    await tester.pump();

    expect(c.read(voiceSettingsProvider).inputDeviceId, 'webcam-mic');
    expect(_stored(c).inputId, 'webcam-mic');
    expect(_stored(c).inputLabel, 'Webcam Mic');
    await tester.pumpWidget(const SizedBox.shrink());
  });

  group('Audio & Video settings page', () {
    Future<ProviderContainer> pumpPage(
      WidgetTester tester, {
      required VoiceSettingsState settings,
      List<String> stored = const <String>[],
    }) async {
      tester.view
        ..physicalSize = const Size(1400, 1600)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        pumpFluxerApp(
          overrides: <Override>[
            ..._overrides(settings: settings),
            fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
            instanceFeatureEnabledProvider(
              LimitKeys.featureHigherVideoQuality,
            ).overrideWith((Ref ref) => false),
            voiceSettingsApplicatorProvider.overrideWithValue(
              const VoiceSettingsApplicator(
                unavailableBackends: NoiseSuppressionBackend.native,
                videoQualityCaps: VideoQualityCaps.base,
              ),
            ),
            voicePromptsPreferencesProvider.overrideWith(
              VoicePromptsPreferences.new,
            ),
          ],
          child: Builder(
            builder: (BuildContext context) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(size: const Size(1400, 1600)),
              child: const Scaffold(body: UserAudioAndVideo()),
            ),
          ),
        ),
      );
      final ProviderContainer c = ProviderScope.containerOf(
        tester.element(find.byType(UserAudioAndVideo)),
      );
      if (stored.isNotEmpty) {
        c
            .read(partySettingProvider(kPreferredAudioDevices).notifier)
            .set(stored);
      }
      await tester.pumpAndSettle();
      return c;
    }

    testWidgets('an unplugged saved microphone shows as not connected', (
      WidgetTester tester,
    ) async {
      await pumpPage(
        tester,
        settings: const VoiceSettingsState(inputDeviceId: 'headset-mic'),
        stored: const <String>['headset-mic', 'Arctis Mic', '', ''],
      );

      expect(
        find.text(testL10n.partyAudioDeviceNotConnected('Arctis Mic')),
        findsOneWidget,
      );
      await tester.pumpWidget(const SizedBox.shrink());
    }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

    testWidgets('a pick in the device select is recorded', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await pumpPage(
        tester,
        settings: const VoiceSettingsState(),
      );

      await tester.tap(
        find.text(testL10n.audioAndVideoDefaultDeviceLabel).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('USB Mic').last);
      await tester.pumpAndSettle();

      expect(c.read(voiceSettingsProvider).inputDeviceId, 'usb-mic');
      expect(_stored(c).inputId, 'usb-mic');
      expect(_stored(c).inputLabel, 'USB Mic');
      await tester.pumpWidget(const SizedBox.shrink());
    }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
  });
}

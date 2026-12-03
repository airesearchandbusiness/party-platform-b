import 'package:clock/clock.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast_overlay.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_output_route.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_notices.dart';
import 'package:fluxer_app/party/audio_devices/device_change_plan.dart';

import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'support/audio_device_test_support.dart';

AudioDeviceNotices _notices(ProviderContainer c) =>
    c.read(audioDeviceNoticesProvider.notifier);

List<String> _toastMessages(ProviderContainer c) => <String>[
  for (final ToastEntry entry in c.read(toastProvider))
    if (entry.isVisible) entry.toast.message,
];

void main() {
  group('notice text', () {
    final Map<DeviceNotice, String> expected = <DeviceNotice, String>{
      const DeviceNotice(DeviceNoticeKind.inputLost): testL10n
          .partyAudioDeviceInputLost('the default microphone'),
      const DeviceNotice(DeviceNoticeKind.inputLost, inputName: 'USB Mic'):
          'Microphone disconnected. Using USB Mic.',
      const DeviceNotice(DeviceNoticeKind.outputLost):
          'Headset disconnected. Sound is now on the default speakers.',
      const DeviceNotice(DeviceNoticeKind.headsetLost):
          'Headset disconnected. Using the default microphone and the '
          'default speakers.',
      const DeviceNotice(
        DeviceNoticeKind.outputReturned,
        outputName: 'Arctis 7',
      ): 'Back on Arctis 7.',
      const DeviceNotice(DeviceNoticeKind.inputReturned):
          'Back on your headset.',
      const DeviceNotice(DeviceNoticeKind.outputLostToSpeaker):
          'Headset disconnected. Sound is on the speaker.',
    };
    for (final MapEntry<DeviceNotice, String> entry in expected.entries) {
      test('${entry.key.kind.name} reads "${entry.value}"', () {
        expect(audioDeviceNoticeText(testL10n, entry.key), entry.value);
      });
    }
  });

  group('AudioDeviceNotices', () {
    late RecordedAnnouncements announced;
    late ProviderContainer c;

    setUp(() {
      announced = RecordedAnnouncements();
      c = ProviderContainer(overrides: audioDeviceNoticeOverrides(announced));
      addTearDown(c.dispose);
      c.listen<DeviceNotice?>(
        audioDeviceNoticesProvider,
        (DeviceNotice? _, DeviceNotice? _) {},
      );
    });

    test('input and output lost in one burst give one toast', () {
      fakeAsync((FakeAsync async) {
        // One plan for the whole headset, then the two halves arriving as
        // separate bursts a moment later.
        _notices(c).post(const DeviceNotice(DeviceNoticeKind.headsetLost));
        async.elapse(const Duration(milliseconds: 900));
        _notices(c)
          ..post(const DeviceNotice(DeviceNoticeKind.inputLost))
          ..post(const DeviceNotice(DeviceNoticeKind.outputLost));
        async.flushMicrotasks();

        const String headset =
            'Headset disconnected. Using the default microphone and the '
            'default speakers.';
        expect(_toastMessages(c), <String>[headset]);
        expect(announced.messages, hasLength(1));
        async.elapse(const Duration(seconds: 6));
      });
    });

    test('a lost microphone then a lost output merge into one notice', () {
      fakeAsync((FakeAsync async) {
        _notices(c).post(const DeviceNotice(DeviceNoticeKind.inputLost));
        async.elapse(const Duration(seconds: 1));
        _notices(c).post(const DeviceNotice(DeviceNoticeKind.outputLost));
        async.elapse(const Duration(seconds: 1));

        expect(
          c.read(audioDeviceNoticesProvider)?.kind,
          DeviceNoticeKind.headsetLost,
        );
        expect(_toastMessages(c), hasLength(1));
        async.elapse(const Duration(seconds: 6));
      });
    });

    test('the same notice after the window shows again', () {
      fakeAsync((FakeAsync async) {
        withClock(async.getClock(DateTime(2026)), () {
          _notices(c).post(const DeviceNotice(DeviceNoticeKind.outputLost));
          async.elapse(const Duration(seconds: 1));
          _notices(c).post(const DeviceNotice(DeviceNoticeKind.outputLost));
          expect(announced.messages, hasLength(1));
          async.elapse(kAudioDeviceNoticeCoalesceWindow);
          _notices(c).post(const DeviceNotice(DeviceNoticeKind.outputLost));
          expect(announced.messages, hasLength(2));
          async.elapse(const Duration(seconds: 6));
        });
      });
    });

    test('nothing is shown outside voice, and leaving clears the notice', () {
      fakeAsync((FakeAsync async) {
        _notices(c).post(const DeviceNotice(DeviceNoticeKind.outputLost));
        async.flushMicrotasks();
        expect(_toastMessages(c), hasLength(1));

        c.read(inVoiceHolderProvider.notifier).set(inVoice: false);
        async.elapse(const Duration(milliseconds: 1));
        expect(c.read(audioDeviceNoticesProvider), isNull);
        expect(_toastMessages(c), isEmpty);

        async.elapse(const Duration(seconds: 4));
        _notices(c).post(const DeviceNotice(DeviceNoticeKind.inputLost));
        async.flushMicrotasks();
        expect(_toastMessages(c), isEmpty);
        expect(announced.messages, hasLength(1));
        async.elapse(const Duration(seconds: 6));
      });
    });
  });

  testWidgets('the toast shows the text with an icon and "Use earpiece" '
      'moves sound to the earpiece', (WidgetTester tester) async {
    final RecordedAnnouncements announced = RecordedAnnouncements();
    final RecordingVoiceSettings settings = RecordingVoiceSettings();
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: <Override>[
          ...audioDeviceNoticeOverrides(announced),
          voiceSettingsProvider.overrideWith(() => settings),
        ],
        child: const Scaffold(
          body: FluxerToastOverlay(child: SizedBox.expand()),
        ),
      ),
    );
    final ProviderContainer c = ProviderScope.containerOf(
      tester.element(find.byType(FluxerToastOverlay)),
    );
    c
        .read(audioDeviceNoticesProvider.notifier)
        .post(
          const DeviceNotice(
            DeviceNoticeKind.outputLostToSpeaker,
            canUseEarpiece: true,
          ),
        );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(
      find.text(testL10n.partyAudioDeviceOutputLostToSpeaker),
      findsOneWidget,
    );
    expect(find.byType(Icon), findsWidgets);
    expect(announced.messages, <String>[
      testL10n.partyAudioDeviceOutputLostToSpeaker,
    ]);

    await tester.tap(find.text(testL10n.partyAudioDeviceUseEarpieceAction));
    await tester.pump();
    expect(settings.routes, <VoiceOutputRoute>[VoiceOutputRoute.earpiece]);

    await tester.pump(const Duration(seconds: 6));
    await tester.pumpWidget(const SizedBox.shrink());
  });
}

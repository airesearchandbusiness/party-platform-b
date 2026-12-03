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
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'support/audio_device_test_support.dart';

const String _headset =
    'Headset disconnected. Using the default microphone and the default '
    'speakers.';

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
      const DeviceNotice(
        DeviceNoticeKind.outputLost,
        outputRoute: VoiceOutputRoute.bluetooth,
      ): 'Headset disconnected. Sound is now on your Bluetooth headset.',
      const DeviceNotice(
        DeviceNoticeKind.outputLost,
        outputRoute: VoiceOutputRoute.headset,
      ): 'Headset disconnected. Sound is now on your headset.',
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
        final List<String> toasts = recordToasts(c);
        // One plan for the whole headset, then the two halves arriving as
        // separate bursts a moment later.
        _notices(c).post(const DeviceNotice(DeviceNoticeKind.headsetLost));
        async.elapse(const Duration(milliseconds: 900));
        _notices(c)
          ..post(const DeviceNotice(DeviceNoticeKind.inputLost))
          ..post(const DeviceNotice(DeviceNoticeKind.outputLost));
        async.elapse(kAudioDeviceNoticeSettle);

        const String headset =
            'Headset disconnected. Using the default microphone and the '
            'default speakers.';
        expect(toasts, <String>[headset]);
        // The toast is a live region; nothing else speaks.
        expect(announced.messages, isEmpty);
        async.elapse(const Duration(seconds: 6));
      });
    });

    test('a lost microphone then a lost output a second later show one '
        'headset toast, never the microphone one first', () {
      fakeAsync((FakeAsync async) {
        final List<String> toasts = recordToasts(c);
        _notices(c).post(const DeviceNotice(DeviceNoticeKind.inputLost));
        async.elapse(const Duration(seconds: 1));
        _notices(c).post(const DeviceNotice(DeviceNoticeKind.outputLost));
        async.elapse(const Duration(seconds: 2));

        expect(
          c.read(audioDeviceNoticesProvider)?.kind,
          DeviceNoticeKind.headsetLost,
        );
        expect(toasts, <String>[_headset]);
        expect(announced.messages, isEmpty);
        async.elapse(const Duration(seconds: 6));
      });
    });

    test('the same notice after the window shows again', () {
      fakeAsync((FakeAsync async) {
        withClock(async.getClock(DateTime(2026)), () {
          final List<String> toasts = recordToasts(c);
          _notices(c).post(const DeviceNotice(DeviceNoticeKind.outputLost));
          async.elapse(kAudioDeviceNoticeSettle);
          expect(toasts, hasLength(1));
          async.elapse(const Duration(seconds: 1));
          _notices(c).post(const DeviceNotice(DeviceNoticeKind.outputLost));
          async.elapse(kAudioDeviceNoticeSettle);
          expect(toasts, hasLength(1));
          async.elapse(kAudioDeviceNoticeCoalesceWindow);
          _notices(c).post(const DeviceNotice(DeviceNoticeKind.outputLost));
          async.elapse(kAudioDeviceNoticeSettle);
          expect(toasts, hasLength(2));
          async.elapse(const Duration(seconds: 6));
        });
      });
    });

    test('nothing is shown outside voice, and leaving clears the notice', () {
      fakeAsync((FakeAsync async) {
        _notices(c).post(const DeviceNotice(DeviceNoticeKind.outputLost));
        async.elapse(kAudioDeviceNoticeSettle);
        expect(_toastMessages(c), hasLength(1));

        c.read(inVoiceHolderProvider.notifier).set(inVoice: false);
        async.elapse(const Duration(milliseconds: 1));
        expect(c.read(audioDeviceNoticesProvider), isNull);
        expect(_toastMessages(c), isEmpty);

        async.elapse(const Duration(seconds: 4));
        _notices(c).post(const DeviceNotice(DeviceNoticeKind.inputLost));
        async.elapse(kAudioDeviceNoticeSettle);
        expect(_toastMessages(c), isEmpty);
        async.elapse(const Duration(seconds: 6));
      });
    });

    test('leaving while a notice settles drops it', () {
      fakeAsync((FakeAsync async) {
        _notices(c).post(const DeviceNotice(DeviceNoticeKind.outputLost));
        c.read(inVoiceHolderProvider.notifier).set(inVoice: false);
        async.elapse(kAudioDeviceNoticeSettle * 2);
        expect(_toastMessages(c), isEmpty);
      });
    });

    test('a notice posted while the window is hidden shows once when it is '
        'back, with both halves of a later loss', () {
      fakeAsync((FakeAsync async) {
        withClock(async.getClock(DateTime(2026)), () {
          final List<String> toasts = recordToasts(c);
          c.read(windowShownHolderProvider.notifier).set(shown: false);
          async.elapse(const Duration(milliseconds: 1));

          _notices(c).post(const DeviceNotice(DeviceNoticeKind.inputLost));
          async.elapse(const Duration(seconds: 10));
          // Long after: the output goes too, still unseen.
          _notices(c).post(const DeviceNotice(DeviceNoticeKind.outputLost));
          async.elapse(const Duration(seconds: 10));
          expect(toasts, isEmpty);

          c.read(windowShownHolderProvider.notifier).set(shown: true);
          async.elapse(const Duration(milliseconds: 1));
          expect(toasts, <String>[_headset]);

          // Shown once: hiding and showing again does not repeat it.
          c.read(windowShownHolderProvider.notifier).set(shown: false);
          async.elapse(const Duration(milliseconds: 1));
          c.read(windowShownHolderProvider.notifier).set(shown: true);
          async.elapse(const Duration(seconds: 6));
          expect(toasts, hasLength(1));
        });
      });
    });

    test('a notice while Party is visible but unfocused (behind a game) shows '
        'at once and again when Party is focused', () {
      fakeAsync((FakeAsync async) {
        withClock(async.getClock(DateTime(2026)), () {
          final List<String> toasts = recordToasts(c);
          c.read(windowFocusedHolderProvider.notifier).set(focused: false);
          async.elapse(const Duration(milliseconds: 1));

          _notices(c).post(const DeviceNotice(DeviceNoticeKind.inputLost));
          async.elapse(kAudioDeviceNoticeSettle);
          final String micLost = testL10n.partyAudioDeviceInputLost(
            'the default microphone',
          );
          expect(toasts, <String>[micLost], reason: 'a second monitor sees it');

          // Expired behind the game; later the output goes too.
          async.elapse(const Duration(seconds: 30));
          _notices(c).post(const DeviceNotice(DeviceNoticeKind.outputLost));
          async
            ..elapse(kAudioDeviceNoticeSettle)
            ..elapse(const Duration(seconds: 30));
          expect(_toastMessages(c), isEmpty);

          c.read(windowFocusedHolderProvider.notifier).set(focused: true);
          async.elapse(const Duration(milliseconds: 1));
          expect(_toastMessages(c), <String>[_headset]);

          // Replayed once only.
          c.read(windowFocusedHolderProvider.notifier).set(focused: false);
          async.elapse(const Duration(milliseconds: 1));
          c.read(windowFocusedHolderProvider.notifier).set(focused: true);
          async.elapse(const Duration(seconds: 6));
          expect(toasts, <String>[micLost, _headset, _headset]);
        });
      });
    });

    test('a notice while Party is focused is not replayed', () {
      fakeAsync((FakeAsync async) {
        final List<String> toasts = recordToasts(c);
        _notices(c).post(const DeviceNotice(DeviceNoticeKind.headsetLost));
        async.elapse(kAudioDeviceNoticeSettle);
        c.read(windowFocusedHolderProvider.notifier).set(focused: false);
        async.elapse(const Duration(milliseconds: 1));
        c.read(windowFocusedHolderProvider.notifier).set(focused: true);
        async.elapse(const Duration(seconds: 6));
        expect(toasts, <String>[_headset]);
      });
    });

    test('a message posted while the window is hidden waits for it', () {
      fakeAsync((FakeAsync async) {
        final List<String> toasts = recordToasts(c);
        c.read(windowShownHolderProvider.notifier).set(shown: false);
        async.elapse(const Duration(milliseconds: 1));
        _notices(
          c,
        ).postMessage('Microphone is back', icon: PhosphorIconsBold.microphone);
        async.elapse(const Duration(milliseconds: 1));
        expect(toasts, isEmpty);
        c.read(windowShownHolderProvider.notifier).set(shown: true);
        async.elapse(const Duration(milliseconds: 1));
        expect(toasts, <String>['Microphone is back']);
        async.elapse(const Duration(seconds: 6));
      });
    });
  });

  testWidgets('the toast shows the text with an icon and "Use earpiece" '
      'moves sound to the earpiece', (WidgetTester tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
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
    await tester.pump(kAudioDeviceNoticeSettle);
    await tester.pump(const Duration(milliseconds: 400));

    expect(
      find.text(testL10n.partyAudioDeviceOutputLostToSpeaker),
      findsOneWidget,
    );
    expect(find.byType(Icon), findsWidgets);
    // Read once by the screen reader: one live region, no announcement.
    expect(
      countLiveRegions(tester, testL10n.partyAudioDeviceOutputLostToSpeaker),
      1,
    );
    expect(announced.messages, isEmpty);

    await tester.tap(find.text(testL10n.partyAudioDeviceUseEarpieceAction));
    await tester.pump();
    expect(settings.routes, <VoiceOutputRoute>[VoiceOutputRoute.earpiece]);

    await tester.pump(const Duration(seconds: 6));
    await tester.pumpWidget(const SizedBox.shrink());
    semantics.dispose();
  });
}

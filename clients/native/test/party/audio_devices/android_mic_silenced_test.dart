import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/audio_devices/android_mic_silenced.dart';

import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../support/recording_fluxer_sfx.dart';
import 'support/audio_device_test_support.dart';

class _DefaultSounds extends SoundPreferences {
  @override
  SoundPreferencesState build() => const SoundPreferencesState();
}

void main() {
  testWidgets('true, true, false, leave: one mute cue, one banner, banner '
      'cleared, false after leave', (WidgetTester tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final RecordedAnnouncements announced = RecordedAnnouncements();
    final RecordingFluxerSfx sfx = RecordingFluxerSfx();
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: <Override>[
          ...audioDeviceNoticeOverrides(announced),
          fluxerSfxProvider.overrideWithValue(sfx),
          soundPreferencesProvider.overrideWith(_DefaultSounds.new),
        ],
        child: const Scaffold(
          body: PartyMicSilencedArea(child: Text('call screen')),
        ),
      ),
    );
    final ProviderContainer c = ProviderScope.containerOf(
      tester.element(find.byType(PartyMicSilencedArea)),
    );
    final AndroidMicSilenced silenced = c.read(
      androidMicSilencedProvider.notifier,
    );
    final Finder banner = find.text(testL10n.partyAudioDeviceMicSilenced);
    int backToasts() => c
        .read(toastProvider)
        .where(
          (ToastEntry e) => e.toast.message == testL10n.partyAudioDeviceMicBack,
        )
        .length;

    expect(banner, findsNothing);

    silenced.report(silenced: true);
    await tester.pump();
    silenced.report(silenced: true);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(c.read(androidMicSilencedProvider), isTrue);
    expect(banner, findsOneWidget);
    expect(find.text('call screen'), findsOneWidget);
    expect(sfx.oneShots, <FluxerSfxClip>[FluxerSfxClip.mute]);
    // Spoken once: the announcement, not also a live region.
    expect(announced.messages, <String>[testL10n.partyAudioDeviceMicSilenced]);
    expect(countLiveRegions(tester, testL10n.partyAudioDeviceMicSilenced), 0);

    silenced.report(silenced: false);
    await tester.pump();

    expect(banner, findsNothing);
    expect(backToasts(), 1);
    expect(sfx.oneShots, <FluxerSfxClip>[FluxerSfxClip.mute]);

    // Taken again, then the call ends while it is still taken.
    silenced.report(silenced: true);
    await tester.pump();
    expect(banner, findsOneWidget);
    c.read(inVoiceHolderProvider.notifier).set(inVoice: false);
    await tester.pump();
    await tester.pump();

    expect(c.read(androidMicSilencedProvider), isFalse);
    expect(banner, findsNothing);
    expect(backToasts(), 1, reason: 'leaving is not "the microphone is back"');

    // Outside a call a sticky flag does nothing.
    silenced.report(silenced: true);
    await tester.pump();
    expect(c.read(androidMicSilencedProvider), isFalse);

    await tester.pump(const Duration(seconds: 6));
    await tester.pumpWidget(const SizedBox.shrink());
    semantics.dispose();
  });
}

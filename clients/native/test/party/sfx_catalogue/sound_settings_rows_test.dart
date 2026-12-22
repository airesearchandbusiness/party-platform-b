import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/audio/fluxer_sfx.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_notifications_sound_settings_section.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';

/// Records the clips the settings page asks to play; never touches audio.
class _RecordingSfx implements FluxerSFX {
  final List<FluxerSfxClip> played = <FluxerSfxClip>[];

  @override
  Future<void> playOneShot(
    FluxerSfxClip clip, {
    double volume = 0.4,
    bool ignoreRingerPolicy = false,
    bool bypassSuppression = false,
  }) async {
    played.add(clip);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Finder _previewFor(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(Column)).first,
  matching: find.text(testL10n.notificationsPreviewSound),
);

void main() {
  testWidgets('the sounds list shows and previews the new sound types', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(900, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final _RecordingSfx sfx = _RecordingSfx();

    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [fluxerSfxProvider.overrideWithValue(sfx)],
        child: const Material(
          child: SingleChildScrollView(
            child: UserNotificationsSoundSettingsSection(),
          ),
        ),
      ),
    );
    await tester.pump();

    // Mention sits with the common sounds, next to Direct message.
    expect(find.text(testL10n.partySoundMention), findsWidgets);

    await tester.tap(find.text(testL10n.notificationsShowMoreSoundEffects));
    await tester.pump();

    final Map<String, FluxerSfxClip> expected = <String, FluxerSfxClip>{
      testL10n.partySoundMention: FluxerSfxClip.mention,
      testL10n.partySoundPttActive: FluxerSfxClip.pttActive,
      testL10n.partySoundPttInactive: FluxerSfxClip.pttInactive,
      testL10n.partySoundVoiceConnection: FluxerSfxClip.voiceConnectionLost,
      testL10n.partyQuickMessageSoundLabel: FluxerSfxClip.quickMessageSent,
      testL10n.notificationsSoundDirectMessage: FluxerSfxClip.directMessage,
    };
    for (final MapEntry<String, FluxerSfxClip> entry in expected.entries) {
      expect(find.text(entry.key), findsWidgets, reason: entry.key);
      final Finder preview = _previewFor(entry.key);
      expect(preview, findsOneWidget, reason: entry.key);
      sfx.played.clear();
      await tester.tap(preview);
      await tester.pump();
      expect(sfx.played, <FluxerSfxClip>[entry.value], reason: entry.key);
    }

    await tester.pumpWidget(const SizedBox.shrink());
  });
}

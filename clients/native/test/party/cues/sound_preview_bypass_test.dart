import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/audio/fluxer_sfx.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_notifications_sound_settings_section.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';

/// Records each one-shot request with its bypass flag.
class _RecordingSfx implements FluxerSFX {
  final List<(FluxerSfxClip, bool)> played = <(FluxerSfxClip, bool)>[];

  @override
  Future<void> playOneShot(
    FluxerSfxClip clip, {
    double volume = 0.4,
    bool ignoreRingerPolicy = false,
    bool bypassSuppression = false,
  }) async {
    played.add((clip, bypassSuppression));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets('sound previews play even while streamer mode mutes sounds', (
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

    final Finder preview = find.descendant(
      of: find
          .ancestor(
            of: find.text(testL10n.partySoundMention),
            matching: find.byType(Column),
          )
          .first,
      matching: find.text(testL10n.notificationsPreviewSound),
    );
    await tester.tap(preview);
    await tester.pump();

    expect(sfx.played, <(FluxerSfxClip, bool)>[(FluxerSfxClip.mention, true)]);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}

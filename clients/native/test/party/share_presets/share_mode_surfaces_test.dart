import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/audio_and_video/video_quality_rows.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/utils/audio_and_video/video_quality_labels.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/voice/domain/video_quality_caps.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/active_share_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/stream_settings_menu.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_settings_view_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_video_quality_provider.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_labels.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_target.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';

const Map<StreamingMode, String> _kDescriptions = <StreamingMode, String>{
  StreamingMode.gaming: 'Smooth 60 FPS at up to 1440p',
  StreamingMode.screenshare: 'Sharp text at up to 1080p, 30 FPS',
  StreamingMode.light:
      'Up to 720p at 30 FPS. Less work for your PC and less upload.',
  StreamingMode.custom: 'Dial in your own numbers',
};

List<Override> _overrides() => <Override>[
  inputModalityOverride(touch: false),
  voiceVideoQualityCapsProvider.overrideWithValue(VideoQualityCaps.full),
  voiceDeviceVideoQualityCapsProvider.overrideWithValue(VideoQualityCaps.full),
  voiceScreenShareBitrateBudgetProvider.overrideWithValue(
    ScreenShareBitrateBudget.automatic,
  ),
];

Widget _menu(Widget child) => Material(
  child: Align(
    alignment: Alignment.topLeft,
    child: FluxerDesktopMenuPanel(width: 260, child: child),
  ),
);

Map<String, String?> _radioRows(WidgetTester tester) => <String, String?>{
  for (final FluxerMenuRadioItem item in tester.widgetList<FluxerMenuRadioItem>(
    find.byType(FluxerMenuRadioItem),
  ))
    item.label: item.hint,
};

Map<String, String?> _expectedRows() => <String, String?>{
  for (final StreamingMode mode in StreamingMode.values)
    streamingModeLabel(testL10n, mode): _kDescriptions[mode],
};

void main() {
  test('every choice has its own name and summary words', () {
    final Set<String> labels = <String>{
      for (final StreamingMode mode in StreamingMode.values)
        streamingModeLabel(testL10n, mode),
    };
    expect(labels, <String>{
      'Smooth game',
      'Sharp text',
      'Light on my PC',
      'Custom',
    });
    expect(
      streamingModeHint(testL10n, StreamingMode.light),
      'Easier on your PC',
    );
  });

  testWidgets('settings describe every choice', (WidgetTester tester) async {
    late VoiceVideoQualityRows rows;
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: _overrides(),
        child: Consumer(
          builder: (BuildContext context, WidgetRef ref, _) {
            rows = VoiceVideoQualityRows(
              l10n: testL10n,
              notifier: ref.watch(voiceSettingsProvider.notifier),
              settings: ref.watch(voiceSettingsProvider),
              view: ref.watch(screenShareSettingsViewProvider),
              caps: VideoQualityCaps.full,
            );
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    expect(<StreamingMode, String?>{
      for (final item in rows.streamingMode().items)
        item.value: item.description,
    }, _kDescriptions);
  });

  testWidgets('the gear menu describes every choice', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: _overrides(),
        child: _menu(
          VoiceStreamSettingsMenu(onClose: () {}, onOpenSettings: () {}),
        ),
      ),
    );
    expect(_radioRows(tester), _expectedRows());
  });

  testWidgets('the menu of a running share changes the choice and stays', (
    WidgetTester tester,
  ) async {
    int closed = 0;
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: _overrides(),
        child: _menu(
          VoiceActiveShareMenu(
            onClose: () => closed++,
            onStop: () {},
            onChangeSource: () {},
            onOpenSettings: () {},
          ),
        ),
      ),
    );
    final Finder row = find.text('Streaming mode');
    expect(
      tester.getTopLeft(row).dy,
      lessThan(
        tester.getTopLeft(find.text(testL10n.voiceScreenShareStreamQuality)).dy,
      ),
    );
    await tester.tap(row);
    await tester.pumpAndSettle();
    expect(_radioRows(tester), _expectedRows());

    await tester.tap(find.text('Light on my PC'));
    await tester.pumpAndSettle();
    expect(
      ProviderScope.containerOf(
        tester.element(find.byType(VoiceActiveShareMenu)),
      ).read(voiceSettingsProvider).streamingMode,
      StreamingMode.light,
    );
    expect(closed, 0);
    final FluxerMenuRadioItem light = tester.widget<FluxerMenuRadioItem>(
      find.ancestor(
        of: find.text('Light on my PC'),
        matching: find.byType(FluxerMenuRadioItem),
      ),
    );
    expect(light.isSelected, isTrue);
  });
}

import 'dart:async';
import 'dart:io';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_fonts.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/utils/audio_and_video/video_quality_labels.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_picker.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_sources_state.dart';
import 'package:fluxer_app/features/voice/domain/video_quality_caps.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/screen_share_picker/picker_card.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/screen_share_picker/picker_footer.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/screen_share_picker/picker_modal.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_sources_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_p2p_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_video_quality_provider.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/p2p_mode.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/share_presets/share_preset_bar.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../helpers/fake_well_known.dart';
import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';

const ScreenShareSource _game = ScreenShareSource(
  id: 'game',
  name: 'Game window',
  kind: ScreenShareSourceKind.window,
);

class _Sources extends ScreenShareSources {
  @override
  ScreenShareSourcesState build() => const ScreenShareSourcesState(
    status: ScreenShareSourcesStatus.ready,
    sources: <ScreenShareSource>[_game],
  );
}

/// Records the source that was picked and never finishes, so the picker
/// stays pending.
class _Session extends VoiceSession {
  final List<String> picked = <String>[];

  @override
  VoiceSessionState build() => const VoiceSessionState();

  @override
  Future<void> changeSelfStreamSource({
    required String screenShareNotificationText,
    required ScreenShareSource source,
  }) {
    picked.add(source.id);
    return Completer<void>().future;
  }
}

Future<void> _pump(
  WidgetTester tester, {
  Size size = const Size(1180, 760),
  double textScale = 1,
  TextDirection direction = TextDirection.ltr,
  VoiceChannelMode channelMode = VoiceChannelMode.sfu,
  VideoQualityCaps caps = VideoQualityCaps.full,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        inputModalityOverride(touch: false),
        wellKnownProvider.overrideWith(FakeWellKnown.new),
        voiceSessionProvider.overrideWith(_Session.new),
        screenShareSourcesProvider.overrideWith(_Sources.new),
        activeVoiceChannelModeProvider.overrideWithValue(channelMode),
        voiceVideoQualityCapsProvider.overrideWithValue(caps),
        voiceDeviceVideoQualityCapsProvider.overrideWithValue(
          VideoQualityCaps.full,
        ),
      ],
      child: MediaQuery(
        data: MediaQueryData(
          size: size,
          textScaler: TextScaler.linear(textScale),
          disableAnimations: true,
        ),
        child: Directionality(
          textDirection: direction,
          child: const Material(
            child: VoiceScreenSharePickerModal(
              mode: ScreenSharePickerMode.start,
              initialTab: ScreenSharePickerTab.applications,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

Finder _tile(StreamingMode mode) => find.byKey(ValueKey<StreamingMode>(mode));

ProviderContainer _container(WidgetTester tester) => ProviderScope.containerOf(
  tester.element(find.byType(VoiceScreenSharePickerModal)),
);

StreamingMode _mode(WidgetTester tester) =>
    _container(tester).read(voiceSettingsProvider).streamingMode;

StreamingMode? _focused(WidgetTester tester) {
  for (final StreamingMode mode in StreamingMode.values) {
    final Element? tile = _tile(mode).evaluate().firstOrNull;
    final BuildContext? focus = FocusManager.instance.primaryFocus?.context;
    bool inside = false;
    focus?.visitAncestorElements((Element element) {
      inside = element == tile;
      return !inside;
    });
    if (inside) {
      return mode;
    }
  }
  return null;
}

Future<void> _key(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await tester.pump();
}

/// Tabs until the bar has the focus.
Future<void> _tabIn(WidgetTester tester) async {
  for (int i = 0; i < 12 && _focused(tester) == null; i++) {
    await _key(tester, LogicalKeyboardKey.tab);
  }
  expect(_focused(tester), isNotNull);
}

/// The test font has other glyph widths; where a line breaks depends on them.
Future<void> _loadAppFont() async {
  final FontLoader loader = FontLoader(FluxerFonts.sans);
  for (final String weight in <String>['Regular', 'Medium', 'SemiBold']) {
    final Uint8List bytes = File(
      'assets/fonts/IBMPlexSans-$weight.ttf',
    ).readAsBytesSync();
    loader.addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

void main() {
  setUpAll(_loadAppFont);

  testWidgets('shows the four choices in order, the selected one checked', (
    WidgetTester tester,
  ) async {
    await _pump(tester);
    final List<double> left = <double>[
      for (final StreamingMode mode in StreamingMode.values)
        tester.getTopLeft(_tile(mode)).dx,
    ];
    expect(left, <double>[...left]..sort());
    expect(
      <String>[
        for (final StreamingMode mode in StreamingMode.values)
          tester
              .widget<Text>(
                find.descendant(of: _tile(mode), matching: find.byType(Text)),
              )
              .data!,
      ],
      <String>['Smooth game', 'Sharp text', 'Light on my PC', 'Custom'],
    );
    final Finder check = find.byWidgetPredicate(
      (Widget widget) =>
          widget is PhosphorIcon && widget.icon == PhosphorIconsBold.check,
    );
    expect(
      find.descendant(of: _tile(StreamingMode.screenshare), matching: check),
      findsOneWidget,
    );
    expect(check, findsOneWidget);
    expect(
      tester.getTopLeft(find.byType(PartySharePresetBar)).dy,
      lessThan(tester.getTopLeft(find.byType(VoiceScreenSharePickerFooter)).dy),
    );
  });

  testWidgets('a tap picks a choice and the footer follows', (
    WidgetTester tester,
  ) async {
    await _pump(tester);
    int writes = 0;
    _container(tester).listen<VoiceSettingsState>(
      voiceSettingsProvider,
      (VoiceSettingsState? _, VoiceSettingsState _) => writes++,
    );
    await tester.tap(_tile(StreamingMode.light));
    await tester.pump();
    expect(_mode(tester), StreamingMode.light);
    expect(writes, 1);
    final Finder footer = find.byType(VoiceScreenSharePickerFooter);
    for (final String text in <String>[
      'Light on my PC',
      'Easier on your PC',
      '720p',
      '30 FPS',
    ]) {
      expect(
        find.descendant(of: footer, matching: find.text(text)),
        findsOneWidget,
        reason: text,
      );
    }

    await tester.tap(_tile(StreamingMode.light));
    await tester.pump();
    expect(writes, 1);
  });

  testWidgets('does nothing once a source is picked', (
    WidgetTester tester,
  ) async {
    await _pump(tester);
    await tester.tap(find.byType(VoiceScreenSharePickerCard));
    await tester.pump();
    expect(
      (_container(tester).read(voiceSessionProvider.notifier) as _Session)
          .picked,
      <String>['game'],
    );
    await tester.tap(_tile(StreamingMode.gaming), warnIfMissed: false);
    await tester.pump();
    expect(_mode(tester), StreamingMode.screenshare);
  });

  testWidgets('arrows move the focus only, Space picks, Tab leaves', (
    WidgetTester tester,
  ) async {
    await _pump(tester);
    await _tabIn(tester);
    expect(_focused(tester), StreamingMode.screenshare);

    await _key(tester, LogicalKeyboardKey.arrowRight);
    expect(_focused(tester), StreamingMode.light);
    await _key(tester, LogicalKeyboardKey.arrowRight);
    await _key(tester, LogicalKeyboardKey.arrowRight);
    expect(_focused(tester), StreamingMode.gaming);
    expect(_mode(tester), StreamingMode.screenshare);

    await _key(tester, LogicalKeyboardKey.space);
    expect(_mode(tester), StreamingMode.gaming);
    await _key(tester, LogicalKeyboardKey.end);
    await _key(tester, LogicalKeyboardKey.enter);
    expect(_mode(tester), StreamingMode.custom);

    // One tab stop: from any tile Tab leaves the group.
    await _key(tester, LogicalKeyboardKey.arrowLeft);
    expect(_focused(tester), StreamingMode.light);
    await _key(tester, LogicalKeyboardKey.tab);
    expect(_focused(tester), isNull);
    // And coming back lands on the selected tile.
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await _key(tester, LogicalKeyboardKey.tab);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    expect(_focused(tester), StreamingMode.custom);
  });

  testWidgets('arrows are mirrored right to left', (WidgetTester tester) async {
    await _pump(tester, direction: TextDirection.rtl);
    await _tabIn(tester);
    await _key(tester, LogicalKeyboardKey.arrowLeft);
    expect(_focused(tester), StreamingMode.light);
  });

  testWidgets('up and down follow the two rows of a narrow picker', (
    WidgetTester tester,
  ) async {
    await _pump(tester, size: const Size(400, 760));
    await _tabIn(tester);
    await _key(tester, LogicalKeyboardKey.arrowDown);
    expect(_focused(tester), StreamingMode.custom);
    await _key(tester, LogicalKeyboardKey.arrowUp);
    expect(_focused(tester), StreamingMode.screenshare);
  });

  testWidgets('is a labelled radio group for screen readers', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await _pump(tester);
    expect(find.bySemanticsLabel('Streaming mode'), findsOneWidget);
    final Finder light = find.bySemanticsLabel(
      'Light on my PC. Up to 720p at 30 FPS. Less work for your PC and less '
      'upload.',
    );
    expect(
      tester.getSemantics(light),
      isSemantics(
        isInMutuallyExclusiveGroup: true,
        hasCheckedState: true,
        isChecked: false,
        isButton: false,
        isFocusable: true,
        hasTapAction: true,
      ),
    );
    expect(
      tester.getSemantics(
        find.bySemanticsLabel(RegExp(r'^Sharp text\. Sharp text at up to')),
      ),
      isSemantics(isInMutuallyExclusiveGroup: true, isChecked: true),
    );
    semantics.dispose();
  });

  for (final Size size in const <Size>[Size(400, 460), Size(1180, 760)]) {
    for (final double textScale in <double>[1, 1.5]) {
      testWidgets('fits ${size.width}x${size.height} at $textScale', (
        WidgetTester tester,
      ) async {
        await _pump(tester, size: size, textScale: textScale);
        expect(tester.takeException(), isNull);
        await tester.tap(find.byType(VoiceScreenSharePickerCard));
        await tester.pump();
        expect(
          (_container(tester).read(voiceSessionProvider.notifier) as _Session)
              .picked,
          <String>['game'],
        );
      });
    }
  }

  testWidgets('labels are whole in two lines at 400 px and 150% text', (
    WidgetTester tester,
  ) async {
    await _pump(tester, size: const Size(400, 760), textScale: 1.5);
    expect(tester.takeException(), isNull);
    for (final StreamingMode mode in StreamingMode.values) {
      final RenderParagraph paragraph = tester.renderObject<RenderParagraph>(
        find.descendant(
          of: _tile(mode),
          matching: find.text(streamingModeLabel(testL10n, mode)),
        ),
      );
      expect(paragraph.didExceedMaxLines, isFalse);
      expect(paragraph.size.height, lessThanOrEqualTo(2 * 18 * 1.5 + 1));
      expect(tester.getSize(_tile(mode)).height, greaterThanOrEqualTo(44));
    }
  });

  testWidgets('a short picker drops the note, then the bar', (
    WidgetTester tester,
  ) async {
    Future<({bool note, bool tiles})> at(double height) async {
      await _pump(
        tester,
        size: Size(400, height),
        channelMode: VoiceChannelMode.p2p,
      );
      expect(tester.takeException(), isNull);
      expect(
        find.byType(VoiceScreenSharePickerCard).hitTestable(),
        findsOneWidget,
      );
      return (
        note: find.text(testL10n.partyShareNotePerViewer).evaluate().isNotEmpty,
        tiles: _tile(StreamingMode.light).evaluate().isNotEmpty,
      );
    }

    expect(await at(760), (note: true, tiles: true));
    expect(await at(470), (note: false, tiles: true));
    expect(await at(410), (note: false, tiles: false));
  });

  testWidgets('the note goes with Light and the tiles stay in place', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await _pump(tester, channelMode: VoiceChannelMode.p2p);
    final SemanticsFinder note = find.semantics.byLabel(
      testL10n.partyShareNotePerViewer,
    );
    expect(note, findsOneWidget);
    final Rect before = tester.getRect(_tile(StreamingMode.light));
    await tester.tap(_tile(StreamingMode.light));
    await tester.pump();
    expect(note, findsNothing);
    expect(tester.getRect(_tile(StreamingMode.light)), before);
    semantics.dispose();
  });
}

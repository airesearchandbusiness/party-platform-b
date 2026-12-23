import 'dart:async';
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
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
import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';

const ScreenShareSource _game = ScreenShareSource(
  id: 'game',
  name: 'Game window',
  kind: ScreenShareSourceKind.window,
);

const InstanceRuntimeConfig _selfHosted = InstanceRuntimeConfig(
  productName: 'Test',
  selfHosted: true,
  stripeEnabled: false,
  emailsEnabled: false,
  voiceEnabled: true,
  presignedAttachmentUploads: false,
  gifEnabled: false,
  blueskyEnabled: false,
  gifAttributionRequired: false,
  singleCommunity: false,
  directMessagesDisabled: false,
  registrationClosed: false,
  adminRegistrationUrlsEnabled: false,
  collectDateOfBirth: false,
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
  ScreenSharePickerMode mode = ScreenSharePickerMode.start,
  bool restartsCapture = false,
  InstanceRuntimeConfig? instance,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        inputModalityOverride(touch: false),
        wellKnownProvider.overrideWith(FakeWellKnown.new),
        if (instance != null) instanceRuntimeConfigOverride(instance),
        voiceSessionProvider.overrideWith(_Session.new),
        screenShareSourcesProvider.overrideWith(_Sources.new),
        activeVoiceChannelModeProvider.overrideWithValue(channelMode),
        voiceVideoQualityCapsProvider.overrideWithValue(caps),
        shareRestartsCaptureProvider.overrideWithValue(restartsCapture),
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
          child: Material(
            child: VoiceScreenSharePickerModal(
              mode: mode,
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

  testWidgets('names the server limit, but not for Light', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await _pump(
      tester,
      caps: VideoQualityCaps.base,
      // Elsewhere upsell copy takes the place of this note.
      instance: _selfHosted,
    );
    final SemanticsFinder note = find.semantics.byLabel(
      testL10n.audioAndVideoInstanceScreenShareLimit('720p', 30),
    );
    Finder inFooter(String text) => find.descendant(
      of: find.byType(VoiceScreenSharePickerFooter),
      matching: find.text(text),
    );
    expect(_mode(tester), StreamingMode.screenshare);
    expect(note, findsOneWidget);
    expect(inFooter('720p'), findsOneWidget);

    await tester.tap(_tile(StreamingMode.gaming));
    await tester.pump();
    expect(note, findsOneWidget);

    await tester.tap(_tile(StreamingMode.light));
    await tester.pump();
    expect(note, findsNothing);
    expect(inFooter('480p'), findsOneWidget);
    expect(inFooter('30 FPS'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('warns of a blank only where changing a share restarts it', (
    WidgetTester tester,
  ) async {
    final Finder note = find.text(testL10n.partyShareNoteBlankOnChange);
    await _pump(
      tester,
      mode: ScreenSharePickerMode.change,
      restartsCapture: true,
    );
    expect(note, findsOneWidget);
    // The restart concerns every choice.
    await tester.tap(_tile(StreamingMode.light));
    await tester.pump();
    expect(note, findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await _pump(tester, mode: ScreenSharePickerMode.change);
    expect(note, findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    await _pump(tester, restartsCapture: true);
    expect(note, findsNothing);
  });

  for (final (Size size, double textScale) in const <(Size, double)>[
    (Size(400, 460), 1),
    (Size(400, 760), 1),
    (Size(400, 520), 1.5),
    (Size(400, 760), 1.5),
    (Size(1180, 760), 1),
  ]) {
    testWidgets('a tooltip at ${size.width}x${size.height}, $textScale covers '
        'no choice', (WidgetTester tester) async {
      await _pump(tester, size: size, textScale: textScale);
      final TestGesture mouse = await tester.createGesture(
        kind: PointerDeviceKind.mouse,
      );
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      for (final StreamingMode mode in StreamingMode.values) {
        await mouse.moveTo(tester.getCenter(_tile(mode)));
        await tester.pump();
        final Finder bubble = find.descendant(
          of: find.byType(ScaleTransition),
          matching: find.byWidgetPredicate(
            (Widget widget) => widget is Container && widget.decoration != null,
          ),
        );
        // Crossing the bar shows nothing.
        await tester.pump(const Duration(milliseconds: 300));
        expect(bubble, findsNothing);
        await tester.pump(const Duration(milliseconds: 300));
        await tester.pump(const Duration(seconds: 1));
        expect(bubble, findsOneWidget);
        final Rect rect = tester.getRect(bubble);
        expect(rect.width, lessThanOrEqualTo(380));
        for (final StreamingMode other in StreamingMode.values) {
          expect(
            rect.overlaps(tester.getRect(_tile(other))),
            isFalse,
            reason: '${mode.name} over ${other.name}',
          );
        }
        await mouse.moveTo(Offset.zero);
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        await tester.pump();
      }
      // Desktop tooltips; the default test platform is a phone.
    }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
  }
}

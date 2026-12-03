import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/semantics.dart' show SemanticsNode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/themes/coal.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/core/theme/themes/dark_legacy.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_style.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_app/party/voice_status_chip/voice_self_status_chip.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../helpers/test_l10n.dart';
import 'support/chip_test_support.dart';

/// The chip's view, set directly by a test.
final NotifierProvider<_View, SelfTransmitView?> _viewProvider =
    NotifierProvider<_View, SelfTransmitView?>(_View.new);

class _View extends Notifier<SelfTransmitView?> {
  @override
  SelfTransmitView? build() => null;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set(SelfTransmitView? next) => state = next;
}

List<Override> _viewOverrides() => <Override>[
  selfTransmitViewProvider.overrideWith((Ref ref) => ref.watch(_viewProvider)),
  keybindPreferencesProvider.overrideWith(() => ChipTestKeybinds(kPttBoundToT)),
];

ProviderContainer _containerOf(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(Scaffold)));

Future<void> _show(WidgetTester tester, SelfTransmitStatus status) async {
  _containerOf(
    tester,
  ).read(_viewProvider.notifier).set(SelfTransmitView(status: status));
  await tester.pump();
}

Finder _inChip(Finder finder) =>
    find.descendant(of: find.byType(VoiceSelfStatusChip), matching: finder);

Set<IconData> _chipIcons(WidgetTester tester) => <IconData>{
  for (final PhosphorIcon icon in tester.widgetList<PhosphorIcon>(
    _inChip(find.byType(PhosphorIcon)),
  ))
    ?icon.icon,
};

BoxDecoration _chipDecoration(WidgetTester tester) =>
    tester
            .widget<Container>(
              find.byKey(const ValueKey<String>('voice-self-status-chip')),
            )
            .decoration!
        as BoxDecoration;

final List<({String name, FluxerColorTheme colors})> _themes =
    <({String name, FluxerColorTheme colors})>[
      (name: 'dark', colors: buildDarkColorTheme()),
      (name: 'dark legacy', colors: buildDarkLegacyColorTheme()),
      (name: 'light', colors: buildLightColorTheme()),
      (name: 'coal', colors: buildCoalColorTheme()),
    ];

void main() {
  tearDown(() => debugOnVoiceSelfStatusChipBuild = null);

  testWidgets('empty outside a call', (WidgetTester tester) async {
    await tester.pumpWidget(
      chipTestApp(
        overrides: _viewOverrides(),
        child: const VoiceSelfStatusChip(),
      ),
    );

    expect(_inChip(find.byType(PhosphorIcon)), findsNothing);
    expect(
      find.byKey(const ValueKey<String>('voice-self-status-chip')),
      findsNothing,
    );
  });

  testWidgets('each status renders its own glyph and words', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      chipTestApp(
        overrides: _viewOverrides(),
        child: const Center(child: VoiceSelfStatusChip()),
      ),
    );

    final Map<String, SelfTransmitStatus> seen = <String, SelfTransmitStatus>{};
    for (final SelfTransmitStatus status in SelfTransmitStatus.values) {
      await _show(tester, status);
      final String label = selfTransmitLabel(testL10n, status);
      expect(_inChip(find.text(label)), findsOneWidget, reason: '$status');
      final Set<IconData> icons = _chipIcons(tester);
      expect(icons, contains(selfTransmitGlyph(status)), reason: '$status');
      if (status == SelfTransmitStatus.serverMuted) {
        expect(icons, contains(kSelfTransmitServerBadge));
      }
      final String key =
          '${(icons.map((IconData i) => i.codePoint).toList()..sort()).join(',')}'
          '|$label';
      final SelfTransmitStatus? same = seen[key];
      if (same != null) {
        // The two talking states mean the same to the player.
        expect(
          <SelfTransmitStatus>{same, status},
          <SelfTransmitStatus>{
            SelfTransmitStatus.pttTalking,
            SelfTransmitStatus.liveTalking,
          },
        );
      }
      seen[key] = status;
    }
    expect(seen, hasLength(SelfTransmitStatus.values.length - 1));
  });

  testWidgets('says the state to a screen reader as a live region', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      chipTestApp(
        overrides: _viewOverrides(),
        child: const Center(child: VoiceSelfStatusChip()),
      ),
    );
    await _show(tester, SelfTransmitStatus.muted);

    final Finder node = find.bySemanticsLabel(
      testL10n.partyVoiceSelfStatusSemantics(
        testL10n.partyVoiceSelfStatusMuted,
      ),
    );
    expect(node, findsOneWidget);
    expect(tester.getSemantics(node).flagsCollection.isLiveRegion, isTrue);
    semantics.dispose();
  });

  testWidgets('the tooltip names the push-to-talk key', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      chipTestApp(
        overrides: _viewOverrides(),
        child: const Center(child: VoiceSelfStatusChip()),
      ),
    );
    await _show(tester, SelfTransmitStatus.pttIdle);

    final Tooltip tooltip = tester.widget<Tooltip>(
      _inChip(find.byType(Tooltip)),
    );
    expect(tooltip.message, contains('T'));
    expect(
      tooltip.message,
      isNot(testL10n.partyVoiceSelfStatusPushToTalkDetailNoKeyName),
    );
  });

  group('contrast', () {
    for (final ({String name, FluxerColorTheme colors}) theme in _themes) {
      test('glyph 3:1 and words 4.5:1 in ${theme.name}', () {
        for (final Color? surface in <Color?>[null, kVoiceHudSurface]) {
          for (final SelfTransmitStatus status in SelfTransmitStatus.values) {
            final VoiceSelfStatusChipColors palette = voiceSelfStatusChipColors(
              theme.colors,
              status,
              background: surface,
            );
            final String where = '$status on ${surface ?? 'theme fill'}';
            expect(palette.background.a, 1, reason: where);
            expect(
              contrastRatio(palette.glyph, palette.background),
              greaterThanOrEqualTo(kWcagMinimumNonTextContrast),
              reason: where,
            );
            expect(
              contrastRatio(palette.text, palette.background),
              greaterThanOrEqualTo(kWcagMinimumTextContrast),
              reason: where,
            );
          }
        }
      });
    }

    testWidgets('the chip paints the checked colours', (
      WidgetTester tester,
    ) async {
      final FluxerColorTheme colors = buildLightColorTheme();
      await tester.pumpWidget(
        chipTestApp(
          overrides: _viewOverrides(),
          theme: chipTestTheme(colors),
          child: const Center(child: VoiceSelfStatusChip()),
        ),
      );
      await _show(tester, SelfTransmitStatus.muted);

      final VoiceSelfStatusChipColors palette = voiceSelfStatusChipColors(
        colors,
        SelfTransmitStatus.muted,
      );
      expect(_chipDecoration(tester).color, palette.background);
      expect(
        tester.widget<PhosphorIcon>(_inChip(find.byType(PhosphorIcon))).color,
        palette.glyph,
      );
      final TextStyle? style = tester
          .renderObject<RenderParagraph>(
            _inChip(find.text(testL10n.partyVoiceSelfStatusMuted)),
          )
          .text
          .style;
      expect(style?.color, palette.text);
      expect(style?.fontSize, greaterThanOrEqualTo(13));
    });
  });

  group('motion', () {
    testWidgets('talking onset is one readable step, with no fade', (
      WidgetTester tester,
    ) async {
      final FluxerColorTheme colors = buildDarkColorTheme();
      await tester.pumpWidget(
        chipTestApp(
          overrides: _viewOverrides(),
          child: const Center(child: VoiceSelfStatusChip()),
        ),
      );
      await _show(tester, SelfTransmitStatus.live);
      expect(tester.hasRunningAnimations, isFalse);

      await _show(tester, SelfTransmitStatus.liveTalking);
      expect(tester.hasRunningAnimations, isFalse);
      await tester.pump(const Duration(milliseconds: 75));

      // Mid-onset the painted words still read against the painted fill.
      final Color fill = _chipDecoration(tester).color!;
      final Color? ink = tester
          .renderObject<RenderParagraph>(
            _inChip(find.text(testL10n.partyVoiceSelfStatusTalking)),
          )
          .text
          .style
          ?.color;
      expect(
        contrastRatio(ink!, fill),
        greaterThanOrEqualTo(kWcagMinimumTextContrast),
      );
      expect(
        fill,
        voiceSelfStatusChipColors(
          colors,
          SelfTransmitStatus.liveTalking,
        ).background,
      );

      await _show(tester, SelfTransmitStatus.live);
      expect(tester.hasRunningAnimations, isFalse);
    });

    testWidgets('reduced motion: no animation at all', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        chipTestApp(
          overrides: _viewOverrides(),
          disableAnimations: true,
          child: const Center(child: VoiceSelfStatusChip()),
        ),
      );
      await _show(tester, SelfTransmitStatus.live);

      await _show(tester, SelfTransmitStatus.liveTalking);
      expect(tester.hasRunningAnimations, isFalse);
      expect(
        _chipDecoration(tester).color,
        voiceSelfStatusChipColors(
          buildDarkColorTheme(),
          SelfTransmitStatus.liveTalking,
        ).background,
      );
    });

    testWidgets('the chip keeps its width between a steady and a talking '
        'state', (WidgetTester tester) async {
      await tester.pumpWidget(
        chipTestApp(
          overrides: _viewOverrides(),
          child: const Center(child: VoiceSelfStatusChip()),
        ),
      );
      final Finder chip = find.byKey(
        const ValueKey<String>('voice-self-status-chip'),
      );
      for (final (SelfTransmitStatus, SelfTransmitStatus) pair
          in <(SelfTransmitStatus, SelfTransmitStatus)>[
            (SelfTransmitStatus.live, SelfTransmitStatus.liveTalking),
            (SelfTransmitStatus.pttIdle, SelfTransmitStatus.pttTalking),
          ]) {
        await _show(tester, pair.$1);
        final double steady = tester.getSize(chip).width;
        await _show(tester, pair.$2);
        expect(tester.getSize(chip).width, steady, reason: '$pair');
      }
    });
  });

  group('screen reader', () {
    testWidgets('only one mounted chip is a live region', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      final ValueNotifier<bool> showFirst = ValueNotifier<bool>(true);
      addTearDown(showFirst.dispose);
      await tester.pumpWidget(
        chipTestApp(
          overrides: _viewOverrides(),
          child: ValueListenableBuilder<bool>(
            valueListenable: showFirst,
            builder: (BuildContext context, bool first, Widget? _) => Column(
              children: <Widget>[
                if (first) const VoiceSelfStatusChip(key: ValueKey<int>(1)),
                const VoiceSelfStatusChip(key: ValueKey<int>(2)),
                const VoiceSelfStatusChip(key: ValueKey<int>(3)),
              ],
            ),
          ),
        ),
      );
      await _show(tester, SelfTransmitStatus.muted);

      int liveRegions() => tester
          .widgetList<Semantics>(
            find.descendant(
              of: find.byType(VoiceSelfStatusChip),
              matching: find.byType(Semantics),
            ),
          )
          .where((Semantics s) => s.properties.liveRegion ?? false)
          .length;
      expect(liveRegions(), 1);
      final Finder node = find.bySemanticsLabel(
        testL10n.partyVoiceSelfStatusSemantics(
          testL10n.partyVoiceSelfStatusMuted,
        ),
      );
      expect(
        tester.getSemantics(node.first).flagsCollection.isLiveRegion,
        isTrue,
      );

      // The live region moves to another chip when its owner goes away.
      showFirst.value = false;
      await tester.pump();
      await tester.pump();
      expect(liveRegions(), 1);
      semantics.dispose();
    });

    testWidgets('the tooltip details reach the screen reader as a hint', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      await tester.pumpWidget(
        chipTestApp(
          overrides: _viewOverrides(),
          child: const Center(child: VoiceSelfStatusChip()),
        ),
      );
      _containerOf(tester)
          .read(_viewProvider.notifier)
          .set(
            const SelfTransmitView(
              status: SelfTransmitStatus.reconnecting,
              audio: SelfAudioState(muted: true, unsynced: true),
            ),
          );
      await tester.pump();

      final SemanticsNode node = tester.getSemantics(
        find.bySemanticsLabel(
          testL10n.partyVoiceSelfStatusSemantics(
            testL10n.partyVoiceSelfStatusReconnecting,
          ),
        ),
      );
      expect(node.hint, contains(testL10n.partyVoiceSelfStatusAlsoMuted));
      expect(node.hint, contains(testL10n.partyVoiceSelfStateNotSynced));
      semantics.dispose();
    });
  });

  testWidgets('toggling the microphone gate rebuilds only the chip', (
    WidgetTester tester,
  ) async {
    final ChipTestSession session = ChipTestSession(kChipConnected);
    int parentBuilds = 0;
    int chipBuilds = 0;
    debugOnVoiceSelfStatusChipBuild = () => chipBuilds++;
    await tester.pumpWidget(
      chipTestApp(
        overrides: chipCallOverrides(session: session, keybinds: kPttBoundToT),
        child: Center(
          child: Builder(
            builder: (BuildContext context) {
              parentBuilds++;
              return const VoiceSelfStatusChip();
            },
          ),
        ),
      ),
    );
    expect(find.text(testL10n.partyVoiceSelfStatusPushToTalk), findsOneWidget);
    final int parentBefore = parentBuilds;
    final int chipBefore = chipBuilds;

    _containerOf(
      tester,
    ).read(voiceTransmitHoldProvider.notifier).pressPushToTalk();
    await tester.pump();

    expect(find.text(testL10n.partyVoiceSelfStatusTalking), findsOneWidget);
    expect(parentBuilds, parentBefore);
    expect(chipBuilds, chipBefore + 1);
  });

  testWidgets('talking comes from the local gate in voice activity mode', (
    WidgetTester tester,
  ) async {
    final ChipTestSession session = ChipTestSession(kChipConnected);
    await tester.pumpWidget(
      chipTestApp(
        overrides: chipCallOverrides(
          session: session,
          settings: kManualVadSettings,
        ),
        child: const Center(child: VoiceSelfStatusChip()),
      ),
    );
    final ProviderContainer container = _containerOf(tester);
    container
        .read(voiceTransmitHoldProvider.notifier)
        .setVoiceActivityOpen(open: false);
    await tester.pump(kVoiceSelfStatusTalkingHold);
    expect(find.text(testL10n.partyVoiceSelfStatusLive), findsOneWidget);

    container
        .read(voiceTransmitHoldProvider.notifier)
        .setVoiceActivityOpen(open: true);
    await tester.pump();
    expect(find.text(testL10n.partyVoiceSelfStatusTalking), findsOneWidget);

    container
        .read(chipTestAudioProvider.notifier)
        .set(const SelfAudioState(muted: true));
    await tester.pump();
    expect(find.text(testL10n.partyVoiceSelfStatusMuted), findsOneWidget);
  });
  testWidgets('voice activity keeps "Talking" through a short pause; '
      'push-to-talk shows the release at once', (WidgetTester tester) async {
    final ChipTestSession session = ChipTestSession(kChipConnected);
    await tester.pumpWidget(
      chipTestApp(
        overrides: chipCallOverrides(
          session: session,
          settings: kManualVadSettings,
        ),
        child: const Center(child: VoiceSelfStatusChip()),
      ),
    );
    final VoiceTransmitHold hold = _containerOf(tester).read(
      voiceTransmitHoldProvider.notifier,
    )..setVoiceActivityOpen(open: true);
    await tester.pump();
    expect(find.text(testL10n.partyVoiceSelfStatusTalking), findsOneWidget);

    hold.setVoiceActivityOpen(open: false);
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(testL10n.partyVoiceSelfStatusTalking), findsOneWidget);

    hold.setVoiceActivityOpen(open: true);
    await tester.pump(const Duration(milliseconds: 400));
    hold.setVoiceActivityOpen(open: false);
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(testL10n.partyVoiceSelfStatusTalking), findsOneWidget);

    await tester.pump(kVoiceSelfStatusTalkingHold);
    expect(find.text(testL10n.partyVoiceSelfStatusLive), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('push-to-talk release shows at once', (
    WidgetTester tester,
  ) async {
    final ChipTestSession session = ChipTestSession(kChipConnected);
    await tester.pumpWidget(
      chipTestApp(
        overrides: chipCallOverrides(session: session, keybinds: kPttBoundToT),
        child: const Center(child: VoiceSelfStatusChip()),
      ),
    );
    final VoiceTransmitHold hold = _containerOf(
      tester,
    ).read(voiceTransmitHoldProvider.notifier)..pressPushToTalk();
    await tester.pump();
    expect(find.text(testL10n.partyVoiceSelfStatusTalking), findsOneWidget);

    // The gate closes after the player's own release delay; the chip adds
    // no hold of its own on top.
    hold.releasePushToTalk();
    await tester.pump(
      Duration(milliseconds: kPttBoundToT.pushToTalkReleaseDelayMs),
    );
    expect(find.text(testL10n.partyVoiceSelfStatusPushToTalk), findsOneWidget);
  });

  testWidgets('a microphone that failed to publish reads as not working', (
    WidgetTester tester,
  ) async {
    final ChipTestSession session = ChipTestSession(kChipConnected);
    await tester.pumpWidget(
      chipTestApp(
        overrides: chipCallOverrides(session: session),
        child: const Center(child: VoiceSelfStatusChip()),
      ),
    );
    expect(find.text(testL10n.partyVoiceSelfStatusLive), findsOneWidget);

    for (final String code in <String>[
      kVoiceSessionErrorMicPublish,
      kVoiceSessionErrorMicPermission,
    ]) {
      session.set(kChipConnected.copyWith(errorMessage: code));
      await tester.pump();
      expect(
        find.text(testL10n.partyVoiceSelfStatusMicBlocked),
        findsOneWidget,
        reason: code,
      );
    }

    session.set(
      kChipConnected.copyWith(
        errorMessage: kVoiceSessionErrorScreenShareToggle,
      ),
    );
    await tester.pump();
    expect(find.text(testL10n.partyVoiceSelfStatusLive), findsOneWidget);
  });
}

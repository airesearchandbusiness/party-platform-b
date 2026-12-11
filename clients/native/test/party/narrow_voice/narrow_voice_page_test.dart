import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/desktop_tile_presentation.dart';
import 'package:fluxer_app/features/voice/presentation/voice_channel_page_view.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_grid/desktop_layout.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_grid/desktop_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_grid/desktop_tile_nameplate.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_grid/desktop_tile_watch_overlay.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_control_bar.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_stage.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_control_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/participant_grid.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_channel_chat_surface.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_layout_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_participants.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_scope.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_stage.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../helpers/test_l10n.dart';
import 'support/narrow_voice_fakes.dart';

const List<double> _kWidths = <double>[400, 560, 720];
const List<double> _kHeights = <double>[600, 420];
const List<double> _kScales = <double>[1, 1.25, 1.5];

Finder _controlButton(PhosphorIconData icon) => find.byWidgetPredicate(
  (Widget widget) => widget is VoiceHudControlButton && widget.icon == icon,
);

final Map<String, Finder> _kCallControls = <String, Finder>{
  'mute': _controlButton(PhosphorIconsFill.microphone),
  'deafen': _controlButton(PhosphorIconsFill.speakerHigh),
  'share': _controlButton(PhosphorIconsFill.monitorPlay),
  'disconnect': _controlButton(PhosphorIconsFill.phoneX),
};

Finder _tileOf(String userId, {VoiceDesktopTilePresentation? presentation}) =>
    find.byWidgetPredicate(
      (Widget widget) =>
          widget is VoiceDesktopTile &&
          widget.display == userId &&
          !widget.isScreenShare &&
          (presentation == null || widget.presentation == presentation),
    );

/// A tooltip with exactly [message] (the finder in this Flutter version
/// does not match HUD buttons' tooltips).
Finder _byTooltip(String message) => find.byWidgetPredicate(
  (Widget widget) => widget is Tooltip && widget.message == message,
);

/// A semantics node labelled exactly [label].
Finder _bySemanticsLabel(String label) => find.byWidgetPredicate(
  (Widget widget) => widget is Semantics && widget.properties.label == label,
);

Finder _mainTile() => find.byWidgetPredicate(
  (Widget widget) =>
      widget is VoiceDesktopTile &&
      widget.presentation == VoiceDesktopTilePresentation.focusMain,
);

Finder _streamTile() => find.byWidgetPredicate(
  (Widget widget) => widget is VoiceDesktopTile && widget.isScreenShare,
);

/// Whether every fade and pointer gate above [finder] lets it show and
/// take clicks.
bool _shownAndActive(WidgetTester tester, Finder finder) {
  for (final AnimatedOpacity fade in tester.widgetList<AnimatedOpacity>(
    find.ancestor(of: finder, matching: find.byType(AnimatedOpacity)),
  )) {
    if (fade.opacity < 1) {
      return false;
    }
  }
  for (final IgnorePointer gate in tester.widgetList<IgnorePointer>(
    find.ancestor(of: finder, matching: find.byType(IgnorePointer)),
  )) {
    if (gate.ignoring) {
      return false;
    }
  }
  return true;
}

ScrollableState _listScrollable(WidgetTester tester) => tester.state(
  find.descendant(
    of: find.byType(PartyNarrowVoiceLayout),
    matching: find.byType(Scrollable),
  ),
);

void main() {
  setUp(() {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  tearDown(() {
    VisibilityDetectorController.instance.updateInterval = const Duration(
      milliseconds: 500,
    );
  });

  group('which stage', () {
    for (final double width in <double>[400, 560]) {
      testWidgets('the narrow stage at $width px', (WidgetTester tester) async {
        await pumpNarrowVoicePage(tester, size: Size(width, 600));
        expect(find.byType(PartyNarrowVoiceStage), findsOneWidget);
        expect(find.byType(PartyNarrowVoiceLayout), findsOneWidget);
        expect(find.byType(VoiceDesktopStage), findsNothing);
        expect(find.byType(VoiceDesktopLayout), findsNothing);
        await endNarrowVoicePage(tester);
      });
    }

    testWidgets('upstream stage at 720 px, with no narrow scope', (
      WidgetTester tester,
    ) async {
      await pumpNarrowVoicePage(tester, size: const Size(720, 600));
      expect(find.byType(VoiceDesktopStage), findsOneWidget);
      expect(find.byType(VoiceDesktopLayout), findsOneWidget);
      expect(find.byType(PartyNarrowVoiceStage), findsNothing);
      expect(find.byType(PartyNarrowVoiceLayout), findsNothing);
      expect(find.byType(PartyNarrowVoiceScope), findsNothing);
      await endNarrowVoicePage(tester);
    });

    testWidgets('setting off at 400 px: upstream stage, no Party wrapper', (
      WidgetTester tester,
    ) async {
      await pumpNarrowVoicePage(tester, narrowSetting: false);
      // Upstream's stage at 400 px: its header toolbar overflows, as it
      // does without Party. The point here is that nothing of ours is added.
      tester.takeException();
      expect(find.byType(VoiceDesktopStage), findsOneWidget);
      expect(find.byType(PartyNarrowVoiceStage), findsNothing);
      expect(find.byType(PartyNarrowVoiceScope), findsNothing);
      expect(
        find.ancestor(
          of: find.byType(VoiceDesktopStage),
          matching: find.byType(LayoutBuilder),
        ),
        findsNothing,
        reason: 'only upstream LayoutBuilders sit inside the stage',
      );
      await endNarrowVoicePage(tester);
    });

    testWidgets('Android with a mouse never gets the narrow stage', (
      WidgetTester tester,
    ) async {
      for (final double width in <double>[400, 560, 720]) {
        await pumpNarrowVoicePage(
          tester,
          size: Size(width, 600),
          platform: TargetPlatform.android,
        );
        // Upstream's layouts, unchanged: their header may overflow here.
        tester.takeException();
        expect(find.byType(PartyNarrowVoiceStage), findsNothing);
        expect(find.byType(PartyNarrowVoiceScope), findsNothing);
        await endNarrowVoicePage(tester);
      }
    });

    testWidgets('in full screen the narrow page shows no chat button', (
      WidgetTester tester,
    ) async {
      await pumpNarrowVoicePage(tester, fullScreen: true);
      expect(find.byType(PartyNarrowVoiceStage), findsOneWidget);
      expect(find.byKey(kDesktopVoiceChatToggleKey), findsNothing);
      expect(
        _byTooltip(testL10n.voiceScreenShareExitFullscreenTooltip),
        findsOneWidget,
      );
      expect(
        find.ancestor(
          of: find.byType(PartyNarrowVoiceStage),
          matching: find.byType(CallbackShortcuts),
        ),
        findsWidgets,
      );
      await endNarrowVoicePage(tester);
    });

    testWidgets('resizing switches exactly at 640 and at 599', (
      WidgetTester tester,
    ) async {
      await pumpNarrowVoicePage(tester, size: const Size(599, 600));
      bool narrow() => find.byType(PartyNarrowVoiceStage).evaluate().isNotEmpty;
      expect(narrow(), isTrue);
      for (final (double width, bool expected) in <(double, bool)>[
        (620, true),
        (639, true),
        (640, false),
        (620, false),
        (600, false),
        (599, true),
        (620, true),
      ]) {
        setNarrowTestViewSize(tester, Size(width, 600));
        await tester.pump();
        expect(narrow(), expected, reason: 'at $width px');
        expect(
          find.byType(VoiceDesktopStage).evaluate().isEmpty,
          expected,
          reason: 'at $width px',
        );
      }
      expect(tester.takeException(), isNull);
      await endNarrowVoicePage(tester);
    });
  });

  group('the people list', () {
    for (final int count in <int>[1, 4, 12]) {
      testWidgets('$count people: every tile is reachable and 72 px high', (
        WidgetTester tester,
      ) async {
        final List<VoiceChannelParticipantData> people =
            narrowTestAudioParticipants(count);
        await pumpNarrowVoicePage(
          tester,
          size: const Size(400, 420),
          participants: people,
        );
        final Rect viewport = tester.getRect(
          find.descendant(
            of: find.byType(PartyNarrowVoiceLayout),
            matching: find.byType(Scrollable),
          ),
        );
        for (final VoiceChannelParticipantData person in people) {
          final Finder tile = _tileOf(person.userId);
          expect(tile, findsOneWidget, reason: person.userId);
          await tester.ensureVisible(tile);
          await tester.pump();
          final Rect rect = tester.getRect(tile);
          expect(rect.height, greaterThanOrEqualTo(72));
          expect(rect.top, greaterThanOrEqualTo(viewport.top - 0.5));
          expect(rect.bottom, lessThanOrEqualTo(viewport.bottom + 0.5));
          expect(find.byType(VoiceDesktopTileNameplate), findsWidgets);
        }
        expect(tester.takeException(), isNull);
        await endNarrowVoicePage(tester);
      });
    }

    testWidgets('watched screen share goes on top at 16:9; unwatched one '
        'offers the watch button', (WidgetTester tester) async {
      final List<VoiceChannelParticipantData> people =
          <VoiceChannelParticipantData>[
            narrowTestParticipant(kNarrowTestMe),
            narrowTestParticipant('friend-1', stream: true),
            narrowTestParticipant('friend-2'),
          ];
      final ProviderContainer container = await pumpNarrowVoicePage(
        tester,
        size: const Size(400, 800),
        participants: people,
      );
      expect(_mainTile(), findsNothing);
      expect(
        find.descendant(
          of: _streamTile(),
          matching: find.byType(VoiceDesktopTileWatchOverlay),
        ),
        findsOneWidget,
      );

      container
          .read(voiceScreenShareWatchTileProvider.notifier)
          .watch(narrowTestStreamTileId(people[1]));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      expect(_mainTile(), findsOneWidget);
      expect(
        tester.widget<VoiceDesktopTile>(_mainTile()).isScreenShare,
        isTrue,
      );
      final Rect main = tester.getRect(_mainTile());
      expect(main.width, closeTo(400 - 16, 0.5));
      expect(main.width / main.height, closeTo(16 / 9, 0.01));
      for (final Element tile
          in find
              .byWidgetPredicate(
                (Widget w) =>
                    w is VoiceDesktopTile &&
                    w.presentation == VoiceDesktopTilePresentation.grid,
              )
              .evaluate()) {
        expect(
          tester.getRect(find.byElementPredicate((Element e) => e == tile)).top,
          greaterThanOrEqualTo(main.bottom),
        );
      }
      expect(find.byType(VoiceDesktopTileWatchOverlay), findsNothing);
      expect(tester.takeException(), isNull);
      await endNarrowVoicePage(tester);
    });

    testWidgets('a pinned tile becomes the main tile', (
      WidgetTester tester,
    ) async {
      final List<VoiceChannelParticipantData> people =
          narrowTestAudioParticipants(4);
      final ProviderContainer container = await pumpNarrowVoicePage(
        tester,
        size: const Size(400, 800),
        participants: people,
      );
      container
          .read(voiceCallLayoutProvider.notifier)
          .pin(narrowTestCameraTileId(people[2]));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      expect(
        _tileOf(
          people[2].userId,
          presentation: VoiceDesktopTilePresentation.focusMain,
        ),
        findsOneWidget,
      );
      expect(tester.getRect(_mainTile()).width, closeTo(400 - 16, 0.5));
      expect(tester.takeException(), isNull);
      await endNarrowVoicePage(tester);
    });

    testWidgets('the list carries its screen-reader label; the corner '
        'buttons keep theirs', (WidgetTester tester) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      await pumpNarrowVoicePage(tester);
      final Finder list = find.byWidgetPredicate(
        (Widget widget) =>
            widget is Semantics &&
            widget.properties.label ==
                testL10n.partyNarrowVoiceParticipantsLabel,
      );
      expect(list, findsOneWidget);
      expect(
        tester.getSemantics(list).label,
        contains(testL10n.partyNarrowVoiceParticipantsLabel),
      );
      expect(_bySemanticsLabel(testL10n.voiceControlChat), findsOneWidget);
      expect(
        _bySemanticsLabel(testL10n.voiceScreenShareEnterFullscreenTooltip),
        findsOneWidget,
      );
      await endNarrowVoicePage(tester);
      semantics.dispose();
    });
  });

  group('call controls', () {
    testWidgets('reachable at every size and text scale with the list '
        'scrolled to the end, and nothing overflows', (
      WidgetTester tester,
    ) async {
      for (final double width in _kWidths) {
        for (final double height in _kHeights) {
          for (final double scale in _kScales) {
            final String where = '${width}x$height at $scale';
            await pumpNarrowVoicePage(
              tester,
              size: Size(width, height),
              textScale: scale,
              participants: narrowTestAudioParticipants(12),
            );
            expect(tester.takeException(), isNull, reason: where);
            if (width < 600) {
              final ScrollableState list = _listScrollable(tester);
              list.position.jumpTo(list.position.maxScrollExtent);
              await tester.pump();
            }
            final Rect screen = Rect.fromLTWH(0, 0, width, height);
            for (final MapEntry<String, Finder> control
                in _kCallControls.entries) {
              final String what = '${control.key} at $where';
              expect(control.value, findsOneWidget, reason: what);
              final Rect rect = tester.getRect(control.value);
              expect(
                screen.contains(rect.topLeft) &&
                    screen.contains(rect.bottomRight - const Offset(1, 1)),
                isTrue,
                reason: '$what: $rect',
              );
              if (width < 600) {
                expect(
                  control.value.hitTestable(),
                  findsOneWidget,
                  reason: what,
                );
              }
            }
            expect(tester.takeException(), isNull, reason: where);
            await endNarrowVoicePage(tester);
          }
        }
      }
    });

    testWidgets('narrow: the bar and names stay after the auto-hide delay', (
      WidgetTester tester,
    ) async {
      final ProviderContainer container = await pumpNarrowVoicePage(tester);
      await tester.pump(
        kVoiceCallOverlayAutoHideDelay + const Duration(seconds: 1),
      );
      await tester.pump(const Duration(seconds: 1));
      expect(container.read(voiceCallOverlayProvider).showsOverlay, isFalse);

      expect(
        _shownAndActive(tester, find.byType(VoiceDesktopControlBar)),
        isTrue,
      );
      for (final MapEntry<String, Finder> control in _kCallControls.entries) {
        expect(
          control.value.hitTestable(),
          findsOneWidget,
          reason: control.key,
        );
      }
      final Finder plates = find.byType(VoiceDesktopTileNameplate);
      expect(plates, findsWidgets);
      for (final Element plate in plates.evaluate()) {
        expect(
          _shownAndActive(
            tester,
            find.byElementPredicate((Element e) => e == plate),
          ),
          isTrue,
        );
      }
      await endNarrowVoicePage(tester);
    });

    testWidgets('720 px: the bar and names fade as upstream', (
      WidgetTester tester,
    ) async {
      final ProviderContainer container = await pumpNarrowVoicePage(
        tester,
        size: const Size(720, 600),
      );
      await tester.pump(
        kVoiceCallOverlayAutoHideDelay + const Duration(seconds: 1),
      );
      await tester.pump(const Duration(seconds: 1));
      expect(container.read(voiceCallOverlayProvider).showsOverlay, isFalse);
      expect(
        _shownAndActive(tester, find.byType(VoiceDesktopControlBar)),
        isFalse,
      );
      expect(
        _shownAndActive(tester, find.byType(VoiceDesktopTileNameplate).first),
        isFalse,
      );
      await endNarrowVoicePage(tester);
    });
  });

  group('voice chat', () {
    testWidgets('at 400 px it covers the page and keeps the call mounted', (
      WidgetTester tester,
    ) async {
      await pumpNarrowVoicePage(tester);
      final State grid = tester.state(find.byType(VoiceParticipantGrid));

      await tester.tap(find.byKey(kDesktopVoiceChatToggleKey));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      final Rect chat = tester.getRect(find.byType(VoiceChannelChatSurface));
      // The dock's 1 px start border stays; the chat spans the page.
      expect(chat.left, lessThanOrEqualTo(1));
      expect(chat.right, 400);
      expect(tester.state(find.byType(VoiceParticipantGrid)), same(grid));

      await tester.tap(
        _byTooltip(
          MaterialLocalizations.of(
            tester.element(find.byType(VoiceChannelChatSurface)),
          ).closeButtonTooltip,
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(VoiceChannelChatSurface), findsNothing);
      expect(tester.state(find.byType(VoiceParticipantGrid)), same(grid));
      expect(tester.takeException(), isNull);
      await endNarrowVoicePage(tester);
    });

    testWidgets('at 720 px it docks 360 px wide as before', (
      WidgetTester tester,
    ) async {
      await pumpNarrowVoicePage(tester, size: const Size(720, 600));
      await tester.tap(find.byKey(kDesktopVoiceChatToggleKey));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      // Upstream's header overflows in the 360 px left beside the dock, as
      // it does without Party.
      tester.takeException();
      final Rect chat = tester.getRect(find.byType(VoiceChannelChatSurface));
      expect(chat.right, 720);
      expect(chat.width, closeTo(360, 1.01));
      expect(tester.takeException(), isNull);
      await tester.tap(find.byKey(kDesktopVoiceChatToggleKey));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(VoiceChannelChatSurface), findsNothing);
      await endNarrowVoicePage(tester);
    });
  });
}

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/shell/presentation/user_area.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_connection_status.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/compact_user_area/compact_user_area.dart';
import 'package:fluxer_app/party/compact_user_area/compact_user_area_layout.dart';
import 'package:fluxer_app/party/compact_user_area/compact_user_area_settings.dart';
import 'package:fluxer_app/party/narrow_shell/channel_panel_button.dart';
import 'package:fluxer_app/party/narrow_shell/party_narrow_shell.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/voice_connection/voice_reconnect_indicator.dart';
import 'package:fluxer_app/party/voice_state/self_audio_state.dart';
import 'package:fluxer_app/party/voice_status_chip/server_mute_badge.dart';
import 'package:fluxer_app/party/voice_status_chip/voice_self_status_chip.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'support/compact_user_area_fakes.dart';

final TargetPlatformVariant _desktop = TargetPlatformVariant.only(
  TargetPlatform.windows,
);

/// The page beside the channel list: records its height and its builds.
class _Content extends StatelessWidget {
  const _Content();

  static int builds = 0;
  static double height = 0;

  @override
  Widget build(BuildContext context) {
    builds++;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        height = constraints.maxHeight;
        return const ColoredBox(color: Color(0xFF101010));
      },
    );
  }
}

class _Harness {
  _Harness(this.tester, this.size, this.session);

  final WidgetTester tester;
  final ValueNotifier<Size> size;
  final CompactTestVoiceSession session;

  ProviderContainer get container =>
      ProviderScope.containerOf(tester.element(find.byType(PartyNarrowShell)));

  Future<void> resize(Size next) async {
    size.value = next;
    await tester.pump();
  }
}

Future<_Harness> _pump(
  WidgetTester tester, {
  Size size = const Size(400, 420),
  double textScale = 1,
  bool? setting,
  bool collapsed = false,
  TargetPlatform platform = TargetPlatform.windows,
  VoiceSessionState session = kCompactTestConnected,
  SelfAudioState? selfAudio,
  RecordingRouter? router,
}) async {
  // A surface larger than any case; the shell gets [size] in its corner.
  tester.view
    ..physicalSize = const Size(1000, 1000)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  _Content.builds = 0;
  final ValueNotifier<Size> sizeNotifier = ValueNotifier<Size>(size);
  addTearDown(sizeNotifier.dispose);
  final CompactTestVoiceSession voice = CompactTestVoiceSession(session);
  final Widget shell = PartyNarrowShell(
    collapsed: collapsed,
    platform: platform,
    navigation: const Text('channels'),
    userArea: const UserArea(),
    content: const _Content(),
  );
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(_database()),
        inputModalityOverride(touch: false),
        ...compactUserAreaOverrides(
          session: voice,
          selfAudio: selfAudio,
          router: router,
        ),
      ],
      child: Builder(
        builder: (BuildContext context) => ValueListenableBuilder<Size>(
          valueListenable: sizeNotifier,
          child: shell,
          builder: (BuildContext context, Size s, Widget? child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(size: s, textScaler: TextScaler.linear(textScale)),
            child: Scaffold(
              body: Align(
                alignment: Alignment.topLeft,
                child: SizedBox(width: s.width, height: s.height, child: child),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  final _Harness harness = _Harness(tester, sizeNotifier, voice);
  // Every pump states the switch: the database outlives a re-pump.
  harness.container
      .read(partySettingProvider(kPartyCompactUserArea).notifier)
      .set(setting ?? true);
  await tester.pump();
  return harness;
}

FluxerDatabase? _db;

/// One database per test, however often it pumps: drift warns about a
/// second open database.
FluxerDatabase _database() {
  final FluxerDatabase? open = _db;
  if (open != null) {
    return open;
  }
  addTearDown(() => _db = null);
  return _db = openTestDatabase();
}

Finder _glyph(IconData icon) =>
    find.byWidgetPredicate((Widget w) => w is PhosphorIcon && w.icon == icon);

Finder get _compact => find.byType(PartyCompactUserArea);

Finder get _chip => find.byType(VoiceSelfStatusChip);

Finder _buttonWith(IconData icon) => find.ancestor(
  of: _glyph(icon),
  matching: find.byType(UserPanelControlButton),
);

Finder get _expandButton => _buttonWith(PhosphorIconsBold.caretUp);

Finder get _showLessButton => _buttonWith(PhosphorIconsBold.caretDown);

/// The height of the bottom bar: the window's height below the content.
double _barHeight(WidgetTester tester, Size size) =>
    size.height - _Content.height;

Future<void> _release(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
}

void main() {
  for (final double scale in <double>[1, 1.5]) {
    testWidgets('400x420 at $scale: one row, every control on screen', (
      WidgetTester tester,
    ) async {
      const Size size = Size(400, 420);
      await _pump(tester, textScale: scale);
      expect(tester.takeException(), isNull);
      expect(_compact, findsOneWidget);
      expect(find.byType(UserArea), findsNothing);
      expect(find.byType(VoiceConnectionStatus), findsNothing);
      expect(_glyph(PhosphorIconsRegular.gear), findsNothing);
      for (final IconData icon in <IconData>[
        PhosphorIconsFill.microphone,
        PhosphorIconsFill.speakerHigh,
        PhosphorIconsFill.phoneX,
      ]) {
        // One button each (the chip also draws a microphone).
        expect(_buttonWith(icon), findsOneWidget);
        final Rect rect = tester.getRect(_buttonWith(icon));
        expect(rect.left, greaterThanOrEqualTo(0));
        expect(rect.right, lessThanOrEqualTo(size.width));
        expect(rect.bottom, lessThanOrEqualTo(size.height));
      }
      // The "am I transmitting?" chip stays in view.
      expect(find.descendant(of: _compact, matching: _chip), findsOneWidget);
      final Rect chip = tester.getRect(
        find.byKey(const ValueKey<String>('voice-self-status-chip')),
      );
      expect(chip.width, greaterThan(0));
      expect(chip.left, greaterThanOrEqualTo(0));
      expect(chip.right, lessThanOrEqualTo(size.width));
      expect(chip.bottom, lessThanOrEqualTo(size.height));
      expect(
        chip.right,
        lessThanOrEqualTo(
          tester.getRect(_buttonWith(PhosphorIconsFill.microphone)).left,
        ),
      );
      // Disconnect keeps a wider gap from deafen and from Expand.
      final Rect hangUp = tester.getRect(_buttonWith(PhosphorIconsFill.phoneX));
      expect(
        hangUp.left -
            tester.getRect(_buttonWith(PhosphorIconsFill.speakerHigh)).right,
        greaterThanOrEqualTo(12),
      );
      expect(
        tester.getRect(_expandButton).left - hangUp.right,
        greaterThanOrEqualTo(12),
      );
      expect(find.byType(PartyChannelPanelButton), findsOneWidget);
      final double row = partyCompactUserAreaRowHeight(scale);
      final double compactBar = _barHeight(tester, size);
      expect(
        _Content.height,
        greaterThanOrEqualTo(
          size.height - (row + kUserAreaDesktopBoxInset + 1) - 1,
        ),
      );
      // The channels button is centred on the row.
      final Rect button = tester.getRect(find.byType(PartyChannelPanelButton));
      final Rect box = tester.getRect(_compact);
      final double rowCentre =
          box.bottom - kUserAreaDesktopBoxInset - 1 - row / 2;
      expect(button.center.dy, moreOrLessEquals(rowCentre, epsilon: 0.5));
      await _release(tester);

      // The same window with the switch off: the full panel.
      await _pump(tester, textScale: scale, setting: false);
      expect(tester.takeException(), isNull);
      expect(_compact, findsNothing);
      expect(find.byType(VoiceConnectionStatus), findsOneWidget);
      final double fullBar = _barHeight(tester, size);
      // ignore: avoid_print -- the measured heights go in the change notes.
      print(
        'bottom bar at 400x420, text $scale: '
        'compact $compactBar px, full $fullBar px',
      );
      expect(compactBar, lessThan(fullBar));
      await _release(tester);
    }, variant: _desktop);
  }

  testWidgets('400x600 is full at 1.0 and compact at 1.5', (
    WidgetTester tester,
  ) async {
    await _pump(tester, size: const Size(400, 600));
    expect(tester.takeException(), isNull);
    expect(_compact, findsNothing);
    expect(find.byType(UserArea), findsOneWidget);
    expect(find.byType(VoiceConnectionStatus), findsOneWidget);
    await _release(tester);

    await _pump(tester, size: const Size(400, 600), textScale: 1.5);
    expect(tester.takeException(), isNull);
    expect(_compact, findsOneWidget);
    await _release(tester);
  }, variant: _desktop);

  for (final double scale in <double>[1, 1.5]) {
    testWidgets("docked 720x420 at $scale keeps upstream's user area", (
      WidgetTester tester,
    ) async {
      await _pump(tester, size: const Size(720, 420), textScale: scale);
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(_compact, findsNothing);
      expect(find.byType(PartyChannelPanelButton), findsNothing);
      expect(find.byType(UserArea), findsOneWidget);
      expect(find.byType(VoiceConnectionStatus), findsOneWidget);
      // In the left column, not across the bottom.
      final Rect area = tester.getRect(find.byType(UserArea));
      expect(area.left, 0);
      expect(area.right, lessThan(720));
      expect(area.bottom, 420);
      await _release(tester);
    }, variant: _desktop);
  }

  testWidgets('mute, deafen and disconnect reach the session, with keys', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(tester);
    await tester.tap(_buttonWith(PhosphorIconsFill.microphone));
    await tester.tap(_buttonWith(PhosphorIconsFill.speakerHigh));
    await tester.tap(_buttonWith(PhosphorIconsFill.phoneX));
    await tester.pump();
    expect(h.session.muteToggles, 1);
    expect(h.session.deafenToggles, 1);
    expect(h.session.leaves, 1);

    KeybindAction? keyOf(IconData icon) => tester
        .widget<FluxerTooltip>(
          find.ancestor(of: _glyph(icon), matching: find.byType(FluxerTooltip)),
        )
        .keybindAction;
    expect(keyOf(PhosphorIconsFill.microphone), KeybindAction.voiceToggleMute);
    expect(
      keyOf(PhosphorIconsFill.speakerHigh),
      KeybindAction.voiceToggleDeafen,
    );
    expect(keyOf(PhosphorIconsFill.phoneX), KeybindAction.voiceDisconnect);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('a server mute looks the same in both forms', (
    WidgetTester tester,
  ) async {
    const SelfAudioState serverMuted = SelfAudioState(serverMuted: true);
    (String?, bool) muteButton() {
      final Finder button = _buttonWith(PhosphorIconsFill.microphoneSlash);
      expect(button, findsOneWidget);
      final UserPanelControlButton widget = tester
          .widget<UserPanelControlButton>(button);
      return (widget.tooltip, widget.isActive);
    }

    await _pump(tester, selfAudio: serverMuted);
    expect(_compact, findsOneWidget);
    final (String?, bool) compact = muteButton();
    final int compactLocks = find
        .descendant(
          of: _buttonWith(PhosphorIconsFill.microphoneSlash),
          matching: find.byType(SelfTransmitServerLock),
        )
        .evaluate()
        .length;
    await _release(tester);

    await _pump(tester, selfAudio: serverMuted, setting: false);
    expect(_compact, findsNothing);
    final (String?, bool) full = muteButton();
    final int fullLocks = find
        .descendant(
          of: _buttonWith(PhosphorIconsFill.microphoneSlash),
          matching: find.byType(SelfTransmitServerLock),
        )
        .evaluate()
        .length;
    expect(compact, full);
    expect(
      compact.$1,
      contains(testL10n.partyVoiceSelfStatusServerMutedDetail),
    );
    expect(compact.$2, isTrue);
    expect(compactLocks, 1);
    expect(fullLocks, compactLocks);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('a call being restored shows the glyph and the label', (
    WidgetTester tester,
  ) async {
    await _pump(tester, session: kCompactTestRestoring);
    expect(_compact, findsOneWidget);
    expect(
      find.descendant(of: _compact, matching: find.byType(VoiceReconnectGlyph)),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: _compact,
        matching: find.text(testL10n.voiceAnnounceReconnecting),
      ),
      findsOneWidget,
    );
    // The label keeps the slot while the call is restored.
    expect(find.descendant(of: _compact, matching: _chip), findsNothing);
    await _release(tester);

    // A settled call shows the microphone chip, not "In voice chat".
    await _pump(tester);
    expect(find.descendant(of: _compact, matching: _chip), findsOneWidget);
    expect(find.text(testL10n.voiceInChat), findsNothing);
    expect(find.byType(VoiceReconnectGlyph), findsNothing);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('the status line jumps to the call', (WidgetTester tester) async {
    final RecordingRouter router = RecordingRouter();
    addTearDown(router.dispose);
    await _pump(tester, router: router);
    await tester.tap(find.descendant(of: _compact, matching: _chip));
    await tester.pump();
    expect(router.visited, <String>[
      '/channels/$kCompactTestGuildId/$kCompactTestChannelId',
    ]);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('Expand shows the full panel, Show less folds it', (
    WidgetTester tester,
  ) async {
    await _pump(tester, textScale: 1.5);
    await tester.tap(_expandButton);
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(_compact, findsNothing);
    expect(find.byType(UserArea), findsOneWidget);
    expect(find.byType(VoiceConnectionStatus), findsOneWidget);
    expect(_showLessButton, findsOneWidget);
    // Show less sits above the channels button.
    expect(
      tester.getRect(_showLessButton).bottom,
      lessThanOrEqualTo(
        tester.getRect(find.byType(PartyChannelPanelButton)).top,
      ),
    );

    await tester.tap(_showLessButton);
    await tester.pump();
    expect(_compact, findsOneWidget);
    expect(_showLessButton, findsNothing);
    expect(tester.takeException(), isNull);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('keyboard focus moves Expand to Show less and back', (
    WidgetTester tester,
  ) async {
    await _pump(tester);
    Focus.of(
      tester.element(
        find
            .descendant(
              of: _expandButton,
              matching: find.byType(GestureDetector),
            )
            .last,
      ),
    ).requestFocus();
    await tester.pump();
    expect(_focusIsInside(tester, _expandButton), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    await tester.pump();
    expect(_showLessButton, findsOneWidget);
    expect(_focusIsInside(tester, _showLessButton), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    await tester.pump();
    expect(_compact, findsOneWidget);
    expect(_focusIsInside(tester, _expandButton), isTrue);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('screen readers hear Expand, Show less and the jump', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await _pump(tester);
    expect(
      find.bySemanticsLabel(testL10n.partyCompactUserAreaExpandTooltip),
      findsOneWidget,
    );
    expect(
      find.bySemanticsLabel(
        RegExp(
          RegExp.escape(
            testL10n.voiceJumpToChannel(
              '$kCompactTestChannelName / $kCompactTestGuildName',
            ),
          ),
        ),
      ),
      findsOneWidget,
    );
    await tester.tap(_expandButton);
    await tester.pump();
    expect(
      find.bySemanticsLabel(testL10n.partyCompactUserAreaCollapseTooltip),
      findsOneWidget,
    );
    await _release(tester);
    handle.dispose();
  }, variant: _desktop);

  testWidgets('leaving voice forgets Expand; the next call is compact', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(tester);
    await tester.tap(_expandButton);
    await tester.pump();
    expect(_compact, findsNothing);

    h.session.setSession(const VoiceSessionState());
    await tester.pump();
    expect(_compact, findsNothing);
    expect(_showLessButton, findsNothing);

    h.session.setSession(kCompactTestConnected);
    await tester.pump();
    expect(_compact, findsOneWidget);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('a drag across the band rebuilds the bar only on a flip', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(tester, size: const Size(400, 515));
    expect(_compact, findsOneWidget);
    final int builds = _Content.builds;
    final Element first = tester.element(_compact);
    final Widget firstWidget = tester.widget(_compact);

    await h.resize(const Size(400, 540));
    expect(_compact, findsOneWidget);
    // The same widget instance: the shell reused its cached tree instead of
    // building the bar again. (The element alone would survive a rebuild.)
    expect(tester.widget(_compact), same(firstWidget));
    expect(tester.element(_compact), same(first));

    await h.resize(const Size(400, 565));
    expect(_compact, findsNothing);
    await h.resize(const Size(400, 540));
    expect(_compact, findsNothing);
    await h.resize(const Size(400, 515));
    expect(_compact, findsOneWidget);
    // The flips built the bar again.
    expect(tester.widget(_compact), isNot(same(firstWidget)));
    // The content kept its place: only layout ran for it, never a rebuild
    // of its widget from the shell.
    expect(_Content.builds, builds);
    await _release(tester);
  }, variant: _desktop);

  testWidgets("switch off, idle, collapsed or Android keep today's tree", (
    WidgetTester tester,
  ) async {
    await _pump(tester, setting: false);
    expect(_compact, findsNothing);
    expect(find.byType(UserArea), findsOneWidget);
    await _release(tester);

    await _pump(tester, session: const VoiceSessionState());
    expect(_compact, findsNothing);
    expect(find.byType(UserArea), findsOneWidget);
    expect(find.byType(PartyChannelPanelButton), findsOneWidget);
    await _release(tester);

    await _pump(tester, collapsed: true);
    expect(_compact, findsNothing);
    await _release(tester);

    await _pump(tester, platform: TargetPlatform.android);
    expect(_compact, findsNothing);
    expect(find.byType(PartyChannelPanelButton), findsNothing);
    await _release(tester);
  }, variant: _desktop);
}

bool _focusIsInside(WidgetTester tester, Finder finder) {
  final FocusNode? focus = FocusManager.instance.primaryFocus;
  final BuildContext? context = focus?.context;
  if (context == null) {
    return false;
  }
  final Element target = tester.element(finder);
  bool inside = false;
  (context as Element).visitAncestorElements((Element ancestor) {
    if (ancestor == target) {
      inside = true;
      return false;
    }
    return true;
  });
  return inside;
}

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/shell/presentation/resizable_shell_sidebar_layout.dart';
import 'package:fluxer_app/features/shell/presentation/user_area.dart';
import 'package:fluxer_app/features/shell/providers/drawer/reveal_side_provider.dart';
import 'package:fluxer_app/features/ui/overlay/fluxer_layer.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/narrow_shell/channel_panel_button.dart';
import 'package:fluxer_app/party/narrow_shell/channel_panel_state.dart';
import 'package:fluxer_app/party/narrow_shell/party_narrow_shell.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'support/narrow_shell_fakes.dart';
import 'support/user_area_fakes.dart';

const Size _kView = Size(1400, 900);
const Key _kRail = Key('rail');
const Key _kContent = Key('content');

final TargetPlatformVariant _desktop = TargetPlatformVariant.only(
  TargetPlatform.windows,
);

/// The page beside the channel list; counts its builds and keeps state.
class _Content extends StatefulWidget {
  const _Content();

  @override
  State<_Content> createState() => _ContentState();
}

class _ContentState extends State<_Content> {
  static int builds = 0;

  @override
  Widget build(BuildContext context) {
    builds++;
    return const ColoredBox(color: Color(0xFF101010));
  }
}

class _Harness {
  _Harness(this.tester, this.width);

  final WidgetTester tester;
  final ValueNotifier<double> width;

  ProviderContainer get container =>
      ProviderScope.containerOf(tester.element(find.byType(PartyNarrowShell)));

  Future<void> resize(double next) async {
    width.value = next;
    await tester.pump();
  }

  Future<void> openDrawer() async {
    await tester.tap(find.byType(PartyChannelPanelButton));
    await tester.pump();
  }

  bool get railShown => find.byKey(_kRail).evaluate().isNotEmpty;

  bool get drawerOpen => container.read(partyChannelDrawerProvider);
}

Future<_Harness> _pump(
  WidgetTester tester, {
  double width = 500,
  int badge = 0,
  bool reducedMotion = true,
  bool collapsed = false,
  bool hidden = false,
  TargetPlatform platform = TargetPlatform.windows,
}) async {
  tester.view
    ..physicalSize = _kView
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  _ContentState.builds = 0;
  final ValueNotifier<double> widthNotifier = ValueNotifier<double>(width);
  addTearDown(widthNotifier.dispose);
  final Widget shell = PartyNarrowShell(
    collapsed: collapsed,
    platform: platform,
    navigation: const Row(
      children: <Widget>[
        SizedBox(key: _kRail, width: 72),
        Expanded(child: Text('channels')),
      ],
    ),
    userArea: const UserArea(),
    content: const KeyedSubtree(key: _kContent, child: _Content()),
  );
  await tester.pumpWidget(
    pumpFluxerApp(
      disableAnimations: reducedMotion,
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        inputModalityOverride(touch: false),
        ...narrowShellOverrides(badge: badge),
        ...userAreaOverrides(),
      ],
      child: Builder(
        builder: (BuildContext context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(size: _kView),
          child: Scaffold(
            body: Align(
              alignment: Alignment.topLeft,
              child: ValueListenableBuilder<double>(
                valueListenable: widthNotifier,
                child: shell,
                builder: (BuildContext context, double w, Widget? child) =>
                    SizedBox(width: w, height: _kView.height, child: child),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  final _Harness harness = _Harness(tester, widthNotifier);
  if (hidden) {
    harness.container
        .read(partySettingProvider(kPartyChannelPanelHidden).notifier)
        .set(true);
  }
  await tester.pump();
  return harness;
}

Finder _glyph(IconData icon) =>
    find.byWidgetPredicate((Widget w) => w is PhosphorIcon && w.icon == icon);

void _expectVoiceControls() {
  expect(_glyph(PhosphorIconsFill.microphone), findsOneWidget);
  expect(_glyph(PhosphorIconsFill.speakerHigh), findsOneWidget);
}

Finder _drawerPanel() =>
    find.ancestor(of: find.byKey(_kRail), matching: find.byType(FluxerLayer));

Future<void> _release(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
}

void main() {
  testWidgets('at 500 px the list is a drawer, opened by the button', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(tester);
    expect(h.railShown, isFalse);
    expect(find.byType(PartyChannelPanelButton), findsOneWidget);
    _expectVoiceControls();
    // The content fills the window.
    expect(tester.getSize(find.byKey(_kContent)).width, 500);

    await h.openDrawer();
    expect(h.railShown, isTrue);
    expect(h.drawerOpen, isTrue);
    // min(320, 85% of 500)
    expect(tester.getTopLeft(find.byKey(_kRail)).dx, 0);
    expect(tester.getSize(find.text('channels')).width, lessThanOrEqualTo(248));
    expect(tester.getSize(_drawerPanel()).width, 320);
    // Mute and deafen stay reachable below the open drawer.
    _expectVoiceControls();
    await _release(tester);
  }, variant: _desktop);

  testWidgets('the drawer is at most 320 px and at most 85% of the width', (
    WidgetTester tester,
  ) async {
    // At the 400 px window minimum, 85% would be 340: the cap wins.
    final _Harness h = await _pump(tester, width: 400);
    await h.openDrawer();
    expect(tester.getSize(_drawerPanel()).width, 320);
    // In a narrower pane, the drawer leaves a strip of scrim to tap.
    await h.resize(360);
    expect(tester.getSize(_drawerPanel()).width, 306);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('mute and deafen are on screen at every width', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(tester, width: 400);
    for (final double width in <double>[400, 500, 640, 719, 760, 900, 1400]) {
      await h.resize(width);
      _expectVoiceControls();
      for (final IconData icon in <IconData>[
        PhosphorIconsFill.microphone,
        PhosphorIconsFill.speakerHigh,
      ]) {
        final Rect rect = tester.getRect(_glyph(icon));
        expect(rect.right, lessThanOrEqualTo(width), reason: '$width px');
        expect(rect.bottom, lessThanOrEqualTo(_kView.height));
      }
    }
    await _release(tester);
  }, variant: _desktop);

  testWidgets('Escape closes the drawer', (WidgetTester tester) async {
    final _Harness h = await _pump(tester);
    await h.openDrawer();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    expect(h.drawerOpen, isFalse);
    expect(h.railShown, isFalse);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('a tap on the scrim closes the drawer', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(tester);
    await h.openDrawer();
    await tester.tapAt(const Offset(480, 200));
    await tester.pump();
    expect(h.drawerOpen, isFalse);
    expect(h.railShown, isFalse);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('choosing a channel closes the drawer', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(tester);
    await h.openDrawer();
    final FakeRoute route =
        h.container.read(routeStateProvider.notifier) as FakeRoute;
    (h.container.read(currentRevealSideProvider.notifier) as FakeRevealSide)
        .set(RevealSide.main);
    route.goTo('/channels/g1/c2');
    await tester.pump();
    expect(h.drawerOpen, isFalse);
    expect(h.railShown, isFalse);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('under reduced motion the drawer opens in one frame', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(tester);
    await h.openDrawer();
    expect(tester.getTopLeft(find.byKey(_kRail)).dx, 0);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('with motion the drawer slides in from the leading edge', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(tester, reducedMotion: false);
    await h.openDrawer();
    await tester.pump(const Duration(milliseconds: 50));
    expect(tester.getTopLeft(find.byKey(_kRail)).dx, lessThan(0));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byKey(_kRail)).dx, 0);

    h.container.read(partyChannelDrawerProvider.notifier).close();
    await tester.pump();
    expect(h.railShown, isTrue, reason: 'still sliding out');
    await tester.pumpAndSettle();
    expect(h.railShown, isFalse);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('at 900 px the layout is docked and the button is absent', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(tester, width: 900, badge: 3);
    expect(h.railShown, isTrue);
    expect(find.byType(PartyChannelPanelButton), findsNothing);
    final ResizableShellSidebarLayout layout = tester.widget(
      find.byType(ResizableShellSidebarLayout),
    );
    expect(layout.collapsed, isFalse);
    expect(
      find.descendant(
        of: find.byType(ResizableShellSidebarLayout),
        matching: find.byType(UserArea),
      ),
      findsOneWidget,
    );
    expect(find.text('@ 3'), findsNothing);
    _expectVoiceControls();
    await _release(tester);
  }, variant: _desktop);

  testWidgets('a mention count of 3 shows "@ 3" on the button', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await _pump(tester, badge: 3);
    expect(find.text('@ 3'), findsOneWidget);
    expect(partyChannelPanelBadgeText(120), '@ 99+');
    expect(
      tester.getSemantics(find.byType(PartyChannelPanelButton)),
      isSemantics(
        label: testL10n.partyChannelPanelShowTooltip,
        value: testL10n.partyChannelPanelMentionsLabel(3),
        isButton: true,
      ),
    );
    await _release(tester);
    semantics.dispose();
  }, variant: _desktop);

  testWidgets('the button says whether the drawer is expanded', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final _Harness h = await _pump(tester);
    expect(
      tester.getSemantics(find.byType(PartyChannelPanelButton)),
      isSemantics(
        label: testL10n.partyChannelPanelShowTooltip,
        isButton: true,
        hasExpandedState: true,
        isExpanded: false,
      ),
    );
    await h.openDrawer();
    expect(
      tester.getSemantics(find.byType(PartyChannelPanelButton)),
      isSemantics(
        label: testL10n.partyChannelPanelHideTooltip,
        isButton: true,
        hasExpandedState: true,
        isExpanded: true,
      ),
    );
    await _release(tester);
    semantics.dispose();
  }, variant: _desktop);

  testWidgets('resizing folds below 720 and docks again only from 760', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(tester, width: 900);
    final State<_Content> content = tester.state(find.byType(_Content));
    final int builds = _ContentState.builds;

    await h.resize(740);
    expect(find.byType(PartyChannelPanelButton), findsNothing);
    await h.resize(719);
    expect(find.byType(PartyChannelPanelButton), findsOneWidget);
    await h.resize(740);
    expect(find.byType(PartyChannelPanelButton), findsOneWidget);
    await h.resize(759);
    expect(find.byType(PartyChannelPanelButton), findsOneWidget);
    await h.resize(760);
    expect(find.byType(PartyChannelPanelButton), findsNothing);

    // The chat kept its state and was never rebuilt by the shell.
    expect(tester.state(find.byType(_Content)), same(content));
    expect(_ContentState.builds, builds);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('a resize that keeps the mode reuses the built layout', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(tester, width: 1000);
    final Widget before = tester.widget(
      find.byType(ResizableShellSidebarLayout),
    );
    await h.resize(1100);
    await h.resize(1000);
    expect(
      tester.widget(find.byType(ResizableShellSidebarLayout)),
      same(before),
    );
    await _release(tester);
  }, variant: _desktop);

  testWidgets('a drawer left open closes when the window widens', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(tester);
    await h.openDrawer();
    await h.resize(900);
    await tester.pump();
    expect(h.drawerOpen, isFalse);
    await h.resize(500);
    expect(h.railShown, isFalse);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('hidden by the player in a wide window, the drawer offers to '
      'show the channels permanently', (WidgetTester tester) async {
    final _Harness h = await _pump(tester, width: 1400, hidden: true);
    expect(find.byType(PartyChannelPanelButton), findsOneWidget);
    expect(h.railShown, isFalse);
    await h.openDrawer();
    await tester.tap(find.text(testL10n.partyChannelPanelShowPermanently));
    await tester.pump();
    await tester.pump();
    expect(
      h.container.read(partySettingProvider(kPartyChannelPanelHidden)),
      isFalse,
    );
    expect(find.byType(PartyChannelPanelButton), findsNothing);
    expect(h.railShown, isTrue);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('in a narrow window the drawer does not offer docking', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(tester, hidden: true);
    await h.openDrawer();
    expect(find.text(testL10n.partyChannelPanelShowPermanently), findsNothing);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('the shortcut hides the docked list, then opens the drawer', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(tester, width: 1400);
    final PartyChannelDrawerController drawer = h.container.read(
      partyChannelDrawerProvider.notifier,
    );
    expect(drawer.toggleFromShortcut(), isTrue);
    await tester.pump();
    expect(
      h.container.read(partySettingProvider(kPartyChannelPanelHidden)),
      isTrue,
    );
    expect(h.railShown, isFalse);
    expect(find.byType(PartyChannelPanelButton), findsOneWidget);

    expect(drawer.toggleFromShortcut(), isTrue);
    await tester.pump();
    expect(h.railShown, isTrue);
    expect(drawer.toggleFromShortcut(), isTrue);
    await tester.pump();
    expect(h.railShown, isFalse);
    await _release(tester);
  }, variant: _desktop);

  testWidgets('a full-screen stream stays collapsed with no button', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(tester, collapsed: true);
    expect(find.byType(PartyChannelPanelButton), findsNothing);
    final ResizableShellSidebarLayout layout = tester.widget(
      find.byType(ResizableShellSidebarLayout),
    );
    expect(layout.collapsed, isTrue);
    expect(
      h.container.read(partyChannelDrawerProvider.notifier).shellMode,
      isNull,
    );
    await _release(tester);
  }, variant: _desktop);

  testWidgets('phones and tablets keep the docked layout', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _pump(
      tester,
      platform: TargetPlatform.android,
      hidden: true,
    );
    expect(find.byType(PartyChannelPanelButton), findsNothing);
    expect(h.railShown, isTrue);
    await _release(tester);
  }, variant: _desktop);
}

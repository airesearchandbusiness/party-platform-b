import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_control_bar.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_style.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_overlay_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/compact_header/compact_header_settings.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_layout.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_scope.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

/// The voice page in a narrow window: the header, the people in the call,
/// and the call controls in their own row below them.
///
/// Unlike upstream's stage nothing floats over the tiles and nothing fades:
/// a player glancing over from a game finds the call bar and the names in
/// the same place every time. Pointer activity still reaches the call
/// overlay state, so menus and other overlay users behave as upstream.
class PartyNarrowVoiceStage extends ConsumerWidget {
  const PartyNarrowVoiceStage({
    required this.header,
    required this.child,
    this.cornerControls = const <Widget>[],
    super.key,
  });

  final Widget header;
  final Widget child;

  /// The chat and full-screen buttons, placed beside the call bar or in a
  /// row above it when they do not fit.
  final List<Widget> cornerControls;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final VoiceCallOverlay overlay = ref.read(
      voiceCallOverlayProvider.notifier,
    );
    return PartyNarrowVoiceScope(
      narrow: true,
      child: MouseRegion(
        onEnter: (PointerEnterEvent event) =>
            overlay.notePointerActivity(kind: event.kind),
        onHover: (PointerHoverEvent event) =>
            overlay.notePointerActivity(kind: event.kind),
        onExit: (PointerExitEvent event) =>
            overlay.notePointerExit(kind: event.kind),
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (PointerDownEvent event) =>
              overlay.notePointerActivity(kind: event.kind),
          child: ColoredBox(
            color: kVoiceHudSurface,
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                // A page too short for the header, one row of people and
                // the controls scrolls as a whole instead of overflowing;
                // otherwise the scroll view has nothing to scroll.
                //
                // No clip of its own: when the people list (which clips)
                // scrolls wholly out of this view, two disjoint clips make
                // upstream's visibility detector on each tile assert.
                // Content reaches past the page's edges only in such a
                // short page, and there the shell paints over it after the
                // page (the pinned voice bar below, the title bar above).
                return SingleChildScrollView(
                  key: kPartyNarrowVoiceStageScrollKey,
                  clipBehavior: Clip.none,
                  child: _PartyNarrowVoiceStageBody(
                    viewportHeight: constraints.maxHeight,
                    minListHeight: partyNarrowVoiceMinListHeight(
                      MediaQuery.textScalerOf(context).scale(14) / 14,
                    ),
                    children: <Widget>[
                      _PartyNarrowVoiceHeader(header: header),
                      child,
                      _PartyNarrowVoiceControls(cornerControls: cornerControls),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// Key of the scroll view around the whole narrow stage, which scrolls
/// only when the page is too short for the header, one row of people and
/// the call controls.
const Key kPartyNarrowVoiceStageScrollKey = ValueKey<String>(
  'party-narrow-voice-stage-scroll',
);

/// The header, the people and the controls, top to bottom. The people get
/// what the [viewportHeight] leaves after the header and the controls, but
/// never less than [minListHeight]; when that makes the stage taller than
/// the viewport, the scroll view around it scrolls.
class _PartyNarrowVoiceStageBody extends MultiChildRenderObjectWidget {
  const _PartyNarrowVoiceStageBody({
    required this.viewportHeight,
    required this.minListHeight,
    required super.children,
  }) : assert(children.length == 3, 'header, people, controls');

  final double viewportHeight;
  final double minListHeight;

  @override
  _RenderPartyNarrowVoiceStageBody createRenderObject(BuildContext context) =>
      _RenderPartyNarrowVoiceStageBody(
        viewportHeight: viewportHeight,
        minListHeight: minListHeight,
      );

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderPartyNarrowVoiceStageBody renderObject,
  ) {
    renderObject
      ..viewportHeight = viewportHeight
      ..minListHeight = minListHeight;
  }
}

class _StageBodyParentData extends ContainerBoxParentData<RenderBox> {}

class _RenderPartyNarrowVoiceStageBody extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _StageBodyParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _StageBodyParentData> {
  _RenderPartyNarrowVoiceStageBody({
    required this._viewportHeight,
    required this._minListHeight,
  });

  double get viewportHeight => _viewportHeight;
  double _viewportHeight;
  set viewportHeight(double value) {
    if (value != _viewportHeight) {
      _viewportHeight = value;
      markNeedsLayout();
    }
  }

  double get minListHeight => _minListHeight;
  double _minListHeight;
  set minListHeight(double value) {
    if (value != _minListHeight) {
      _minListHeight = value;
      markNeedsLayout();
    }
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _StageBodyParentData) {
      child.parentData = _StageBodyParentData();
    }
  }

  @override
  void performLayout() {
    final double width = constraints.maxWidth.isFinite
        ? constraints.maxWidth
        : 0;
    final RenderBox header = firstChild!;
    final RenderBox list = childAfter(header)!;
    final RenderBox controls = childAfter(list)!;
    final BoxConstraints row = BoxConstraints.tightFor(width: width);
    header.layout(row, parentUsesSize: true);
    controls.layout(row, parentUsesSize: true);
    final double viewport = _viewportHeight.isFinite ? _viewportHeight : 0;
    final double listHeight = math.max(
      math.max(0, _minListHeight),
      viewport - header.size.height - controls.size.height,
    );
    list.layout(BoxConstraints.tightFor(width: width, height: listHeight));
    (header.parentData! as _StageBodyParentData).offset = Offset.zero;
    (list.parentData! as _StageBodyParentData).offset = Offset(
      0,
      header.size.height,
    );
    (controls.parentData! as _StageBodyParentData).offset = Offset(
      0,
      header.size.height + listHeight,
    );
    size = constraints.constrain(
      Size(width, header.size.height + listHeight + controls.size.height),
    );
  }

  @override
  void paint(PaintingContext context, Offset offset) =>
      defaultPaint(context, offset);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}

/// Narrowest width the page header is laid out at, with Fold header
/// buttons into a menu (kPartyCompactHeader) off: the width where the page
/// goes back to upstream's stage. Upstream's header toolbar (call buttons,
/// search field, pins, members, inbox) takes about 460 px, which leaves a
/// 400 px page no room for the channel name and overflows. With the setting
/// off, a narrower page keeps the header at this width and scrolls it
/// sideways, so the channel name stays readable at the start and no button
/// is cut off for good. With it on, the header folds its buttons instead
/// and is laid out at the page width (desktop pointer UI only).
const double kPartyNarrowVoiceHeaderMinWidth = kPartyNarrowVoiceWideFromWidth;

class _PartyNarrowVoiceHeader extends ConsumerWidget {
  const _PartyNarrowVoiceHeader({required this.header});

  final Widget header;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // The fold works only with the desktop pointer UI; with touch input
    // the header keeps scrolling sideways.
    if (ref.watch(partySettingProvider(kPartyCompactHeader)) &&
        usesDesktopPointerUi(context)) {
      return header;
    }
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth >= kPartyNarrowVoiceHeaderMinWidth) {
          return header;
        }
        return _PartyNarrowVoiceHeaderScroller(header: header);
      },
    );
  }
}

/// Width of the fade at a header edge that has more buttons past it.
const double kPartyNarrowVoiceHeaderFadeWidth = 32;

/// The header laid out at [kPartyNarrowVoiceHeaderMinWidth] in a page
/// narrower than that. The part past the edge is reachable with the mouse
/// wheel (turned sideways here, since the header has nothing to scroll up
/// or down), by dragging with the mouse, or with Shift and the wheel, and a
/// fade on each edge that has more past it shows that there is more.
class _PartyNarrowVoiceHeaderScroller extends StatefulWidget {
  const _PartyNarrowVoiceHeaderScroller({required this.header});

  final Widget header;

  @override
  State<_PartyNarrowVoiceHeaderScroller> createState() =>
      _PartyNarrowVoiceHeaderScrollerState();
}

class _PartyNarrowVoiceHeaderScrollerState
    extends State<_PartyNarrowVoiceHeaderScroller> {
  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _onPointerSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent || !_scroll.hasClients) {
      return;
    }
    final Offset delta = event.scrollDelta;
    if (delta.dy == 0 || delta.dx != 0) {
      // Sideways wheels and trackpads already scroll the header.
      return;
    }
    GestureBinding.instance.pointerSignalResolver.register(event, (
      PointerSignalEvent event,
    ) {
      final ScrollPosition position = _scroll.position;
      position.jumpTo(
        (position.pixels + delta.dy).clamp(
          position.minScrollExtent,
          position.maxScrollExtent,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final TextDirection direction = Directionality.of(context);
    return Listener(
      onPointerSignal: _onPointerSignal,
      child: Stack(
        children: <Widget>[
          ScrollConfiguration(
            behavior: ScrollConfiguration.of(context).copyWith(
              dragDevices: <PointerDeviceKind>{
                ...ScrollConfiguration.of(context).dragDevices,
                PointerDeviceKind.mouse,
              },
            ),
            child: SingleChildScrollView(
              key: kPartyNarrowVoiceHeaderScrollKey,
              controller: _scroll,
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: kPartyNarrowVoiceHeaderMinWidth,
                child: widget.header,
              ),
            ),
          ),
          Positioned.fill(
            child: ListenableBuilder(
              listenable: _scroll,
              builder: (BuildContext context, Widget? child) {
                final bool hasPosition =
                    _scroll.hasClients && _scroll.position.hasContentDimensions;
                // Before the first layout the header starts at its start edge
                // with the rest past the end.
                final bool moreBefore =
                    hasPosition && _scroll.position.extentBefore > 0;
                final bool moreAfter =
                    !hasPosition || _scroll.position.extentAfter > 0;
                final bool rtl = direction == TextDirection.rtl;
                return Stack(
                  children: <Widget>[
                    if (moreBefore)
                      _HeaderEdgeFade(
                        key: kPartyNarrowVoiceHeaderFadeStartKey,
                        left: !rtl,
                      ),
                    if (moreAfter)
                      _HeaderEdgeFade(
                        key: kPartyNarrowVoiceHeaderFadeEndKey,
                        left: rtl,
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Keys of the header's sideways scroller and its edge fades, for tests.
const Key kPartyNarrowVoiceHeaderScrollKey = ValueKey<String>(
  'party-narrow-voice-header-scroll',
);
const Key kPartyNarrowVoiceHeaderFadeStartKey = ValueKey<String>(
  'party-narrow-voice-header-fade-start',
);
const Key kPartyNarrowVoiceHeaderFadeEndKey = ValueKey<String>(
  'party-narrow-voice-header-fade-end',
);

class _HeaderEdgeFade extends StatelessWidget {
  const _HeaderEdgeFade({required this.left, super.key});

  /// Whether the fade sits on the left edge (else the right).
  final bool left;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      bottom: 0,
      left: left ? 0 : null,
      right: left ? null : 0,
      width: kPartyNarrowVoiceHeaderFadeWidth,
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: left ? Alignment.centerRight : Alignment.centerLeft,
              end: left ? Alignment.centerLeft : Alignment.centerRight,
              colors: <Color>[
                kVoiceHudSurface.withValues(alpha: 0),
                kVoiceHudSurface,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PartyNarrowVoiceControls extends StatelessWidget {
  const _PartyNarrowVoiceControls({required this.cornerControls});

  final List<Widget> cornerControls;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final PartyNarrowCornerPlacement placement = partyNarrowCornerPlacement(
          rowWidth: constraints.maxWidth,
          barWidth: kVoiceHudBarMaxWidth,
          cornerCount: cornerControls.length,
        );
        const Widget bar = FittedBox(
          fit: BoxFit.scaleDown,
          child: VoiceDesktopControlBar(),
        );
        final Widget corners = Row(
          mainAxisSize: MainAxisSize.min,
          spacing: kVoiceHudCornerGap,
          children: cornerControls,
        );
        final Widget controls = switch (placement) {
          _ when cornerControls.isEmpty => const Center(child: bar),
          PartyNarrowCornerPlacement.besideBar => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: kVoiceHudCornerGap,
            children: <Widget>[
              const Flexible(child: bar),
              corners,
            ],
          ),
          PartyNarrowCornerPlacement.besideBarStacked => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: kVoiceHudCornerGap,
            children: <Widget>[
              const Flexible(child: bar),
              Column(
                mainAxisSize: MainAxisSize.min,
                spacing: kVoiceHudCornerGap,
                children: cornerControls,
              ),
            ],
          ),
          PartyNarrowCornerPlacement.aboveBar => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: kVoiceHudFooterTopPadding,
            children: <Widget>[
              Align(alignment: AlignmentDirectional.centerEnd, child: corners),
              const Center(child: bar),
            ],
          ),
        };
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            kVoiceHudCornerMinInset,
            kVoiceHudFooterTopPadding,
            kVoiceHudCornerMinInset,
            kVoiceHudFooterBottomPadding,
          ),
          child: controls,
        );
      },
    );
  }
}

/// Moves keyboard focus to the first focusable widget inside the widget
/// keyed [key] under [root], if there is one. Used to give focus back to
/// the chat button when the chat that covered the narrow page closes, so a
/// keyboard or screen-reader user carries on from where they opened it.
void partyNarrowVoiceFocusKeyed(BuildContext root, Key key) {
  Element? target;
  void findKeyed(Element element) {
    if (target != null) {
      return;
    }
    if (element.widget.key == key) {
      target = element;
      return;
    }
    element.visitChildElements(findKeyed);
  }

  root.visitChildElements(findKeyed);
  final Element? keyed = target;
  if (keyed == null) {
    return;
  }
  FocusNode? node;
  void findFocus(Element element) {
    if (node != null) {
      return;
    }
    if (element.widget is Focus) {
      // The node of a Focus widget is what its children see as Focus.of.
      element.visitChildElements((Element child) {
        node ??= Focus.maybeOf(child, createDependency: false);
      });
      return;
    }
    element.visitChildElements(findFocus);
  }

  findFocus(keyed);
  node?.requestFocus();
}

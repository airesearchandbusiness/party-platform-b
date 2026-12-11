import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_control_bar.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_style.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_overlay_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_layout.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_scope.dart';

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _PartyNarrowVoiceHeader(header: header),
                Expanded(child: child),
                _PartyNarrowVoiceControls(cornerControls: cornerControls),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Narrowest width the page header is laid out at: the width where the
/// page goes back to upstream's stage. Upstream's header toolbar (call
/// buttons, search field, pins, members, inbox) takes about 460 px, which
/// leaves a 400 px page no room for the channel name and overflows. In a
/// narrower page the header keeps this width and scrolls sideways instead,
/// so the channel name stays readable at the start and no button is cut
/// off for good.
const double kPartyNarrowVoiceHeaderMinWidth = kPartyNarrowVoiceWideFromWidth;

class _PartyNarrowVoiceHeader extends StatelessWidget {
  const _PartyNarrowVoiceHeader({required this.header});

  final Widget header;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth >= kPartyNarrowVoiceHeaderMinWidth) {
          return header;
        }
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            width: kPartyNarrowVoiceHeaderMinWidth,
            child: header,
          ),
        );
      },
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

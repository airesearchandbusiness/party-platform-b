import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/presentation/resizable_shell_sidebar_layout.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/overlay/fluxer_layer.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/compact_user_area/compact_user_area.dart';
import 'package:fluxer_app/party/compact_user_area/compact_user_area_layout.dart';
import 'package:fluxer_app/party/compact_user_area/compact_user_area_settings.dart';
import 'package:fluxer_app/party/narrow_shell/channel_panel_button.dart';
import 'package:fluxer_app/party/narrow_shell/channel_panel_state.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// The widest the drawer gets, and its share of a narrow window.
const double kPartyChannelDrawerMaxWidth = 320;
const double kPartyChannelDrawerWidthFactor = 0.85;

/// The desktop shell, folding communities and channels into a drawer when the
/// window is narrow (a side column beside a game) or the player hid them.
///
/// Docked, it is exactly upstream's [ResizableShellSidebarLayout]. As a
/// drawer, the content fills the window and a pinned bottom row keeps the
/// channels button beside the user area, so voice status, mute, deafen,
/// disconnect and ping never leave the screen. The drawer slides in from
/// the leading edge (instantly under reduced motion) over a scrim, and
/// closes on Escape, a tap on the scrim, the shortcut, or a channel or DM
/// being chosen. A full-screen stream ([collapsed]) is left as upstream
/// shows it.
///
/// In a call in a short window, the pinned row folds the voice panel into
/// one row ([PartyCompactUserArea]); Expand brings the full panel back for
/// the rest of the call and Show less folds it again. See
/// [resolvePartyUserAreaForm].
///
/// Built for resizing: the mode is resolved during layout from the width
/// the shell actually gets, with hysteresis, and while the mode does not
/// change a resize reuses the same widgets, so dragging the window edge
/// rebuilds nothing here. The content keeps its place in the tree in both
/// modes, so switching never rebuilds the chat. A closed drawer is not
/// built at all: the server list costs nothing while the player games.
class PartyNarrowShell extends ConsumerStatefulWidget {
  const PartyNarrowShell({
    required this.navigation,
    required this.userArea,
    required this.content,
    this.collapsed = false,
    @visibleForTesting this.platform,
    super.key,
  });

  /// The guild rail and the sidebar, side by side.
  final Widget navigation;

  /// The user area: voice status, the player's identity and controls.
  final Widget userArea;

  /// The page beside the channel list.
  final Widget content;

  /// Hides the channel list entirely (a full-screen stream).
  final bool collapsed;

  /// The platform to decide for; [defaultTargetPlatform] when null.
  final TargetPlatform? platform;

  @override
  ConsumerState<PartyNarrowShell> createState() => _PartyNarrowShellState();
}

class _PartyNarrowShellState extends ConsumerState<PartyNarrowShell>
    with SingleTickerProviderStateMixin {
  late final AnimationController _slide = AnimationController(vsync: this)
    ..addStatusListener(_onSlideStatus);
  late final PartyChannelDrawerController _drawer = ref.read(
    partyChannelDrawerProvider.notifier,
  );

  // Rebuilt only when the theme's curve changes, never per frame.
  Curve? _curve;
  late CurvedAnimation _curved;
  late Animation<Offset> _offset;

  // What the width alone gives, with hysteresis. Kept apart from the
  // player's hide flag, so clearing the flag inside the 720-759 px band
  // docks again instead of the flag's drawer being remembered as the width's.
  ChannelPanelMode _widthMode = ChannelPanelMode.docked;

  // What is shown: the width's mode, or a drawer when the player hid it.
  ChannelPanelMode _mode = ChannelPanelMode.docked;

  // The bottom bar's form, with hysteresis like [_widthMode].
  PartyUserAreaForm _userAreaForm = PartyUserAreaForm.full;

  // The player expanded the compact bar. For this call only: cleared when
  // voice ends or the window no longer folds the bar. Never saved.
  bool _expanded = false;

  // Wrap Expand and Show less, so focus follows the player's press from
  // one to the other instead of falling out of the window.
  final FocusNode _expandArea = FocusNode(
    debugLabel: 'PartyCompactUserAreaExpand',
    canRequestFocus: false,
    skipTraversal: true,
  );
  final FocusNode _showLessArea = FocusNode(
    debugLabel: 'PartyCompactUserAreaShowLess',
    canRequestFocus: false,
    skipTraversal: true,
  );

  // What the layout callback last built, and for which mode, docking offer
  // and bottom bar form; any rebuild of this State clears it.
  Widget? _built;
  ChannelPanelMode? _builtMode;
  bool? _builtOfferDocking;
  bool? _builtCompact;
  bool? _builtShowLess;
  bool _closeScheduled = false;

  // Wraps the drawer: takes focus away from it the moment it starts
  // closing, not when the slide-out ends.
  final FocusNode _drawerArea = FocusNode(
    debugLabel: 'PartyChannelDrawer',
    canRequestFocus: false,
    skipTraversal: true,
  );

  // What had focus when the drawer opened; it gets focus back on close.
  FocusNode? _returnFocus;

  @override
  void initState() {
    super.initState();
    if (ref.read(partyChannelDrawerProvider)) {
      _slide.value = 1;
    }
    ref.listenManual<bool>(partyChannelDrawerProvider, (
      bool? previous,
      bool open,
    ) {
      if (open) {
        _returnFocus = FocusManager.instance.primaryFocus;
        _slide.forward();
      } else {
        _restoreFocus();
        _slide.reverse();
      }
    });
  }

  /// Gives focus back as soon as the drawer starts closing, so keys typed
  /// right after Escape reach the composer and not the sliding drawer.
  void _restoreFocus() {
    final FocusNode? target = _returnFocus;
    _returnFocus = null;
    if (!_drawerArea.hasFocus) {
      return;
    }
    if (target != null && target.context != null && target.canRequestFocus) {
      target.requestFocus();
    } else {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  void _onSlideStatus(AnimationStatus status) {
    // The closed drawer leaves the tree once it has slid out.
    if (status == AnimationStatus.dismissed && mounted) {
      setState(() {});
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _slide.duration = context.motion.panel;
    final Curve curve = context.motion.emphasizedCurve;
    if (_curve != curve) {
      if (_curve != null) {
        _curved.dispose();
      }
      _curve = curve;
      _curved = CurvedAnimation(parent: _slide, curve: curve);
      _offset = Tween<Offset>(
        begin: const Offset(-1, 0),
        end: Offset.zero,
      ).animate(_curved);
      _built = null;
    }
  }

  @override
  void dispose() {
    _drawer.detachShell(this);
    _drawerArea.dispose();
    _expandArea.dispose();
    _showLessArea.dispose();
    if (_curve != null) {
      _curved.dispose();
    }
    _slide.dispose();
    super.dispose();
  }

  void _close() => _drawer.close();

  void _expand() =>
      _setExpanded(expanded: true, from: _expandArea, to: _showLessArea);

  void _collapse() =>
      _setExpanded(expanded: false, from: _showLessArea, to: _expandArea);

  /// Switches the bar's form and, when the pressed button had keyboard
  /// focus, hands focus to its counterpart once that is built.
  void _setExpanded({
    required bool expanded,
    required FocusNode from,
    required FocusNode to,
  }) {
    final bool hadFocus = from.hasFocus;
    setState(() => _expanded = expanded);
    if (!hadFocus) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      for (final FocusNode node in to.descendants) {
        if (node.canRequestFocus && !node.skipTraversal) {
          node.requestFocus();
          return;
        }
      }
    });
  }

  void _scheduleClose() {
    if (_closeScheduled) {
      return;
    }
    _closeScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _closeScheduled = false;
      if (mounted && _mode == ChannelPanelMode.docked) {
        _close();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool folds = partyChannelPanelFoldsOn(
      widget.platform ?? defaultTargetPlatform,
    );
    final bool hidden =
        folds && ref.watch(partySettingProvider(kPartyChannelPanelHidden));
    final bool open = ref.watch(partyChannelDrawerProvider);
    final bool compactEnabled =
        folds && ref.watch(partySettingProvider(kPartyCompactUserArea));
    final bool inVoice = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.isInVoice),
    );
    if (!inVoice) {
      _expanded = false;
    }
    final double textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
    _built = null;

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (folds) {
          _widthMode = resolveChannelPanelMode(
            width: constraints.maxWidth,
            manuallyHidden: false,
            previous: _widthMode,
          );
        }
        // Only the flag folds the list: the drawer offers docking, and the
        // shortcut docks it again.
        final bool foldedOnlyByPlayer =
            hidden && _widthMode == ChannelPanelMode.docked;
        final ChannelPanelMode mode = hidden
            ? ChannelPanelMode.drawer
            : _widthMode;
        _mode = mode;
        // Phones and tablets have no shell for the shortcut to act on.
        _drawer.reportShellMode(
          folds && !widget.collapsed ? mode : null,
          owner: this,
          foldedOnlyByPlayer: foldedOnlyByPlayer,
        );
        if (open && mode == ChannelPanelMode.docked) {
          _scheduleClose();
        }
        _userAreaForm = resolvePartyUserAreaForm(
          shellHeight: constraints.maxHeight,
          textScale: textScale,
          enabled: compactEnabled,
          drawer: mode == ChannelPanelMode.drawer && !widget.collapsed,
          inVoice: inVoice,
          previous: _userAreaForm,
        );
        final bool foldable = _userAreaForm == PartyUserAreaForm.compact;
        if (!foldable) {
          _expanded = false;
        }
        final bool compact = foldable && !_expanded;
        final bool showLess = foldable && _expanded;
        if (_built == null ||
            _builtMode != mode ||
            _builtOfferDocking != foldedOnlyByPlayer ||
            _builtCompact != compact ||
            _builtShowLess != showLess) {
          _builtMode = mode;
          _builtOfferDocking = foldedOnlyByPlayer;
          _builtCompact = compact;
          _builtShowLess = showLess;
          _built = _buildFor(
            mode,
            open: open,
            offerDocking: foldedOnlyByPlayer,
            compact: compact,
            showLess: showLess,
          );
        }
        return _built!;
      },
    );
  }

  Widget _buildFor(
    ChannelPanelMode mode, {
    required bool open,
    required bool offerDocking,
    required bool compact,
    required bool showLess,
  }) {
    final bool drawer = mode == ChannelPanelMode.drawer && !widget.collapsed;
    final Widget layout = ResizableShellSidebarLayout(
      collapsed: widget.collapsed || drawer,
      leftPanel: drawer
          ? const SizedBox.shrink()
          : Column(
              children: <Widget>[
                Expanded(child: widget.navigation),
                widget.userArea,
              ],
            ),
      rightChild: widget.content,
    );
    // The same Column > Expanded > Stack > ExcludeSemantics > layout path in
    // both modes, so the content's state survives a change of mode.
    return Column(
      children: <Widget>[
        Expanded(
          child: Stack(
            fit: StackFit.expand,
            children: <Widget>[
              // The open drawer is modal for screen readers too: the chat
              // under its scrim leaves the semantics tree, and comes back
              // the moment the drawer starts closing. Wrapped in both modes
              // so the content keeps its place in the tree.
              ExcludeSemantics(excluding: drawer && open, child: layout),
              if (drawer && (open || !_slide.isDismissed))
                _ChannelDrawer(
                  focusArea: _drawerArea,
                  fade: _curved,
                  offset: _offset,
                  open: open,
                  offerDocking: offerDocking,
                  onClose: _close,
                  navigation: widget.navigation,
                ),
            ],
          ),
        ),
        if (drawer)
          _PinnedVoiceBar(
            userArea: compact
                ? PartyCompactUserArea(
                    onExpand: _expand,
                    expandFocusNode: _expandArea,
                  )
                : widget.userArea,
            compact: compact,
            showLess: showLess
                ? Focus(
                    focusNode: _showLessArea,
                    child: _ShowLessButton(onPressed: _collapse),
                  )
                : null,
          ),
      ],
    );
  }
}

/// The bottom row in drawer mode: the channels button, then the user area
/// with its voice status and controls (or the compact row in a short
/// window, [compact]). [showLess], when given, sits above the channels
/// button while the player has expanded the compact row.
class _PinnedVoiceBar extends StatelessWidget {
  const _PinnedVoiceBar({
    required this.userArea,
    this.compact = false,
    this.showLess,
  });

  final Widget userArea;
  final bool compact;
  final Widget? showLess;

  /// Centres the 32 px button on the user area's 58 px row, which sits
  /// above the box's bottom inset.
  static const double _buttonBottom =
      kUserAreaDesktopBoxInset +
      1 +
      (kUserAreaDesktopBoxHeight - kUserPanelControlSize) / 2;

  /// Centres the button on the compact row instead, whose height follows
  /// the text scale.
  static double _compactButtonBottom(double textScale) =>
      kUserAreaDesktopBoxInset +
      1 +
      (partyCompactUserAreaRowHeight(textScale) - kUserPanelControlSize) / 2;

  @override
  Widget build(BuildContext context) {
    final Widget? showLess = this.showLess;
    final Widget button;
    if (compact) {
      button = Padding(
        padding: EdgeInsetsDirectional.only(
          start: kUserAreaDesktopBoxInset,
          bottom: _compactButtonBottom(
            MediaQuery.textScalerOf(context).scale(14) / 14,
          ),
        ),
        child: const PartyChannelPanelButton(),
      );
    } else if (showLess != null) {
      button = Padding(
        padding: const EdgeInsetsDirectional.only(
          start: kUserAreaDesktopBoxInset,
          bottom: _buttonBottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            showLess,
            SizedBox(height: context.layout.s1),
            const PartyChannelPanelButton(),
          ],
        ),
      );
    } else {
      button = const Padding(
        padding: EdgeInsetsDirectional.only(
          start: kUserAreaDesktopBoxInset,
          bottom: _buttonBottom,
        ),
        child: PartyChannelPanelButton(),
      );
    }
    return ColoredBox(
      color: context.colors.backgroundSecondary,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          button,
          Expanded(child: userArea),
        ],
      ),
    );
  }
}

/// Folds the expanded voice panel back into the compact row.
class _ShowLessButton extends StatelessWidget {
  const _ShowLessButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return UserPanelControlButton(
      icon: const PhosphorIcon(PhosphorIconsBold.caretDown),
      tooltip: FluxerLocalizations.of(
        context,
      ).partyCompactUserAreaCollapseTooltip,
      onPressed: onPressed,
    );
  }
}

class _ChannelDrawer extends StatelessWidget {
  const _ChannelDrawer({
    required this.focusArea,
    required this.fade,
    required this.offset,
    required this.open,
    required this.offerDocking,
    required this.onClose,
    required this.navigation,
  });

  final FocusNode focusArea;
  final Animation<double> fade;
  final Animation<Offset> offset;
  final bool open;
  final bool offerDocking;
  final VoidCallback onClose;
  final Widget navigation;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    // While it slides out, the drawer takes no clicks and no focus: the
    // chat beneath answers at once.
    return IgnorePointer(
      ignoring: !open,
      child: Focus(
        focusNode: focusArea,
        canRequestFocus: false,
        skipTraversal: true,
        descendantsAreFocusable: open,
        descendantsAreTraversable: open,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            FadeTransition(
              opacity: fade,
              child: Semantics(
                label: l10n.partyChannelPanelHideTooltip,
                button: true,
                onTap: open ? onClose : null,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: open ? onClose : null,
                  child: ColoredBox(color: colors.modalScrim),
                ),
              ),
            ),
            SlideTransition(
              position: offset,
              textDirection: Directionality.of(context),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: FractionallySizedBox(
                  widthFactor: kPartyChannelDrawerWidthFactor,
                  heightFactor: 1,
                  alignment: AlignmentDirectional.centerStart,
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: SizedBox(
                      width: kPartyChannelDrawerMaxWidth,
                      child: FluxerLayer(
                        active: open,
                        trapFocus: true,
                        onClose: onClose,
                        child: Semantics(
                          scopesRoute: true,
                          namesRoute: true,
                          explicitChildNodes: true,
                          label: l10n.partyChannelPanelDrawerLabel,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: colors.channelSidebarBackground,
                              border: BorderDirectional(
                                end: BorderSide(
                                  color: colors.backgroundModifierAccent,
                                ),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: <Widget>[
                                if (offerDocking)
                                  Padding(
                                    padding: EdgeInsets.all(layout.s2),
                                    child: _ShowPermanentlyButton(
                                      label:
                                          l10n.partyChannelPanelShowPermanently,
                                    ),
                                  ),
                                Expanded(child: navigation),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShowPermanentlyButton extends ConsumerWidget {
  const _ShowPermanentlyButton({required this.label});

  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FluxerButton.secondary(
      label: label,
      size: FluxerButtonSize.compact,
      onPressed: () =>
          ref.read(partyChannelDrawerProvider.notifier).showPermanently(),
    );
  }
}

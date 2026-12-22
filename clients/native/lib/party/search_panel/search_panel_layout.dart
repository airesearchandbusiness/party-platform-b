import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/domain/text_scale.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_icon_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_search_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/search/channel_search_results_panel.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_header_search_provider.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_control_bar.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/search_panel/search_panel_sync.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// The least width the chat keeps beside the search results, just above what
/// the message box needs for its buttons. With less, the results cover the
/// chat instead of squeezing it into a sliver.
const double kPartySearchPanelMinChatWidth = 260;

/// The least height at which results covering a call also show the call
/// controls. In a lower page the results need the room, and Close search
/// leads back to the controls.
const double kPartySearchPanelCallControlsMinHeight = 300;

/// Key of the Close search button on results that cover the chat.
const Key kPartySearchPanelCloseKey = ValueKey<String>(
  'party-search-panel-close',
);

/// Whether the search results cover the chat when both share [width].
bool partySearchPanelCoversChat(double width) =>
    width < kChannelSearchResultsPanelWidth + kPartySearchPanelMinChatWidth;

/// Builds the search results, told whether they cover the chat, and with the
/// close button to put in their title row, if any.
typedef PartySearchPanelBuilder =
    Widget Function({required bool coversChat, required Widget? closeButton});

/// Takes the keyboard and the screen reader off [child] while search results
/// cover it. It stays mounted.
class PartySearchCovered extends StatelessWidget {
  const PartySearchCovered({
    required this.covered,
    required this.child,
    super.key,
  });

  final bool covered;
  final Widget child;

  /// Whether search results cover [context].
  static bool isCovered(BuildContext context) {
    bool covered = false;
    context.visitAncestorElements((Element element) {
      final Widget widget = element.widget;
      covered = widget is PartySearchCovered && widget.covered;
      return !covered;
    });
    return covered;
  }

  @override
  Widget build(BuildContext context) => ExcludeFocus(
    excluding: covered,
    child: ExcludeSemantics(excluding: covered, child: child),
  );
}

/// Lays out [chat] and the search results: side by side as upstream does
/// where both fit, else the results over the chat, across its whole width.
///
/// Covering results always have a Close search button, and Escape closes
/// them. Where [chat] is a call page its header, with the search field, is
/// covered too ([callChannel]); the results then bring their own search
/// field and the call controls.
///
/// Chat and results keep their place in the tree, so opening or closing the
/// results and resizing the window never remounts the chat (its draft and
/// scroll position stay, video keeps playing) or the open results.
class PartySearchPanelLayout extends ConsumerStatefulWidget {
  const PartySearchPanelLayout({
    required this.chat,
    required this.searchPanelBuilder,
    this.callChannel,
    super.key,
  });

  final Widget chat;

  /// Builds the results; null while no search is open.
  final PartySearchPanelBuilder? searchPanelBuilder;

  /// The voice channel whose call page [chat] is, header included; null when
  /// the channel header sits outside [chat].
  final ({String channelId, String? guildId})? callChannel;

  /// Whether [event] is an Escape that covering results holding the focus
  /// close themselves on, so that no app shortcut runs on it as well.
  static bool claimsKeyEvent(KeyEvent event) =>
      event.logicalKey == LogicalKeyboardKey.escape &&
      (FocusManager.instance.primaryFocus?.context
              ?.findAncestorStateOfType<_PartySearchPanelLayoutState>()
              ?._claimsEscape ??
          false);

  @override
  ConsumerState<PartySearchPanelLayout> createState() =>
      _PartySearchPanelLayoutState();
}

class _PartySearchPanelLayoutState
    extends ConsumerState<PartySearchPanelLayout> {
  final FocusScopeNode _panelFocus = FocusScopeNode(
    debugLabel: 'party-search-panel',
    // Tab goes on past the results, as without this scope.
    traversalEdgeBehavior: TraversalEdgeBehavior.parentScope,
  );
  bool _covers = false;
  bool _coversCall = false;

  /// What had the keyboard before the results covered it.
  FocusNode? _focusBefore;

  bool get _claimsEscape => _covers && _panelFocus.hasFocus;

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addListener(_keepFocusInCover);
  }

  /// A click anywhere outside the header's search field takes the keyboard off
  /// it and leaves it with the page around the results, where Escape would no
  /// longer close them. Covering results take it then.
  void _keepFocusInCover() {
    if (_covers && _focusFellToPage()) {
      _afterFocusSettles(() {
        if (_covers && _focusFellToPage()) {
          _panelFocus.requestFocus();
        }
      });
    }
  }

  /// Whether no control has the focus, only a scope around the results. Not
  /// the root scope: it has the focus while the window is inactive, and
  /// Flutter then gives it back by itself.
  bool _focusFellToPage() {
    final FocusNode? primary = FocusManager.instance.primaryFocus;
    return primary is FocusScopeNode &&
        primary != FocusManager.instance.rootScope &&
        _panelFocus.ancestors.contains(primary);
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_keepFocusInCover);
    _panelFocus.dispose();
    super.dispose();
  }

  void _close() {
    ref.read(channelHeaderSearchProvider.notifier).closeSearch();
    ref.read(partySearchSyncProvider.notifier).announce();
  }

  /// Notes, during layout, whether the results cover the chat, and moves the
  /// keyboard focus and the header's search along after the frame.
  void _noteCovers({required bool covers, required bool coversCall}) {
    final bool coveredBefore = _covers;
    final bool coveredCallBefore = _coversCall;
    _covers = covers;
    _coversCall = coversCall;
    if (covers && !coveredBefore) {
      _focusBefore = FocusManager.instance.primaryFocus;
      _afterFocusSettles(() {
        // A search field has it already, unless the search was opened by
        // the shortcut with the field in the header left alone.
        if (_covers && _focusIsNowhere()) {
          _panelFocus.requestFocus();
        }
      });
    }
    if (coveredCallBefore && !coversCall) {
      // The header is back, but does not know what was typed or that the
      // search is over.
      final bool searchOpen = widget.searchPanelBuilder != null;
      final bool wasSearching = _panelFocus.hasFocus;
      SchedulerBinding.instance.addPostFrameCallback((Duration _) {
        if (!mounted) {
          return;
        }
        ref.read(partySearchSyncProvider.notifier).announce();
        if (searchOpen && wasSearching) {
          _focusHeaderField();
        }
      });
    }
    if (coveredBefore && !covers) {
      final FocusNode? before = _focusBefore;
      _focusBefore = null;
      _afterFocusSettles(() {
        if (!_covers &&
            _focusIsNowhere() &&
            before != null &&
            before.context != null &&
            before.canRequestFocus) {
          before.requestFocus();
        }
      });
    }
  }

  bool _focusIsNowhere() {
    final FocusNode? primary = FocusManager.instance.primaryFocus;
    return primary == null || primary is FocusScopeNode;
  }

  /// Runs [action] once the focus requests of this frame's own callbacks
  /// (a search field, the header's Search button) are done.
  void _afterFocusSettles(VoidCallback action) {
    SchedulerBinding.instance
      ..addPostFrameCallback((Duration _) {
        SchedulerBinding.instance
          ..addPostFrameCallback((Duration _) {
            if (mounted) {
              action();
            }
          })
          ..ensureVisualUpdate();
      })
      ..ensureVisualUpdate();
  }

  void _focusHeaderField() {
    bool inField = false;
    void visit(Element element) {
      final Widget current = element.widget;
      if (inField && current is EditableText) {
        current.focusNode.requestFocus();
        return;
      }
      final bool outer = inField;
      inField = inField || current is ChannelHeaderSearchField;
      element.visitChildElements(visit);
      inField = outer;
    }

    context.visitChildElements(visit);
  }

  @override
  Widget build(BuildContext context) {
    // A reminder, a notification or a mention key can jump to a message in
    // the channel that is already open: covering results would hide it.
    ref.listen<Map<String, String>>(
      channelJumpTargetLedgerProvider.select(
        (ChannelJumpTargetConsumption ledger) => ledger.latestIntentByChannel,
      ),
      (Map<String, String>? _, Map<String, String> _) {
        if (_covers) {
          _close();
        }
      },
    );
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final PartySearchPanelBuilder? buildPanel = widget.searchPanelBuilder;
        final bool covers =
            buildPanel != null &&
            partySearchPanelCoversChat(constraints.maxWidth);
        final bool coversCall = covers && widget.callChannel != null;
        _noteCovers(covers: covers, coversCall: coversCall);
        return Stack(
          fit: StackFit.expand,
          children: <Widget>[
            PositionedDirectional(
              start: 0,
              top: 0,
              bottom: 0,
              end: buildPanel == null || covers
                  ? 0
                  : kChannelSearchResultsPanelWidth,
              // A covered chat takes no keys and is not read out.
              child: PartySearchCovered(covered: covers, child: widget.chat),
            ),
            if (buildPanel != null)
              PositionedDirectional(
                top: 0,
                bottom: 0,
                end: 0,
                width: covers
                    ? constraints.maxWidth
                    : kChannelSearchResultsPanelWidth,
                child: _buildPanel(
                  context,
                  buildPanel,
                  covers: covers,
                  showsCallControls:
                      constraints.maxHeight >=
                      kPartySearchPanelCallControlsMinHeight,
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildPanel(
    BuildContext context,
    PartySearchPanelBuilder buildPanel, {
    required bool covers,
    required bool showsCallControls,
  }) {
    final ({String channelId, String? guildId})? call = covers
        ? widget.callChannel
        : null;
    final Widget? closeButton = covers
        ? ChannelHeaderIconButton(
            key: kPartySearchPanelCloseKey,
            icon: PhosphorIconsBold.x,
            label: FluxerLocalizations.of(context).partyHeaderCloseSearch,
            onPressed: _close,
          )
        : null;
    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        if (covers) const SingleActivator(LogicalKeyboardKey.escape): _close,
      },
      child: FocusScope(
        node: _panelFocus,
        child: ColoredBox(
          color: context.colors.backgroundSecondary,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              if (call != null)
                _CallSearchBar(
                  channelId: call.channelId,
                  guildId: call.guildId,
                  // One click closes, or mutes, with suggestions open too.
                  tapGroup: this,
                  closeButton: TapRegion(groupId: this, child: closeButton),
                ),
              Expanded(
                key: const ValueKey<String>('party-search-panel-results'),
                child: buildPanel(
                  coversChat: covers,
                  closeButton: call == null ? closeButton : null,
                ),
              ),
              if (call != null && showsCallControls)
                TapRegion(
                  groupId: this,
                  child: const Padding(
                    padding: EdgeInsets.fromLTRB(16, 8, 16, 12),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: VoiceDesktopControlBar(),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The search field of results that cover a call page, where the header with
/// the usual one is out of reach.
class _CallSearchBar extends ConsumerWidget {
  const _CallSearchBar({
    required this.channelId,
    required this.guildId,
    required this.tapGroup,
    required this.closeButton,
  });

  final String channelId;
  final String? guildId;
  final Object tapGroup;
  final Widget closeButton;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FluxerConstrainedUiTextScale(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: context.layout.headerHeight),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.layout.s4),
          child: Row(
            children: <Widget>[
              Expanded(
                child: ChannelHeaderSearchField(
                  channelId: channelId,
                  guildId: guildId,
                  width: double.infinity,
                  autofocus: true,
                  tapGroup: tapGroup,
                  // Carries on a search typed in the header.
                  initialText: ref
                      .read(channelHeaderSearchProvider)
                      .displayText,
                ),
              ),
              const SizedBox(width: 8),
              closeButton,
            ],
          ),
        ),
      ),
    );
  }
}

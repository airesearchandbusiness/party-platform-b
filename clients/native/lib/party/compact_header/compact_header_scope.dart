import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_icon_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_search_field.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_header_search_provider.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/compact_header/compact_header_fold.dart';
import 'package:fluxer_app/party/compact_header/compact_header_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/search_panel/search_panel_sync.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

/// Gap between toolbar buttons with the desktop pointer UI, as upstream's
/// `ChannelHeaderToolbar` spaces them.
const double kPartyHeaderGap = 8;

/// Width of one header icon button (`ChannelHeaderIconButton`).
const double kPartyHeaderButtonWidth = 32;

/// Key of the Search button that stands in for the search field in a
/// narrow header. Focus returns to it when the expanded search closes.
const Key kPartyHeaderSearchButtonKey = ValueKey<String>(
  'party-header-search-button',
);

/// Key of the More channel actions button.
const Key kPartyHeaderMoreButtonKey = ValueKey<String>(
  'party-header-more-button',
);

/// Key of the Close search button next to the expanded search field.
const Key kPartyHeaderCloseSearchKey = ValueKey<String>(
  'party-header-close-search',
);

/// One button that moved into the More menu, as the menu shows it.
@immutable
class PartyHeaderMenuEntry {
  const PartyHeaderMenuEntry({
    required this.slot,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.enabled = true,
    this.showIndicator = false,
    this.keybindAction,
  });

  final PartyHeaderActionId slot;
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final bool enabled;
  final bool showIndicator;
  final KeybindAction? keybindAction;

  bool _looksLike(PartyHeaderMenuEntry other) =>
      other.slot == slot &&
      other.label == label &&
      other.icon == icon &&
      other.enabled == enabled &&
      other.showIndicator == showIndicator &&
      other.keybindAction == keybindAction;
}

/// The buttons currently folded into the More menu.
///
/// Each folded button registers itself, keyed by its own State object: one
/// thread slot holds up to three buttons. Changes are batched and announced
/// once after the frame, never during a build.
class PartyHeaderMenuRegistry extends ChangeNotifier {
  final Map<Object, ({int order, PartyHeaderMenuEntry entry})> _entries =
      <Object, ({int order, PartyHeaderMenuEntry entry})>{};
  int _nextOrder = 0;
  bool _notifyScheduled = false;
  bool _disposed = false;

  /// Adds the entry of [owner], or replaces it keeping its place.
  void register(Object owner, PartyHeaderMenuEntry entry) {
    if (_disposed) {
      return;
    }
    final ({int order, PartyHeaderMenuEntry entry})? previous = _entries[owner];
    _entries[owner] = (order: previous?.order ?? _nextOrder++, entry: entry);
    // A new callback alone changes nothing the More button shows.
    if (previous == null || !previous.entry._looksLike(entry)) {
      _scheduleNotify();
    }
  }

  /// Removes the entry of [owner], if any.
  void unregister(Object owner) {
    if (_disposed) {
      return;
    }
    if (_entries.remove(owner) != null) {
      _scheduleNotify();
    }
  }

  /// The entries in toolbar order, then in the order they registered.
  List<PartyHeaderMenuEntry> get entriesInOrder {
    final List<({int order, PartyHeaderMenuEntry entry})> sorted =
        _entries.values.toList()..sort((
          ({int order, PartyHeaderMenuEntry entry}) a,
          ({int order, PartyHeaderMenuEntry entry}) b,
        ) {
          final int bySlot = a.entry.slot.index.compareTo(b.entry.slot.index);
          return bySlot != 0 ? bySlot : a.order.compareTo(b.order);
        });
    return <PartyHeaderMenuEntry>[
      for (final ({int order, PartyHeaderMenuEntry entry}) item in sorted)
        item.entry,
    ];
  }

  /// Whether any folded button shows its "something new" dot.
  bool get anyIndicator => _entries.values.any(
    (({int order, PartyHeaderMenuEntry entry}) item) =>
        item.entry.showIndicator,
  );

  /// How many entries are registered.
  int get length => _entries.length;

  /// Whether anything still listens; for tests that check clean-up.
  @visibleForTesting
  bool get debugHasListeners => hasListeners;

  void _scheduleNotify() {
    if (_notifyScheduled) {
      return;
    }
    _notifyScheduled = true;
    SchedulerBinding.instance
      ..addPostFrameCallback((Duration _) {
        _notifyScheduled = false;
        if (!_disposed) {
          notifyListeners();
        }
      })
      ..ensureVisualUpdate();
  }

  @override
  void dispose() {
    _disposed = true;
    _entries.clear();
    super.dispose();
  }
}

/// What the header row publishes to the toolbar inside it.
@immutable
class PartyHeaderBar {
  const PartyHeaderBar._(
    this._state, {
    required this.rowWidth,
    required this.leadingWidth,
    required this.searchFieldKey,
    required this.registry,
    required this.searchExpanded,
  });

  /// Width of the header row (inside the header's side padding).
  final double rowWidth;

  /// Width before the channel name and the toolbar that is not theirs: the
  /// back button and the 16 px gap before the toolbar.
  final double leadingWidth;

  /// Key of the search field, so it keeps its typed text when it moves
  /// between the toolbar and the expanded row.
  final GlobalKey searchFieldKey;

  /// The buttons folded into the More menu.
  final PartyHeaderMenuRegistry registry;

  /// Whether the search field is open across the whole row. The toolbar
  /// then shows a Search button in its place (hidden with the toolbar), so
  /// the live field can sit in the expanded row.
  final bool searchExpanded;

  final _PartyHeaderBarScopeState _state;

  /// Opens the search field across the whole header row.
  void expandSearch() => _state.expandSearch();

  /// Closes the expanded search field.
  void collapseSearch() => _state.collapseSearch();

  /// The slots the toolbar reported in its last build.
  List<PartyHeaderSlotSpec> get lastSlots => _state.lastSlots;

  /// Records the slots the toolbar laid out in its last build. Plain data:
  /// it never rebuilds the header.
  set lastSlots(List<PartyHeaderSlotSpec> slots) => _state.lastSlots = slots;
}

/// Wraps the row of the wide channel header. When the Fold header buttons
/// setting is on and the desktop pointer UI is in use, it tells the toolbar
/// how wide the row is so it can fold, and opens the search field across
/// the whole row when a narrow header is searched. Otherwise it returns
/// [child] untouched, and the header is upstream's.
class PartyHeaderBarScope extends ConsumerStatefulWidget {
  const PartyHeaderBarScope({
    required this.showBackButton,
    required this.searchTargetId,
    required this.guildId,
    required this.dm,
    required this.highContrast,
    required this.child,
    super.key,
  });

  final bool showBackButton;
  final String? searchTargetId;
  final String? guildId;
  final DmConversation? dm;
  final bool highContrast;
  final Widget child;

  /// The header row data, or null when the fold is off (or outside a
  /// header). Registers a dependency, so the caller rebuilds when the row
  /// width changes.
  static PartyHeaderBar? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_PartyHeaderBarData>()?.bar;

  /// The header row data without registering a dependency.
  static PartyHeaderBar? peekOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<_PartyHeaderBarData>()?.bar;

  /// The key the inline search field takes, or null when the fold is off.
  static GlobalKey? maybeSearchFieldKeyOf(BuildContext context) => context
      .getInheritedWidgetOfExactType<_PartyHeaderBarData>()
      ?.bar
      .searchFieldKey;

  @override
  ConsumerState<PartyHeaderBarScope> createState() =>
      _PartyHeaderBarScopeState();
}

class _PartyHeaderBarScopeState extends ConsumerState<PartyHeaderBarScope> {
  final GlobalKey _searchKey = GlobalKey(debugLabel: 'party-header-search');
  final PartyHeaderMenuRegistry _registry = PartyHeaderMenuRegistry();

  /// The slots the toolbar reported in its last build.
  List<PartyHeaderSlotSpec> lastSlots = const <PartyHeaderSlotSpec>[];

  bool _expanded = false;

  /// True from the moment this header shows a chat until its search state
  /// changes: a search the provider already holds for the chat is left over
  /// from an earlier visit, not one the player is in the middle of.
  bool _searchLeftOver = true;
  double _rowWidth = 0;
  double _leadingWidth = 0;
  double _textScale = 1;

  double get _inlineMinRowWidth => partyHeaderSearchInlineMinRowWidth(
    slots: lastSlots,
    leadingWidth: _leadingWidth,
    textScale: _textScale,
    gap: kPartyHeaderGap,
  );

  bool get _searchCollapsed => _rowWidth < _inlineMinRowWidth;

  @override
  void didUpdateWidget(PartyHeaderBarScope oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.searchTargetId != widget.searchTargetId) {
      _expanded = false;
      _searchLeftOver = true;
    }
  }

  /// Ends a search left over from an earlier visit to this chat, after the
  /// frame. The inline field resets the search when the chat changes, but a
  /// folded header has no field mounted to do it; opening one now would show
  /// it empty and take the keyboard from the message box.
  void _scheduleEndLeftoverSearch() {
    SchedulerBinding.instance.addPostFrameCallback((Duration _) {
      if (mounted &&
          _searchLeftOver &&
          _searchInUse(ref.read(channelHeaderSearchProvider))) {
        ref.read(channelHeaderSearchProvider.notifier).closeSearch();
      }
    });
  }

  @override
  void dispose() {
    _registry.dispose();
    super.dispose();
  }

  void expandSearch() {
    if (!mounted || widget.searchTargetId == null || _expanded) {
      return;
    }
    setState(() => _expanded = true);
  }

  void collapseSearch() {
    if (!mounted) {
      return;
    }
    final ChannelHeaderSearchState search = ref.read(
      channelHeaderSearchProvider,
    );
    if (search.isActive || search.displayText.isNotEmpty) {
      ref.read(channelHeaderSearchProvider.notifier)
        ..updateDisplayText('')
        ..closeSearch();
    }
    _collapseAndRefocus();
  }

  void _collapseAndRefocus() {
    if (!_expanded) {
      return;
    }
    setState(() => _expanded = false);
    SchedulerBinding.instance.addPostFrameCallback((Duration _) {
      if (!mounted) {
        return;
      }
      // When search itself sits in the More menu its button cannot take
      // focus, so focus goes to More, where the player opened it from.
      if (!partyHeaderFocusKeyed(context, kPartyHeaderSearchButtonKey)) {
        partyHeaderFocusKeyed(context, kPartyHeaderMoreButtonKey);
      }
    });
  }

  bool _searchInUse(ChannelHeaderSearchState search) {
    final String? target = widget.searchTargetId;
    if (target == null) {
      return false;
    }
    final bool forTarget = search.channelId == target;
    return (forTarget && (search.isActive || search.displayText.isNotEmpty)) ||
        _fieldHasFocus();
  }

  bool _fieldHasFocus() {
    final BuildContext? field = _searchKey.currentContext;
    final BuildContext? focused = FocusManager.instance.primaryFocus?.context;
    if (field == null || focused == null) {
      return false;
    }
    if (identical(field, focused)) {
      return true;
    }
    // This runs during layout, and the focused widget may be leaving the tree
    // in this very frame, as when search results close. Then it is not in the
    // field, and debug builds do not allow looking at its ancestors.
    bool leaving = false;
    assert(() {
      leaving = focused is Element && !focused.debugIsActive;
      return true;
    }(), 'Always true.');
    if (leaving) {
      return false;
    }
    bool inside = false;
    focused.visitAncestorElements((Element element) {
      inside = identical(element, field);
      return !inside;
    });
    return inside;
  }

  void _onExpandedFocusChange(bool focused) {
    if (focused) {
      return;
    }
    // Decide after the frame: focus may only be passing through, for
    // example into the search scope menu, which is a route above this one.
    SchedulerBinding.instance.addPostFrameCallback((Duration _) {
      if (!mounted || !_expanded || _fieldHasFocus()) {
        return;
      }
      final ChannelHeaderSearchState search = ref.read(
        channelHeaderSearchProvider,
      );
      if (search.isActive || search.displayText.isNotEmpty) {
        return;
      }
      final FocusNode? primary = FocusManager.instance.primaryFocus;
      final BuildContext? primaryContext = primary?.context;
      if (primaryContext != null &&
          ModalRoute.of(primaryContext) != ModalRoute.of(context)) {
        return;
      }
      if (primary == null || primary is FocusScopeNode) {
        // The field let go of focus without handing it on: Escape.
        _collapseAndRefocus();
        return;
      }
      setState(() => _expanded = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool enabled =
        ref.watch(partySettingProvider(kPartyCompactHeader)) &&
        usesDesktopPointerUi(context);
    if (!enabled) {
      _expanded = false;
      return widget.child;
    }
    ref.listen<ChannelHeaderSearchState>(channelHeaderSearchProvider, (
      ChannelHeaderSearchState? previous,
      ChannelHeaderSearchState next,
    ) {
      _searchLeftOver = false;
      final bool activated = next.isActive && !(previous?.isActive ?? false);
      if (activated &&
          next.channelId == widget.searchTargetId &&
          _searchCollapsed) {
        expandSearch();
      }
    });
    // Close search on results that cover the chat closes this field too.
    ref.listen<int>(partySearchSyncProvider, (_, _) {
      if (!ref.read(channelHeaderSearchProvider).isActive) {
        _collapseAndRefocus();
      }
    });
    _textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        _rowWidth = constraints.maxWidth;
        _leadingWidth = (widget.showBackButton ? 32 : 0) + 16;
        final String? target = widget.searchTargetId;
        if (target == null) {
          _expanded = false;
        } else if (!_expanded &&
            _searchCollapsed &&
            _searchInUse(ref.read(channelHeaderSearchProvider))) {
          if (_searchLeftOver && !_fieldHasFocus()) {
            _scheduleEndLeftoverSearch();
          } else {
            // The window got narrower mid-search: the live field moves out
            // of the toolbar into the full row, with its text, in this
            // build.
            _expanded = true;
          }
        } else if (_expanded && !_searchCollapsed) {
          // Wide enough again: the field moves back into the toolbar.
          _expanded = false;
        }
        final PartyHeaderBar bar = PartyHeaderBar._(
          this,
          rowWidth: _rowWidth,
          leadingWidth: _leadingWidth,
          searchFieldKey: _searchKey,
          registry: _registry,
          searchExpanded: _expanded,
        );
        final bool expanded = _expanded && target != null;
        // The header row stays mounted (hidden) under the expanded search,
        // so its buttons keep their state and nothing reloads on close.
        return _PartyHeaderBarData(
          bar: bar,
          child: Stack(
            fit: StackFit.passthrough,
            children: <Widget>[
              KeyedSubtree(
                key: const ValueKey<String>('party-header-row'),
                child: Offstage(
                  offstage: expanded,
                  child: ExcludeFocus(
                    excluding: expanded,
                    child: TickerMode(enabled: !expanded, child: widget.child),
                  ),
                ),
              ),
              if (expanded) _buildExpanded(context, target),
            ],
          ),
        );
      },
    );
  }

  Widget _buildExpanded(BuildContext context, String target) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Focus(
      key: const ValueKey<String>('party-header-expanded-search'),
      skipTraversal: true,
      canRequestFocus: false,
      onFocusChange: _onExpandedFocusChange,
      child: Row(
        children: <Widget>[
          Expanded(
            child: ChannelHeaderSearchField(
              key: _searchKey,
              channelId: target,
              guildId: widget.guildId,
              dm: widget.dm,
              highContrast: widget.highContrast,
              width: double.infinity,
              autofocus: true,
            ),
          ),
          const SizedBox(width: kPartyHeaderGap),
          ChannelHeaderIconButton(
            key: kPartyHeaderCloseSearchKey,
            icon: PhosphorIconsBold.x,
            label: l10n.partyHeaderCloseSearch,
            onPressed: collapseSearch,
          ),
        ],
      ),
    );
  }
}

class _PartyHeaderBarData extends InheritedWidget {
  const _PartyHeaderBarData({required this.bar, required super.child});

  final PartyHeaderBar bar;

  @override
  bool updateShouldNotify(_PartyHeaderBarData oldWidget) =>
      oldWidget.bar.rowWidth != bar.rowWidth ||
      oldWidget.bar.leadingWidth != bar.leadingWidth ||
      oldWidget.bar.searchExpanded != bar.searchExpanded ||
      !identical(oldWidget.bar._state, bar._state);
}

/// Tells the header buttons inside a toolbar slot which slot they are in
/// and whether it is folded into the More menu.
class PartyHeaderSlotScope extends InheritedWidget {
  const PartyHeaderSlotScope({
    required this.id,
    required this.folded,
    required super.child,
    super.key,
  });

  final PartyHeaderActionId id;
  final bool folded;

  static PartyHeaderSlotScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<PartyHeaderSlotScope>();

  @override
  bool updateShouldNotify(PartyHeaderSlotScope oldWidget) =>
      oldWidget.id != id || oldWidget.folded != folded;
}

/// Moves keyboard focus to the first focusable node inside the widget keyed
/// [key] under [root]. Unlike `partyNarrowVoiceFocusKeyed` it skips focus
/// nodes that cannot take focus, such as the one a tooltip puts around a
/// header button. Returns whether it found a node to focus.
bool partyHeaderFocusKeyed(BuildContext root, Key key) {
  Element? keyed;
  void findKeyed(Element element) {
    if (keyed != null) {
      return;
    }
    if (element.widget.key == key) {
      keyed = element;
      return;
    }
    element.visitChildElements(findKeyed);
  }

  root.visitChildElements(findKeyed);
  final Element? target = keyed;
  if (target == null) {
    return false;
  }
  FocusNode? node;
  void findFocus(Element element) {
    if (node != null) {
      return;
    }
    final Widget widget = element.widget;
    if (widget is Focus) {
      element.visitChildElements((Element child) {
        final FocusNode? candidate = Focus.maybeOf(
          child,
          createDependency: false,
        );
        if (node == null &&
            candidate != null &&
            candidate.canRequestFocus &&
            !candidate.skipTraversal) {
          node = candidate;
        }
      });
      if (node != null) {
        return;
      }
    }
    element.visitChildElements(findFocus);
  }

  findFocus(target);
  final FocusNode? found = node;
  if (found == null) {
    return false;
  }
  found.requestFocus();
  return true;
}

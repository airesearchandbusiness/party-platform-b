import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/updater/oxygen_update_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_icon_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_search_field.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/utils/keybind_menu_shortcut.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_content_agreements_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/threads/presentation/thread_header_buttons.dart';
import 'package:fluxer_app/features/threads/providers/thread_ui_providers.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/compact_header/compact_header_fold.dart';
import 'package:fluxer_app/party/compact_header/compact_header_scope.dart';
import 'package:fluxer_app/party/compact_header/compact_header_search.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Marks one child of the channel header toolbar with the action it holds,
/// so the fold can tell the slots apart. Renders [child] unchanged.
class PartyHeaderSlot extends StatelessWidget {
  const PartyHeaderSlot({required this.id, required this.child, super.key});

  final PartyHeaderActionId id;
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}

/// Wraps upstream's DM call buttons (voice, then video) in their slots.
List<Widget> partyWrapCallSlots(List<Widget> buttons) {
  const List<PartyHeaderActionId> ids = <PartyHeaderActionId>[
    PartyHeaderActionId.dmVoiceCall,
    PartyHeaderActionId.dmVideoCall,
  ];
  return <Widget>[
    for (int i = 0; i < buttons.length; i++)
      if (i < ids.length)
        PartyHeaderSlot(id: ids[i], child: buttons[i])
      else
        buttons[i],
  ];
}

/// Width of the update slot, mirroring `OxygenUpdateHeaderButton`: a 32 px
/// button in a wide layout while an update is known, otherwise nothing.
double partyUpdateSlotWidth(BuildContext context, WidgetRef ref) {
  if (!isWideLayout(context)) {
    return 0;
  }
  return ref.watch(oxygenUpdateProvider) == OxygenUpdateStatus.none
      ? 0
      : kPartyHeaderButtonWidth;
}

/// How many icons `ThreadHeaderToolbarButtons` shows for [channel].
int partyThreadSlotIconCount(WidgetRef ref, Channel? channel) {
  if (channel == null ||
      !showsThreadHeaderActions(channel) ||
      watchMatureContentGateUp(ref, channel.id)) {
    return 0;
  }
  if (!channel.isThread) {
    return 1;
  }
  final bool isMember =
      ref.watch(threadMembershipProvider(channel.id)).value != null;
  return (channel.parentId != null ? 1 : 0) + (isMember ? 1 : 0) + 1;
}

double _slotWidth(
  BuildContext context,
  WidgetRef ref,
  PartyHeaderActionId id, {
  required Channel? channel,
  required double spacing,
}) {
  switch (id) {
    case PartyHeaderActionId.search:
      return kChannelHeaderSearchFieldWidth;
    case PartyHeaderActionId.update:
      return partyUpdateSlotWidth(context, ref);
    case PartyHeaderActionId.threads:
      final int count = partyThreadSlotIconCount(ref, channel);
      return count == 0
          ? 0
          : count * kPartyHeaderButtonWidth + (count - 1) * spacing;
    case PartyHeaderActionId.notifications:
    case PartyHeaderActionId.dmVoiceCall:
    case PartyHeaderActionId.dmVideoCall:
    case PartyHeaderActionId.follow:
    case PartyHeaderActionId.pins:
    case PartyHeaderActionId.addFriends:
    case PartyHeaderActionId.createGroupDm:
    case PartyHeaderActionId.favorite:
    case PartyHeaderActionId.members:
    case PartyHeaderActionId.inbox:
      return kPartyHeaderButtonWidth;
  }
}

/// The final row of the channel header toolbar. Without a header scope (the
/// setting off, or no desktop pointer UI) it is exactly upstream's row.
/// With one, when the header is too narrow, the search field becomes a
/// button and the least used buttons move into a More menu at the end.
Widget partyHeaderToolbarRow(
  BuildContext context,
  WidgetRef ref, {
  required Channel? channel,
  required double spacing,
  required List<Widget> children,
}) {
  final PartyHeaderBar? bar = PartyHeaderBarScope.maybeOf(context);
  if (bar == null || !children.every((Widget c) => c is PartyHeaderSlot)) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: spacing,
      children: children,
    );
  }
  final List<PartyHeaderSlot> slots = children.cast<PartyHeaderSlot>();
  final List<PartyHeaderSlotSpec> specs = <PartyHeaderSlotSpec>[
    for (final PartyHeaderSlot slot in slots)
      PartyHeaderSlotSpec(
        id: slot.id,
        width: _slotWidth(
          context,
          ref,
          slot.id,
          channel: channel,
          spacing: spacing,
        ),
        foldable: slot.id != PartyHeaderActionId.update,
      ),
  ];
  bar.lastSlots = specs;
  final double textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
  final PartyHeaderFold fold = partyHeaderFold(
    slots: specs,
    rowWidth: bar.rowWidth,
    leadingWidth: bar.leadingWidth,
    textScale: textScale,
    gap: spacing,
    buttonWidth: kPartyHeaderButtonWidth,
  );

  // While the search is open across the row, the live field is there; the
  // hidden toolbar keeps a Search button in its slot.
  final bool searchAsButton = fold.searchCollapsed || bar.searchExpanded;

  Widget inline(PartyHeaderSlot slot) => PartyHeaderSlotScope(
    key: ValueKey<PartyHeaderActionId>(slot.id),
    id: slot.id,
    folded: false,
    child: searchAsButton && slot.id == PartyHeaderActionId.search
        ? const PartyCollapsedHeaderSearch()
        : slot,
  );

  if (!fold.active) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: spacing,
      children: <Widget>[
        for (final PartyHeaderSlot slot in slots) inline(slot),
      ],
    );
  }

  final List<PartyHeaderSlot> folded = <PartyHeaderSlot>[
    for (final PartyHeaderSlot slot in slots)
      if (fold.folded.contains(slot.id)) slot,
  ];
  return Row(
    mainAxisSize: MainAxisSize.min,
    spacing: spacing,
    children: <Widget>[
      for (final PartyHeaderSlot slot in slots)
        if (!fold.folded.contains(slot.id)) inline(slot),
      if (folded.isNotEmpty)
        Stack(
          key: const ValueKey<String>('party-header-more-cell'),
          clipBehavior: Clip.none,
          children: <Widget>[
            // Folded buttons stay mounted and painted at the More button's
            // place, so the popouts they open (pins, notifications, inbox,
            // thread browser) keep their anchors. They take no pointer
            // events, no semantics and no focus; the menu stands for them.
            for (final PartyHeaderSlot slot in folded)
              Positioned.fill(
                key: ValueKey<PartyHeaderActionId>(slot.id),
                child: OverflowBox(
                  alignment: AlignmentDirectional.centerEnd,
                  minWidth: 0,
                  maxWidth: double.infinity,
                  child: IgnorePointer(
                    child: ExcludeSemantics(
                      child: PartyHeaderSlotScope(
                        id: slot.id,
                        folded: true,
                        child:
                            searchAsButton &&
                                slot.id == PartyHeaderActionId.search
                            ? const PartyCollapsedHeaderSearch()
                            : slot,
                      ),
                    ),
                  ),
                ),
              ),
            PartyHeaderMoreButton(registry: bar.registry),
          ],
        ),
    ],
  );
}

/// The More channel actions button at the end of a folded toolbar. Its menu
/// lists the folded buttons with their own labels, states and shortcuts.
class PartyHeaderMoreButton extends ConsumerWidget {
  const PartyHeaderMoreButton({required this.registry, super.key});

  final PartyHeaderMenuRegistry registry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Map<KeybindAction, KeybindMenuShortcut> shortcuts =
        watchKeybindMenuShortcuts(ref);
    return ListenableBuilder(
      listenable: registry,
      builder: (BuildContext context, Widget? _) {
        final FluxerLocalizations l10n = FluxerLocalizations.of(context);
        final bool anyIndicator = registry.anyIndicator;
        return Builder(
          key: kPartyHeaderMoreButtonKey,
          builder: (BuildContext anchorContext) => ChannelHeaderIconButton(
            icon: PhosphorIconsBold.dotsThreeVertical,
            label: anyIndicator
                ? l10n.partyHeaderMoreLabelUnread
                : l10n.partyHeaderMoreLabel,
            showIndicator: anyIndicator,
            onPressed: () => _openMenu(anchorContext, shortcuts),
          ),
        );
      },
    );
  }

  void _openMenu(
    BuildContext anchorContext,
    Map<KeybindAction, KeybindMenuShortcut> shortcuts,
  ) {
    final List<PartyHeaderMenuEntry> entries = registry.entriesInOrder;
    if (entries.isEmpty) {
      return;
    }
    final RenderObject? box = anchorContext.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return;
    }
    final Rect rect = box.localToGlobal(Offset.zero) & box.size;
    unawaited(
      FluxerActionMenu.show(
        anchorContext,
        position: rect.bottomRight,
        anchorRect: rect,
        placement: FluxerDesktopPlacement.belowEnd,
        builder: (BuildContext menuContext, VoidCallback close) => <Widget>[
          for (final PartyHeaderMenuEntry entry in entries)
            FluxerMenuItem(
              label: entry.label,
              icon: entry.icon,
              enabled: entry.enabled,
              shortcut: shortcuts[entry.keybindAction]?.label,
              onPressed: () {
                close();
                // After the menu has gone, so a popout opened by the
                // button is not closed with it and takes focus.
                SchedulerBinding.instance
                  ..addPostFrameCallback((Duration _) => entry.onPressed())
                  ..ensureVisualUpdate();
              },
            ),
        ],
      ),
    );
  }
}

/// Upstream hook for `ChannelHeaderIconButton.build`: inside a folded slot
/// the button paints nothing and registers itself as a More menu item
/// instead. Returns null everywhere else, and the button builds as usual.
Widget? partyFoldedHeaderButton(
  BuildContext context, {
  required IconData icon,
  required String label,
  required VoidCallback onPressed,
  required bool enabled,
  required bool showIndicator,
  required KeybindAction? keybindAction,
}) {
  final PartyHeaderSlotScope? slot = PartyHeaderSlotScope.maybeOf(context);
  if (slot == null || !slot.folded) {
    return null;
  }
  final PartyHeaderMenuRegistry? registry = PartyHeaderBarScope.maybeOf(
    context,
  )?.registry;
  if (registry == null) {
    return null;
  }
  return _PartyFoldedHeaderButton(
    registry: registry,
    entry: PartyHeaderMenuEntry(
      slot: slot.id,
      label: label,
      icon: icon,
      onPressed: onPressed,
      enabled: enabled,
      showIndicator: showIndicator,
      keybindAction: keybindAction,
    ),
  );
}

class _PartyFoldedHeaderButton extends StatefulWidget {
  const _PartyFoldedHeaderButton({required this.registry, required this.entry});

  final PartyHeaderMenuRegistry registry;
  final PartyHeaderMenuEntry entry;

  @override
  State<_PartyFoldedHeaderButton> createState() =>
      _PartyFoldedHeaderButtonState();
}

class _PartyFoldedHeaderButtonState extends State<_PartyFoldedHeaderButton> {
  @override
  void initState() {
    super.initState();
    widget.registry.register(this, widget.entry);
  }

  @override
  void didUpdateWidget(_PartyFoldedHeaderButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.registry, widget.registry)) {
      oldWidget.registry.unregister(this);
    }
    widget.registry.register(this, widget.entry);
  }

  @override
  void dispose() {
    widget.registry.unregister(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      const SizedBox.square(dimension: kPartyHeaderButtonWidth);
}

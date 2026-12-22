import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/profile/utils/user_direct_actions.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/utils/shell_popup_navigation.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_actions.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_controller.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_entry.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_settings.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_view.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

/// Rows narrower than this, times the text scale, put their buttons on a
/// second line.
const double _kOneLineRowWidth = 440;

/// Opens the people the player shared a call with.
Future<void> showPartyRecentSquad(BuildContext context) {
  final String title = FluxerLocalizations.of(context).partyRecentSquadTitle;
  if (isMobileLayout(context)) {
    return FluxerBottomSheet.showScrollable<void>(
      context,
      title: title,
      useRootNavigator: true,
      minChildSize: 0.5,
      builder:
          (
            BuildContext sheetContext,
            ScrollController scrollController,
            VoidCallback close,
          ) => RecentSquadList(scrollController: scrollController),
    );
  }
  return FluxerModal.show<void>(
    context,
    title: title,
    size: FluxerModalSize.medium,
    useRootNavigator: true,
    builder: (BuildContext dialogContext, VoidCallback close) => SizedBox(
      // Leaves room for the title in a short window.
      height: (MediaQuery.sizeOf(dialogContext).height - 160).clamp(200, 480),
      child: const RecentSquadList(),
    ),
  );
}

/// The content of the list: its loading, error, empty and filled states.
/// With a [scrollController] (a phone's sheet) the footer scrolls with the
/// rows; without one it stays at the bottom.
class RecentSquadList extends ConsumerStatefulWidget {
  const RecentSquadList({this.scrollController, super.key});

  final ScrollController? scrollController;

  @override
  ConsumerState<RecentSquadList> createState() => _RecentSquadListState();
}

class _RecentSquadListState extends ConsumerState<RecentSquadList> {
  /// One per person, so focus can move to a row after a removal.
  final Map<String, FocusNode> _rowNodes = <String, FocusNode>{};

  /// The order of the rows, by user id, fixed once the list has opened.
  /// Joins and leaves reorder the stored list; following them would move a
  /// button from under the pointer, onto someone else's row.
  List<String>? _order;

  /// The opening checkpoint has run, so the order may be fixed.
  bool _current = false;

  @override
  void initState() {
    super.initState();
    // Counts the running call up to now, so the people in it are current.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(partyRecentSquadProvider.notifier).checkpoint();
        _current = true;
        // Fixed now, not at the next rebuild, which may bring a newcomer.
        if (ref.read(partyRecentSquadViewProvider).value
            case final List<RecentSquadPerson> people) {
          _inOrder(people);
        }
      }
    });
  }

  /// [people] where they already are on screen; newcomers go to the end.
  List<RecentSquadPerson> _inOrder(List<RecentSquadPerson> people) {
    if (!_current) {
      return people;
    }
    final Map<String, RecentSquadPerson> byId = <String, RecentSquadPerson>{
      for (final RecentSquadPerson person in people) person.userId: person,
    };
    final List<String> order = _order = <String>{
      ...?_order?.where(byId.containsKey),
      ...byId.keys,
    }.toList();
    return <RecentSquadPerson>[for (final String id in order) byId[id]!];
  }

  @override
  void dispose() {
    for (final FocusNode node in _rowNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  FocusNode _rowNode(String userId) => _rowNodes.putIfAbsent(
    userId,
    () => FocusNode(debugLabel: 'RecentSquadRow'),
  );

  /// Removes [userId] and moves focus to the next row, else the previous
  /// one, else the first control left, which is the Close button.
  void _remove(String userId) {
    final List<RecentSquadPerson> people = _inOrder(
      ref.read(partyRecentSquadViewProvider).value ??
          const <RecentSquadPerson>[],
    );
    final int index = people.indexWhere(
      (RecentSquadPerson p) => p.userId == userId,
    );
    final String? neighbour = index < 0 || people.length < 2
        ? null
        : people[index + 1 < people.length ? index + 1 : index - 1].userId;
    ref.read(partyRecentSquadProvider.notifier).remove(userId);
    _focusAfterFrame(neighbour);
  }

  Future<void> _clear() async {
    if (await confirmClearRecentSquad(context, ref) && mounted) {
      _focusAfterFrame(null);
    }
  }

  void _focusAfterFrame(String? userId) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final FocusNode? row = userId == null ? null : _rowNodes[userId];
      if (row?.context != null) {
        row!.requestFocus();
        return;
      }
      final FocusScopeNode scope = FocusScope.of(context);
      ReadingOrderTraversalPolicy()
          .findFirstFocus(scope, ignoreCurrentFocus: true)
          ?.requestFocus();
    });
    // The list may be unchanged on screen; the callback still has to run.
    WidgetsBinding.instance.scheduleFrame();
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final AsyncValue<List<RecentSquadPerson>> view = ref.watch(
      partyRecentSquadViewProvider,
    );
    return switch (view) {
      AsyncData<List<RecentSquadPerson>>(
        :final List<RecentSquadPerson> value,
      ) =>
        value.isEmpty
            ? _Notice(
                scrollController: widget.scrollController,
                title: l10n.partyRecentSquadEmptyTitle,
                body: l10n.partyRecentSquadEmptyBody,
              )
            : _buildPeople(_inOrder(value)),
      AsyncError<List<RecentSquadPerson>>() => _Notice(
        scrollController: widget.scrollController,
        title: l10n.partyRecentSquadError,
        action: FluxerButton.secondary(
          label: l10n.retry,
          fitContent: true,
          onPressed: () => ref.invalidate(friendsListProvider),
        ),
      ),
      _ => _Notice(scrollController: widget.scrollController),
    };
  }

  Widget _buildPeople(List<RecentSquadPerson> people) {
    final layout = context.layout;
    final bool footerScrolls = widget.scrollController != null;
    final Map<String, int> indexById = <String, int>{
      for (final (int index, RecentSquadPerson person) in people.indexed)
        person.userId: index,
    };
    final Widget list = FluxerRovingFocusList(
      child: ListView.builder(
        controller: widget.scrollController,
        padding: footerScrolls
            ? FluxerBottomSheet.scrollViewPadding(
                context,
                // A row's content is inset by s2 of its own, so that it
                // lines up with the page gutter.
                padding: EdgeInsets.symmetric(
                  horizontal: math.max(0, layout.pageGutter - layout.s2),
                ),
              )
            : EdgeInsets.zero,
        itemCount: people.length + (footerScrolls ? 1 : 0),
        findChildIndexCallback: (Key key) =>
            key is ValueKey<String> ? indexById[key.value] : null,
        itemBuilder: (BuildContext context, int index) {
          if (index == people.length) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: layout.s2),
              child: _Footer(onClear: () => unawaited(_clear())),
            );
          }
          final RecentSquadPerson person = people[index];
          return _PersonRow(
            key: ValueKey<String>(person.userId),
            person: person,
            focusNode: _rowNode(person.userId),
            onRemove: () => _remove(person.userId),
          );
        },
      ),
    );
    if (footerScrolls) {
      return list;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(child: list),
        _Footer(onClear: () => unawaited(_clear())),
      ],
    );
  }
}

/// A centred message, or a spinner without a [title].
class _Notice extends StatelessWidget {
  const _Notice({this.scrollController, this.title, this.body, this.action});

  final ScrollController? scrollController;
  final String? title;
  final String? body;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final layout = context.layout;
    final textStyles = context.textStyles;
    final colors = context.colors;
    return ListView(
      controller: scrollController,
      padding: EdgeInsets.symmetric(horizontal: layout.s4, vertical: layout.s8),
      children: <Widget>[
        if (title case final String title)
          Semantics(
            container: true,
            liveRegion: true,
            child: Column(
              children: <Widget>[
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: textStyles.username.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                if (body case final String body) ...<Widget>[
                  SizedBox(height: layout.s2),
                  Text(
                    body,
                    textAlign: TextAlign.center,
                    style: textStyles.bodySmall.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          )
        else
          const Center(child: FluxerLoadingSpinner()),
        if (action case final Widget action) ...<Widget>[
          SizedBox(height: layout.s4),
          Center(child: action),
        ],
      ],
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.onClear});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    return Padding(
      padding: EdgeInsets.only(top: layout.s3),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: layout.s3,
        runSpacing: layout.s2,
        children: <Widget>[
          Text(
            l10n.partyRecentSquadFooter(kRecentSquadMaxAge.inDays),
            style: context.textStyles.bodySmall.copyWith(
              color: context.colors.textPrimaryMuted,
            ),
          ),
          FluxerButton.dangerSecondary(
            label: l10n.partyRecentSquadClear,
            semanticLabel: l10n.partyRecentSquadClearLabel,
            size: _buttonSize(context),
            fitContent: true,
            onPressed: onClear,
          ),
        ],
      ),
    );
  }
}

/// Finger-sized where the list is used by touch.
FluxerButtonSize _buttonSize(BuildContext context) =>
    usesDesktopPointerUi(context)
    ? FluxerButtonSize.compact
    : FluxerButtonSize.regular;

class _PersonRow extends ConsumerStatefulWidget {
  const _PersonRow({
    required this.person,
    required this.focusNode,
    required this.onRemove,
    super.key,
  });

  final RecentSquadPerson person;

  /// The row's own focus node; its buttons have theirs.
  final FocusNode focusNode;
  final VoidCallback onRemove;

  @override
  ConsumerState<_PersonRow> createState() => _PersonRowState();
}

class _PersonRowState extends ConsumerState<_PersonRow> {
  /// Tells whether one of the row's buttons has focus.
  final FocusNode _buttons = FocusNode(
    debugLabel: 'RecentSquadRowButtons',
    canRequestFocus: false,
    skipTraversal: true,
  );

  @override
  void dispose() {
    _buttons.dispose();
    super.dispose();
  }

  String get _userId => widget.person.userId;

  /// A button that is about to be disabled would drop keyboard focus.
  void _keepFocus() {
    if (_buttons.hasFocus) {
      widget.focusNode.requestFocus();
    }
  }

  void _openProfile() {
    final RecentSquadPerson person = widget.person;
    // The profile opens over the app, not over this list: its own Message
    // button would otherwise open the conversation underneath.
    popShellCoveringPages();
    final BuildContext? root = rootNavigatorKey.currentContext;
    if (root == null || !root.mounted) {
      return;
    }
    unawaited(
      FluxerUserProfileSheet.showFull(
        root,
        userId: person.userId,
        guildId: person.guildName == null ? null : person.entry.guildId,
      ),
    );
  }

  Future<void> _message() => openDirectMessageWithUser(
    context,
    ref,
    _userId,
    onOpened: popShellCoveringPages,
  );

  void _addFriend() {
    _keepFocus();
    unawaited(ref.read(recentSquadActionsProvider.notifier).addFriend(_userId));
  }

  void _accept() {
    _keepFocus();
    unawaited(
      ref.read(recentSquadActionsProvider.notifier).acceptRequest(_userId),
    );
  }

  void _invite(RecentSquadInviteTarget target, String name) => unawaited(
    ref
        .read(recentSquadActionsProvider.notifier)
        .invite(userId: _userId, name: name, target: target),
  );

  void _openMenu(
    BuildContext buttonContext,
    Map<RecentSquadAction, bool> actions,
    RecentSquadInviteTarget? target,
    RecentSquadInviteState inviteState,
  ) {
    final RenderObject? box = buttonContext.findRenderObject();
    if (box is! RenderBox) {
      return;
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String name = widget.person.displayName(l10n);
    final Rect anchor = box.localToGlobal(Offset.zero) & box.size;
    unawaited(
      FluxerActionMenu.show(
        buttonContext,
        position: anchor.bottomLeft,
        anchorRect: anchor,
        placement: FluxerDesktopPlacement.belowEnd,
        sheetTitle: name,
        builder: (BuildContext menuContext, VoidCallback close) => <Widget>[
          // A phone's sheet has the name as its title.
          if (usesDesktopPointerUi(context))
            FluxerMenuSectionHeader(label: name),
          if (actions[RecentSquadAction.invite] case final bool enabled)
            if (target != null)
              FluxerMenuItem(
                label: inviteState == RecentSquadInviteState.sent
                    ? l10n.partyRecentSquadInvited
                    : l10n.partyRecentSquadInvite,
                icon: PhosphorIconsFill.paperPlaneRight,
                enabled: enabled,
                onPressed: () {
                  close();
                  _invite(target, name);
                },
              ),
          FluxerMenuItem(
            label: l10n.partyRecentSquadRemove,
            icon: PhosphorIconsFill.trash,
            isDanger: true,
            onPressed: () {
              close();
              widget.onRemove();
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final RecentSquadPerson person = widget.person;
    final RecentSquadInviteTarget? target = ref
        .watch(recentSquadInviteTargetProvider)
        .value;
    final RecentSquadActionsState running = ref.watch(
      recentSquadActionsProvider,
    );
    final RecentSquadInviteState inviteState = running.inviteStateOf(_userId);
    final Map<RecentSquadAction, bool> actions = recentSquadActionsFor(
      status: person.status,
      dmsDisabled: ref.watch(
        instanceRuntimeConfigProvider.select(
          (config) => config.directMessagesDisabled,
        ),
      ),
      inviteTarget: target,
      hereNow: person.hereNow,
      inviteState: inviteState,
    );
    final Widget identity = _identity(context, l10n);
    final Widget buttons = Focus(
      focusNode: _buttons,
      includeSemantics: false,
      child: Wrap(
        spacing: layout.s2,
        runSpacing: layout.s2,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: _buttonsFor(l10n, actions, running, target, inviteState),
      ),
    );
    return FluxerRovingFocusItem(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: layout.s1),
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final double oneLine = MediaQuery.textScalerOf(
              context,
            ).scale(_kOneLineRowWidth);
            if (constraints.maxWidth < oneLine) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  identity,
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      layout.s2,
                      0,
                      layout.s2,
                      layout.s2,
                    ),
                    child: buttons,
                  ),
                ],
              );
            }
            return Row(
              children: <Widget>[
                Expanded(child: identity),
                SizedBox(width: layout.s2),
                // A long translation wraps instead of squeezing the name.
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: math.max(0, constraints.maxWidth * 0.55),
                  ),
                  child: buttons,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _identity(BuildContext context, FluxerLocalizations l10n) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;
    final RecentSquadPerson person = widget.person;
    final String name = person.displayName(l10n);
    final String detail = recentSquadDetailText(
      person,
      l10n,
      nowMs: ref.read(recentSquadClockProvider)(),
    );
    return FluxerTappable(
      focusNode: widget.focusNode,
      semanticLabel: '$name, $detail',
      excludeChildSemantics: true,
      container: true,
      focusRingRadius: BorderRadius.circular(8),
      focusRingOutset: -2,
      onTap: _openProfile,
      builder: (BuildContext context, Set<WidgetState> states) => DecoratedBox(
        decoration: BoxDecoration(
          color: states.contains(WidgetState.hovered)
              ? colors.backgroundModifierHover
              : null,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: EdgeInsets.all(layout.s2),
          child: Row(
            children: <Widget>[
              FluxerAvatar.userPresence(
                userId: person.userId,
                imageUrl: person.avatarUrl,
                avatarColor: person.avatarColor,
                fallbackText: name,
              ),
              SizedBox(width: layout.s3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textStyles.username.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                    Stack(
                      children: <Widget>[
                        // Always two lines high: the text changes while the
                        // list is open, and the rows below must not move.
                        Text('\n', maxLines: 2, style: textStyles.bodySmall),
                        Text(
                          detail,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: textStyles.bodySmall.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buttonsFor(
    FluxerLocalizations l10n,
    Map<RecentSquadAction, bool> actions,
    RecentSquadActionsState running,
    RecentSquadInviteTarget? target,
    RecentSquadInviteState inviteState,
  ) {
    final String name = widget.person.displayName(l10n);
    final FluxerButtonSize size = _buttonSize(context);
    return <Widget>[
      if (actions.containsKey(RecentSquadAction.addFriend))
        FluxerButton.secondary(
          label: l10n.userMenuAddFriend,
          semanticLabel: l10n.partyRecentSquadAddFriendLabel(name),
          size: size,
          fitContent: true,
          isLoading: running.isRunning(_userId, RecentSquadAction.addFriend),
          onPressed: _addFriend,
        ),
      if (actions.containsKey(RecentSquadAction.acceptRequest))
        FluxerButton.primary(
          // Short, to leave room for the text; the screen reader label says
          // what is accepted.
          label: l10n.addFriendAccept,
          semanticLabel: l10n.partyRecentSquadAcceptLabel(name),
          size: size,
          fitContent: true,
          isLoading: running.isRunning(
            _userId,
            RecentSquadAction.acceptRequest,
          ),
          onPressed: _accept,
        ),
      if (actions.containsKey(RecentSquadAction.requestSent))
        FluxerButton.secondary(
          label: l10n.userMenuFriendRequestSent,
          semanticLabel: l10n.partyRecentSquadRequestSentLabel(name),
          size: size,
          fitContent: true,
        ),
      if (actions.containsKey(RecentSquadAction.message))
        FluxerButton.secondary(
          label: l10n.userMenuMessage,
          semanticLabel: l10n.partyRecentSquadMessageLabel(name),
          size: size,
          fitContent: true,
          onPressedAsync: _message,
        ),
      FluxerTooltip(
        // Not `message`: that would be read out next to the button's label.
        richMessage: Text(l10n.uiMoreActions, textAlign: TextAlign.center),
        child: Builder(
          builder: (BuildContext buttonContext) => FluxerButton.ghost(
            icon: PhosphorIconsBold.dotsThree,
            semanticLabel: l10n.partyRecentSquadMoreLabel(name),
            size: size,
            isSquare: true,
            onPressed: () =>
                _openMenu(buttonContext, actions, target, inviteState),
          ),
        ),
      ),
    ];
  }
}

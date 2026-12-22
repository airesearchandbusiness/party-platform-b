import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart'
    show isMobileLayout;
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/settings_backup/backup_catalogue.dart';
import 'package:fluxer_app/party/settings_backup/backup_controller.dart';
import 'package:fluxer_app/party/settings_backup/backup_labels.dart';
import 'package:fluxer_app/party/settings_backup/backup_plan.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/user_date_formatting.dart';

/// At most this many added and this many removed entries are listed, unless
/// the setting's label asks for all of them.
const int kPartyBackupPreviewMaxEntries = 10;

/// Shows what loading the file of preview [session] would change. Completes
/// when the dialog closes, also when it closed itself because the preview was
/// applied or dropped. [onApply] runs when Apply is pressed.
Future<void> showPartyBackupPreview(
  BuildContext context, {
  required int session,
  required Future<void> Function() onApply,
}) {
  final PartyBackupPreview? preview = ProviderScope.containerOf(
    context,
    listen: false,
  ).read(partyBackupControllerProvider).preview;
  if (preview == null || preview.session != session) {
    return Future<void>.value();
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final bool matches = preview.plan.groups.isEmpty;
  return FluxerModal.show<void>(
    context,
    title: l10n.partySettingsBackupPreviewTitle,
    size: FluxerModalSize.medium,
    builder: (BuildContext context, VoidCallback close) =>
        _BoundedBody(child: _PreviewBody(initial: preview)),
    // The modal builds this list once, so the buttons watch for themselves.
    actions: <Widget>[
      if (!matches) ...<Widget>[
        _ApplyButton(session: session, onApply: onApply),
        const SizedBox(height: 8),
      ],
      _CloseButton(
        session: session,
        label: matches ? l10n.uiClose : l10n.cancel,
      ),
    ],
  );
}

/// Keeps the buttons on screen when the list is long.
///
/// On desktop the modal leaves a fixed height for its own title and buttons,
/// which is too little once text is enlarged: a long body then pushes the
/// buttons out of the window. This leaves more and grows it with the text.
class _BoundedBody extends StatelessWidget {
  const _BoundedBody({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (isMobileLayout(context)) {
      return child;
    }
    final MediaQueryData media = MediaQuery.of(context);
    final double reserved = 160 + media.textScaler.scale(80);
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: math.max(
          80,
          media.size.height - media.viewPadding.vertical - reserved,
        ),
      ),
      child: SingleChildScrollView(child: child),
    );
  }
}

class _ApplyButton extends ConsumerWidget {
  const _ApplyButton({required this.session, required this.onApply});

  final int session;
  final Future<void> Function() onApply;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool enabled = ref.watch(
      partyBackupControllerProvider.select(
        (PartyBackupState s) =>
            !s.busy &&
            s.preview?.session == session &&
            s.preview!.selected.isNotEmpty,
      ),
    );
    return FluxerButton.primary(
      label: FluxerLocalizations.of(context).partySettingsBackupApply,
      onPressed: enabled ? () => unawaited(onApply()) : null,
    );
  }
}

/// Drops the preview; the body then closes the dialog. One way out, so a
/// second press cannot close the page behind the dialog.
class _CloseButton extends ConsumerWidget {
  const _CloseButton({required this.session, required this.label});

  final int session;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) => FluxerButton.secondary(
    label: label,
    onPressed: () =>
        ref.read(partyBackupControllerProvider.notifier).cancelPreview(session),
  );
}

class _PreviewBody extends ConsumerStatefulWidget {
  const _PreviewBody({required this.initial});

  final PartyBackupPreview initial;

  @override
  ConsumerState<_PreviewBody> createState() => _PreviewBodyState();
}

class _PreviewBodyState extends ConsumerState<_PreviewBody> {
  /// Kept on screen while the dialog closes.
  late PartyBackupPreview _preview = widget.initial;
  ModalRoute<Object?>? _route;
  final GlobalKey _failure = GlobalKey();

  @override
  void initState() {
    super.initState();
    // Dropped before the dialog was built.
    _closeUnlessCurrent(
      ref.read(partyBackupControllerProvider).preview?.session,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _route = ModalRoute.of(context);
  }

  void _closeUnlessCurrent(int? session) {
    if (session == widget.initial.session) {
      return;
    }
    // Not inside a build or a provider's own notification.
    scheduleMicrotask(() {
      final ModalRoute<Object?>? route = _route;
      // Not active when the player closed it: it is already on its way out,
      // and a pop would close the page behind it.
      if (!mounted || route == null || !route.isActive) {
        return;
      }
      if (route.isCurrent) {
        route.navigator?.pop();
      } else {
        route.navigator?.removeRoute(route);
      }
    });
  }

  /// Scrolls to why nothing was applied, just above the buttons. In a long
  /// list it is out of sight, and pressing Apply would seem to do nothing.
  void _revealFailure() => WidgetsBinding.instance.addPostFrameCallback((_) {
    final BuildContext? failure = _failure.currentContext;
    if (failure != null && failure.mounted) {
      Scrollable.ensureVisible(failure, alignment: 1);
    }
  });

  @override
  Widget build(BuildContext context) {
    // Every failed attempt is a new preview object, so a second one scrolls
    // there again.
    ref.listen<PartyBackupPreview?>(
      partyBackupControllerProvider.select((PartyBackupState s) => s.preview),
      (_, PartyBackupPreview? preview) {
        if (preview != null && preview.applyFailed) {
          _revealFailure();
        }
      },
    );
    ref.listen<int?>(
      partyBackupControllerProvider.select(
        (PartyBackupState s) => s.preview?.session,
      ),
      (_, int? session) => _closeUnlessCurrent(session),
    );
    final PartyBackupPreview? current = ref.watch(
      partyBackupControllerProvider.select((PartyBackupState s) => s.preview),
    );
    if (current?.session == widget.initial.session) {
      _preview = current!;
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    final PartyBackupController controller = ref.read(
      partyBackupControllerProvider.notifier,
    );
    final PartyBackupPlan plan = _preview.plan;
    final layout = context.layout;
    final TextStyle bodyStyle = context.textStyles.bodySmall.copyWith(
      color: context.colors.textPrimary,
    );
    final TextStyle noteStyle = bodyStyle.copyWith(
      color: context.colors.textPrimaryMuted,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          plan.groups.isEmpty
              ? l10n.partySettingsBackupPreviewMatches
              : l10n.partySettingsBackupPreviewIntro,
          style: bodyStyle,
        ),
        if (_preview.document.savedOn case final DateTime savedOn)
          Text(
            l10n.partySettingsBackupPreviewSavedOn(
              formatUserMediumDate(savedOn, l10n.localeName),
            ),
            style: noteStyle,
          ),
        if (plan.groups.isNotEmpty) ...<Widget>[
          SizedBox(height: layout.s3),
          Wrap(
            spacing: layout.s2,
            runSpacing: layout.s2,
            children: <Widget>[
              FluxerButton.secondary(
                size: FluxerButtonSize.compact,
                fitContent: true,
                label: l10n.partySettingsBackupSelectAll,
                onPressed: controller.selectAll,
              ),
              FluxerButton.secondary(
                size: FluxerButtonSize.compact,
                fitContent: true,
                label: l10n.partySettingsBackupSelectNone,
                onPressed: controller.selectNone,
              ),
            ],
          ),
        ],
        for (final PartyBackupPlanGroup group in plan.groups)
          Padding(
            padding: EdgeInsets.only(top: layout.s4),
            child: _GroupSection(
              group: group,
              selected: _preview.selected.contains(group.id),
              productName: productName,
              onToggle: () => controller.toggleGroup(group.id),
            ),
          ),
        for (final String line in <String>[
          if (plan.notUsedHere > 0)
            l10n.partySettingsBackupLeftOutNotUsed(plan.notUsedHere),
          if (plan.invalid > 0)
            l10n.partySettingsBackupLeftOutUnreadable(plan.invalid),
          if (plan.droppedEntries > 0)
            l10n.partySettingsBackupLeftOutEntries(plan.droppedEntries),
        ])
          Padding(
            padding: EdgeInsets.only(top: layout.s3),
            child: Text(line, style: noteStyle),
          ),
        // Announced by screen readers when it appears.
        Semantics(
          key: _failure,
          liveRegion: true,
          child: _preview.applyFailed
              ? Padding(
                  padding: EdgeInsets.only(top: layout.s3),
                  child: Text(
                    l10n.partySettingsBackupCouldNotApply,
                    style: bodyStyle.copyWith(color: context.colors.textDanger),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}

String _reviewText(
  FluxerLocalizations l10n,
  String productName,
  PartyBackupReviewReason reason,
) => switch (reason) {
  PartyBackupReviewReason.friendsSee => l10n.partySettingsBackupReviewFriends,
  PartyBackupReviewReason.systemWideInput => l10n.partySettingsBackupReviewKeys,
  PartyBackupReviewReason.joinsVoice => l10n.partySettingsBackupReviewRejoin(
    productName,
  ),
  PartyBackupReviewReason.sendsMessages => l10n.partySettingsBackupReviewSends,
};

/// One section: a tick box with its name and number of changes, what to
/// know before ticking it, and each change.
class _GroupSection extends StatelessWidget {
  const _GroupSection({
    required this.group,
    required this.selected,
    required this.productName,
    required this.onToggle,
  });

  final PartyBackupPlanGroup group;
  final bool selected;
  final String productName;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final TextStyle titleStyle = context.textStyles.bodySmall.copyWith(
      color: context.colors.textPrimary,
      fontWeight: FontWeight.w600,
    );
    final TextStyle noteStyle = context.textStyles.bodySmall.copyWith(
      color: context.colors.textSecondary,
    );
    final String label = l10n.partySettingsBackupGroupLabel(
      group.title(l10n, productName),
      group.changes.length,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        FluxerCheckbox(
          value: selected,
          onChanged: (_) => onToggle(),
          label: label,
          // A finger needs a taller target than the 24 pixel box.
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: usesDesktopPointerUi(context) ? 0 : layout.s3,
            ),
            child: Text(label, style: titleStyle),
          ),
        ),
        Padding(
          // Lines up with the text beside the tick box.
          padding: const EdgeInsetsDirectional.only(start: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              for (final PartyBackupReviewReason reason in group.review)
                Padding(
                  padding: EdgeInsets.only(top: layout.s1),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      ExcludeSemantics(
                        child: PhosphorIcon(
                          PhosphorIconsBold.warning,
                          size: 16,
                          color: context.colors.accentWarning,
                        ),
                      ),
                      SizedBox(width: layout.s2),
                      Expanded(
                        child: Text(
                          _reviewText(l10n, productName, reason),
                          style: titleStyle.copyWith(
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              for (final PartyBackupChange change in group.changes)
                Padding(
                  padding: EdgeInsets.only(top: layout.s2),
                  child: _ChangeRow(change: change, productName: productName),
                ),
              if (group.changes.any((PartyBackupChange c) => c.isList))
                Padding(
                  padding: EdgeInsets.only(top: layout.s2),
                  child: Text(
                    l10n.partySettingsBackupPreviewListNote,
                    style: noteStyle,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// One setting with its value now and after loading; one screen reader stop.
/// Text from the file is shown as plain text, never as markdown or a link.
class _ChangeRow extends StatelessWidget {
  const _ChangeRow({required this.change, required this.productName});

  final PartyBackupChange change;
  final String productName;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String name = change.item.name;
    final TextStyle nameStyle = context.textStyles.bodySmall.copyWith(
      color: context.colors.textPrimary,
    );
    final TextStyle valueStyle = nameStyle.copyWith(
      color: context.colors.textSecondary,
    );
    final List<String> lines = change.isList
        ? <String>[
            if (change.current != null &&
                change.added.isEmpty &&
                change.removed.isEmpty)
              l10n.partySettingsBackupListReordered,
            if (change.added.isNotEmpty) ...<String>[
              l10n.partySettingsBackupListAdded(change.added.length),
              ..._entries(l10n, name, change.added),
            ],
            if (change.removed.isNotEmpty) ...<String>[
              l10n.partySettingsBackupListRemoved(change.removed.length),
              ..._entries(l10n, name, change.removed),
            ],
          ]
        : <String>[
            l10n.partySettingsBackupChangeValues(
              partyBackupValueLabel(l10n, productName, name, change.current),
              partyBackupValueLabel(l10n, productName, name, change.next),
            ),
          ];
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            partyBackupSettingLabel(l10n, productName, name),
            style: nameStyle,
          ),
          for (final String line in lines) Text(line, style: valueStyle),
        ],
      ),
    );
  }

  static List<String> _entries(
    FluxerLocalizations l10n,
    String name,
    List<String> entries,
  ) {
    final int shown = kPartyBackupLabels[name]?.listsAllEntries ?? false
        ? entries.length
        : kPartyBackupPreviewMaxEntries;
    return <String>[
      for (final String entry in entries.take(shown))
        partyBackupEntryLabel(l10n, name, entry),
      if (entries.length > shown)
        l10n.partySettingsBackupListMore(entries.length - shown),
    ];
  }
}

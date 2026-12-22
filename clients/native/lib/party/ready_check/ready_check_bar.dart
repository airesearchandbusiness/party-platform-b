import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/ready_check/ready_check_controller.dart';
import 'package:fluxer_app/party/ready_check/ready_check_decision.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';
import 'package:fluxer_app/party/ready_check/ready_check_seams.dart';
import 'package:fluxer_app/party/ready_check/ready_check_start.dart';
import 'package:fluxer_app/party/ready_check/ready_check_text.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

/// Most of the call page the bar may cover, with the names open.
const double _kBarHeightFraction = 0.6;

/// Most of the call page, and most pixels, the names may cover.
const double _kNamesHeightFraction = 0.4;
const double _kNamesMaxHeight = 200;

/// Shows the ready check bar over [child], the call, while there is one.
/// The call keeps its state: it stays at the same place in the tree.
class PartyReadyCheckArea extends ConsumerWidget {
  const PartyReadyCheckArea({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? messageId = ref.watch(
      readyCheckControllerProvider.select(
        (ReadyCheckState s) => s.check?.messageId,
      ),
    );
    final bool shown = messageId != null;
    final Widget body = MediaQuery.removePadding(
      context: context,
      removeTop: shown,
      child: child,
    );
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double height = constraints.hasBoundedHeight
            ? constraints.maxHeight
            : MediaQuery.sizeOf(context).height;
        final Widget top = shown
            ? ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: height * _kBarHeightFraction,
                ),
                child: SafeArea(
                  bottom: false,
                  // A new check starts with its names closed.
                  child: PartyReadyCheckBar(
                    key: ValueKey<String>(messageId),
                    namesMaxHeight: math.min(
                      _kNamesMaxHeight,
                      height * _kNamesHeightFraction,
                    ),
                  ),
                ),
              )
            : const SizedBox.shrink();
        // The shells give the call surface a bounded height; keep a layout
        // that also works where it is not bounded.
        if (!constraints.hasBoundedHeight) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[top, body],
          );
        }
        return Column(
          children: <Widget>[
            top,
            Expanded(child: body),
          ],
        );
      },
    );
  }
}

/// One thin line: who asked, how many are ready, and the buttons. It never
/// takes the focus, plays nothing and does not move once it is there. It is
/// not a live region: the controller speaks the start and the end, once.
class PartyReadyCheckBar extends ConsumerStatefulWidget {
  const PartyReadyCheckBar({this.namesMaxHeight = _kNamesMaxHeight, super.key});

  final double namesMaxHeight;

  @override
  ConsumerState<PartyReadyCheckBar> createState() => _PartyReadyCheckBarState();
}

class _PartyReadyCheckBarState extends ConsumerState<PartyReadyCheckBar> {
  bool _namesOpen = false;

  @override
  Widget build(BuildContext context) {
    final ReadyCheckState state = ref.watch(readyCheckControllerProvider);
    final ReadyCheck? check = state.check;
    if (check == null) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final ReadyCheckRoster roster = ref.watch(readyCheckRosterProvider);
    final bool hideNames = ref.watch(
      streamerModeProvider.select(
        (StreamerModeState s) => s.shouldHidePersonalInformation,
      ),
    );
    final ReadyCheckTally tally = tallyReadyCheck(check, roster.ids);
    final String selfId = check.call.accountId;
    final bool own = check.initiatorId == selfId;
    final String summary = readyCheckSummary(l10n, check, tally);
    final String widest = readyCheckWidestLiveSummary(l10n, tally.total);
    final String? name = hideNames ? null : roster.nameOf(check.initiatorId);
    final String title = readyCheckTitle(l10n, own: own, name: name);
    final String hideLabel = readyCheckHideLabel(
      l10n,
      mutes: check.isLive && !own,
      name: name,
    );
    final colors = context.colors;
    final layout = context.layout;
    final Color surface = _surface(context);
    final Color text = ensureContrast(
      colors.textPrimary,
      surface,
      kWcagMinimumTextContrast,
    );
    final (PhosphorIconData icon, Color rawAccent) = check.isLive
        ? (kReadyCheckIcon, colors.accentPrimary)
        : tally.everyoneReady
        ? (PhosphorIconsFill.checkCircle, colors.accentSuccess)
        : (PhosphorIconsFill.warningCircle, colors.accentWarning);
    final Color accent = ensureContrast(
      rawAccent,
      surface,
      kWcagMinimumNonTextContrast,
    );
    final ReadyCheckController controller = ref.read(
      readyCheckControllerProvider.notifier,
    );
    final ReadyAnswer? chosen =
        state.sendingAnswer ?? check.votes.of(selfId).latest;
    final bool showNames = _namesOpen && !hideNames;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: layout.s3, vertical: layout.s2),
      decoration: BoxDecoration(color: surface, borderRadius: layout.radiusSm),
      clipBehavior: Clip.antiAlias,
      foregroundDecoration: BoxDecoration(
        border: BorderDirectional(start: BorderSide(color: accent, width: 4)),
      ),
      child: SingleChildScrollView(
        primary: false,
        padding: EdgeInsets.symmetric(
          horizontal: layout.s3,
          vertical: layout.s1,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: Wrap(
                    spacing: layout.s3,
                    runSpacing: layout.s1,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: <Widget>[
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          ExcludeSemantics(
                            child: PhosphorIcon(icon, size: 20, color: accent),
                          ),
                          SizedBox(width: layout.s2),
                          Flexible(
                            child: Text(
                              title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: context.textStyles.smallText.copyWith(
                                color: text,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (!own)
                        // One unit, so both are on the same line.
                        Wrap(
                          spacing: layout.s2,
                          runSpacing: layout.s1,
                          children: <Widget>[
                            for (final ReadyAnswer answer in ReadyAnswer.values)
                              _AnswerButton(
                                answer: answer,
                                surface: surface,
                                chosen: chosen == answer,
                                sending: state.sendingAnswer == answer,
                                onPressed: () =>
                                    unawaited(controller.answer(answer)),
                              ),
                          ],
                        ),
                      if (check.startedByThisDevice && check.isLive)
                        _BarButton(
                          label: l10n.partyReadyCheckCancelButton,
                          surface: surface,
                          onPressed: () => unawaited(controller.cancel()),
                        ),
                      // Last, and as wide as it can get while the check
                      // runs: an answer from someone else must not move a
                      // button under the pointer, or the page below.
                      if (hideNames)
                        _SteadyText(
                          summary,
                          reserve: widest,
                          style: context.textStyles.smallText.copyWith(
                            color: text,
                          ),
                        )
                      else
                        _BarButton(
                          label: summary,
                          reserve: widest,
                          surface: surface,
                          quiet: true,
                          expanded: showNames,
                          leading: showNames
                              ? PhosphorIconsBold.caretUp
                              : PhosphorIconsBold.caretDown,
                          onPressed: () =>
                              setState(() => _namesOpen = !_namesOpen),
                        ),
                    ],
                  ),
                ),
                SizedBox(width: layout.s1),
                FluxerTooltip(
                  message: hideLabel,
                  child: _BarButton(
                    label: null,
                    semanticLabel: hideLabel,
                    surface: surface,
                    quiet: true,
                    leading: PhosphorIconsBold.x,
                    onPressed: controller.hide,
                  ),
                ),
              ],
            ),
            if (showNames)
              _Names(
                check: check,
                tally: tally,
                roster: roster,
                surface: surface,
                maxHeight: widget.namesMaxHeight,
              ),
          ],
        ),
      ),
    );
  }
}

/// The bar's own colour, opaque: the chat background around it may be a
/// picture or translucent.
Color _surface(BuildContext context) => compositeOver(
  context.colors.backgroundSecondary,
  context.colors.backgroundPrimary.withValues(alpha: 1),
);

class _AnswerButton extends StatelessWidget {
  const _AnswerButton({
    required this.answer,
    required this.surface,
    required this.chosen,
    required this.sending,
    required this.onPressed,
  });

  final ReadyAnswer answer;
  final Color surface;
  final bool chosen;
  final bool sending;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String label = switch (answer) {
      ReadyAnswer.ready => l10n.partyReadyCheckReadyButton,
      ReadyAnswer.notReady => l10n.partyReadyCheckNotReadyButton,
    };
    final colors = context.colors;
    return _BarButton(
      label: label,
      semanticLabel: sending ? l10n.partyReadyCheckAnswerSending(label) : null,
      surface: surface,
      toggled: chosen,
      // The shape changes too, so the choice does not hang on colour.
      leading: sending
          ? PhosphorIconsFill.hourglassMedium
          : switch ((answer, chosen)) {
              (ReadyAnswer.ready, true) => PhosphorIconsFill.checkCircle,
              (ReadyAnswer.ready, false) => PhosphorIconsRegular.checkCircle,
              (ReadyAnswer.notReady, true) => PhosphorIconsFill.xCircle,
              (ReadyAnswer.notReady, false) => PhosphorIconsRegular.xCircle,
            },
      accent: chosen
          ? switch (answer) {
              ReadyAnswer.ready => colors.accentSuccess,
              ReadyAnswer.notReady => colors.accentDanger,
            }
          : null,
      onPressed: onPressed,
    );
  }
}

/// A button of the bar: as tall as a finger needs on a touch screen, thin
/// under a mouse.
class _BarButton extends StatelessWidget {
  const _BarButton({
    required this.label,
    required this.surface,
    required this.onPressed,
    this.semanticLabel,
    this.leading,
    this.reserve,
    this.accent,
    this.toggled,
    this.expanded,
    this.quiet = false,
  });

  final String? label;
  final String? semanticLabel;
  final Color surface;
  final VoidCallback onPressed;
  final PhosphorIconData? leading;

  /// A text whose space is kept free for [label].
  final String? reserve;

  /// Colours the frame and the icon of a chosen answer.
  final Color? accent;
  final bool? toggled;
  final bool? expanded;

  /// Without a frame.
  final bool quiet;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final double side = usesDesktopPointerUi(context) ? 32 : 44;
    return FluxerTappable(
      onTap: onPressed,
      container: true,
      toggled: toggled,
      expanded: expanded,
      semanticLabel: semanticLabel ?? label,
      excludeChildSemantics: true,
      minSize: Size(side, side),
      focusRingRadius: layout.radiusSm,
      builder: (BuildContext context, Set<WidgetState> states) {
        final Color background = states.contains(WidgetState.hovered)
            ? compositeOver(colors.backgroundModifierHover, surface)
            : surface;
        final Color text = ensureContrast(
          colors.textPrimary,
          background,
          kWcagMinimumTextContrast,
        );
        final Color mark = accent == null
            ? text
            : ensureContrast(accent!, background, kWcagMinimumNonTextContrast);
        final Color frame = accent == null
            ? ensureContrast(
                colors.textSecondary,
                background,
                kWcagMinimumNonTextContrast,
              )
            : mark;
        return DecoratedBox(
          decoration: BoxDecoration(
            color: background,
            borderRadius: layout.radiusSm,
            border: quiet
                ? null
                : Border.all(color: frame, width: accent == null ? 1 : 2),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: label == null ? layout.s1 : layout.s2,
              vertical: layout.s1,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                if (leading case final PhosphorIconData icon)
                  PhosphorIcon(icon, size: 16, color: mark),
                if (leading != null && label != null)
                  SizedBox(width: layout.s1),
                if (label case final String label)
                  Flexible(
                    child: _SteadyText(
                      label,
                      reserve: reserve,
                      style: context.textStyles.smallText.copyWith(color: text),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// A text that takes at least the space of [reserve].
class _SteadyText extends StatelessWidget {
  const _SteadyText(this.text, {required this.reserve, required this.style});

  final String text;
  final String? reserve;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final Text visible = Text(text, style: style);
    final String? reserve = this.reserve;
    if (reserve == null) {
      return visible;
    }
    return Stack(
      alignment: AlignmentDirectional.centerStart,
      children: <Widget>[
        // Laid out only: not painted and not read out.
        Visibility(
          visible: false,
          maintainState: true,
          maintainAnimation: true,
          maintainSize: true,
          child: Text(reserve, style: style),
        ),
        visible,
      ],
    );
  }
}

/// Who answered what, under three headings.
class _Names extends StatefulWidget {
  const _Names({
    required this.check,
    required this.tally,
    required this.roster,
    required this.surface,
    required this.maxHeight,
  });

  final ReadyCheck check;
  final ReadyCheckTally tally;
  final ReadyCheckRoster roster;
  final Color surface;
  final double maxHeight;

  @override
  State<_Names> createState() => _NamesState();
}

class _NamesState extends State<_Names> {
  static const double _kStep = 40;

  final ScrollController _scroll = ScrollController();

  /// A long list is a stop for the Tab key, so it scrolls without a mouse.
  bool _overflows = false;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  KeyEventResult _onKey(FocusNode _, KeyEvent event) {
    if (event is KeyUpEvent || !_scroll.hasClients || !_overflows) {
      return KeyEventResult.ignored;
    }
    final double step = switch (event.logicalKey) {
      LogicalKeyboardKey.arrowDown => _kStep,
      LogicalKeyboardKey.arrowUp => -_kStep,
      _ => 0,
    };
    if (step == 0) {
      return KeyEventResult.ignored;
    }
    final ScrollPosition position = _scroll.position;
    _scroll.jumpTo(
      (position.pixels + step).clamp(
        position.minScrollExtent,
        position.maxScrollExtent,
      ),
    );
    return KeyEventResult.handled;
  }

  bool _onMetrics(ScrollMetricsNotification notification) {
    final bool overflows = notification.metrics.maxScrollExtent > 0;
    if (overflows != _overflows) {
      setState(() => _overflows = overflows);
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final Color text = ensureContrast(
      context.colors.textPrimary,
      widget.surface,
      kWcagMinimumTextContrast,
    );
    final TextStyle style = context.textStyles.smallText.copyWith(color: text);
    final ReadyCheckTally tally = widget.tally;
    final List<(String, List<String>)> groups = <(String, List<String>)>[
      (l10n.partyReadyCheckHeadingReady, tally.ready),
      (l10n.partyReadyCheckHeadingNotReady, tally.notReady),
      (
        widget.check.isLive
            ? l10n.partyReadyCheckHeadingWaiting
            : l10n.partyReadyCheckHeadingNoAnswer,
        tally.waiting,
      ),
    ];
    return Focus(
      canRequestFocus: _overflows,
      skipTraversal: !_overflows,
      onKeyEvent: _onKey,
      child: Builder(
        builder: (BuildContext context) => Container(
          margin: EdgeInsets.symmetric(vertical: layout.s1),
          foregroundDecoration: Focus.of(context).hasPrimaryFocus
              ? BoxDecoration(
                  borderRadius: layout.radiusSm,
                  border: Border.all(color: text, width: 2),
                )
              : null,
          constraints: BoxConstraints(maxHeight: widget.maxHeight),
          child: NotificationListener<ScrollMetricsNotification>(
            onNotification: _onMetrics,
            child: SingleChildScrollView(
              controller: _scroll,
              padding: EdgeInsets.all(layout.s1),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  for (final (String heading, List<String> ids) in groups)
                    if (ids.isNotEmpty) ...<Widget>[
                      Semantics(
                        header: true,
                        child: Text(
                          heading,
                          style: style.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                      for (final String id in ids)
                        Padding(
                          padding: EdgeInsetsDirectional.only(start: layout.s2),
                          child: Text(
                            widget.roster.nameOf(id) ??
                                l10n.partyReadyCheckUnknownName,
                            style: style,
                          ),
                        ),
                      SizedBox(height: layout.s1),
                    ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show FlutterView;

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/voice_mic_test_section.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/match_check/match_check_controller.dart';
import 'package:fluxer_app/party/match_check/match_check_evaluator.dart';
import 'package:fluxer_app/party/match_check/match_check_inputs.dart';
import 'package:fluxer_app/party/match_check/match_check_model.dart';
import 'package:fluxer_app/party/match_check/match_check_navigation.dart';
import 'package:fluxer_app/party/match_check/match_check_text.dart';
import 'package:fluxer_app/party/match_check/mic_test_monitor.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

/// Below this width a row's button goes under its text.
const double kMatchCheckWideRowWidth = 480;

/// From this text size on a row's button goes under its text.
const double kMatchCheckStackedTextScale = 1.3;

/// The longest the check waits for its first readings before it puts the
/// keyboard somewhere.
const Duration kMatchCheckFocusWait = Duration(seconds: 1);

/// Builds the microphone test shown in the check. Tests replace it, so no
/// test opens a microphone.
final Provider<Widget Function(MicTestMonitor monitor)>
matchCheckMicTestBuilderProvider =
    Provider<Widget Function(MicTestMonitor monitor)>(
      (Ref ref) =>
          (MicTestMonitor monitor) => VoiceMicTestSection(monitor: monitor),
      name: 'matchCheckMicTestBuilder',
    );

/// Sends one polite screen reader announcement; tests record it.
typedef MatchCheckAnnounce =
    Future<void> Function(
      FlutterView view,
      String message,
      TextDirection textDirection,
    );

final Provider<MatchCheckAnnounce> matchCheckAnnounceProvider =
    Provider<MatchCheckAnnounce>(
      (Ref ref) => SemanticsService.sendAnnouncement,
      name: 'matchCheckAnnounce',
    );

/// Shows the check. Completes with the settings page to open next, or null.
/// Use `openMatchCheck`, which keeps it to one at a time.
Future<MatchCheckTarget?> showMatchCheckModal(BuildContext context) {
  final GlobalKey<_FocusAreaState> closeKey = GlobalKey<_FocusAreaState>();
  return FluxerModal.show<MatchCheckTarget>(
    context,
    title: FluxerLocalizations.of(context).partyMatchCheckTitle,
    size: FluxerModalSize.medium,
    actionsBuilder: (void Function([MatchCheckTarget? target]) pop) => <Widget>[
      _FocusArea(
        key: closeKey,
        child: Builder(
          builder: (BuildContext context) => FluxerButton.primary(
            label: FluxerLocalizations.of(context).uiClose,
            onPressed: pop,
          ),
        ),
      ),
      const _CheckAgainButton(),
    ],
    builder: (BuildContext context, VoidCallback close) => _ScrollArea(
      child: MatchCheckView(
        focusClose: () => closeKey.currentState?.focusButton(),
      ),
    ),
  );
}

/// Scrolls the rows between the title and the buttons.
///
/// The shared modal leaves room for its title but not for its buttons, so a
/// list as tall as the window would push them out of it.
class _ScrollArea extends StatelessWidget {
  const _ScrollArea({required this.child});

  /// What the dialog keeps free above and below itself.
  static const double _dialogMargin = 48;

  /// The title, or one line of buttons, at normal text size.
  static const double _lineHeight = 44;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    // On a phone the modal is a sheet and shares the height out by itself.
    if (isMobileLayout(context)) {
      return child;
    }
    final layout = context.layout;
    final Size size = MediaQuery.sizeOf(context);
    final double line =
        _lineHeight *
        math.max(1, MediaQuery.textScalerOf(context).scale(100) / 100);
    // Side by side with a mouse, one above the other for touch.
    final int buttonLines = usesDesktopPointerUi(context) ? 1 : 2;
    final double around =
        _dialogMargin +
        MediaQuery.viewPaddingOf(context).top +
        layout.s2 * 2 +
        layout.s4 * 5 +
        line * (1 + buttonLines);
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: math.max(80, size.height - around),
      ),
      child: SingleChildScrollView(primary: false, child: child),
    );
  }
}

class _CheckAgainButton extends ConsumerWidget {
  const _CheckAgainButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) => FluxerButton.secondary(
    label: FluxerLocalizations.of(context).partyMatchCheckAgain,
    onPressedAsync: () =>
        ref.read(matchCheckControllerProvider.notifier).checkAgain(),
  );
}

/// The body of the check: the headline and one row per question.
class MatchCheckView extends ConsumerStatefulWidget {
  const MatchCheckView({this.focusClose, super.key});

  /// Moves the keyboard to the Close button, for a check with nothing to
  /// fix.
  final VoidCallback? focusClose;

  @override
  ConsumerState<MatchCheckView> createState() => _MatchCheckViewState();
}

class _MatchCheckViewState extends ConsumerState<MatchCheckView> {
  final Map<MatchCheckRowId, GlobalKey<_FocusAreaState>> _areas =
      <MatchCheckRowId, GlobalKey<_FocusAreaState>>{
        for (final MatchCheckRowId id in MatchCheckRowId.values)
          id: GlobalKey<_FocusAreaState>(),
      };

  /// Rows the player acted on whose result was not spoken yet, with the
  /// status they had then. Only these are spoken, once each: what changes by
  /// itself later does not talk over the game.
  final Map<MatchCheckRowId, MatchCheckStatus> _unspoken =
      <MatchCheckRowId, MatchCheckStatus>{};
  Timer? _focusWait;
  bool _hasStartFocus = false;
  late final MicTestMonitor _monitor;
  bool _watchesRoute = false;

  @override
  void initState() {
    super.initState();
    _monitor = ref.read(matchCheckControllerProvider.notifier).monitor;
    // Not ref.watch: a hidden window pauses every watch, and the controller
    // must go on listening then, because that is when it has to close the
    // microphone.
    ref
      ..listenManual<MatchCheckSession>(
        matchCheckControllerProvider,
        _onSession,
      )
      ..listenManual<List<MatchCheckRow>>(matchCheckRowsProvider, _onRows);
    WidgetsBinding.instance.addPostFrameCallback((Duration _) {
      if (!mounted) {
        return;
      }
      _focusWait = Timer(kMatchCheckFocusWait, _setStartFocus);
      unawaited(ref.read(matchCheckControllerProvider.notifier).open());
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_watchesRoute) {
      return;
    }
    final ModalRoute<Object?>? route = ModalRoute.of(context);
    if (route != null) {
      _watchesRoute = true;
      // Closing starts an animation with the test still on screen; the
      // microphone does not wait for it.
      unawaited(route.popped.then((Object? _) => _stopTest()));
    }
  }

  @override
  void dispose() {
    _focusWait?.cancel();
    _stopTest();
    super.dispose();
  }

  void _stopTest() => unawaited(
    _monitor.stop().catchError((Object error, StackTrace stackTrace) {
      talker.warning(
        '[MatchCheck] Stopping the test failed',
        error,
        stackTrace,
      );
    }),
  );

  void _onSession(MatchCheckSession? previous, MatchCheckSession next) {
    if (next.micTestActive) {
      // Every test has a result worth hearing, also when it is the same as
      // the last one's.
      _unspoken[MatchCheckRowId.micLevel] = MatchCheckStatus.unknown;
    }
    // A failed press speaks for itself, in the line under the row.
    _unspoken.removeWhere(
      (MatchCheckRowId id, MatchCheckStatus _) => next.failedRows.contains(id),
    );
    _setStartFocusWhenRead();
  }

  /// Remembers that the player acted on row [id], before the action runs.
  void _touch(MatchCheckRowId id) {
    for (final MatchCheckRow row in ref.read(matchCheckRowsProvider)) {
      if (row.id == id) {
        _unspoken[id] = row.status;
      }
    }
  }

  // Which row has the first problem is known only once the readings are in.
  void _setStartFocusWhenRead() {
    if (_hasStartFocus ||
        !ref.read(matchCheckControllerProvider).isRead ||
        ref
            .read(matchCheckRowsProvider)
            .any(
              (MatchCheckRow row) => row.reason == MatchCheckReason.checking,
            )) {
      return;
    }
    // After the frame that shows the button.
    WidgetsBinding.instance
      ..addPostFrameCallback((Duration _) => _setStartFocus())
      ..ensureVisualUpdate();
  }

  void _setStartFocus() {
    if (_hasStartFocus || !mounted) {
      return;
    }
    _hasStartFocus = true;
    _focusWait?.cancel();
    // Anything focused in the dialog by now is where the player went.
    if (FocusScope.of(context).focusedChild == null) {
      _focusFirstProblem();
    }
  }

  void _focusFirstProblem() {
    for (final MatchCheckRow row in ref.read(matchCheckRowsProvider)) {
      if (row.status == MatchCheckStatus.attention &&
          row.action != null &&
          (_areas[row.id]?.currentState?.focusButton() ?? false)) {
        return;
      }
    }
    widget.focusClose?.call();
  }

  void _onRows(List<MatchCheckRow>? previous, List<MatchCheckRow> next) {
    if (!mounted) {
      return;
    }
    final Map<MatchCheckRowId, MatchCheckReason> before =
        <MatchCheckRowId, MatchCheckReason>{
          for (final MatchCheckRow row in previous ?? const <MatchCheckRow>[])
            row.id: row.reason,
        };
    for (final MatchCheckRow row in next) {
      _speakResult(row, reasonBefore: before[row.id]);
    }
    _setStartFocusWhenRead();
  }

  void _speakResult(MatchCheckRow row, {MatchCheckReason? reasonBefore}) {
    final MatchCheckStatus? statusBefore = _unspoken[row.id];
    if (statusBefore == null || _isWaiting(row.reason)) {
      return;
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    if (row.reason == MatchCheckReason.outputAwaiting) {
      if (reasonBefore != MatchCheckReason.outputAwaiting) {
        _announce(l10n.partyMatchCheckOutputQuestion);
      }
      return;
    }
    if (row.reason == MatchCheckReason.levelNotRun ||
        row.reason == MatchCheckReason.levelSaySomething ||
        row.reason == MatchCheckReason.levelHeardInCall) {
      // The test ended without a result, or a call took over.
      _unspoken.remove(row.id);
      return;
    }
    if (statusBefore == row.status) {
      return;
    }
    if (row.id == MatchCheckRowId.micLevel &&
        row.status != MatchCheckStatus.ok) {
      // The test may still be running, and speaking up can turn it.
      _unspoken[row.id] = row.status;
    } else {
      _unspoken.remove(row.id);
    }
    _announce(
      matchCheckRowSemantics(
        l10n,
        row,
        productName: ref.read(instanceRuntimeConfigProvider).productName,
      ),
    );
  }

  /// Whether a row with this reason is only on its way to a result.
  /// An unclear level is: it is what the start of a word looks like.
  static bool _isWaiting(MatchCheckReason reason) => switch (reason) {
    MatchCheckReason.checking ||
    MatchCheckReason.levelStarting ||
    MatchCheckReason.levelListening ||
    MatchCheckReason.levelUnclear ||
    MatchCheckReason.selfPending ||
    MatchCheckReason.linkConnecting ||
    MatchCheckReason.linkRestoring ||
    MatchCheckReason.gatewayConnecting ||
    MatchCheckReason.gatewayReconnecting => true,
    _ => false,
  };

  void _announce(String message) {
    final FlutterView? view = View.maybeOf(context);
    if (view == null) {
      return;
    }
    unawaited(
      ref.read(matchCheckAnnounceProvider)(
        view,
        message,
        Directionality.of(context),
      ),
    );
  }

  void _press(MatchCheckRowId id, MatchCheckAction action) {
    final MatchCheckTarget? target = matchCheckTargetFor(action);
    if (target != null) {
      // The page opens once the check is gone; see openMatchCheck.
      Navigator.of(context).pop(target);
      return;
    }
    _touch(id);
    unawaited(
      ref.read(matchCheckControllerProvider.notifier).runAction(id, action),
    );
  }

  void _answer({required bool heard}) {
    _touch(MatchCheckRowId.output);
    ref
        .read(matchCheckControllerProvider.notifier)
        .answerTestSound(heard: heard);
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    final List<MatchCheckRow> rows = ref.watch(matchCheckRowsProvider);
    final MatchCheckSession session = ref.watch(matchCheckControllerProvider);
    final bool inCall = ref.watch(
      matchCheckInputsProvider.select((MatchCheckInputs i) => i.inCall),
    );
    final layout = context.layout;
    // Top to bottom, row by row: the default order would sort the buttons of
    // a wide row by their height on screen.
    return FocusTraversalGroup(
      policy: WidgetOrderTraversalPolicy(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _SummaryLine(summary: matchCheckSummary(rows)),
          for (final MatchCheckRow row in rows) ...<Widget>[
            SizedBox(height: layout.s2),
            _MatchCheckRowTile(
              key: ValueKey<MatchCheckRowId>(row.id),
              row: row,
              title: matchCheckRowTitle(l10n, row.id),
              reason: matchCheckReasonText(l10n, row, productName: productName),
              isBusy: session.busyRows.contains(row.id),
              hasFailed: session.failedRows.contains(row.id),
              areaKey: _areas[row.id]!,
              onAction: (MatchCheckAction action) => _press(row.id, action),
              onAnswer: _answer,
              // Never in a call: the call has the microphone.
              below: row.id == MatchCheckRowId.micLevel && !inCall
                  ? ref.watch(matchCheckMicTestBuilderProvider)(_monitor)
                  : null,
            ),
          ],
        ],
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({required this.summary});

  final MatchCheckSummary summary;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Semantics(
            header: true,
            child: Text(
              matchCheckHeadlineText(l10n, summary),
              style: context.textStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.textPrimary,
              ),
            ),
          ),
          if (summary.alertCount > 0)
            Text(
              l10n.partyMatchCheckSummaryAlerts(summary.alertCount),
              style: context.textStyles.bodySmall.copyWith(
                color: _readable(context, colors.textSecondary),
              ),
            ),
        ],
      ),
    );
  }
}

/// The colour of the window behind the rows.
Color _modalSurface(BuildContext context) =>
    DialogTheme.of(context).backgroundColor ??
    context.colors.backgroundSecondary;

final Map<(Color, Color, double), Color> _contrastCache =
    <(Color, Color, double), Color>{};

Color _lift(Color foreground, Color background, double minimum) {
  // Two or three themes at most, each with a handful of colours.
  if (_contrastCache.length > 64) {
    _contrastCache.clear();
  }
  return _contrastCache.putIfAbsent((
    foreground,
    background,
    minimum,
  ), () => ensureContrast(foreground, background, minimum));
}

Color _readable(BuildContext context, Color color) =>
    _lift(color, _modalSurface(context), kWcagMinimumTextContrast);

class _MatchCheckRowTile extends StatelessWidget {
  const _MatchCheckRowTile({
    required this.row,
    required this.title,
    required this.reason,
    required this.isBusy,
    required this.hasFailed,
    required this.areaKey,
    required this.onAction,
    required this.onAnswer,
    required this.below,
    super.key,
  });

  final MatchCheckRow row;
  final String title;
  final String reason;
  final bool isBusy;
  final bool hasFailed;
  final GlobalKey<_FocusAreaState> areaKey;
  final void Function(MatchCheckAction action) onAction;
  final void Function({required bool heard}) onAnswer;

  /// Shown under the row: the microphone test.
  final Widget? below;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final String status = matchCheckStatusLabel(l10n, row.status);
    final Widget? buttons = _buttons(l10n);
    final bool largeText =
        MediaQuery.textScalerOf(context).scale(100) >=
        100 * kMatchCheckStackedTextScale;
    // The label names the row for a screen reader; the buttons and the
    // microphone test stay stops of their own inside it.
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: l10n.partyMatchCheckRowSemantics(title, status, reason),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final bool stacked =
              largeText || constraints.maxWidth < kMatchCheckWideRowWidth;
          // The same area whichever way the row is laid out, so a resize
          // never drops the keyboard's place.
          final Widget area = _FocusArea(
            key: areaKey,
            // "Play again": a held or repeated Enter must not answer the
            // question by itself.
            startsAtLast: row.reason == MatchCheckReason.outputAwaiting,
            child: buttons ?? const SizedBox.shrink(),
          );
          final Widget text = _RowText(
            status: row.status,
            statusLabel: status,
            title: title,
            reason: reason,
          );
          return Padding(
            padding: EdgeInsets.symmetric(vertical: layout.s2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                if (stacked ||
                    row.reason == MatchCheckReason.outputAwaiting) ...<Widget>[
                  text,
                  if (buttons != null) SizedBox(height: layout.s2),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: _RowText.indent,
                    ),
                    child: area,
                  ),
                ] else
                  Row(
                    children: <Widget>[
                      Expanded(child: text),
                      if (buttons != null) SizedBox(width: layout.s3),
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: constraints.maxWidth / 2,
                        ),
                        child: area,
                      ),
                    ],
                  ),
                if (hasFailed)
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                      start: _RowText.indent,
                      top: layout.s1,
                    ),
                    child: Semantics(
                      container: true,
                      liveRegion: true,
                      child: Text(
                        l10n.partyMatchCheckActionFailed,
                        style: context.textStyles.bodySmall.copyWith(
                          color: _readable(context, context.colors.textDanger),
                        ),
                      ),
                    ),
                  ),
                if (below != null)
                  Padding(
                    padding: EdgeInsets.only(top: layout.s2),
                    child: below,
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget? _buttons(FluxerLocalizations l10n) {
    if (row.reason == MatchCheckReason.outputAwaiting) {
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        children: <Widget>[
          _button(
            l10n.partyMatchCheckYes,
            onPressed: () => onAnswer(heard: true),
          ),
          _button(
            l10n.partyMatchCheckNo,
            onPressed: () => onAnswer(heard: false),
          ),
          _button(
            l10n.partyMatchCheckPlayAgain,
            onPressed: () => onAction(MatchCheckAction.playTestSound),
          ),
        ],
      );
    }
    final MatchCheckAction? action = row.action;
    if (action == null) {
      return null;
    }
    return Align(
      alignment: AlignmentDirectional.centerStart,
      widthFactor: 1,
      heightFactor: 1,
      child: _button(
        matchCheckActionLabel(l10n, action),
        isLoading: isBusy,
        onPressed: () => onAction(action),
      ),
    );
  }

  Widget _button(
    String label, {
    required VoidCallback onPressed,
    bool isLoading = false,
  }) => FluxerButton.secondary(
    size: FluxerButtonSize.small,
    fitContent: true,
    label: label,
    isLoading: isLoading,
    onPressed: onPressed,
  );
}

/// Icon, title, status word and reason. Hidden from screen readers, which
/// get the same words as the row's label.
class _RowText extends StatelessWidget {
  const _RowText({
    required this.status,
    required this.statusLabel,
    required this.title,
    required this.reason,
  });

  static const double _iconSize = 22;
  static const double _iconGap = 10;

  /// Where the text starts; what belongs to it lines up there.
  static const double indent = _iconSize + _iconGap;

  final MatchCheckStatus status;
  final String statusLabel;
  final String title;
  final String reason;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    // Three different shapes, so the icon reads without its colour.
    final (PhosphorIconData icon, Color color) = switch (status) {
      MatchCheckStatus.ok => (
        PhosphorIconsFill.checkCircle,
        colors.accentSuccess,
      ),
      MatchCheckStatus.attention => (
        PhosphorIconsFill.warning,
        colors.statusWarning,
      ),
      MatchCheckStatus.unknown => (
        PhosphorIconsBold.question,
        colors.textSecondary,
      ),
    };
    return ExcludeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          PhosphorIcon(
            icon,
            size: _iconSize,
            color: _lift(
              color,
              _modalSurface(context),
              kWcagMinimumNonTextContrast,
            ),
          ),
          const SizedBox(width: _iconGap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Wrap(
                  spacing: context.layout.s2,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Text(
                      title,
                      style: textStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colors.textPrimary,
                      ),
                    ),
                    Text(
                      statusLabel,
                      style: textStyles.bodySmall.copyWith(
                        color: _readable(context, color),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Text(
                  reason,
                  style: textStyles.bodySmall.copyWith(
                    color: _readable(context, colors.textSecondary),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Keeps the keyboard's place on a row whose button changes.
///
/// Pressing a button often makes it disappear, turn into another one, or go
/// idle for a moment. The keyboard focus would then fall back to the window
/// and the next Tab would start at the top. This holds it here instead.
class _FocusArea extends StatefulWidget {
  const _FocusArea({required this.child, this.startsAtLast = false, super.key});

  final Widget child;

  /// Whether the keyboard goes to the last button here, not to the first.
  final bool startsAtLast;

  @override
  State<_FocusArea> createState() => _FocusAreaState();
}

class _FocusAreaState extends State<_FocusArea> {
  final FocusNode _node = FocusNode(
    skipTraversal: true,
    debugLabel: 'MatchCheckFocusArea',
  );

  /// What had the keyboard here at the last change, or null.
  FocusNode? _held;

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addListener(_onFocusMoved);
  }

  @override
  void didUpdateWidget(_FocusArea oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_node.hasPrimaryFocus) {
      // The button is back, or another one took its place.
      WidgetsBinding.instance.addPostFrameCallback((Duration _) {
        if (mounted && _node.hasPrimaryFocus) {
          focusButton();
        }
      });
    }
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_onFocusMoved);
    _node.dispose();
    super.dispose();
  }

  /// Moves the keyboard to the button here that takes it: the first, or the
  /// last with [_FocusArea.startsAtLast]. False when there is none.
  bool focusButton() {
    final List<FocusNode> buttons = <FocusNode>[
      for (final FocusNode node in _node.descendants)
        if (node.canRequestFocus && !node.skipTraversal) node,
    ];
    if (buttons.isEmpty) {
      return false;
    }
    (widget.startsAtLast ? buttons.last : buttons.first).requestFocus();
    return true;
  }

  void _onFocusMoved() {
    if (_node.hasFocus) {
      _held = FocusManager.instance.primaryFocus;
      return;
    }
    final FocusNode? held = _held;
    _held = null;
    if (held == null || !mounted) {
      return;
    }
    // A button that went away or was switched off did not lose the keyboard
    // to anyone: Flutter handed it back to whatever had it before, often
    // several rows away. Any other move is the player's.
    final bool buttonGone = held.parent == null || !held.canRequestFocus;
    if (!buttonGone || !(ModalRoute.of(context)?.isCurrent ?? true)) {
      return;
    }
    if (!focusButton()) {
      _node.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) => Focus(
    focusNode: _node,
    skipTraversal: true,
    includeSemantics: false,
    child: widget.child,
  );
}

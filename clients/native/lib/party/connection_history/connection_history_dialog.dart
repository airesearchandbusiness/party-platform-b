import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/connection_history/connection_history_provider.dart';
import 'package:fluxer_app/party/connection_history/connection_history_setting.dart';
import 'package:fluxer_app/party/connection_history/connection_history_strip.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';
import 'package:fluxer_app/party/connection_history/history_text.dart';
import 'package:fluxer_app/party/connection_history/history_timeline.dart';
import 'package:fluxer_app/party/connection_history/history_verdict.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';

/// Opens the connection history: the running call and the last few.
Future<void> showConnectionHistory(BuildContext context) =>
    FluxerModal.show<void>(
      context,
      title: FluxerLocalizations.of(context).partyConnectionHistoryTitle,
      size: FluxerModalSize.medium,
      useRootNavigator: true,
      builder: (BuildContext dialogContext, VoidCallback close) =>
          const ConnectionHistoryView(),
    );

/// The content of the dialog. A snapshot: it is brought up to date when it
/// opens and whenever the player picks another call or part of a call, so
/// that nothing moves while they read.
class ConnectionHistoryView extends ConsumerStatefulWidget {
  const ConnectionHistoryView({super.key});

  @override
  ConsumerState<ConnectionHistoryView> createState() =>
      _ConnectionHistoryViewState();
}

class _ConnectionHistoryViewState extends ConsumerState<ConnectionHistoryView> {
  /// The start of the open call; null for the newest.
  DateTime? _open;
  HistoryWindow _window = HistoryWindow.lastFiveMinutes;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _refresh();
      if (mounted) {
        // Stays with this call if another one starts meanwhile.
        _open = ref
            .read(connectionHistoryProvider)
            .calls
            .firstOrNull
            ?.startedAt;
      }
    });
  }

  void _refresh() {
    if (mounted) {
      ref.read(connectionHistoryProvider.notifier).refresh();
    }
  }

  void _openCall(CallHistory call) {
    setState(() => _open = call.startedAt);
    _refresh();
  }

  void _pickWindow(HistoryWindow window) {
    setState(() => _window = window);
    _refresh();
  }

  CallHistory? _openOf(List<CallHistory> calls) {
    for (final CallHistory call in calls) {
      if (call.startedAt == _open) {
        return call;
      }
    }
    return calls.firstOrNull;
  }

  Future<void> _copy() async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final Toast toast = ref.read(toastProvider.notifier);
    _refresh();
    final CallHistory? call = _openOf(
      ref.read(connectionHistoryProvider).calls,
    );
    if (call == null) {
      return;
    }
    try {
      await copyToClipboard(
        context: context,
        value: buildConnectionReport(l10n, call, _window, clock.now()),
        message: l10n.partyConnectionHistoryCopied,
      );
    } on Object catch (error, stackTrace) {
      // copyToClipboard does not catch a clipboard another program holds.
      talker.warning('[Party][History] Copy', error, stackTrace);
      if (mounted) {
        toast.show(
          FluxerToast(
            message: l10n.partyConnectionHistoryCopyFailed,
            variant: FluxerToastVariant.danger,
          ),
        );
      }
    }
  }

  Future<void> _clear() async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final ConnectionHistoryNotifier store = ref.read(
      connectionHistoryProvider.notifier,
    );
    final bool? cleared = await FluxerConfirmModal.show(
      context,
      title: l10n.partyConnectionHistoryClearTitle,
      description: l10n.partyConnectionHistoryClearBody,
      confirmLabel: l10n.partyConnectionHistoryClear,
      isDanger: true,
      useRootNavigator: true,
      onConfirm: store.clear,
    );
    if ((cleared ?? false) && mounted) {
      setState(() => _open = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final double gap = context.layout.s4;
    if (!ref.watch(partySettingProvider(kPartyConnectionHistory))) {
      return _Message(l10n.partyConnectionHistoryOff);
    }
    final List<CallHistory> calls = ref.watch(connectionHistoryProvider).calls;
    final CallHistory? open = _openOf(calls);
    final DateTime now = clock.now();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (!ref.watch(partyMeasuredLinkQualityEnabledProvider)) ...<Widget>[
          _Message(
            l10n.partyConnectionHistoryMeasuringOff(
              l10n.partyLinkQualitySwitchLabel,
            ),
          ),
          SizedBox(height: gap),
        ],
        if (open == null)
          _Message(
            l10n.partyConnectionHistoryEmpty(
              ref.watch(
                instanceRuntimeConfigProvider.select(
                  (config) => config.productName,
                ),
              ),
            ),
          )
        else ...<Widget>[
          for (final CallHistory call in calls) ...<Widget>[
            _CallHeader(
              key: ValueKey<DateTime>(call.startedAt),
              title: historyCallTitle(l10n, call, now),
              open: identical(call, open),
              onTap: () => _openCall(call),
            ),
            if (identical(call, open))
              Padding(
                padding: EdgeInsets.symmetric(vertical: context.layout.s2),
                child: _CallBody(
                  call: call,
                  window: _window,
                  now: now,
                  onWindow: _pickWindow,
                ),
              ),
          ],
          SizedBox(height: gap),
          Wrap(
            spacing: context.layout.s2,
            runSpacing: context.layout.s2,
            children: <Widget>[
              FluxerButton.secondary(
                fitContent: true,
                icon: PhosphorIconsBold.copy,
                label: l10n.partyConnectionHistoryCopy,
                onPressed: () => unawaited(_copy()),
              ),
              FluxerButton.dangerSecondary(
                fitContent: true,
                icon: PhosphorIconsBold.trash,
                label: l10n.partyConnectionHistoryClear,
                onPressed: () => unawaited(_clear()),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _Message extends StatelessWidget {
  const _Message(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: context.textStyles.bodySmall.copyWith(
      color: context.colors.textSecondary,
      height: 1.4,
    ),
  );
}

/// The row that opens a call. One call is always open; pressing it reads it
/// again.
class _CallHeader extends StatelessWidget {
  const _CallHeader({
    required this.title,
    required this.open,
    required this.onTap,
    super.key,
  });

  final String title;
  final bool open;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => FluxerTappable(
    onTap: onTap,
    expanded: open,
    semanticLabel: title,
    excludeChildSemantics: true,
    minSize: Size(0, context.layout.touchTargetMin),
    focusRingRadius: context.layout.radiusMd,
    builder: (BuildContext context, Set<WidgetState> states) {
      final colors = context.colors;
      return ColoredBox(
        color: states.contains(WidgetState.hovered)
            ? colors.backgroundModifierHover
            : Colors.transparent,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: context.layout.s2),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  title,
                  style: context.textStyles.bodyMedium.copyWith(
                    color: colors.textPrimary,
                    fontWeight: open ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(width: context.layout.s2),
              PhosphorIcon(
                open ? PhosphorIconsBold.caretUp : PhosphorIconsBold.caretDown,
                size: 16,
                color: colors.textSecondary,
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _CallBody extends ConsumerWidget {
  const _CallBody({
    required this.call,
    required this.window,
    required this.now,
    required this.onWindow,
  });

  final CallHistory call;
  final HistoryWindow window;
  final DateTime now;
  final ValueChanged<HistoryWindow> onWindow;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final HistoryVerdict verdict = judgeConnection(call, window);
    final HistoryTotals totals = historyTotals(call, window);
    final (:List<HistoryMoment> moments, :int omitted) = historyMoments(
      call,
      window: window,
    );
    final ({String roundTrip, String loss, String jitter}) peaks =
        historyPeakTexts(l10n, totals.sum);
    final double gap = context.layout.s4;
    final TextStyle small = context.textStyles.bodySmall.copyWith(
      color: context.colors.textSecondary,
      height: 1.4,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          historyVerdictText(l10n, verdict),
          style: context.textStyles.bodyMedium.copyWith(
            color: context.colors.textPrimary,
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        if (verdict.needsNote) ...<Widget>[
          SizedBox(height: context.layout.s1),
          Text(l10n.partyConnectionHistoryNote, style: small),
        ],
        SizedBox(height: gap),
        _WindowChoice(value: window, onChanged: onWindow),
        SizedBox(height: gap),
        if (!call.direct) ...<Widget>[
          _Timeline(call: call, window: window, totals: totals),
          if (totals.msOf(HistoryState.unknown) >=
              kHistoryBaseSlice.inMilliseconds) ...<Widget>[
            SizedBox(height: context.layout.s2),
            Text(
              l10n.partyConnectionHistoryGapNote(
                ref.watch(
                  instanceRuntimeConfigProvider.select(
                    (config) => config.productName,
                  ),
                ),
              ),
              style: small,
            ),
          ],
          SizedBox(height: gap),
          FluxerFieldLabel(l10n.partyConnectionHistoryPeaksTitle),
          _ValueRow(l10n.partyLinkQualityRoundTripLabel, peaks.roundTrip),
          _ValueRow(l10n.partyLinkQualityLossLabel, peaks.loss),
          _ValueRow(l10n.partyLinkQualityJitterLabel, peaks.jitter),
          SizedBox(height: gap),
        ],
        FluxerFieldLabel(l10n.partyConnectionHistoryMomentsTitle),
        _ValueRow(
          l10n.partyConnectionHistoryReconnectsLabel,
          historyReconnectsText(l10n, totals),
        ),
        if (moments.isEmpty)
          Text(l10n.partyConnectionHistoryMomentsNone, style: small),
        for (final HistoryMoment moment in moments)
          Padding(
            padding: EdgeInsets.only(top: context.layout.s1),
            child: Text(
              historyMomentText(l10n, call, moment, now),
              style: small.copyWith(color: context.colors.textPrimary),
            ),
          ),
        if (omitted > 0)
          Padding(
            padding: EdgeInsets.only(top: context.layout.s1),
            child: Text(
              l10n.partyConnectionHistoryMomentsOmitted(omitted),
              style: small,
            ),
          ),
      ],
    );
  }
}

/// Which part of the call to show. Looks like [FluxerRadioGroup], whose
/// desktop options cannot be reached with the keyboard.
class _WindowChoice extends StatelessWidget {
  const _WindowChoice({required this.value, required this.onChanged});

  final HistoryWindow value;
  final ValueChanged<HistoryWindow> onChanged;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        FluxerFieldLabel(l10n.partyConnectionHistoryWindowLabel),
        SizedBox(height: context.layout.s1),
        Wrap(
          spacing: context.layout.s4,
          children: <Widget>[
            for (final HistoryWindow window in HistoryWindow.values)
              _option(context, window, historyWindowText(l10n, window)),
          ],
        ),
      ],
    );
  }

  Widget _option(BuildContext context, HistoryWindow window, String label) {
    final bool selected = window == value;
    return Semantics(
      inMutuallyExclusiveGroup: true,
      child: FluxerTappable(
        button: false,
        checked: selected,
        semanticLabel: label,
        excludeChildSemantics: true,
        minSize: Size(0, context.layout.touchTargetMin),
        onTap: () => onChanged(window),
        builder: (BuildContext context, Set<WidgetState> states) => Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            FluxerRadioIndicator(selected: selected),
            SizedBox(width: context.layout.s2),
            Flexible(
              child: Text(
                label,
                style: context.textStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w500,
                  color: selected || states.contains(WidgetState.hovered)
                      ? context.colors.textPrimary
                      : context.colors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  const _Timeline({
    required this.call,
    required this.window,
    required this.totals,
  });

  final CallHistory call;
  final HistoryWindow window;
  final HistoryTotals totals;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final HistoryStripColors colors = HistoryStripColors.of(context);
    final TextStyle caption = context.textStyles.timestamp.copyWith(
      color: context.colors.textSecondary,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        ConnectionHistoryStrip(
          call: call,
          window: window,
          colors: colors,
          semanticLabel: l10n.partyConnectionHistoryStripLabel(
            historySharesText(l10n, totals),
          ),
        ),
        SizedBox(height: context.layout.s1),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Flexible(
              child: Text(
                l10n.partyConnectionHistoryAxisStart(
                  historyDurationText(
                    l10n,
                    Duration(milliseconds: totals.windowMs),
                  ),
                ),
                style: caption,
              ),
            ),
            SizedBox(width: context.layout.s2),
            Flexible(
              child: Text(
                call.endedAt == null
                    ? l10n.partyConnectionHistoryAxisNow
                    : l10n.partyConnectionHistoryAxisEnd,
                textAlign: TextAlign.end,
                style: caption,
              ),
            ),
          ],
        ),
        SizedBox(height: context.layout.s2),
        Wrap(
          spacing: context.layout.s3,
          runSpacing: context.layout.s1,
          children: <Widget>[
            for (final HistoryState state in _legend)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  HistoryStateSwatch(state: state, colors: colors),
                  SizedBox(width: context.layout.s1),
                  Flexible(
                    child: Text(historyStateText(l10n, state), style: caption),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

/// Always all of them, so that the legend stays where it is.
const List<HistoryState> _legend = <HistoryState>[
  HistoryState.good,
  HistoryState.ratedFine,
  HistoryState.fair,
  HistoryState.poor,
  HistoryState.dropped,
  HistoryState.unknown,
];

class _ValueRow extends StatelessWidget {
  const _ValueRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Padding(
      padding: EdgeInsets.only(top: context.layout.s1),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Flexible(
            child: Text(
              label,
              style: context.textStyles.bodySmall.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
          ),
          SizedBox(width: context.layout.s3),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: context.textStyles.bodySmall.copyWith(
                color: context.colors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/scheduler.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/utils/attachments/attachment_display_utils.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_autofocus.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/quiet_status/game_mode_summary.dart'
    show announceToScreenReader;
import 'package:fluxer_app/party/upload_fit/upload_fit_session.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Offers the smaller copies of [session] and starts making them. True when
/// the player agreed; anything else means nothing may be attached.
Future<bool?> showUploadFitDialog(
  BuildContext context, {
  required UploadFitSession session,
  required int maxFileBytes,
  @visibleForTesting
  void Function(String message) announce = announceToScreenReader,
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  Widget button(
    Widget Function(BuildContext context, UploadFitState state) build,
  ) => ValueListenableBuilder<UploadFitState>(
    valueListenable: session.state,
    builder: (BuildContext context, UploadFitState state, _) =>
        build(context, state),
  );
  return FluxerModal.show<bool>(
    context,
    title: l10n.partyUploadFitDialogTitle,
    centered: true,
    useRootNavigator: true,
    builder: (BuildContext context, VoidCallback close) => ConstrainedBox(
      constraints: BoxConstraints(maxHeight: _bodyMaxHeight(context)),
      child: SingleChildScrollView(
        child: _UploadFitBody(
          session: session,
          maxFileBytes: maxFileBytes,
          announce: announce,
        ),
      ),
    ),
    actionsBuilder: (void Function([bool? result]) pop) => <Widget>[
      button(
        (BuildContext context, UploadFitState state) => FluxerAutofocus(
          // The new key makes the button ask for focus again once it can be
          // pressed. That is refused if the player has moved focus since.
          key: ValueKey<(bool, bool)>((
            state.canConfirm,
            state.nothingToAttach,
          )),
          child: state.nothingToAttach
              ? FluxerButton.secondary(
                  onPressed: () => pop(false),
                  label: l10n.uiClose,
                )
              : FluxerButton.primary(
                  onPressed: state.canConfirm ? () => pop(true) : null,
                  label: state.attachCount == 1
                      ? l10n.partyUploadFitAttachOne
                      : l10n.partyUploadFitAttachMany(state.attachCount),
                ),
        ),
      ),
      const SizedBox(height: 8),
      button(
        (BuildContext context, UploadFitState state) => state.nothingToAttach
            ? const SizedBox.shrink()
            : FluxerButton.secondary(
                onPressed: () => pop(false),
                label: l10n.cancel,
              ),
      ),
    ],
  );
}

/// The shared modal leaves room for a one-line title and one row of buttons.
/// In a narrow window both take two, and a long list would push the buttons
/// out of the window, so here the list scrolls sooner. This reserves the most
/// the modal can need: only its text grows with the text size, the paddings
/// and the smallest button height do not.
double _bodyMaxHeight(BuildContext context) {
  final MediaQueryData media = MediaQuery.of(context);
  final layout = context.layout;
  // Above and below the dialog, or a tall status bar if that takes more.
  final double outside = math.max(48, media.viewPadding.top + layout.s2);
  // Around the title (2), under the body (1) and around the buttons (2).
  final double paddings = layout.s4 * 5 + media.viewPadding.bottom;
  // The title has at most two lines. Beside it is a close button.
  final double title = math.max(44, media.textScaler.scale(18) * 1.4 * 2);
  final double buttons = math.max(44, media.textScaler.scale(14) * 1.5) * 2 + 8;
  return math.max(
    0,
    media.size.height -
        media.viewInsets.bottom -
        outside -
        paddings -
        title -
        buttons,
  );
}

class _UploadFitBody extends StatefulWidget {
  const _UploadFitBody({
    required this.session,
    required this.maxFileBytes,
    required this.announce,
  });

  final UploadFitSession session;
  final int maxFileBytes;
  final void Function(String message) announce;

  @override
  State<_UploadFitBody> createState() => _UploadFitBodyState();
}

class _UploadFitBodyState extends State<_UploadFitBody> {
  bool _announced = false;
  bool _closed = false;

  UploadFitState get _state => widget.session.state.value;

  @override
  void initState() {
    super.initState();
    widget.session.state.addListener(_onChange);
    // After the first frame, so the dialog is on screen before any work.
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        widget.session.start();
        _onChange();
      }
    });
  }

  @override
  void dispose() {
    widget.session.state.removeListener(_onChange);
    super.dispose();
  }

  void _onChange() {
    if (_state.cancelled) {
      _closeSelf();
    } else if (_state.finished && !_announced) {
      _announced = true;
      widget.announce(_outcome(FluxerLocalizations.of(context)));
    }
  }

  /// The offer went away under the dialog: the account changed.
  void _closeSelf() {
    if (_closed) {
      return;
    }
    _closed = true;
    void close() {
      if (mounted) {
        closeFluxerDesktopRoute(context, Navigator.of(context));
      }
    }

    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      SchedulerBinding.instance.addPostFrameCallback((_) => close());
    } else {
      close();
    }
  }

  String _outcome(FluxerLocalizations l10n) => _state.nothingToAttach
      ? l10n.partyUploadFitAnnounceNone
      : _state.readyCount == 1
      ? l10n.partyUploadFitAnnounceReadyOne
      : l10n.partyUploadFitAnnounceReady(_state.readyCount);

  /// Why the dialog opened. When a file listed here is small enough by
  /// itself, it is the total that is over: some servers limit that too.
  String _reason(FluxerLocalizations l10n, UploadFitState state) {
    final String limit = formatAttachmentByteSize(widget.maxFileBytes) ?? '0 B';
    final bool eachIsOver = state.items.every(
      (UploadFitItem item) => item.originalSize > widget.maxFileBytes,
    );
    return eachIsOver
        ? l10n.partyUploadFitDialogBody(state.items.length, limit)
        : l10n.partyUploadFitDialogBodyTogether(limit);
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<UploadFitState>(
    valueListenable: widget.session.state,
    builder: (BuildContext context, UploadFitState state, _) =>
        _buildBody(context, state),
  );

  Widget _buildBody(BuildContext context, UploadFitState state) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final TextStyle text = context.textStyles.bodySmall.copyWith(height: 1.4);
    final TextStyle muted = text.copyWith(color: context.colors.textSecondary);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(_reason(l10n, state), style: text),
        // Phones have no announcement call; there a live region says it.
        Semantics(
          container: true,
          liveRegion: true,
          label:
              state.finished &&
                  !state.cancelled &&
                  !MediaQuery.supportsAnnounceOf(context)
              ? _outcome(l10n)
              : null,
          child: const SizedBox(height: 1),
        ),
        for (final UploadFitItem item in state.items) ...<Widget>[
          SizedBox(height: layout.s3),
          _UploadFitRow(item: item, maxFileBytes: widget.maxFileBytes),
        ],
        SizedBox(height: layout.s3),
        if (state.nothingToAttach)
          Text(l10n.partyUploadFitAnnounceNone, style: text)
        else ...<Widget>[
          if (state.keptCount > 0) ...<Widget>[
            Text(l10n.partyUploadFitKeptCount(state.keptCount), style: text),
            SizedBox(height: layout.s2),
          ],
          Text(l10n.partyUploadFitOriginalNote, style: muted),
        ],
      ],
    );
  }
}

class _UploadFitRow extends StatelessWidget {
  const _UploadFitRow({required this.item, required this.maxFileBytes});

  final UploadFitItem item;
  final int maxFileBytes;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final colors = context.colors;
    final textStyles = context.textStyles;
    final UploadFitPhase phase = item.phase;
    final int? width = item.originalWidth;
    final int? height = item.originalHeight;
    final (String before, String after) = uploadFitSizeLabels(
      before: item.originalSize,
      after: phase is UploadFitReady ? phase.size : null,
      limit: maxFileBytes,
    );

    final String sizes;
    final String spokenSizes;
    if (width == null || height == null) {
      sizes = spokenSizes = before;
    } else if (phase is UploadFitReady) {
      sizes = l10n.partyUploadFitBeforeAfter(
        width,
        height,
        before,
        phase.width,
        phase.height,
        after,
      );
      spokenSizes = l10n.partyUploadFitBeforeAfterSpoken(
        width,
        height,
        before,
        phase.width,
        phase.height,
        after,
      );
    } else {
      sizes = l10n.partyUploadFitBefore(width, height, before);
      spokenSizes = l10n.partyUploadFitBeforeSpoken(width, height, before);
    }
    final String? status = switch (phase) {
      UploadFitQueued() => l10n.partyUploadFitWaiting,
      UploadFitWorking() => l10n.partyUploadFitWorking,
      UploadFitReady() => null,
      UploadFitFailed(:final UploadFitReason reason) ||
      UploadFitLeftOut(
        :final UploadFitReason reason,
      ) => uploadFitReasonText(l10n, reason),
    };
    final Widget? marker = switch (phase) {
      UploadFitQueued() || UploadFitReady() => null,
      UploadFitWorking() => const SizedBox.square(
        dimension: 20,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: FluxerLoadingSpinner(size: FluxerLoadingSpinnerSize.small),
        ),
      ),
      UploadFitFailed() || UploadFitLeftOut() => PhosphorIcon(
        PhosphorIconsFill.warningCircle,
        size: 16,
        color: colors.textPrimary,
      ),
    };
    final TextStyle detail = textStyles.bodySmall.copyWith(
      color: colors.textSecondary,
      height: 1.4,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    );

    return Semantics(
      container: true,
      excludeSemantics: true,
      label: <String>[item.name, spokenSizes, ?status].join('\n'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textStyles.label.copyWith(color: colors.textPrimary),
          ),
          // Always left to right: the arrow does not turn around by itself,
          // so in a right-to-left line it would point at the old size.
          Text(
            sizes,
            textDirection: TextDirection.ltr,
            textAlign: Directionality.of(context) == TextDirection.rtl
                ? TextAlign.right
                : TextAlign.left,
            style: detail,
          ),
          if (status != null)
            Padding(
              padding: EdgeInsets.only(top: layout.s1),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  if (marker != null) ...<Widget>[
                    marker,
                    SizedBox(width: layout.s2),
                  ],
                  Expanded(
                    child: Text(
                      status,
                      style: detail.copyWith(color: colors.textPrimary),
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

@visibleForTesting
String uploadFitReasonText(FluxerLocalizations l10n, UploadFitReason reason) =>
    switch (reason) {
      UploadFitReason.animated => l10n.partyUploadFitReasonAnimated,
      UploadFitReason.unsupportedType => l10n.partyUploadFitReasonUnsupported,
      UploadFitReason.tooLarge => l10n.partyUploadFitReasonTooLarge,
      UploadFitReason.unreadable => l10n.partyUploadFitReasonUnreadable,
      UploadFitReason.cannotFit => l10n.partyUploadFitReasonCannotFit,
      UploadFitReason.timedOut => l10n.partyUploadFitReasonTimedOut,
    };

/// The two sizes as text. When rounding hides a difference that matters
/// here ("25 MB" against a 25 MB limit), both get more decimals.
@visibleForTesting
(String before, String after) uploadFitSizeLabels({
  required int before,
  required int limit,
  int? after,
}) {
  String label(int bytes, int extra) {
    final String standard = formatAttachmentByteSize(bytes) ?? '0 B';
    final int space = standard.indexOf(' ');
    final String number = standard.substring(0, space);
    final String unit = standard.substring(space + 1);
    if (extra == 0 || unit == 'B') {
      return standard;
    }
    final int dot = number.indexOf('.');
    final int decimals = dot < 0 ? 0 : number.length - dot - 1;
    final double divisor = switch (unit) {
      'KB' => 1024,
      'MB' => 1024 * 1024,
      _ => 1024 * 1024 * 1024,
    };
    return '${(bytes / divisor).toStringAsFixed(decimals + extra)} $unit';
  }

  bool hidden(int other, int extra) =>
      other != before && label(before, extra) == label(other, extra);
  int extra = 0;
  while (extra < 2 &&
      (hidden(limit, extra) || (after != null && hidden(after, extra)))) {
    extra++;
  }
  return (label(before, extra), after == null ? '' : label(after, extra));
}

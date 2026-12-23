import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';
import 'package:fluxer_app/party/connection_history/history_timeline.dart';
import 'package:fluxer_app/party/theme/contrast.dart';

const double _kStripHeight = 40;

/// Width of a bar with its gap: wide enough to tell heights apart at a
/// glance.
const double _kColumnWidth = 6;

/// The colours of the timeline.
@immutable
class HistoryStripColors {
  const HistoryStripColors({
    required this.good,
    required this.fair,
    required this.poor,
    required this.unknown,
  });

  /// Lifts each colour until it stands out from [surface] as a graphic must
  /// (WCAG 1.4.11).
  factory HistoryStripColors.on(
    Color surface, {
    required Color good,
    required Color fair,
    required Color poor,
    required Color unknown,
  }) {
    Color lift(Color color) =>
        ensureContrast(color, surface, kWcagMinimumNonTextContrast);
    return HistoryStripColors(
      good: lift(good),
      fair: lift(fair),
      poor: lift(poor),
      unknown: lift(unknown),
    );
  }

  /// The theme's colours on the dialog the timeline is in.
  factory HistoryStripColors.of(BuildContext context) {
    final colors = context.colors;
    return HistoryStripColors.on(
      historyDialogSurface(context),
      good: colors.statusOnline,
      fair: colors.statusIdle,
      poor: colors.statusDanger,
      unknown: colors.textTertiary,
    );
  }

  final Color good;
  final Color fair;
  final Color poor;
  final Color unknown;

  Color forState(HistoryState state) => switch (state) {
    HistoryState.good || HistoryState.ratedFine => good,
    HistoryState.fair => fair,
    HistoryState.poor || HistoryState.dropped => poor,
    HistoryState.unknown => unknown,
  };

  @override
  bool operator ==(Object other) =>
      other is HistoryStripColors &&
      other.good == good &&
      other.fair == fair &&
      other.poor == poor &&
      other.unknown == unknown;

  @override
  int get hashCode => Object.hash(good, fair, poor, unknown);
}

/// The opaque colour of the dialog.
Color historyDialogSurface(BuildContext context) {
  final Color page = context.colors.backgroundPrimary.withValues(alpha: 1);
  final Color? dialog = DialogTheme.of(context).backgroundColor;
  return dialog == null ? page : compositeOver(dialog, page);
}

/// The timeline of [window] of [call], oldest at the reading start.
///
/// A state shows by height and pattern as well as by colour. The picture is
/// static and has one label, [semanticLabel], for screen readers.
class ConnectionHistoryStrip extends StatelessWidget {
  const ConnectionHistoryStrip({
    required this.call,
    required this.window,
    required this.colors,
    required this.semanticLabel,
    super.key,
  });

  final CallHistory call;
  final HistoryWindow window;
  final HistoryStripColors colors;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    image: true,
    label: semanticLabel,
    child: ExcludeSemantics(
      child: SizedBox(
        height: _kStripHeight,
        width: double.infinity,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) =>
              CustomPaint(
                painter: HistoryStripPainter(
                  states: resampleTimeline(
                    call,
                    window,
                    constraints.maxWidth ~/ _kColumnWidth,
                  ),
                  colors: colors,
                  textDirection: Directionality.of(context),
                ),
              ),
        ),
      ),
    ),
  );
}

/// A small sample of [state] for the legend.
class HistoryStateSwatch extends StatelessWidget {
  const HistoryStateSwatch({
    required this.state,
    required this.colors,
    super.key,
  });

  final HistoryState state;
  final HistoryStripColors colors;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox(
      width: _kColumnWidth * 2,
      height: 16,
      child: CustomPaint(
        painter: HistoryStripPainter(
          states: <HistoryState>[state],
          colors: colors,
          textDirection: Directionality.of(context),
        ),
      ),
    ),
  );
}

/// Paints one bar per state.
class HistoryStripPainter extends CustomPainter {
  const HistoryStripPainter({
    required this.states,
    required this.colors,
    required this.textDirection,
  });

  final List<HistoryState> states;
  final HistoryStripColors colors;
  final TextDirection textDirection;

  /// How much of the height a bar of [state] takes; null for no bar.
  static double? heightOf(HistoryState state) => switch (state) {
    HistoryState.good || HistoryState.ratedFine => 0.35,
    HistoryState.fair => 0.6,
    HistoryState.poor => 0.85,
    HistoryState.dropped => 1,
    HistoryState.unknown => null,
  };

  @override
  void paint(Canvas canvas, Size size) {
    if (states.isEmpty || size.isEmpty) {
      return;
    }
    final double step = size.width / states.length;
    final double gap = math.min(2, step / 3);
    for (final (int index, HistoryState state) in states.indexed) {
      final int column = textDirection == TextDirection.rtl
          ? states.length - 1 - index
          : index;
      final double left = column * step + gap / 2;
      final double width = step - gap;
      final Paint paint = Paint()..color = colors.forState(state);
      final double? share = heightOf(state);
      if (share == null) {
        canvas.drawRect(Rect.fromLTWH(left, size.height - 2, width, 2), paint);
        continue;
      }
      final Rect bar = Rect.fromLTRB(
        left,
        size.height * (1 - share),
        left + width,
        size.height,
      );
      switch (state) {
        case HistoryState.ratedFine:
          canvas.drawRect(
            bar.deflate(0.5),
            paint
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1,
          );
        case HistoryState.dropped:
          _hatch(canvas, bar, paint);
        case HistoryState.good:
        case HistoryState.fair:
        case HistoryState.poor:
        case HistoryState.unknown:
          canvas.drawRect(bar, paint);
      }
    }
  }

  /// Slanted stripes: a gap in the line, not a taller Poor.
  static void _hatch(Canvas canvas, Rect bar, Paint paint) {
    canvas
      ..save()
      ..clipRect(bar);
    paint
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    for (double y = bar.top; y < bar.bottom + bar.width; y += 4) {
      canvas.drawLine(
        Offset(bar.left, y),
        Offset(bar.right, y - bar.width),
        paint,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(HistoryStripPainter oldDelegate) =>
      !listEquals(oldDelegate.states, states) ||
      oldDelegate.colors != colors ||
      oldDelegate.textDirection != textDirection;
}

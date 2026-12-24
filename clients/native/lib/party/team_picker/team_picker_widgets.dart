import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// A section heading inside the picker dialog.
class TeamPickerHeading extends StatelessWidget {
  const TeamPickerHeading(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(
      text,
      style: context.textStyles.label.copyWith(
        color: context.colors.textPrimary,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}

enum TeamPickerNoticeTone { hint, problem, success }

/// One line about the state of the dialog. The tone has its own icon, so it
/// does not depend on colour.
class TeamPickerNotice extends StatelessWidget {
  const TeamPickerNotice(
    this.text, {
    this.tone = TeamPickerNoticeTone.hint,
    super.key,
  });

  final String text;
  final TeamPickerNoticeTone tone;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final (PhosphorIconData icon, Color color) = switch (tone) {
      TeamPickerNoticeTone.hint => (
        PhosphorIconsBold.info,
        colors.textSecondary,
      ),
      TeamPickerNoticeTone.problem => (
        PhosphorIconsFill.warningCircle,
        colors.statusWarning,
      ),
      TeamPickerNoticeTone.success => (
        PhosphorIconsFill.checkCircle,
        colors.accentSuccess,
      ),
    };
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: ExcludeSemantics(
            child: PhosphorIcon(icon, size: 16, color: color),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: context.textStyles.bodySmall.copyWith(
              color: tone == TeamPickerNoticeTone.hint
                  ? colors.textSecondary
                  : colors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}

/// A small icon button whose tooltip and spoken name are [label].
class TeamPickerIconButton extends StatelessWidget {
  const TeamPickerIconButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    super.key,
  });

  final PhosphorIconData icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    // The tooltip names the button; a label of its own would be read twice.
    child: FluxerTooltip(
      message: label,
      child: FluxerButton.ghost(
        icon: icon,
        isSquare: true,
        size: FluxerButtonSize.small,
        onPressed: onPressed,
      ),
    ),
  );
}

/// Below this width, measured in the player's text size, everything stacks.
const double _kTwoColumnWidth = 420;

/// [children] in two columns, read row by row, or in one where there is no
/// room for two.
class TeamPickerColumns extends StatelessWidget {
  const TeamPickerColumns({
    required this.children,
    this.spacing = 8,
    this.runSpacing = 8,
    super.key,
  });

  final List<Widget> children;
  final double spacing;
  final double runSpacing;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (BuildContext context, BoxConstraints constraints) {
      final double width = constraints.maxWidth;
      final bool twoColumns =
          width >= MediaQuery.textScalerOf(context).scale(_kTwoColumnWidth);
      return Wrap(
        spacing: spacing,
        runSpacing: runSpacing,
        children: <Widget>[
          for (final Widget child in children)
            SizedBox(
              key: child.key == null ? null : ValueKey<Key>(child.key!),
              width: twoColumns ? (width - spacing) / 2 : width,
              child: child,
            ),
        ],
      );
    },
  );
}

/// Passes the keyboard focus from [child] to the first control inside [next]
/// when [child] is switched off while it holds the focus. Without this the
/// focus is lost, and the next Tab lands somewhere unexpected.
class TeamPickerFocusHandoff extends StatefulWidget {
  const TeamPickerFocusHandoff({
    required this.enabled,
    required this.next,
    required this.child,
    super.key,
  });

  /// Whether [child] can hold the focus.
  final bool enabled;

  /// The node of a [TeamPickerFocusArea].
  final FocusNode next;
  final Widget child;

  @override
  State<TeamPickerFocusHandoff> createState() => _TeamPickerFocusHandoffState();
}

class _TeamPickerFocusHandoffState extends State<TeamPickerFocusHandoff> {
  bool _focused = false;

  @override
  void didUpdateWidget(TeamPickerFocusHandoff oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Focus elsewhere, also in a window above this one, is left alone.
    if (oldWidget.enabled && !widget.enabled && _focused) {
      WidgetsBinding.instance.addPostFrameCallback((Duration _) {
        if (mounted) {
          widget.next.traversalDescendants.firstOrNull?.requestFocus();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) => Focus(
    canRequestFocus: false,
    skipTraversal: true,
    includeSemantics: false,
    onFocusChange: (bool focused) => _focused = focused,
    child: widget.child,
  );
}

/// Marks where a [TeamPickerFocusHandoff] sends the focus.
class TeamPickerFocusArea extends StatelessWidget {
  const TeamPickerFocusArea({
    required this.node,
    required this.child,
    super.key,
  });

  final FocusNode node;
  final Widget child;

  @override
  Widget build(BuildContext context) => Focus(
    focusNode: node,
    canRequestFocus: false,
    skipTraversal: true,
    includeSemantics: false,
    child: child,
  );
}

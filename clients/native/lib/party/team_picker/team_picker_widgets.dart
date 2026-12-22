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

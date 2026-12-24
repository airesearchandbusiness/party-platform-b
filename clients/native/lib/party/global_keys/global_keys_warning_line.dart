import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// One warning line in the "Voice keys in games" section, read aloud when it
/// appears. Icon plus text, so it reads without colour.
class GlobalKeysWarningLine extends StatelessWidget {
  const GlobalKeysWarningLine(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: context.layout.s2),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(
              PhosphorIconsFill.warning,
              size: 16,
              color: colors.statusWarning,
            ),
            SizedBox(width: context.layout.s2),
            Expanded(
              child: Text(
                text,
                style: context.textStyles.smallText.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

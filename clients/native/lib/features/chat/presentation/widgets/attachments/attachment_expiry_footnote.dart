import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

// Party: plain text. Upstream linked to its own help centre on fluxer.com,
// which Party does not run, so the footnote is no longer a link.
class AttachmentExpiryFootnote extends StatelessWidget {
  const AttachmentExpiryFootnote({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text(
        text,
        style: context.textStyles.smallText.copyWith(
          fontSize: 10,
          height: 1.2,
          color: context.colors.textChatMuted,
        ),
      ),
    );
  }
}

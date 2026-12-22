import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/play_times/play_time_composer.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

enum ComposerAttachSource { gallery, files }

Future<ComposerAttachSource?> showComposerAttachSourceMenu(
  BuildContext context,
) async {
  final RenderBox? box = context.findRenderObject() as RenderBox?;
  final Offset position = box != null && box.hasSize
      ? box.localToGlobal(Offset(0, box.size.height))
      : Offset.zero;
  ComposerAttachSource? selected;
  // Party: looked up here, the menu itself is outside the composer.
  final VoidCallback? insertTime = partyPlayTimePickerOpener(context);
  await FluxerActionMenu.show(
    context,
    position: position,
    builder: (BuildContext menuContext, VoidCallback close) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(menuContext);
      return <Widget>[
        FluxerMenuItem(
          label: l10n.chatAttachmentSourceGallery,
          icon: PhosphorIconsFill.image,
          onPressed: () {
            selected = ComposerAttachSource.gallery;
            close();
          },
        ),
        FluxerMenuItem(
          label: l10n.chatAttachmentSourceBrowse,
          icon: PhosphorIconsBold.paperclip,
          onPressed: () {
            selected = ComposerAttachSource.files;
            close();
          },
        ),
        // Party: not an attachment, so nothing is selected.
        if (insertTime != null)
          FluxerMenuItem(
            label: l10n.partyPlayTimeInsert,
            icon: PhosphorIconsBold.clock,
            onPressed: () {
              close();
              insertTime();
            },
          ),
      ];
    },
  );
  return selected;
}

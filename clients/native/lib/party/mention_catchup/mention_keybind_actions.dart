import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

/// The previous/next mention keys: step to the adjacent loaded mention, or,
/// when there is none that way, say so in a short toast.
///
/// A key press that changes nothing on screen reads as a key that did not
/// register; the toast tells the player the key worked and there is simply
/// nothing further that way in what is loaded.
bool stepToAdjacentMention({
  required WidgetRef ref,
  required BuildContext context,
  required bool older,
}) {
  final bool jumped = ref
      .read(chatViewModelProvider.notifier)
      .jumpToAdjacentMention(older: older);
  if (!jumped && context.mounted) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    ref
        .read(toastProvider.notifier)
        .show(
          FluxerToast(
            message: older
                ? l10n.partyMentionNoOlderLoaded
                : l10n.partyMentionNoNewerLoaded,
          ),
        );
  }
  return jumped;
}

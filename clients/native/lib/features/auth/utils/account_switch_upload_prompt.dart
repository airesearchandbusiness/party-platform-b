import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';

bool _asking = false;

/// Party: asks before a switch that would cancel files the current account is
/// still sending. Returns whether to go on.
///
/// Where nobody would see the question, such as behind a game, the switch goes
/// on and the chat shows a notice after it. [windowRevealed] is for callers
/// that have just brought the window up: it may not have the focus yet.
Future<bool> confirmAccountSwitchDuringUpload(
  ProviderContainer container, {
  bool windowRevealed = false,
}) async {
  if (!container.read(chatViewModelProvider.exists) ||
      container
          .read(chatViewModelProvider.notifier)
          .partyUploadsUnderWay()
          .isEmpty) {
    return true;
  }
  if (_asking) {
    return false;
  }
  final BuildContext? context = rootNavigatorKey.currentContext;
  final bool unseen =
      !windowRevealed &&
      container.read(desktopWindowShownProvider) != null &&
      container.read(rawWindowAttentionProvider) != WindowAttention.focused;
  if (context == null || !context.mounted || unseen) {
    return true;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  _asking = true;
  try {
    return await FluxerConfirmModal.show(
          context,
          title: l10n.accountSwitchUploadTitle,
          description: l10n.accountSwitchUploadDescription,
          confirmLabel: l10n.accountSwitchUploadConfirm,
          cancelLabel: l10n.accountSwitchUploadStay,
          isDanger: true,
          onConfirm: () {},
        ) ??
        false;
  } finally {
    _asking = false;
  }
}

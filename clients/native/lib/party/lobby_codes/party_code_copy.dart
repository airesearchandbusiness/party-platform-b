import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/messages/channel_message_stream_provider.dart';
import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/lobby_codes/latest_party_code.dart';
import 'package:fluxer_app/party/lobby_codes/party_code.dart';
import 'package:fluxer_app/shared/utils/relative_time.dart';

/// Puts text on the clipboard. A seam, so tests never touch the real one.
final Provider<Future<void> Function(String)> partyCodeClipboardProvider =
    Provider<Future<void> Function(String)>(
      (Ref ref) =>
          (String text) => Clipboard.setData(ClipboardData(text: text)),
      name: 'partyCodeClipboard',
    );

/// The time now, for "posted 3 minutes ago".
final Provider<DateTime Function()> partyCodeClockProvider =
    Provider<DateTime Function()>(
      (Ref ref) => DateTime.now,
      name: 'partyCodeClock',
    );

enum PartyCodeCopyResult {
  copied,
  failed,

  /// Another copy started while this one was being written; that one
  /// reports.
  superseded,
}

final Provider<PartyCodeCopier> partyCodeCopierProvider =
    Provider<PartyCodeCopier>(
      (Ref ref) => PartyCodeCopier(
        (String text) => ref.read(partyCodeClipboardProvider)(text),
      ),
      name: 'partyCodeCopier',
    );

/// Writes codes to the clipboard and knows which copy is the latest. It
/// keeps no codes.
class PartyCodeCopier {
  PartyCodeCopier(this._write);

  final Future<void> Function(String) _write;
  int _sequence = 0;

  Future<PartyCodeCopyResult> copy(PartyCode code) async {
    final int sequence = ++_sequence;
    PartyCodeCopyResult result = PartyCodeCopyResult.copied;
    try {
      await _write(code.copyText);
    } on Object catch (error) {
      // Neither the code nor the error's text, which may quote it.
      talker.warning(
        '[Party] Copying a ${code.kind.name} failed: ${error.runtimeType}',
      );
      result = PartyCodeCopyResult.failed;
    }
    return sequence == _sequence ? result : PartyCodeCopyResult.superseded;
  }
}

/// What to say after [code] was copied. In streamer mode the code is not
/// named, and the password never is. [postedAt] adds how old the code is,
/// also in streamer mode: it tells viewers nothing, and it is the only sign
/// that the key picked an old code.
String partyCodeToast({
  required FluxerLocalizations l10n,
  required PartyCode code,
  required bool streamerMode,
  required DateTime now,
  DateTime? postedAt,
}) {
  final String? age = postedAt == null
      ? null
      : relativeTime(postedAt, l10n, now: now);
  if (streamerMode) {
    return age == null
        ? l10n.partyLobbyCodesCopiedHidden
        : l10n.partyLobbyCodesCopiedHiddenWithAge(age);
  }
  final String shown = code.displayText;
  final bool connect = code.kind == PartyCodeKind.connect;
  if (age == null) {
    return connect
        ? l10n.partyLobbyCodesCopiedConnect(shown)
        : l10n.partyLobbyCodesCopied(shown);
  }
  return connect
      ? l10n.partyLobbyCodesCopiedConnectWithAge(shown, age)
      : l10n.partyLobbyCodesCopiedWithAge(shown, age);
}

/// Copies [code] and says so. Returns whether it copied.
Future<bool> copyPartyCode({
  required WidgetRef ref,
  required BuildContext context,
  required PartyCode code,
  DateTime? postedAt,
}) async {
  final String? userId = ref.read(currentUserIdProvider);
  final PartyCodeCopyResult result = await ref
      .read(partyCodeCopierProvider)
      .copy(code);
  final bool copied = result == PartyCodeCopyResult.copied;
  if (!context.mounted ||
      result == PartyCodeCopyResult.superseded ||
      ref.read(currentUserIdProvider) != userId) {
    return copied;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  if (!copied) {
    _toast(ref, l10n.partyLobbyCodesCopyFailed, FluxerToastVariant.danger);
    return false;
  }
  _toast(
    ref,
    partyCodeToast(
      l10n: l10n,
      code: code,
      streamerMode: ref.read(streamerModeProvider).enabled,
      now: ref.read(partyCodeClockProvider)(),
      postedAt: postedAt,
    ),
    FluxerToastVariant.success,
  );
  return true;
}

/// The key: copies the newest code in the open channel and says what it
/// copied and how old it is, or why it copied nothing.
///
/// Always true. The key is consumed whatever this returns, so a press that
/// says nothing would look like a key that is broken.
Future<bool> copyLatestPartyCode({
  required WidgetRef ref,
  required BuildContext context,
}) async {
  if (!context.mounted) {
    return true;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  void warn(String message) => _toast(ref, message, FluxerToastVariant.warning);

  final String? channelId = ref.read(activeChannelIdProvider);
  if (channelId == null) {
    warn(l10n.partyLobbyCodesNoChannel);
    return true;
  }
  final ChatViewState chat = ref.read(chatViewModelProvider);
  if (chat.channelId != channelId) {
    // A channel switch is under way: these are the last channel's messages.
    warn(l10n.partyLobbyCodesStillLoading);
    return true;
  }
  final ChannelCollapseContext collapse = ref.read(
    channelCollapseContextProvider,
  );
  switch (findLatestPartyCode(
    messages: chat.messages,
    hasMoreNewerMessages: chat.hasMoreNewerMessages,
    hasMoreMessages: chat.hasMoreMessages,
    isLoading: chat.isLoading,
    isSyncing: chat.isSyncingMessages,
    isHidden: (Message m) => collapse.collapsedTypeFor(m) != null,
  )) {
    case LatestPartyCodeFound(:final PartyCode code, :final Message message):
      await copyPartyCode(
        ref: ref,
        context: context,
        code: code,
        postedAt: message.timestamp,
      );
    case LatestPartyCodeNone():
      warn(l10n.partyLobbyCodesNoneLoaded);
    case LatestPartyCodeStillLoading():
      warn(l10n.partyLobbyCodesStillLoading);
    case LatestPartyCodeNotLoaded():
      warn(l10n.partyLobbyCodesNotLoaded);
    case LatestPartyCodeNewerNotLoaded():
      warn(l10n.partyLobbyCodesNewerNotLoaded);
  }
  return true;
}

void _toast(WidgetRef ref, String message, FluxerToastVariant variant) => ref
    .read(toastProvider.notifier)
    .show(FluxerToast(message: message, variant: variant));

import 'dart:async';

import 'dart:ui' show FlutterView, PlatformDispatcher;

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/deep_links/deep_link_handler.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/notifications/providers/notifications_providers.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/notice_slot.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quiet_status/quiet_label.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/triage_stats.dart';
import 'package:intl/intl.dart' show Bidi;

/// Show one line, after Game mode, saying what waited.
const PartyBoolSetting kGameModeSummary = PartyBoolSetting(
  'party_game_mode_summary',
  defaultValue: true,
);

/// How long the "what waited" line stays.
const Duration kGameModeSummaryDuration = Duration(seconds: 10);

/// The "what waited" line: "While in Game mode: 2 DMs · 1 mention · 14
/// other messages". DMs first, then mentions, then the rest; parts with
/// nothing are left out. Null when nothing waited.
String? gameModeSummaryText(FluxerLocalizations l10n, GameModeHeldCounts held) {
  final List<String> parts = <String>[
    if (held.dms > 0) l10n.partyGameModeSummaryDms(held.dms),
    if (held.mentions > 0) l10n.partyGameModeSummaryMentions(held.mentions),
    if (held.others > 0) l10n.partyGameModeSummaryOthers(held.others),
  ];
  if (parts.isEmpty) {
    return null;
  }
  return l10n.partyGameModeSummaryMessage(
    parts.join(l10n.partyGameModeSummarySeparator),
  );
}

/// Adds two held counts, keeping the earliest first channel.
GameModeHeldCounts addHeldCounts(GameModeHeldCounts a, GameModeHeldCounts b) =>
    GameModeHeldCounts(
      dms: a.dms + b.dms,
      mentions: a.mentions + b.mentions,
      others: a.others + b.others,
      firstHeldChannelId: a.firstHeldChannelId ?? b.firstHeldChannelId,
      highlights: a.highlights + b.highlights,
      firstHighlightPath: a.firstHighlightPath ?? b.firstHighlightPath,
    );

/// Opens the inbox on its Mentions tab, as the inbox key does.
void openMentionsInbox(Ref ref) {
  ref
      .read(notificationsInboxSegmentProvider.notifier)
      .select(NotificationsInboxTab.mentions);
  ref.read(fluxerRouterProvider).go(RoutePaths.notificationsPath);
}

/// Opens a held highlight-word message by its route, the way a notification
/// click does; tests replace it.
final Provider<void Function(String path)> gameModeOpenPathProvider =
    Provider<void Function(String path)>(
      (Ref ref) =>
          (String path) =>
              ref.read(deepLinkHandlerProvider.notifier).handlePath(path),
      name: 'gameModeOpenPath',
    );

/// The action on the "what waited" line. "Show mentions" opens the server's
/// Mentions inbox, so it is offered only when the server knows about at
/// least one held mention. When only highlight words waited, which that
/// inbox never lists, "Show message" opens the first of them instead.
FluxerToastAction? gameModeSummaryAction(
  Ref ref,
  FluxerLocalizations l10n,
  GameModeHeldCounts held,
) {
  if (held.serverMentions > 0) {
    return FluxerToastAction(
      label: l10n.partyGameModeSummaryShowMentions,
      onPressed: () => openMentionsInbox(ref),
    );
  }
  final String? path = held.firstHighlightPath;
  if (held.highlights > 0 && path != null) {
    return FluxerToastAction(
      label: l10n.partyGameModeSummaryShowHighlight,
      onPressed: () => ref.read(gameModeOpenPathProvider)(path),
    );
  }
  return null;
}

/// Speaks [message] through the screen reader, if one is listening.
void announceToScreenReader(String message) {
  final PlatformDispatcher dispatcher =
      WidgetsBinding.instance.platformDispatcher;
  if (!dispatcher.accessibilityFeatures.supportsAnnounce) {
    return;
  }
  final FlutterView? view = dispatcher.implicitView;
  if (view == null) {
    return;
  }
  final TextDirection direction =
      Bidi.isRtlLanguage(dispatcher.locale.languageCode)
      ? TextDirection.rtl
      : TextDirection.ltr;
  unawaited(SemanticsService.sendAnnouncement(view, message, direction));
}

/// The screen reader announcer; tests replace it.
final Provider<void Function(String)> gameModeAnnouncerProvider =
    Provider<void Function(String)>(
      (Ref ref) => announceToScreenReader,
      name: 'gameModeAnnouncer',
    );

/// Shell binding. When Game mode turns off and something waited, shows
/// one quiet line at the next moment the player looks at Party (at once if
/// they already are): no sound, no system notification, gone after
/// [kGameModeSummaryDuration]. It waits for another line to go first. If
/// Game mode comes back on before they look, the counts carry over into the
/// next line. Rebuilt for each account, so a waiting line never reaches the
/// next one. Also tells a screen reader, once, when Game mode turns on by
/// itself.
final Provider<void> gameModeSummaryBindingProvider = Provider<void>((Ref ref) {
  try {
    ref.watch(currentUserIdProvider);
    GameModeHeldCounts? pending;
    // Built now, so it counts from the first time Game mode turns on.
    ref.read(heldSinceGameModeOnProvider);

    late final PartyNoticeSlot slot;
    void showIfFocused() {
      final GameModeHeldCounts? held = pending;
      if (held == null ||
          ref.read(windowAttentionProvider) != WindowAttention.focused) {
        return;
      }
      if (!slot.isFree) {
        slot.wait();
        return;
      }
      pending = null;
      final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
      final String? text = gameModeSummaryText(l10n, held);
      if (text == null) {
        return;
      }
      ref
          .read(toastProvider.notifier)
          .show(
            FluxerToast(
              message: text,
              duration: kGameModeSummaryDuration,
              action: gameModeSummaryAction(ref, l10n, held),
            ),
          );
    }

    slot = PartyNoticeSlot(
      ref,
      gap: kGameModeSummaryNoticeGap,
      onFree: showIfFocused,
    );
    ref
      ..listen<GameModeState>(gameModeStateProvider, (
        GameModeState? previous,
        GameModeState next,
      ) {
        final bool wasActive = previous?.active ?? false;
        if (!wasActive && next.active) {
          final QuietReason? reason = gameModeReason(next);
          if (reason != null && reason != QuietReason.byYou) {
            final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
            ref.read(gameModeAnnouncerProvider)(
              l10n.partyQuietAnnounceGameModeOn(quietReasonText(l10n, reason)),
            );
          }
          return;
        }
        if (wasActive && !next.active) {
          if (!ref.read(partySettingProvider(kGameModeSummary))) {
            pending = null;
            return;
          }
          final GameModeHeldCounts held = ref.read(heldSinceGameModeOnProvider);
          if (held.total == 0 && pending == null) {
            return;
          }
          pending = addHeldCounts(pending ?? GameModeHeldCounts.empty, held);
          showIfFocused();
        }
      })
      ..listen<WindowAttention>(
        windowAttentionProvider,
        (WindowAttention? previous, WindowAttention next) => showIfFocused(),
      );
  } on Object catch (error, stackTrace) {
    talker.error('[GameMode] summary failed to start', error, stackTrace);
  }
}, name: 'gameModeSummaryBinding');

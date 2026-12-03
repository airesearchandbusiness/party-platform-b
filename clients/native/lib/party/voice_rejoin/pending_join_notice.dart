import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/voice_rejoin/pending_voice_join.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_slot.dart';

/// Long enough to cover the whole wait (connect, then READY); the notice is
/// taken down as soon as the join stops waiting.
final Duration kPartyPendingJoinNoticeDuration =
    kPartyJoinConnectTimeout + kPartyJoinReadyTimeout;

/// Shell binding: when a voice join starts waiting for the connection and
/// no rejoin slot is on screen (the phone, a narrow desktop window), shows
/// "Joining #squad when connected…" as a notice with Cancel, so an early
/// tap gets an answer at once. The notice goes away when the join stops
/// waiting: READY, Cancel, a newer join or a timeout (which has its own
/// error dialog). Where the desktop user area shows the slot, the slot is
/// the indicator and no notice is added.
final Provider<void> partyPendingJoinNoticeProvider = Provider<void>((Ref ref) {
  FluxerToast? shown;
  int? shownGeneration;

  void hide() {
    final FluxerToast? toast = shown;
    shown = null;
    shownGeneration = null;
    if (toast != null) {
      ref.read(toastProvider.notifier).hide(toast);
    }
  }

  ref
    ..onDispose(() {
      shown = null;
      shownGeneration = null;
    })
    ..listen<PendingVoiceJoin?>(partyPendingVoiceJoinProvider, (
      PendingVoiceJoin? _,
      PendingVoiceJoin? next,
    ) {
      if (next == null || next.connecting) {
        hide();
        return;
      }
      if (next.generation == shownGeneration) {
        return;
      }
      hide();
      if (ref.read(partyRejoinSlotPresenceProvider).isShown) {
        return;
      }
      final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
      final PendingVoiceJoinNotifier pending = ref.read(
        partyPendingVoiceJoinProvider.notifier,
      );
      final FluxerToast toast = FluxerToast(
        message: partyPendingVoiceJoinLabel(l10n, next),
        duration: kPartyPendingJoinNoticeDuration,
        action: FluxerToastAction(
          label: l10n.cancel,
          onPressed: pending.cancel,
        ),
      );
      shown = toast;
      shownGeneration = next.generation;
      ref.read(toastProvider.notifier).show(toast);
    });
}, name: 'partyPendingJoinNoticeProvider');

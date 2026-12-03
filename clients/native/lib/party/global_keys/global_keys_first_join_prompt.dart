import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/global_keys/global_defaults_consent.dart';
import 'package:fluxer_app/party/global_keys/global_input_support.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// How long the question stays up. Longer than an ordinary notice: it
/// appears just as the player joins voice, often while looking at a game.
const Duration kGlobalKeysPromptDuration = Duration(seconds: 12);

/// Shell binding: on Windows, the first time voice connects while the
/// built-in mute and deafen chords wait for consent, asks once whether they
/// should work while a game is focused.
///
/// "Use in games" agrees. Letting the notice go (tap or timeout) is "not
/// now": the question is never repeated on its own, and the shortcut
/// settings keep offering the same choice next to those chords.
final Provider<void> globalKeysFirstJoinPromptProvider = Provider<void>((
  Ref ref,
) {
  if (!isWindowsGlobalInputPlatform) {
    return;
  }
  ref.listen<bool>(
    voiceSessionProvider.select((VoiceSessionState s) => s.isConnected),
    (bool? previous, bool next) {
      if ((previous ?? false) || !next) {
        return;
      }
      try {
        _maybeAsk(ref);
      } on Object catch (error, stackTrace) {
        talker.warning(
          '[GlobalKeys] first-join prompt failed',
          error,
          stackTrace,
        );
      }
    },
  );
}, name: 'globalKeysFirstJoinPromptProvider');

void _maybeAsk(Ref ref) {
  if (ref.read(partySettingProvider(kPartyGlobalDefaultsPromptShown)) ||
      !ref.read(globalShortcutsProvider).pendingDefaultConsent) {
    return;
  }
  final List<KeybindAction> actions = defaultGlobalActionsAwaitingConsent(
    ref.read(keybindPreferencesProvider),
  );
  final String? message = globalKeysPromptMessage(
    ref.read(appLocalizationsProvider),
    actions,
  );
  if (message == null) {
    return;
  }
  // The settings notifiers outlive this binding, so the button still works
  // if the shell is rebuilt while the notice is up.
  final PartySettingNotifier<bool> confirmed = ref.read(
    partySettingProvider(kPartyGlobalDefaultsConfirmed).notifier,
  );
  final PartySettingNotifier<bool> shown = ref.read(
    partySettingProvider(kPartyGlobalDefaultsPromptShown).notifier,
  )..set(true);
  ref
      .read(toastProvider.notifier)
      .show(
        FluxerToast(
          message: message,
          duration: kGlobalKeysPromptDuration,
          action: FluxerToastAction(
            label: ref.read(appLocalizationsProvider).partyGlobalKeysUseInGames,
            onPressed: () {
              confirmed.set(true);
              shown.set(true);
            },
          ),
        ),
      );
}

/// The question for the chords in [actions], with the keys as the app shows
/// them elsewhere; null when there is nothing to ask about.
String? globalKeysPromptMessage(
  FluxerLocalizations l10n,
  List<KeybindAction> actions,
) {
  final String? mute = actions.contains(KeybindAction.voiceToggleMute)
      ? defaultGlobalKeyLabel(KeybindAction.voiceToggleMute)
      : null;
  final String? deafen = actions.contains(KeybindAction.voiceToggleDeafen)
      ? defaultGlobalKeyLabel(KeybindAction.voiceToggleDeafen)
      : null;
  if (mute != null && deafen != null) {
    return l10n.partyGlobalKeysPromptBoth(mute, deafen);
  }
  if (mute != null) {
    return l10n.partyGlobalKeysPromptMute(mute);
  }
  if (deafen != null) {
    return l10n.partyGlobalKeysPromptDeafen(deafen);
  }
  return null;
}

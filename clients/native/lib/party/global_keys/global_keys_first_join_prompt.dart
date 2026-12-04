import 'dart:async';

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
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/global_keys/global_defaults_consent.dart';
import 'package:fluxer_app/party/global_keys/global_input_support.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// How long the question stays up. Longer than an ordinary notice: it
/// appears just as the player joins voice, often while looking at a game.
const Duration kGlobalKeysPromptDuration = Duration(seconds: 12);

/// How many voice joins may end with the question timing out unanswered
/// before it stops asking on its own. The shortcut settings keep offering
/// the same choice after that.
const int kGlobalKeysPromptMaxAttempts = 2;

/// The question counts as having run its full time when it disappears this
/// close to its timeout; earlier, the player closed it or another notice
/// replaced it.
const Duration _fullTimeSlack = Duration(milliseconds: 500);

/// How long after the question disappears early to look whether another
/// notice took its place (the toast host swaps notices after one panel
/// animation).
const Duration _replacementCheckDelay = Duration(milliseconds: 300);

/// How many times the question timed out without an answer.
const PartyIntSetting kPartyGlobalDefaultsPromptAttempts = PartyIntSetting(
  'party_global_default_keys_prompt_attempts',
  defaultValue: 0,
  min: 0,
  max: 100,
);

/// Shell binding: on Windows, when voice connects while the built-in mute
/// and deafen chords wait for consent, asks whether they should work while
/// a game is focused.
///
/// "Use in games" agrees. Closing the notice is "not now", an answer: the
/// question is not repeated. A notice that times out was probably not seen
/// (the player was looking at the game), so the next voice join asks again,
/// up to [kGlobalKeysPromptMaxAttempts] timeouts. A notice that another
/// notice replaced does not count. The question waits for any notice
/// already on screen instead of replacing it.
///
/// It is only put up while Party is the focused window: a window that is
/// merely visible may sit behind a full-screen game, and a hidden one cannot
/// be seen at all. A connect while Party is not focused waits until it is.
/// The first timeout in a call during which Party lost focus costs no
/// attempt and asks once more when Party is next focused; any later one in
/// the same call counts, so a player who keeps alt-tabbing is not asked on
/// every focus.
final Provider<void> globalKeysFirstJoinPromptProvider = Provider<void>((
  Ref ref,
) {
  if (!isWindowsGlobalInputPlatform) {
    return;
  }
  final _GlobalKeysPrompt prompt = _GlobalKeysPrompt(ref);
  ref
    ..onDispose(prompt.dispose)
    ..listen<List<ToastEntry>>(
      toastProvider,
      (_, List<ToastEntry> next) => prompt.toastsChanged(next),
    )
    ..listen<bool>(
      windowAttentionProvider.select(
        (WindowAttention a) => a == WindowAttention.focused,
      ),
      (_, bool focused) => prompt.focusChanged(focused: focused),
    )
    ..listen<bool>(
      voiceSessionProvider.select((VoiceSessionState s) => s.isConnected),
      (bool? previous, bool next) {
        if ((previous ?? false) || !next) {
          return;
        }
        prompt
          ..newCall()
          ..connected();
      },
    );
}, name: 'globalKeysFirstJoinPromptProvider');

enum _PromptPhase {
  idle,
  waitingForFocus,
  waitingForClearScreen,
  showing,
  settling,
}

class _GlobalKeysPrompt {
  _GlobalKeysPrompt(this._ref);

  final Ref _ref;
  _PromptPhase _phase = _PromptPhase.idle;
  FluxerToast? _toast;
  Timer? _fullTime;
  Timer? _settle;
  bool _ranFullTime = false;
  bool _lostFocusWhileShowing = false;
  bool _freeRetryUsed = false;
  bool _disposed = false;

  /// Voice connected afresh: the next focus-lost timeout is free again.
  void newCall() {
    _freeRetryUsed = false;
  }

  void connected() {
    if (_phase != _PromptPhase.idle || !_shouldAsk()) {
      return;
    }
    if (!_focused()) {
      _phase = _PromptPhase.waitingForFocus;
      return;
    }
    if (_ref.read(toastProvider).isEmpty) {
      _guard(_show);
    } else {
      _phase = _PromptPhase.waitingForClearScreen;
    }
  }

  void toastsChanged(List<ToastEntry> toasts) {
    switch (_phase) {
      case _PromptPhase.waitingForClearScreen:
        if (toasts.isEmpty) {
          _phase = _PromptPhase.idle;
          // Not inside the toast notifier's own notification.
          scheduleMicrotask(() {
            if (!_disposed && _phase == _PromptPhase.idle) {
              connected();
            }
          });
        }
      case _PromptPhase.showing:
        final FluxerToast? toast = _toast;
        if (toast != null &&
            !toasts.any(
              (ToastEntry e) => e.isVisible && identical(e.toast, toast),
            )) {
          _gone(toast);
        }
      case _PromptPhase.idle:
      case _PromptPhase.waitingForFocus:
      case _PromptPhase.settling:
        break;
    }
  }

  void focusChanged({required bool focused}) {
    if (!focused) {
      if (_phase == _PromptPhase.showing) {
        _lostFocusWhileShowing = true;
      }
      return;
    }
    if (_phase == _PromptPhase.waitingForFocus) {
      _phase = _PromptPhase.idle;
      // Not inside the attention notifier's own notification.
      scheduleMicrotask(() {
        if (!_disposed && _phase == _PromptPhase.idle) {
          connected();
        }
      });
    }
  }

  void dispose() {
    _disposed = true;
    _fullTime?.cancel();
    _settle?.cancel();
  }

  bool _shouldAsk() =>
      !_ref.read(partySettingProvider(kPartyGlobalDefaultsPromptShown)) &&
      _ref.read(partySettingProvider(kPartyGlobalDefaultsPromptAttempts)) <
          kGlobalKeysPromptMaxAttempts &&
      _ref.read(voiceSessionProvider).isConnected &&
      _ref.read(globalShortcutsProvider).pendingDefaultConsent;

  bool _focused() =>
      _ref.read(windowAttentionProvider) == WindowAttention.focused;

  void _guard(void Function() body) {
    try {
      body();
    } on Object catch (error, stackTrace) {
      _phase = _PromptPhase.idle;
      talker.warning(
        '[GlobalKeys] first-join prompt failed',
        error,
        stackTrace,
      );
    }
  }

  void _show() {
    final List<KeybindAction> actions = defaultGlobalActionsAwaitingConsent(
      _ref.read(keybindPreferencesProvider),
    );
    final String? message = globalKeysPromptMessage(
      _ref.read(appLocalizationsProvider),
      actions,
    );
    if (message == null) {
      return;
    }
    // The settings notifiers outlive this binding, so the button still works
    // if the shell is rebuilt while the notice is up.
    final PartySettingNotifier<bool> confirmed = _ref.read(
      partySettingProvider(kPartyGlobalDefaultsConfirmed).notifier,
    );
    final PartySettingNotifier<bool> shown = _ref.read(
      partySettingProvider(kPartyGlobalDefaultsPromptShown).notifier,
    );
    final FluxerToast toast = FluxerToast(
      message: message,
      duration: kGlobalKeysPromptDuration,
      action: FluxerToastAction(
        label: _ref.read(appLocalizationsProvider).partyGlobalKeysUseInGames,
        onPressed: () {
          confirmed.set(true);
          shown.set(true);
        },
      ),
    );
    _toast = toast;
    _ranFullTime = false;
    _lostFocusWhileShowing = false;
    _fullTime = Timer(
      toast.displayDuration - _fullTimeSlack,
      () => _ranFullTime = true,
    );
    _ref.read(toastProvider.notifier).show(toast);
    // After show(): it may first clear a fading notice, which must not read
    // as this one going away.
    _phase = _PromptPhase.showing;
  }

  void _gone(FluxerToast toast) {
    _fullTime?.cancel();
    _fullTime = null;
    _toast = null;
    if (_ranFullTime) {
      if (_lostFocusWhileShowing && !_freeRetryUsed) {
        // Party lost focus while it was up (the player went back to the
        // game), so it may not have been read: no attempt is used, and it
        // asks again when Party is next focused during this call. Only once
        // per call; after that a timeout counts as usual.
        _freeRetryUsed = true;
        _phase = _focused() ? _PromptPhase.idle : _PromptPhase.waitingForFocus;
        return;
      }
      // Timed out unanswered: probably unseen. Ask again on a later join.
      _ref
          .read(
            partySettingProvider(kPartyGlobalDefaultsPromptAttempts).notifier,
          )
          .set(
            _ref.read(
                  partySettingProvider(kPartyGlobalDefaultsPromptAttempts),
                ) +
                1,
          );
      _phase = _PromptPhase.idle;
      return;
    }
    // Gone early: "Use in games", closed by the player, or replaced by
    // another notice. Look once the toast host has swapped notices.
    _phase = _PromptPhase.settling;
    _settle = Timer(_replacementCheckDelay, () {
      _settle = null;
      _phase = _PromptPhase.idle;
      if (_disposed) {
        return;
      }
      final bool replaced = _ref
          .read(toastProvider)
          .any((ToastEntry e) => !identical(e.toast, toast));
      if (!replaced) {
        // Closed by the player: "not now" is an answer.
        markGlobalDefaultKeysPromptShown(_ref.read);
      }
    });
  }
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

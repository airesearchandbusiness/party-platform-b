import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/gateway_live/gateway_live_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quick_messages/quick_message.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_destination.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_feedback.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_gate.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_key_policy.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_outcome.dart';

/// How long a freshly recorded key sends nothing: the press that recorded
/// it may still be held, and a key repeat or the system-wide listener would
/// otherwise turn it into a message.
const Duration kQuickMessageJustBoundWindow = Duration(seconds: 2);

/// How long one send may keep the keys busy. After this the player hears
/// "not sent" once and the keys work again; the send itself goes on.
const Duration kQuickMessageSendTimeout = Duration(seconds: 15);

/// A clock that never jumps back, for the waits; replaced in tests.
final Provider<Duration Function()> quickMessageClockProvider =
    Provider<Duration Function()>((Ref ref) {
      final Stopwatch watch = Stopwatch()..start();
      return () => watch.elapsed;
    }, name: 'quickMessageClockProvider');

/// Starts a one-shot timer; replaced in tests.
typedef QuickMessageTimerFactory =
    Timer Function(Duration delay, void Function() callback);

final Provider<QuickMessageTimerFactory> quickMessageTimerProvider =
    Provider<QuickMessageTimerFactory>(
      (Ref ref) => Timer.new,
      name: 'quickMessageTimerProvider',
    );

/// Sends one message; replaced in tests.
typedef QuickMessageSender =
    Future<PartyQuickSendOutcome> Function({
      required String channelId,
      required String? guildId,
      required String content,
    });

final Provider<QuickMessageSender> quickMessageSenderProvider =
    Provider<QuickMessageSender>(
      (Ref ref) =>
          ({
            required String channelId,
            required String? guildId,
            required String content,
          }) => ref
              .read(chatViewModelProvider.notifier)
              .partySendQuickMessage(
                channelId: channelId,
                guildId: guildId,
                content: content,
              ),
      name: 'quickMessageSenderProvider',
    );

/// Why a key press sends nothing before the [QuickMessageGate] is asked, or
/// null when it may go on. The first reason wins: what the player has to
/// set up comes before what passes by itself.
QuickMessageResult? decideQuickKeySend({
  required bool justBound,
  required bool hasMessage,
  required QuickMessageDestination destination,
  required bool online,
}) {
  if (justBound) {
    return QuickMessageResult.justBound;
  }
  if (!hasMessage) {
    return QuickMessageResult.noMessage;
  }
  switch (destination) {
    case QuickMessageDestinationNotChosen():
      return QuickMessageResult.notChosen;
    case QuickMessageDestinationNotInCall():
      return QuickMessageResult.notInCall;
    case QuickMessageDestinationReady():
      return online ? null : QuickMessageResult.offline;
  }
}

/// Runs a quick message from a key or the list: decides, sends, and says
/// how it ended.
final Provider<QuickMessageController> quickMessageControllerProvider =
    Provider<QuickMessageController>((Ref ref) {
      final QuickMessageController controller = QuickMessageController._(ref);
      ref
        ..listen<String?>(currentUserIdProvider, (
          String? previous,
          String? next,
        ) {
          if (previous != next) {
            controller._forgetAccount();
          }
        })
        ..listen<KeybindPreferencesState>(keybindPreferencesProvider, (
          KeybindPreferencesState? previous,
          KeybindPreferencesState next,
        ) {
          if (previous != null) {
            controller._noteBinds(previous, next);
          }
        })
        ..onDispose(controller._forgetAccount);
      return controller;
    }, name: 'quickMessageControllerProvider');

class QuickMessageController {
  QuickMessageController._(this._ref);

  final Ref _ref;
  final QuickMessageGate _gate = QuickMessageGate();
  final Map<KeybindAction, Duration> _boundAt = <KeybindAction, Duration>{};
  final Set<Timer> _timers = <Timer>{};

  /// Counts account changes. A result from an older generation belongs to
  /// another account and is dropped.
  int _generation = 0;
  bool _picking = false;

  /// Handles a press of key [slot] (1 to [kQuickMessageKeySlots]).
  ///
  /// Everything up to the claim runs synchronously, so a second event for
  /// the same press always meets the claim of the first.
  Future<void> sendFromKey(int slot) async {
    final int generation = _generation;
    try {
      final QuickMessageResult? result = await _sendFromKey(slot, generation);
      if (result != null && generation == _generation) {
        _report(result);
      }
    } on Object catch (error, stackTrace) {
      talker.warning('[Party] Quick message key failed', error, stackTrace);
    }
  }

  Future<QuickMessageResult?> _sendFromKey(int slot, int generation) async {
    final Duration now = _ref.read(quickMessageClockProvider)();
    final QuickMessage? message = quickMessageForSlot(
      _ref.read(partySettingProvider(kQuickMessages)),
      slot,
    );
    final VoiceSessionState call = _ref.read(voiceSessionProvider);
    final QuickMessageDestination destination = resolveQuickMessageDestination(
      mode: _ref.read(partySettingProvider(kQuickMessageDestinationMode)),
      pinned: _ref.read(pinnedQuickMessageChannelProvider),
      callConnected: call.isConnected,
      callChannelId: call.channelId,
      callGuildId: call.guildId,
    );
    final Duration? boundAt = _boundAt[kQuickMessageSendActions[slot - 1]];
    final QuickMessageResult? refusal = decideQuickKeySend(
      justBound:
          boundAt != null && now - boundAt < kQuickMessageJustBoundWindow,
      hasMessage: message != null,
      destination: destination,
      online: _ref.read(partyGatewayOnlineProvider)(),
    );
    if (refusal != null ||
        message == null ||
        destination is! QuickMessageDestinationReady) {
      return refusal;
    }
    switch (_gate.tryClaim(now)) {
      case QuickMessageDuplicate():
        return QuickMessageResult.duplicate;
      case QuickMessageBusy():
        return QuickMessageResult.busy;
      case QuickMessageCoolingDown():
        return QuickMessageResult.coolingDown;
      case QuickMessageClaimed(:final int token):
        return await _deliver(
          channelId: destination.channelId,
          guildId: destination.guildId,
          content: message.text,
          release: () => _gate.release(token),
        );
    }
  }

  /// Sends [message] to the open chat, from the list next to the message
  /// box. The chat itself shows the message, so there is no sound, and a
  /// notice only when it was turned down. No wait between two picks and no
  /// refusal while offline: like a typed message, it is parked instead.
  Future<QuickMessageResult> sendFromPicker(
    QuickMessage message, {
    required String channelId,
    required String? guildId,
  }) async {
    final int generation = _generation;
    QuickMessageResult result = QuickMessageResult.failed;
    try {
      if (_picking) {
        result = QuickMessageResult.busy;
      } else {
        _picking = true;
        result = await _deliver(
          channelId: channelId,
          guildId: guildId,
          content: message.text,
          release: () {
            if (generation == _generation) {
              _picking = false;
            }
          },
        );
      }
      if (generation != _generation) {
        return QuickMessageResult.cancelled;
      }
      if (quickMessagePickRefused(result)) {
        _toast(result);
      }
    } on Object catch (error, stackTrace) {
      talker.warning('[Party] Quick message pick failed', error, stackTrace);
    }
    return result;
  }

  /// Runs the sender and calls [release] once: when it ends, throws, or has
  /// taken [kQuickMessageSendTimeout]. After the timeout the late result is
  /// ignored.
  Future<QuickMessageResult> _deliver({
    required String channelId,
    required String? guildId,
    required String content,
    required void Function() release,
  }) {
    final Completer<QuickMessageResult> done = Completer<QuickMessageResult>();
    Timer? timer;
    void finish(QuickMessageResult result) {
      if (done.isCompleted) {
        return;
      }
      timer?.cancel();
      _timers.remove(timer);
      release();
      done.complete(result);
    }

    timer = _ref.read(quickMessageTimerProvider)(
      kQuickMessageSendTimeout,
      () => finish(QuickMessageResult.waiting),
    );
    _timers.add(timer);

    Future<void> run() async {
      try {
        finish(
          QuickMessageResult.fromOutcome(
            await _ref.read(quickMessageSenderProvider)(
              channelId: channelId,
              guildId: guildId,
              content: content,
            ),
          ),
        );
      } on Object catch (error, stackTrace) {
        talker.warning('[Party] Quick message send failed', error, stackTrace);
        finish(QuickMessageResult.failed);
      }
    }

    unawaited(run());
    return done.future;
  }

  void _report(QuickMessageResult result) {
    if (!_ref.mounted) {
      return;
    }
    final QuickMessageFeedback feedback = quickMessageFeedback(
      result,
      _ref.read(windowAttentionProvider),
    );
    switch (feedback.cue) {
      case QuickMessageCue.none:
        break;
      case QuickMessageCue.sent:
        _ref.read(quickMessageCuePlayerProvider)(
          FluxerSfxClip.quickMessageSent,
        );
      case QuickMessageCue.notSent:
        _ref.read(quickMessageCuePlayerProvider)(
          FluxerSfxClip.quickMessageNotSent,
        );
    }
    if (feedback.toast) {
      _toast(result);
    }
  }

  void _toast(QuickMessageResult result) {
    if (!_ref.mounted) {
      return;
    }
    final String? text = quickMessageToastText(
      _ref.read(appLocalizationsProvider),
      _ref.read(instanceRuntimeConfigProvider).productName,
      result,
    );
    if (text != null) {
      _ref.read(toastProvider.notifier).show(quickMessageToast(text, result));
    }
  }

  void _forgetAccount() {
    _generation++;
    _gate.reset();
    _picking = false;
    for (final Timer timer in _timers) {
      timer.cancel();
    }
    _timers.clear();
  }

  void _noteBinds(
    KeybindPreferencesState previous,
    KeybindPreferencesState next,
  ) {
    try {
      List<StoredKeybindCombo> combos(
        KeybindPreferencesState state,
        KeybindAction action,
      ) => <StoredKeybindCombo>[
        for (final CustomKeybindEntry entry in state.customKeybinds)
          if (entry.resolvedAction == action && entry.isActive) entry.combo,
      ];
      for (final KeybindAction action in kQuickMessageSendActions) {
        if (!listEquals(combos(previous, action), combos(next, action))) {
          _boundAt[action] = _ref.read(quickMessageClockProvider)();
        }
      }
    } on Object catch (error, stackTrace) {
      talker.warning('[Party] Quick message binds failed', error, stackTrace);
    }
  }
}

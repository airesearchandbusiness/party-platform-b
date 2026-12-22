import 'dart:async';

import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_controller.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_feedback.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_outcome.dart';
import 'package:riverpod/src/framework.dart' show Override;

typedef SentQuickMessage = ({
  String channelId,
  String? guildId,
  String content,
});

/// A timer the test fires by hand.
class ManualTimer implements Timer {
  ManualTimer(this.delay, this._callback);

  final Duration delay;
  final void Function() _callback;
  bool _active = true;
  int _ticks = 0;

  void fire() {
    if (_active) {
      _active = false;
      _ticks++;
      _callback();
    }
  }

  @override
  void cancel() => _active = false;

  @override
  bool get isActive => _active;

  @override
  int get tick => _ticks;
}

/// The outside world of a quick message: the chat, the clock, the timers
/// and the speakers.
class QuickMessageRig {
  final List<SentQuickMessage> sent = <SentQuickMessage>[];
  final List<FluxerSfxClip> cues = <FluxerSfxClip>[];
  final List<ManualTimer> timers = <ManualTimer>[];

  /// The time the gate sees.
  Duration now = const Duration(minutes: 5);

  /// How a send ends.
  PartyQuickSendOutcome outcome = PartyQuickSendOutcome.sent;

  /// When set, sends wait for it.
  Completer<PartyQuickSendOutcome>? hold;

  /// When set, a send throws it.
  Object? error;

  List<String> get texts => <String>[
    for (final SentQuickMessage message in sent) message.content,
  ];

  Future<PartyQuickSendOutcome> send({
    required String channelId,
    required String? guildId,
    required String content,
  }) {
    sent.add((channelId: channelId, guildId: guildId, content: content));
    if (error case final Object error) {
      return Future<PartyQuickSendOutcome>.error(StateError('$error'));
    }
    return hold?.future ?? Future<PartyQuickSendOutcome>.value(outcome);
  }

  List<Override> get overrides => <Override>[
    quickMessageSenderProvider.overrideWithValue(send),
    quickMessageClockProvider.overrideWithValue(() => now),
    quickMessageTimerProvider.overrideWithValue((
      Duration delay,
      void Function() callback,
    ) {
      final ManualTimer timer = ManualTimer(delay, callback);
      timers.add(timer);
      return timer;
    }),
    quickMessageCuePlayerProvider.overrideWithValue(cues.add),
  ];
}

/// Key binds the test sets; nothing is stored.
class FakeKeybindPreferences extends KeybindPreferences {
  FakeKeybindPreferences([
    List<CustomKeybindEntry> initial = const <CustomKeybindEntry>[],
  ]) : _initial = initial;

  final List<CustomKeybindEntry> _initial;

  @override
  KeybindPreferencesState build() =>
      KeybindPreferencesState(customKeybinds: _initial);

  List<CustomKeybindEntry> get binds => state.customKeybinds;
  set binds(List<CustomKeybindEntry> next) =>
      state = state.copyWith(customKeybinds: next);
}

/// The signed-in account, switchable during a test.
class SwitchableUser extends CurrentUserId {
  SwitchableUser([this._initial = 'one']);

  final String? _initial;

  @override
  String? build() => _initial;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void switchTo(String? userId) => state = userId;
}

/// A fixed call.
class FixedVoiceSession extends VoiceSession {
  FixedVoiceSession([this._state = const VoiceSessionState()]);

  final VoiceSessionState _state;

  @override
  VoiceSessionState build() => _state;
}

/// A fixed window state.
class FixedWindowAttention extends WindowAttentionNotifier {
  FixedWindowAttention([this._attention = WindowAttention.focused]);

  final WindowAttention _attention;

  @override
  WindowAttention build() => _attention;
}

CustomKeybindEntry quickBind(
  String id,
  KeybindAction action,
  StoredKeybindCombo combo,
) => CustomKeybindEntry(id: id, action: keybindActionId(action), combo: combo);

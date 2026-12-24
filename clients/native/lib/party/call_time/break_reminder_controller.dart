import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/providers/voice_desktop_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/call_time/break_stretch.dart';
import 'package:fluxer_app/party/call_time/call_clock_provider.dart';
import 'package:fluxer_app/party/call_time/call_time_settings.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// What the break card shows.
@immutable
class BreakReminderView {
  const BreakReminderView({this.visible = false, this.played = Duration.zero});

  static const BreakReminderView hidden = BreakReminderView();

  final bool visible;

  /// The length of the stretch when the card appeared. It does not count on,
  /// so the text stays still and is read out once.
  final Duration played;

  @override
  bool operator ==(Object other) =>
      other is BreakReminderView &&
      other.visible == visible &&
      other.played == played;

  @override
  int get hashCode => Object.hash(visible, played);
}

/// Starts the controller's one-shot timer.
typedef BreakReminderTimerFactory =
    Timer Function(Duration wait, void Function() onFire);

final Provider<BreakReminderTimerFactory> breakReminderTimerFactoryProvider =
    Provider<BreakReminderTimerFactory>(
      (Ref ref) => Timer.new,
      name: 'breakReminderTimerFactory',
    );

/// The break suggestion. A shell binding, so time counts whatever is on
/// screen. While the setting is off (the default) it follows nothing and
/// sets no timer.
final NotifierProvider<BreakReminderController, BreakReminderView>
breakReminderProvider =
    NotifierProvider<BreakReminderController, BreakReminderView>(
      BreakReminderController.new,
      name: 'breakReminder',
    );

/// Notifier of [breakReminderProvider]. Keeps the running stretch in memory
/// only; nothing is stored except the setting, and nothing is sent.
class BreakReminderController extends Notifier<BreakReminderView> {
  /// Null while off, signed out or stopped after an error.
  Duration? _interval;
  BreakStretch? _stretch;
  BreakReminderView _view = BreakReminderView.hidden;
  Timer? _timer;

  @override
  BreakReminderView build() {
    ref.onDispose(_stop);
    final Duration? interval = ref
        .watch(partySettingProvider(kBreakReminder))
        .interval;
    final String? userId = ref.watch(currentUserIdProvider);
    if (interval == null || userId == null) {
      return BreakReminderView.hidden;
    }
    try {
      ref
        ..listen<bool>(
          voiceSessionProvider.select((VoiceSessionState s) => s.isInVoice),
          (bool? previous, bool next) => _evaluate(),
        )
        ..listen<bool>(
          partyOsQuietProvider.select((OsQuietState s) => s.fullScreenGame),
          (bool? previous, bool next) => _evaluate(),
        )
        ..listen<WindowAttention>(
          windowAttentionProvider,
          (WindowAttention? previous, WindowAttention next) => _evaluate(),
        )
        ..listen<bool>(
          voiceDesktopFullscreenProvider,
          (bool? previous, bool next) => _evaluate(),
        );
      _interval = interval;
      _advance(interval);
    } on Object catch (error, stackTrace) {
      _stop();
      talker.error('[BreakReminder] failed to start', error, stackTrace);
    }
    return _view;
  }

  /// "Got it": the next suggestion comes after another whole stretch.
  void gotIt() => _answer(snooze: false);

  /// "In 15 minutes".
  void snooze() => _answer(snooze: true);

  /// "Turn off": the setting itself, for good.
  void turnOff() {
    if (ref.mounted) {
      ref
          .read(partySettingProvider(kBreakReminder).notifier)
          .set(BreakReminderChoice.off);
    }
  }

  void _answer({required bool snooze}) {
    // First, so time since the last check counts before the next is set.
    _evaluate();
    final BreakStretch? stretch = _stretch;
    final Duration? interval = _interval;
    if (stretch == null || interval == null || !stretch.due) {
      return;
    }
    _stretch = answerBreak(stretch, snooze: snooze, interval: interval);
    _evaluate();
  }

  void _evaluate() {
    final Duration? interval = _interval;
    if (interval == null || !ref.mounted) {
      return;
    }
    try {
      _advance(interval);
    } on Object catch (error, stackTrace) {
      _stop();
      talker.error('[BreakReminder] check failed', error, stackTrace);
    }
    if (state != _view) {
      state = _view;
    }
  }

  /// Reads every input again, because events can be missed while the shell
  /// is unmounted, and sets the one timer.
  void _advance(Duration interval) {
    final DateTime now = ref.read(partyCallTimeNowProvider)();
    final bool fullScreenGame = ref.read(partyOsQuietProvider).fullScreenGame;
    final BreakStretch? stretch = advanceBreakStretch(
      _stretch,
      active: ref.read(voiceSessionProvider).isInVoice || fullScreenGame,
      interval: interval,
      now: now,
    );
    _stretch = stretch;
    final bool visible =
        stretch != null &&
        showBreakCard(
          due: stretch.due,
          wasShown: _view.visible,
          fullScreenGame: fullScreenGame,
          fullScreenCallView: ref.read(voiceDesktopFullscreenProvider),
          attention: ref.read(windowAttentionProvider),
        );
    if (visible != _view.visible) {
      _view = visible
          ? BreakReminderView(visible: true, played: stretch.played)
          : BreakReminderView.hidden;
    }
    _timer?.cancel();
    _timer = null;
    final Duration? wait = nextBreakCheck(stretch, now);
    if (wait != null) {
      _timer = ref.read(breakReminderTimerFactoryProvider)(wait, _evaluate);
    }
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
    _interval = null;
    _stretch = null;
    _view = BreakReminderView.hidden;
  }
}

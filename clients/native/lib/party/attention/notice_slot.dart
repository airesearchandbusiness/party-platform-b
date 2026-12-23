import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';

// Party shows one line at a time, and a new one replaces the one on screen.
// Several features have something to say in the moment after a match, so a
// line that comes by itself waits until the place is free. Who is next goes
// by the gap: the more urgent the news, the shorter. Message reminders
// (`kReminderToastGap`, 500 ms) and quiet chats (`kMatchQuietNoticeGap`, 1 s)
// follow with their own waits.

/// A voice rejoin the player asked for that needs an answer.
const Duration kRejoinNoticeGap = Duration(milliseconds: 50);

/// A session that is about to start.
const Duration kPlayReminderNoticeGap = Duration(milliseconds: 100);

/// Friends who are in voice now.
const Duration kSquadNoticeGap = Duration(milliseconds: 200);

/// "What waited" after Game mode.
const Duration kGameModeSummaryNoticeGap = Duration(milliseconds: 300);

/// A program running as administrator keeps the voice keys from Party.
const Duration kElevatedNoticeGap = Duration(milliseconds: 400);

/// Waits for the place for lines inside Party to be free.
///
/// Free means empty for `gap`: a line that replaces another leaves the place
/// empty for an instant, and taking it then would drop the one on its way.
class PartyNoticeSlot {
  PartyNoticeSlot(this._ref, {required this._gap, required this._onFree}) {
    _ref
      ..onDispose(_stop)
      ..listen<List<ToastEntry>>(toastProvider, (_, _) => _restart());
  }

  final Ref _ref;
  final Duration _gap;
  final void Function() _onFree;
  Timer? _timer;
  bool _waiting = false;

  bool get isFree => _ref.read(toastProvider).isEmpty;

  /// Calls `onFree` once, when the place is free.
  void wait() {
    if (!_waiting) {
      _waiting = true;
      _restart();
    }
  }

  void _restart() {
    _timer?.cancel();
    _timer = null;
    if (_waiting && isFree) {
      _timer = Timer(_gap, () {
        _stop();
        _onFree();
      });
    }
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
    _waiting = false;
  }
}

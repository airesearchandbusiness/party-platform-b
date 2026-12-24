import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/call_time/call_clock.dart';

/// The time source of the call timer and the break reminder.
final Provider<DateTime Function()> partyCallTimeNowProvider =
    Provider<DateTime Function()>(
      (Ref ref) => clock.now,
      name: 'partyCallTimeNow',
    );

typedef _CallEdge = ({bool isInVoice, bool isConnected, String? channelId});

_CallEdge _callEdge(VoiceSessionState session) => (
  isInVoice: session.isInVoice,
  isConnected: session.isConnected,
  channelId: session.channelId,
);

/// The clock of the current call, or null outside one and while joining.
///
/// A shell binding, so counting starts with no label on screen. It holds no
/// timer and stores nothing.
final NotifierProvider<PartyCallClock, CallClock?> partyCallClockProvider =
    NotifierProvider<PartyCallClock, CallClock?>(
      PartyCallClock.new,
      name: 'partyCallClock',
    );

/// Notifier of [partyCallClockProvider].
class PartyCallClock extends Notifier<CallClock?> {
  @override
  CallClock? build() {
    // Another account means another call: the rebuild starts over.
    if (ref.watch(currentUserIdProvider) == null) {
      return null;
    }
    try {
      // The session itself, not a provider derived from it: that one could
      // merge a leave and a rejoin into no change at all.
      final ProviderSubscription<_CallEdge> session = ref.listen<_CallEdge>(
        voiceSessionProvider.select(_callEdge),
        (_CallEdge? previous, _CallEdge next) => _onSession(next),
      );
      return _next(null, session.read());
    } on Object catch (error, stackTrace) {
      talker.error('[CallTime] clock failed to start', error, stackTrace);
      return null;
    }
  }

  void _onSession(_CallEdge edge) {
    if (!ref.mounted) {
      return;
    }
    try {
      state = _next(state, edge);
    } on Object catch (error, stackTrace) {
      talker.error('[CallTime] clock update failed', error, stackTrace);
    }
  }

  CallClock? _next(CallClock? previous, _CallEdge edge) => nextCallClock(
    previous: previous,
    isInVoice: edge.isInVoice,
    isConnected: edge.isConnected,
    channelId: edge.channelId,
    now: ref.read(partyCallTimeNowProvider)(),
  );
}

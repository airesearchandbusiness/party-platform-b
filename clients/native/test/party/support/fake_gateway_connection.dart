import 'package:dio/dio.dart';
import 'package:fluxer_dart/gateway.dart';

/// A monotonic counter shared by the voice harness fakes, so a test can
/// assert the relative order of side effects across them (for example "the
/// mute cue played before the gateway send").
class HarnessSequence {
  int _last = 0;

  /// The most recently issued value; 0 before anything was recorded.
  int get last => _last;

  int next() => ++_last;
}

/// One `updateVoiceState` call seen by [FakeGatewayConnection].
typedef RecordedVoiceStateUpdate = ({
  int sequence,
  GatewayVoiceStateUpdate update,
});

/// A [GatewayConnection] that never opens a socket. It records every
/// `updateVoiceState` call with a [HarnessSequence] stamp and answers with
/// [updateVoiceStateResult] (false models "gateway not connected").
class FakeGatewayConnection extends GatewayConnection {
  FakeGatewayConnection({HarnessSequence? sequence})
    : sequence = sequence ?? HarnessSequence(),
      super(
        token: 'harness-token',
        dio: Dio(BaseOptions(baseUrl: 'https://harness.invalid')),
      );

  final HarnessSequence sequence;

  /// What `updateVoiceState` returns. The call is recorded either way.
  bool updateVoiceStateResult = true;

  /// Called after each recorded update; the harness uses it to echo updates
  /// into the voice-state map when asked to.
  void Function(GatewayVoiceStateUpdate update)? onVoiceStateUpdate;

  final List<RecordedVoiceStateUpdate> voiceStateUpdates =
      <RecordedVoiceStateUpdate>[];

  @override
  String? get sessionId => 'harness-session';

  @override
  bool updateVoiceState(GatewayVoiceStateUpdate update) {
    voiceStateUpdates.add((sequence: sequence.next(), update: update));
    onVoiceStateUpdate?.call(update);
    return updateVoiceStateResult;
  }
}

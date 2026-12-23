import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/connection_history/call_rating_source.dart';
import 'package:livekit_client/livekit_client.dart'
    show ConnectionQuality, Room;

import '../support/voice_session_harness.dart' show FakeVoiceMeshTransport;
import 'support/history_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  (ProviderContainer, FakeHistorySession) open(VoiceSessionState state) {
    final FakeHistorySession session = FakeHistorySession(state);
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[voiceSessionProvider.overrideWith(() => session)],
    );
    addTearDown(container.dispose);
    return (container, session);
  }

  test('a room nobody is rated in gives unknown and nobody', () {
    final Room room = Room();
    addTearDown(room.dispose);
    final (ProviderContainer container, _) = open(
      VoiceSessionState(isConnected: true, liveKitRoom: room),
    );
    final ProviderSubscription<CallRatingSource?> source = container.listen(
      callRatingSourceProvider,
      (_, _) {},
    );
    expect(source.read(), isNotNull);
    expect(source.read()!.own, ConnectionQuality.unknown);
    expect(source.read()!.others, (rated: 0, poor: 0));
  });

  test('is let go when the call ends', () async {
    final Room room = Room();
    addTearDown(room.dispose);
    final (ProviderContainer container, FakeHistorySession session) = open(
      VoiceSessionState(isConnected: true, liveKitRoom: room),
    );
    final ProviderSubscription<CallRatingSource?> source = container.listen(
      callRatingSourceProvider,
      (_, _) {},
    );
    bool closed = false;
    source.read()!.changes.listen((_) {}, onDone: () => closed = true);
    session.current = const VoiceSessionState();
    await container.pump();
    expect(source.read(), isNull);
    await pumpEventQueue();
    expect(closed, isTrue);
  });

  test('there is none without a room, without a link or in a direct call', () {
    final Room room = Room();
    addTearDown(room.dispose);
    for (final VoiceSessionState state in <VoiceSessionState>[
      const VoiceSessionState(isConnected: true),
      VoiceSessionState(isConnecting: true, liveKitRoom: room),
      VoiceSessionState(isConnected: true, mesh: FakeVoiceMeshTransport()),
    ]) {
      expect(open(state).$1.read(callRatingSourceProvider), isNull);
    }
  });

  test('a room that cannot be followed gives none', () {
    // FakeRoom throws on every call.
    final (ProviderContainer container, _) = open(
      VoiceSessionState(isConnected: true, liveKitRoom: FakeRoom()),
    );
    expect(container.read(callRatingSourceProvider), isNull);
  });
}

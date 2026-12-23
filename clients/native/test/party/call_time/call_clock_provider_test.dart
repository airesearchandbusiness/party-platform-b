import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/call_time/call_clock.dart';
import 'package:fluxer_app/party/call_time/call_clock_provider.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';

import '../support/voice_session_harness.dart';
import 'support/call_time_fakes.dart';

DateTime _now = DateTime(2026, 3, 1, 20);

ProviderContainer _container(CallTimeRig rig) {
  final ProviderContainer container = ProviderContainer(
    overrides: rig.overrides,
  );
  addTearDown(container.dispose);
  // As the shell does.
  container.listen(partyCallClockProvider, (_, _) {});
  return container;
}

class _ThrowingSession extends VoiceSession {
  _ThrowingSession(this.builds);

  final List<int> builds;

  @override
  VoiceSessionState build() {
    builds.add(1);
    throw StateError('broken');
  }
}

void main() {
  setUp(() => _now = DateTime(2026, 3, 1, 20));

  CallTimeRig rig({VoiceSessionState session = kIdle, String? userId = 'u'}) =>
      CallTimeRig(session: session, userId: userId, now: () => _now);

  test('is a shell binding, so it counts with no label on screen', () {
    expect(partyShellBindings, contains(partyCallClockProvider));
  });

  test('starts when the call connects and ends with it', () {
    final CallTimeRig r = rig();
    final ProviderContainer c = _container(r);
    expect(c.read(partyCallClockProvider), isNull);
    r.session.go(kJoining);
    expect(c.read(partyCallClockProvider), isNull);
    _now = _now.add(const Duration(seconds: 3));
    r.session.go(kInCall);
    expect(c.read(partyCallClockProvider)?.startedAt, _now);
    r.session.go(kIdle);
    expect(c.read(partyCallClockProvider), isNull);
  });

  test('mounting while already connected starts at once', () {
    final ProviderContainer c = _container(rig(session: kInCall));
    expect(
      c.read(partyCallClockProvider),
      CallClock(channelId: 'voice-1', startedAt: _now),
    );
  });

  test('a leave and rejoin in one go is not merged away', () {
    final CallTimeRig r = rig(session: kInCall);
    final ProviderContainer c = _container(r)..read(partyCallClockProvider);
    _now = _now.add(const Duration(hours: 1));
    r.session
      ..go(kIdle)
      ..go(kInCall);
    expect(c.read(partyCallClockProvider)?.startedAt, _now);
  });

  test('a late guild id keeps the clock', () {
    final CallTimeRig r = rig(
      session: const VoiceSessionState(isConnected: true, channelId: 'voice-1'),
    );
    final ProviderContainer c = _container(r);
    final CallClock? before = c.read(partyCallClockProvider);
    _now = _now.add(const Duration(minutes: 1));
    r.session.go(kInCall);
    expect(identical(c.read(partyCallClockProvider), before), isTrue);
  });

  test('another account starts over, a sign-out ends it', () {
    final CallTimeRig r = rig(session: kInCall);
    final ProviderContainer c = _container(r)..read(partyCallClockProvider);
    _now = _now.add(const Duration(minutes: 5));
    r.user.become('someone-else');
    expect(c.read(partyCallClockProvider)?.startedAt, _now);
    r.user.become(null);
    expect(c.read(partyCallClockProvider), isNull);
  });

  test('without an account the voice session is never read', () {
    final List<int> builds = <int>[];
    final ProviderContainer c = ProviderContainer(
      overrides: <Override>[
        currentUserIdProvider.overrideWith(() => FakeUserId(null)),
        voiceSessionProvider.overrideWith(() => _ThrowingSession(builds)),
      ],
    );
    addTearDown(c.dispose);
    expect(c.read(partyCallClockProvider), isNull);
    expect(builds, isEmpty);
  });

  test('a session that cannot be read does not break the shell', () {
    final List<int> builds = <int>[];
    final ProviderContainer c = ProviderContainer(
      overrides: <Override>[
        currentUserIdProvider.overrideWith(FakeUserId.new),
        voiceSessionProvider.overrideWith(() => _ThrowingSession(builds)),
      ],
    );
    addTearDown(c.dispose);
    expect(c.read(partyCallClockProvider), isNull);
  });

  test('the real session: an app recovery keeps the start', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
      overrides: <Override>[
        partyCallTimeNowProvider.overrideWithValue(() => _now),
      ],
    );
    final ProviderContainer c = harness.container
      ..listen(partyCallClockProvider, (_, _) {});
    final DateTime start = _now;
    expect(c.read(partyCallClockProvider)?.startedAt, start);

    _now = _now.add(const Duration(minutes: 40));
    // The exact state _resetRecoveryConnectAttempt writes.
    harness.session.debugSeedState(
      harness.state.copyWith(
        isConnecting: true,
        isConnected: false,
        isReconnecting: true,
        reconnectKind: VoiceReconnectKind.appRecovery,
        clearRoom: true,
        clearE2eeKey: true,
        clearActiveConnectionId: true,
      ),
    );
    expect(harness.state.isConnected, isFalse);
    expect(c.read(partyCallClockProvider)?.startedAt, start);

    harness.session.debugCompleteTransportConnect(afterRecovery: true);
    await harness.pumpMicrotasks();
    expect(harness.state.isConnected, isTrue);
    expect(c.read(partyCallClockProvider)?.startedAt, start);
  });
}

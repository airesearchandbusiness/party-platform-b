import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';

void main() {
  group('resolveVoiceConnectionPhase', () {
    VoiceConnectionPhase resolve({
      bool isConnecting = false,
      bool isConnected = false,
      VoiceReconnectKind kind = VoiceReconnectKind.none,
      bool hasFailed = false,
    }) => resolveVoiceConnectionPhase(
      isConnecting: isConnecting,
      isConnected: isConnected,
      reconnectKind: kind,
      hasFailed: hasFailed,
    );

    test('an SDK reconnect beats isConnected', () {
      expect(
        resolve(isConnected: true, kind: VoiceReconnectKind.sdkReconnecting),
        VoiceConnectionPhase.reconnecting,
      );
    });

    test('a region swap stays connected', () {
      expect(
        resolve(isConnected: true, kind: VoiceReconnectKind.regionSwap),
        VoiceConnectionPhase.connected,
      );
    });

    test('an SDK resume is resuming', () {
      expect(
        resolve(isConnected: true, kind: VoiceReconnectKind.sdkResuming),
        VoiceConnectionPhase.resuming,
      );
    });

    test('the app recovery is recovering', () {
      expect(
        resolve(isConnecting: true, kind: VoiceReconnectKind.appRecovery),
        VoiceConnectionPhase.recovering,
      );
    });

    test('plain flags', () {
      expect(resolve(), VoiceConnectionPhase.idle);
      expect(resolve(hasFailed: true), VoiceConnectionPhase.failed);
      expect(resolve(isConnecting: true), VoiceConnectionPhase.connecting);
      expect(resolve(isConnected: true), VoiceConnectionPhase.connected);
    });

    test('a stale kind outside a call is idle', () {
      expect(
        resolve(kind: VoiceReconnectKind.sdkReconnecting),
        VoiceConnectionPhase.idle,
      );
    });

    test('only the three restoring phases are restoring', () {
      expect(
        VoiceConnectionPhase.values.where((VoiceConnectionPhase p) {
          return p.isRestoring;
        }),
        <VoiceConnectionPhase>[
          VoiceConnectionPhase.resuming,
          VoiceConnectionPhase.reconnecting,
          VoiceConnectionPhase.recovering,
        ],
      );
    });
  });

  group('voiceConnectionPhaseOf', () {
    test('isReconnecting without a kind still reads as reconnecting', () {
      expect(
        voiceConnectionPhaseOf(
          const VoiceSessionState(isConnected: true, isReconnecting: true),
        ),
        VoiceConnectionPhase.reconnecting,
      );
    });

    test('a connect failure is failed', () {
      expect(
        voiceConnectionPhaseOf(const VoiceSessionState(connectFailed: true)),
        VoiceConnectionPhase.failed,
      );
    });
  });

  group('VoiceSessionState.copyWith keeps the kind for the drop only', () {
    const VoiceSessionState connected = VoiceSessionState(
      isConnected: true,
      channelId: 'c',
    );

    test('reconnected clears the kind and the attempt', () {
      final VoiceSessionState dropped = connected.copyWith(
        isReconnecting: true,
        reconnectKind: VoiceReconnectKind.sdkReconnecting,
        reconnectAttempt: 3,
      );
      expect(dropped.reconnectKind, VoiceReconnectKind.sdkReconnecting);
      expect(dropped.reconnectAttempt, 3);

      final VoiceSessionState back = dropped.copyWith(isReconnecting: false);
      expect(back.reconnectKind, VoiceReconnectKind.none);
      expect(back.reconnectAttempt, isNull);
      expect(back, connected);
    });

    test('the app recovery survives the new room clearing isReconnecting', () {
      final VoiceSessionState recovering = connected.copyWith(
        isConnecting: true,
        isConnected: false,
        isReconnecting: true,
        reconnectKind: VoiceReconnectKind.appRecovery,
      );
      final VoiceSessionState newRoom = recovering.copyWith(
        isConnecting: true,
        isReconnecting: false,
      );
      expect(newRoom.reconnectKind, VoiceReconnectKind.appRecovery);
      expect(voiceConnectionPhaseOf(newRoom), VoiceConnectionPhase.recovering);

      final VoiceSessionState back = newRoom.copyWith(
        isConnecting: false,
        isConnected: true,
      );
      expect(voiceConnectionPhaseOf(back), VoiceConnectionPhase.connected);
    });

    test('the attempt number does not follow the call into the app '
        'recovery', () {
      final VoiceSessionState sdk = connected.copyWith(
        isReconnecting: true,
        reconnectKind: VoiceReconnectKind.sdkReconnecting,
        reconnectAttempt: 5,
      );
      final VoiceSessionState recovering = sdk.copyWith(
        isConnecting: true,
        isConnected: false,
        isReconnecting: true,
        reconnectKind: VoiceReconnectKind.appRecovery,
      );
      expect(recovering.reconnectAttempt, isNull);
    });

    test('the attempt number carries between a resume and a full '
        'restart', () {
      final VoiceSessionState resuming = connected.copyWith(
        isReconnecting: true,
        reconnectKind: VoiceReconnectKind.sdkResuming,
        reconnectAttempt: 3,
      );
      expect(
        resuming
            .copyWith(reconnectKind: VoiceReconnectKind.sdkReconnecting)
            .reconnectAttempt,
        3,
      );
      expect(
        resuming.copyWith(errorMessage: 'x').reconnectAttempt,
        3,
        reason: 'an unrelated write keeps the number',
      );
    });

    test('leaving voice clears any kind', () {
      final VoiceSessionState left = connected
          .copyWith(
            isReconnecting: true,
            reconnectKind: VoiceReconnectKind.appRecovery,
          )
          .copyWith(isConnected: false, isConnecting: false);
      expect(left.reconnectKind, VoiceReconnectKind.none);
    });

    test('the kind takes part in equality', () {
      expect(
        connected.copyWith(
          isReconnecting: true,
          reconnectKind: VoiceReconnectKind.sdkResuming,
        ),
        isNot(
          connected.copyWith(
            isReconnecting: true,
            reconnectKind: VoiceReconnectKind.sdkReconnecting,
          ),
        ),
      );
    });
  });
}

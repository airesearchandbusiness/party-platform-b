import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_cause.dart';

void main() {
  late FluxerLocalizations l10n;

  setUp(() {
    l10n = lookupFluxerLocalizations(const Locale('en'));
  });

  group('resolveVoiceSessionErrorMessage', () {
    test('maps transport failure code', () {
      expect(
        resolveVoiceSessionErrorMessage(
          kVoiceSessionErrorTransportFailed,
          l10n,
        ),
        l10n.voiceJoinCallFailed,
      );
    });

    test('maps connect permission code', () {
      expect(
        resolveVoiceSessionErrorMessage(
          kVoiceSessionErrorNoConnectPermission,
          l10n,
        ),
        l10n.voiceChannelNoConnectPermission,
      );
    });

    test('maps mic publish failure code', () {
      expect(
        resolveVoiceSessionErrorMessage(kVoiceSessionErrorMicPublish, l10n),
        l10n.voiceMicPublishFailedStayConnected,
      );
    });

    test('maps e2ee required code', () {
      expect(
        resolveVoiceSessionErrorMessage(kVoiceSessionErrorE2eeRequired, l10n),
        l10n.voiceE2eeUpdateRequired,
      );
    });

    test('maps camera permission code', () {
      expect(
        resolveVoiceSessionErrorMessage(
          kVoiceSessionErrorCameraPermission,
          l10n,
        ),
        l10n.voiceCameraPermissionRequired,
      );
    });

    test('maps screen share toggle code', () {
      expect(
        resolveVoiceSessionErrorMessage(
          kVoiceSessionErrorScreenShareToggle,
          l10n,
        ),
        l10n.voiceErrorScreenShareToggle,
      );
    });

    test('maps screen share permission code', () {
      expect(
        resolveVoiceSessionErrorMessage(
          kVoiceSessionErrorScreenSharePermissionDenied,
          l10n,
        ),
        l10n.voiceErrorScreenSharePermissionDenied,
      );
    });

    test('maps screen share unsupported code', () {
      expect(
        resolveVoiceSessionErrorMessage(
          kVoiceSessionErrorScreenShareUnsupported,
          l10n,
        ),
        l10n.voiceErrorScreenShareUnsupported,
      );
    });

    test('maps multi-device disconnect failure code', () {
      expect(
        resolveVoiceSessionErrorMessage(
          kVoiceSessionErrorMultiDeviceDisconnectFailed,
          l10n,
        ),
        l10n.voiceMultiDeviceDisconnectFailed,
      );
    });

    test('returns unknown messages unchanged', () {
      const String raw = 'Voice server did not return connection details.';
      expect(resolveVoiceSessionErrorMessage(raw, l10n), raw);
    });

    test('maps gateway join refusals to specific copy', () {
      expect(
        resolveVoiceSessionErrorMessage(
          kVoiceGatewayJoinErrors['VOICE_MEMBER_TIMED_OUT']!,
          l10n,
        ),
        "You can't join while you're timed out.",
      );
      expect(
        resolveVoiceSessionErrorMessage(
          kVoiceGatewayJoinErrors['VOICE_CONNECTION_LIMIT_REACHED']!,
          l10n,
        ),
        "You've reached this voice channel's connection limit.",
      );
      expect(
        resolveVoiceSessionErrorMessage(
          kVoiceGatewayJoinErrors['VOICE_UNCLAIMED_ACCOUNT']!,
          l10n,
        ),
        'Claim your account to join this voice channel.',
      );
      expect(
        resolveVoiceSessionErrorMessage(
          kVoiceGatewayJoinErrors['VOICE_CHANNEL_NOT_FOUND']!,
          l10n,
        ),
        'This voice channel is no longer available.',
      );
      expect(
        resolveVoiceSessionErrorMessage(kVoiceSessionErrorUserLimit, l10n),
        'This voice channel has reached its user limit. Try again later or join a different channel.',
      );
    });
  });

  // Party: plain connection causes
  group('Party connection causes', () {
    test('every Party code resolves to its own sentence', () {
      final Map<String, String> expected = <String, String>{
        kVoiceSessionErrorPartyNoNetwork: l10n.partyVoiceErrorNoNetwork,
        kVoiceSessionErrorPartyServerUnreachable:
            l10n.partyVoiceErrorServerUnreachable,
        kVoiceSessionErrorPartyTls: l10n.partyVoiceErrorTls,
        kVoiceSessionErrorPartyMediaBlocked: l10n.partyVoiceErrorMediaBlocked,
        kVoiceSessionErrorPartyNotAllowed: l10n.partyVoiceErrorNotAllowed,
        kVoiceSessionErrorPartyChatReconnecting:
            l10n.partyVoiceErrorChatReconnecting,
        kVoiceSessionErrorPartyLostBeforeJoin:
            l10n.partyVoiceErrorLostBeforeJoin,
        kVoiceSessionErrorPartyJoinTimedOut: l10n.partyVoiceErrorJoinTimedOut,
        kVoiceSessionErrorPartyNoServerDetails:
            l10n.partyVoiceErrorNoServerDetails,
      };
      for (final MapEntry<String, String> entry in expected.entries) {
        expect(
          resolveVoiceSessionErrorMessage(entry.key, l10n),
          entry.value,
          reason: entry.key,
        );
        expect(entry.value, isNot(entry.key));
      }
      expect(expected.values.toSet(), hasLength(expected.length));
    });

    test('the transport failure keeps the upstream sentence', () {
      expect(
        resolveVoiceSessionErrorMessage(
          kVoiceSessionErrorTransportFailed,
          l10n,
        ),
        l10n.voiceJoinCallFailed,
      );
    });

    test('chat reconnecting is not the pending-join give-up code', () {
      expect(
        kVoiceSessionErrorPartyChatReconnecting,
        isNot(kVoiceSessionErrorGatewayNotReady),
      );
      expect(
        resolveVoiceSessionErrorMessage(
          kVoiceSessionErrorPartyChatReconnecting,
          l10n,
        ),
        isNot(
          resolveVoiceSessionErrorMessage(
            kVoiceSessionErrorGatewayNotReady,
            l10n,
          ),
        ),
      );
    });

    test('every cause has a code; only unknown keeps the upstream code', () {
      final Set<String> codes = <String>{};
      for (final VoiceFailureCause cause in VoiceFailureCause.values) {
        final String code = voiceSessionErrorCodeForCause(cause);
        codes.add(code);
        if (cause == VoiceFailureCause.unknown) {
          expect(code, kVoiceSessionErrorTransportFailed);
        } else {
          expect(code, isNot(kVoiceSessionErrorTransportFailed));
          expect(code, startsWith('VOICE_ERR_PARTY_'));
        }
      }
      expect(codes, hasLength(VoiceFailureCause.values.length));
      expect(
        voiceSessionErrorCodeForCause(VoiceFailureCause.gatewayNotReady),
        kVoiceSessionErrorPartyChatReconnecting,
      );
    });
  });
}

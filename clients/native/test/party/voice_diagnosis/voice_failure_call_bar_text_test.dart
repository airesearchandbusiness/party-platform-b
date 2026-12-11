import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_call_bar_text.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_cause.dart';

import '../../helpers/test_l10n.dart';

void main() {
  group('partyVoiceCallBarErrorText', () {
    test('each Party code gets its short sentence', () {
      final Map<String, String> expected = <String, String>{
        kVoiceSessionErrorPartyNoNetwork:
            testL10n.partyVoiceErrorNoNetworkShort,
        kVoiceSessionErrorPartyServerUnreachable:
            testL10n.partyVoiceErrorServerUnreachableShort,
        kVoiceSessionErrorPartyTls: testL10n.partyVoiceErrorTlsShort,
        kVoiceSessionErrorPartyMediaBlocked:
            testL10n.partyVoiceErrorMediaBlockedShort,
        kVoiceSessionErrorPartyNotAllowed:
            testL10n.partyVoiceErrorNotAllowedShort,
        kVoiceSessionErrorPartyChatReconnecting:
            testL10n.partyVoiceErrorChatReconnectingShort,
        kVoiceSessionErrorPartyLostBeforeJoin:
            testL10n.partyVoiceErrorLostBeforeJoinShort,
        kVoiceSessionErrorPartyJoinTimedOut:
            testL10n.partyVoiceErrorJoinTimedOut,
        kVoiceSessionErrorPartyNoServerDetails:
            testL10n.partyVoiceErrorNoServerDetailsShort,
      };
      for (final MapEntry<String, String> entry in expected.entries) {
        expect(
          partyVoiceCallBarErrorText(entry.key, testL10n),
          entry.value,
          reason: entry.key,
        );
      }
    });

    test('every cause the session can set has a call bar sentence that is '
        'never longer than the full one', () {
      for (final VoiceFailureCause cause in VoiceFailureCause.values) {
        final String code = voiceSessionErrorCodeForCause(cause);
        final String short = partyVoiceCallBarErrorText(code, testL10n);
        final String full = resolveVoiceSessionErrorMessage(code, testL10n);
        expect(short, isNot(code), reason: '$cause has no wording');
        expect(short.length, lessThanOrEqualTo(full.length), reason: '$cause');
      }
    });

    test('the short TLS sentence never suggests turning checks off', () {
      expect(
        testL10n.partyVoiceErrorTlsShort.toLowerCase(),
        isNot(contains('turn off')),
      );
      expect(testL10n.partyVoiceErrorTls, contains("device's date and time"));
    });

    test('other codes and raw text keep the shared wording', () {
      for (final String code in <String>[
        kVoiceSessionErrorTransportFailed,
        kVoiceSessionErrorMicPermission,
        kVoiceSessionErrorGatewayNotReady,
        'Some raw text',
      ]) {
        expect(
          partyVoiceCallBarErrorText(code, testL10n),
          resolveVoiceSessionErrorMessage(code, testL10n),
          reason: code,
        );
      }
    });
  });
}

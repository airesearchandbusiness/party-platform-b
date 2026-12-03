import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/desktop_toasts/incoming_call_policy.dart';

CallAlertDecision _decide({
  bool pending = true,
  WindowAttention attention = WindowAttention.hidden,
  bool streamerNotifications = false,
  bool hide = false,
  bool toast = true,
  bool flash = true,
}) => decideCallAlert(
  pending: pending,
  attention: attention,
  streamerDisablesNotifications: streamerNotifications,
  hidePersonalInfo: hide,
  callToastEnabled: toast,
  flashEnabled: flash,
);

void main() {
  group('decideCallAlert', () {
    test('a call behind a game gets the notification and the flash', () {
      const CallAlertDecision both = CallAlertDecision(
        toast: true,
        flash: true,
        redact: false,
      );
      expect(_decide(), both);
      expect(_decide(attention: WindowAttention.visibleUnfocused), both);
    });

    test('nothing while Party is focused or nothing rings', () {
      expect(
        _decide(attention: WindowAttention.focused),
        CallAlertDecision.none,
      );
      expect(_decide(pending: false), CallAlertDecision.none);
    });

    test('streamer mode hiding notifications leaves the flash only', () {
      expect(
        _decide(streamerNotifications: true),
        const CallAlertDecision(toast: false, flash: true, redact: false),
      );
      expect(
        _decide(streamerNotifications: true, flash: false).visual,
        isFalse,
      );
    });

    test('hiding personal information redacts the notification', () {
      expect(
        _decide(hide: true),
        const CallAlertDecision(toast: true, flash: true, redact: true),
      );
    });

    test('each switch turns off its own output', () {
      expect(
        _decide(toast: false),
        const CallAlertDecision(toast: false, flash: true, redact: false),
      );
      expect(
        _decide(flash: false),
        const CallAlertDecision(toast: true, flash: false, redact: false),
      );
    });
  });

  group('incomingCallRingAllowed', () {
    test('false only with sounds muted, the switch off and a visual', () {
      for (final bool sounds in <bool>[false, true]) {
        for (final bool ring in <bool>[false, true]) {
          for (final bool visual in <bool>[false, true]) {
            expect(
              incomingCallRingAllowed(
                streamerDisablesSounds: sounds,
                ringInStreamerMode: ring,
                visualDelivered: visual,
              ),
              !(sounds && !ring && visual),
              reason: 'sounds off $sounds, ring $ring, visual $visual',
            );
          }
        }
      }
    });
  });

  group('call notification arguments', () {
    test('round-trip each action with its channel', () {
      for (final PartyCallToastAction action in PartyCallToastAction.values) {
        final PartyCallToastResponse? parsed = parsePartyCallToastArguments(
          partyCallToastArguments(action, '1234'),
        );
        expect(parsed?.action, action);
        expect(parsed?.channelId, '1234');
      }
      expect(
        partyCallToastArguments(PartyCallToastAction.answer, 'c'),
        'party_call_answer:c',
      );
      expect(
        partyCallToastArguments(PartyCallToastAction.decline, 'c'),
        'party_call_decline:c',
      );
    });

    test('message payloads and reply actions are not call actions', () {
      expect(parsePartyCallToastArguments(null), isNull);
      expect(parsePartyCallToastArguments('{"channel_id":"c1"}'), isNull);
      expect(parsePartyCallToastArguments('reply'), isNull);
      expect(parsePartyCallToastArguments('party_call_answer:'), isNull);
    });

    test('a call notification has a stable id of its own', () {
      expect(partyCallToastId('dm1'), partyCallToastId('dm1'));
      expect(partyCallToastId('dm1'), isNot(partyCallToastId('dm2')));
      expect(partyCallToastId('dm1'), greaterThan(0));
    });
  });
}

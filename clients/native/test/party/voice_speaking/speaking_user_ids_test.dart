import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/voice_speaking/speaking_user_ids.dart';

void main() {
  group('speakingUserIds', () {
    test('reads the user id from a LiveKit identity', () {
      expect(
        speakingUserIds(<(String, String?)>[
          ('user_111', null),
          ('user_222_desktop_ab12', null),
        ]),
        <String>{'111', '222'},
      );
    });

    test('skips LiveKit sids, which repeat a speaker under another key', () {
      expect(
        speakingUserIds(<(String, String?)>[
          ('user_111', null),
          ('PA_x9Yz', null),
        ]),
        <String>{'111'},
      );
    });

    test('maps a peer-to-peer connection id through the voice states', () {
      expect(
        speakingUserIds(
          <(String, String?)>[('conn-a', null), ('conn-b', null)],
          meshConnectionToUser: const <String, String>{
            'conn-a': '333',
            'conn-b': '444',
          },
        ),
        <String>{'333', '444'},
      );
    });

    test('uses the user id the caller gives for the local participant', () {
      expect(
        speakingUserIds(<(String, String?)>[('own-connection', '555')]),
        <String>{'555'},
      );
    });

    test('drops identities it cannot place', () {
      expect(
        speakingUserIds(
          <(String, String?)>[
            ('someone', null),
            ('conn-unknown', null),
            ('', null),
            ('user_', null),
            ('x', ''),
          ],
          meshConnectionToUser: const <String, String>{'conn-a': '333'},
        ),
        isEmpty,
      );
    });

    test('one user speaking on two devices counts once', () {
      expect(
        speakingUserIds(
          <(String, String?)>[('user_111', null), ('conn-a', null)],
          meshConnectionToUser: const <String, String>{'conn-a': '111'},
        ),
        <String>{'111'},
      );
    });
  });
}

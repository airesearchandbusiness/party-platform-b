import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/party/lobby_codes/latest_party_code.dart';
import 'package:fluxer_app/party/lobby_codes/party_code.dart';

import 'support/party_code_fakes.dart';

LatestPartyCode _find(
  List<Message> messages, {
  bool newer = false,
  bool loading = false,
  bool syncing = false,
  bool older = false,
  Set<String> hidden = const <String>{},
}) => findLatestPartyCode(
  messages: messages,
  hasMoreNewerMessages: newer,
  hasMoreMessages: older,
  isLoading: loading,
  isSyncing: syncing,
  isHidden: (Message m) => hidden.contains(m.authorId),
);

Matcher _found(String copyText, String messageId) => isA<LatestPartyCodeFound>()
    .having((LatestPartyCodeFound f) => f.code.copyText, 'copyText', copyText)
    .having((LatestPartyCodeFound f) => f.message.id, 'message', messageId);

void main() {
  final Message old = codeMessage('lobby code OLD1', id: 'old');

  test('the newest message with a code wins, whoever wrote it', () {
    expect(
      _find(<Message>[
        old,
        codeMessage('lobby code NEW2', id: 'new', authorId: 'me'),
        codeMessage('omw', id: 'chat'),
      ]),
      _found('NEW2', 'new'),
    );
  });

  test('several codes in one message: the first in the text', () {
    expect(
      _find(<Message>[
        codeMessage('lobby code AAA1, server 203.0.113.5:80', id: 'both'),
      ]),
      _found('AAA1', 'both'),
    );
  });

  test('messages that do not count are skipped', () {
    for (final Message skipped in <Message>[
      codeMessage(
        'lobby code NEW2',
        deliveryState: MessageDeliveryState.sending,
      ),
      codeMessage(
        'lobby code NEW2',
        deliveryState: MessageDeliveryState.failed,
      ),
      codeMessage('lobby code NEW2', type: messageTypeChannelNameChange),
      codeMessage('lobby code NEW2', type: messageTypeClientSystem),
      codeMessage(''),
    ]) {
      expect(isPartyCodeEligible(skipped), isFalse);
      expect(_find(<Message>[old, skipped]), _found('OLD1', 'old'));
    }
  });

  test('a hidden author never reaches the clipboard', () {
    final Message blocked = codeMessage('lobby code EVIL1', authorId: 'troll');
    expect(
      _find(<Message>[old, blocked], hidden: <String>{'troll'}),
      _found('OLD1', 'old'),
    );
    expect(
      _find(<Message>[blocked], hidden: <String>{'troll'}),
      isA<LatestPartyCodeNone>(),
    );
  });

  test('nothing to copy says why', () {
    expect(_find(<Message>[]), isA<LatestPartyCodeNone>());
    expect(_find(<Message>[codeMessage('gg')]), isA<LatestPartyCodeNone>());
    expect(
      _find(<Message>[], loading: true),
      isA<LatestPartyCodeStillLoading>(),
    );
    expect(_find(<Message>[old], loading: true), _found('OLD1', 'old'));
    expect(
      _find(<Message>[old], newer: true),
      isA<LatestPartyCodeNewerNotLoaded>(),
    );
  });

  test('while newer messages are fetched, a cached code is not the latest', () {
    expect(
      _find(<Message>[old], syncing: true),
      isA<LatestPartyCodeStillLoading>(),
    );
    expect(
      _find(<Message>[], syncing: true, older: true),
      isA<LatestPartyCodeStillLoading>(),
    );
  });

  test('a channel that was never loaded is not one without a code', () {
    expect(_find(<Message>[], older: true), isA<LatestPartyCodeNotLoaded>());
    expect(
      _find(<Message>[], older: true, loading: true),
      isA<LatestPartyCodeStillLoading>(),
    );
    expect(_find(<Message>[old], older: true), _found('OLD1', 'old'));
  });

  test('only the last $kLatestCodeMessageLimit messages count', () {
    List<Message> after(int count) => <Message>[
      old,
      for (int i = 0; i < count; i++) codeMessage('gg', id: 'chat$i'),
    ];
    expect(_find(after(kLatestCodeMessageLimit - 1)), _found('OLD1', 'old'));
    expect(_find(after(kLatestCodeMessageLimit)), isA<LatestPartyCodeNone>());
  });
}

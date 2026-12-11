import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/chat_send/composer_unsent_restore.dart';

bool _restore({
  bool consumed = false,
  String sentChannelId = 'a',
  String currentChannelId = 'a',
  String composerWireTextNow = '',
  String unsentWireText = 'gg wp',
}) => partyShouldRestoreUnsentText(
  consumed: consumed,
  sentChannelId: sentChannelId,
  currentChannelId: currentChannelId,
  composerWireTextNow: composerWireTextNow,
  unsentWireText: unsentWireText,
);

void main() {
  test('a refused send in the same channel with a blank composer is '
      'restored', () {
    expect(_restore(), isTrue);
  });

  test('whitespace in the composer counts as blank', () {
    expect(_restore(composerWireTextNow: '  \n\t'), isTrue);
  });

  final Map<String, bool Function()> noRestore = <String, bool Function()>{
    'the send was consumed': () => _restore(consumed: true),
    'the channel changed': () => _restore(currentChannelId: 'b'),
    'the player typed something new': () =>
        _restore(composerWireTextNow: 'new text'),
    'there is no text to put back': () => _restore(unsentWireText: ''),
    'the text to put back is only whitespace': () =>
        _restore(unsentWireText: ' \n '),
  };
  for (final MapEntry<String, bool Function()> row in noRestore.entries) {
    test('nothing is restored when ${row.key}', () {
      expect(row.value(), isFalse);
    });
  }
}

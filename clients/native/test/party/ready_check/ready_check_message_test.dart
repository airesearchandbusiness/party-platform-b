import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/ready_check/ready_check_message.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';

import '../../helpers/test_l10n.dart';

void main() {
  test('the two emoji are single code points without a selector', () {
    expect(kReadyEmoji.runes.toList(), <int>[0x2705]);
    expect(kNotReadyEmoji.runes.toList(), <int>[0x274C]);
    expect(readyCheckEmoji(ReadyAnswer.ready), kReadyEmoji);
    expect(readyCheckEmoji(ReadyAnswer.notReady), kNotReadyEmoji);
    expect(kReadyCheckMarker.runes.toList(), <int>[0x2705, 0x274C, 0x20]);
  });

  test('the message starts with the marker and explains the reactions', () {
    final String content = readyCheckMessageContent(testL10n);
    expect(content, '✅❌ Ready check: react with ✅ if you are ready, ❌ if not.');
    expect(looksLikeReadyCheck(content), isTrue);
    expect(content, isNot(contains('@')));
  });

  test('a check in another language is recognised by its marker alone', () {
    expect(looksLikeReadyCheck('✅❌ Klar? ✅ oder ❌'), isTrue);
  });

  test('anything else is not a check', () {
    for (final String content in <String>[
      '',
      '✅❌',
      '✅❌Ready?',
      ' ✅❌ Ready?',
      '❌✅ Ready?',
      'Look: ✅❌ Ready?',
      '> ✅❌ Ready?',
      '\u2705\uFE0F\u274C Ready?',
    ]) {
      expect(looksLikeReadyCheck(content), isFalse, reason: content);
    }
  });

  test('the length is capped', () {
    final String longest = kReadyCheckMarker.padRight(
      kReadyCheckMaxLength,
      'a',
    );
    expect(looksLikeReadyCheck(longest), isTrue);
    expect(looksLikeReadyCheck('${longest}a'), isFalse);
  });
}

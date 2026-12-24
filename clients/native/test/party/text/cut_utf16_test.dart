import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/text/cut_utf16.dart';

void main() {
  test('keeps what fits', () {
    expect(cutUtf16('abc', 3), 'abc');
    expect(cutUtf16('', 0), '');
  });

  test('cuts at the length', () {
    expect(cutUtf16('abcd', 3), 'abc');
    expect(cutUtf16('abcd', 0), '');
  });

  test('never leaves half an emoji', () {
    expect(cutUtf16('ab🎮cd', 2), 'ab');
    expect(cutUtf16('ab🎮cd', 3), 'ab');
    expect(cutUtf16('ab🎮cd', 4), 'ab🎮');
    expect(cutUtf16('🎮', 1), '');
  });
}

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Checks the text of the Windows runner's speech code. The Windows build in
/// CI compiles it; nothing here shows that it speaks.
void main() {
  final Directory runner = Directory('windows/runner');
  String read(String name) => File('${runner.path}/$name').readAsStringSync();

  test('is part of the runner build and wired into the window', () {
    expect(read('CMakeLists.txt'), contains('"party_speech.cpp"'));
    final String window = read('flutter_window.cpp');
    expect(window, contains('party_speech_->HandleMessage(message)'));
    expect(
      window.indexOf('party_speech_ = nullptr'),
      allOf(isNonNegative, lessThan(window.indexOf('flutter_controller_ = n'))),
    );
  });

  test('names are never read as speech markup', () {
    final String source = read('party_speech.cpp');
    expect(source, contains('static_cast<DWORD>(SPF_IS_NOT_XML)'));
    expect(source, contains('Speak(wide.c_str(), kSpeakFlags'));
    // Every other call to the voice only purges.
    expect(
      RegExp(r'voice_->Speak\((?!nullptr, kPurgeFlags|wide)').hasMatch(source),
      isFalse,
    );
  });

  test('does not include the deprecated sphelper.h', () {
    for (final String name in <String>['party_speech.h', 'party_speech.cpp']) {
      expect(
        RegExp(r'#include\s*[<"]sphelper\.h').hasMatch(read(name)),
        isFalse,
      );
    }
  });

  test('every private window message id in the runner is unique', () {
    final RegExp definition = RegExp(
      r'constexpr UINT (\w+)\s*=\s*WM_APP \+ (0x[0-9A-Fa-f]+);',
    );
    final Map<int, String> ids = <int, String>{0x431: 'the passkeys plugin'};
    for (final FileSystemEntity entity in runner.listSync()) {
      if (entity is! File || !RegExp(r'\.(h|cpp)$').hasMatch(entity.path)) {
        continue;
      }
      for (final RegExpMatch match in definition.allMatches(
        entity.readAsStringSync(),
      )) {
        final int id = int.parse(match.group(2)!);
        expect(ids[id], isNull, reason: '${match.group(1)} reuses $id');
        ids[id] = match.group(1)!;
      }
    }
    expect(ids[0x51], 'kPartySpeechMessage');
    expect(ids, hasLength(greaterThanOrEqualTo(6)));
  });
}

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

bool _hasTool(String name) {
  try {
    return Process.runSync('which', <String>[name]).exitCode == 0;
  } on Object {
    return false;
  }
}

void main() {
  final bool canRun = _hasTool('ffmpeg') && _hasTool('python3');

  test(
    'tool/party/gen_cues.py --check reproduces the committed cues',
    () {
      final ProcessResult result = Process.runSync('python3', <String>[
        'tool/party/gen_cues.py',
        '--check',
      ]);
      expect(result.exitCode, 0, reason: '${result.stdout}\n${result.stderr}');
      final String out = result.stdout as String;
      for (final String name in <String>[
        'party-direct-message.mp3',
        'party-mention.mp3',
        'party-unmute-pending.mp3',
        'party-voice-lost.mp3',
        'party-voice-back.mp3',
      ]) {
        expect(out, contains(name));
      }
      expect(out, isNot(contains('OUT OF TOLERANCE')));
    },
    skip: canRun ? false : 'needs ffmpeg and python3 on PATH',
    timeout: const Timeout(Duration(minutes: 2)),
  );
}

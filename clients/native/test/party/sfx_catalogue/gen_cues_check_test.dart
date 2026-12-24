import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

bool _hasTool(String name) {
  try {
    return Process.runSync('which', <String>[name]).exitCode == 0;
  } on Object {
    return false;
  }
}

const String _script = 'tool/party/gen_cues.py';
const String _sounds = 'assets/sounds';

ProcessResult _compare(String a, String b) =>
    Process.runSync('python3', <String>[_script, '--compare', a, b]);

void main() {
  final bool canRun = _hasTool('ffmpeg') && _hasTool('python3');
  final Object skip = canRun ? false : 'needs ffmpeg and python3 on PATH';

  test(
    'tool/party/gen_cues.py --check reproduces the committed cues',
    () {
      final ProcessResult result = Process.runSync('python3', <String>[
        _script,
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
        'party-quick-sent.mp3',
        'party-quick-not-sent.mp3',
      ]) {
        expect(out, contains(name));
      }
      expect(out, isNot(contains('OUT OF TOLERANCE')));
      expect(out, isNot(contains('DIFFERENT')));
    },
    skip: skip,
    timeout: const Timeout(Duration(minutes: 2)),
  );

  group('content comparison used when another encoder changes the bytes', () {
    late Directory tmp;

    setUp(() {
      tmp = Directory.systemTemp.createTempSync('party_gen_cues_');
    });

    tearDown(() {
      tmp.deleteSync(recursive: true);
    });

    test(
      'accepts the same cue encoded differently',
      () {
        // Stands in for another ffmpeg/lame build: same sound, other bytes.
        final String reencoded = '${tmp.path}/dm.mp3';
        final ProcessResult enc = Process.runSync('ffmpeg', <String>[
          '-v',
          'error',
          '-y',
          '-i',
          '$_sounds/party-direct-message.mp3',
          '-codec:a',
          'libmp3lame',
          '-b:a',
          '128k',
          reencoded,
        ]);
        expect(enc.exitCode, 0, reason: '${enc.stderr}');
        expect(
          File(reencoded).readAsBytesSync(),
          isNot(File('$_sounds/party-direct-message.mp3').readAsBytesSync()),
        );
        final ProcessResult result = _compare(
          '$_sounds/party-direct-message.mp3',
          reencoded,
        );
        expect(result.exitCode, 0, reason: '${result.stdout}');
      },
      skip: skip,
      timeout: const Timeout(Duration(minutes: 1)),
    );

    test(
      'rejects swapped cues of matching level and similar length',
      () {
        // DM and mention share a level and differ by about 26 ms; lost and
        // back share level, length and timbre. Level and length alone would
        // accept both swaps.
        for (final (String a, String b) in <(String, String)>[
          ('party-direct-message.mp3', 'party-mention.mp3'),
          ('party-voice-lost.mp3', 'party-voice-back.mp3'),
          ('party-quick-sent.mp3', 'party-quick-not-sent.mp3'),
        ]) {
          final ProcessResult result = _compare('$_sounds/$a', '$_sounds/$b');
          expect(result.exitCode, 1, reason: '$a vs $b: ${result.stdout}');
          expect(result.stdout as String, contains('DIFFERENT'));
        }
      },
      skip: skip,
      timeout: const Timeout(Duration(minutes: 1)),
    );
  });
}

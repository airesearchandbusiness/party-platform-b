import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The first C++ compiler on this host, or null.
String? _findCompiler() {
  for (final String candidate in <String>['c++', 'g++', 'clang++']) {
    try {
      if (Process.runSync(candidate, <String>['--version']).exitCode == 0) {
        return candidate;
      }
    } on ProcessException {
      continue;
    }
  }
  return null;
}

/// Builds the Windows runner's global input code against the stub headers in
/// native/stubs and runs the checks in native/global_input_harness.cpp: lost
/// modifier key-ups, and which keys a device removal releases.
void main() {
  final String? compiler = _findCompiler();

  test(
    'the Windows global input runner code passes its native checks',
    () async {
      final Directory out = await Directory.systemTemp.createTemp('gi');
      addTearDown(() => out.delete(recursive: true));
      final String binary = '${out.path}/global_input_harness';
      final ProcessResult build = await Process.run(compiler!, <String>[
        '-std=c++17',
        '-Wall',
        '-Wextra',
        '-Werror',
        '-I',
        'test/party/global_keys/native/stubs',
        '-I',
        'windows/runner',
        'test/party/global_keys/native/global_input_harness.cpp',
        'windows/runner/global_input.cpp',
        '-o',
        binary,
      ]);
      expect(build.exitCode, 0, reason: '${build.stdout}${build.stderr}');

      final ProcessResult run = await Process.run(binary, <String>[]);
      expect(run.exitCode, 0, reason: '${run.stdout}${run.stderr}');
    },
    timeout: const Timeout(Duration(minutes: 2)),
    skip: compiler == null ? 'no C++ compiler on this host' : false,
  );
}

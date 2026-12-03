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
/// modifier key-ups, chords injected or handled late (macro tools), and which
/// keys a device removal releases.
///
/// The stub headers stand in for the Windows SDK, so this runs only on
/// non-Windows hosts: on Windows they would shadow the real headers the
/// toolchain itself includes. The Windows build compiles the real code.
void main() {
  final String? compiler = Platform.isWindows ? null : _findCompiler();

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
    skip: Platform.isWindows
        ? 'checks the Windows code on non-Windows hosts, against stub '
              'Windows headers; the Windows build compiles the real code'
        : compiler == null
        ? 'no C++ compiler on this host'
        : false,
  );
}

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

/// The body of [source] from [start] up to [end].
String _between(String source, String start, String end) {
  final int from = source.indexOf(start);
  expect(from, isNonNegative, reason: start);
  final int to = source.indexOf(end, from);
  expect(to, isNonNegative, reason: end);
  return source.substring(from, to);
}

void main() {
  final String? compiler = Platform.isWindows ? null : _findCompiler();
  final String main = File(
    'windows/runner/main.cpp',
  ).readAsStringSync().replaceAll('\r\n', '\n');

  test(
    'the runner reads the relaunch argument and owns only its own startup '
    'entry',
    () async {
      final Directory out = await Directory.systemTemp.createTemp('launch');
      addTearDown(() => out.delete(recursive: true));
      final String binary = '${out.path}/launch_policy_harness';
      final ProcessResult build = await Process.run(compiler!, <String>[
        '-std=c++17',
        '-Wall',
        '-Wextra',
        '-Werror',
        '-I',
        'windows/runner',
        'test/party/win32/native/launch_policy_harness.cpp',
        '-o',
        binary,
      ]);
      expect(build.exitCode, 0, reason: '${build.stdout}${build.stderr}');

      final ProcessResult run = await Process.run(binary, <String>[]);
      expect(run.exitCode, 0, reason: '${run.stdout}${run.stderr}');
    },
    timeout: const Timeout(Duration(minutes: 2)),
    skip: Platform.isWindows
        ? 'the Windows build compiles the real code'
        : compiler == null
        ? 'no C++ compiler on this host'
        : false,
  );

  test('a restarted Party waits for the old copy before looking for a running '
      'one, and keeps the argument from Dart', () {
    final String entry = _between(main, 'wWinMain(', 'FlutterWindow window(');
    final int hook = entry.indexOf('HandleVelopackHook()');
    final int wait = entry.indexOf('WaitForRelaunchingInstance(');
    final int handOff = entry.indexOf('SendAppLinkToInstance()');
    final int strip = entry.indexOf('IsRelaunchArgument');
    final int dart = entry.indexOf('set_dart_entrypoint_arguments(');

    expect(hook, isNonNegative);
    expect(wait, greaterThan(hook));
    expect(handOff, greaterThan(wait));
    expect(strip, greaterThan(handOff));
    expect(dart, greaterThan(strip));
  });

  test('only an uninstall removes the startup entry, and only its own '
      'value', () {
    final String hook = _between(
      main,
      'bool HandleVelopackHook()',
      'int APIENTRY wWinMain(',
    );
    final String uninstall = _between(hook, '"--veloapp-uninstall"', '\n  }');
    expect(uninstall, contains('UnregisterOwnAutostart('));
    expect('UnregisterOwnAutostart('.allMatches(hook), hasLength(1));

    final String body = _between(main, 'void UnregisterOwnAutostart(', '\n}\n');
    expect(body, contains('IsOwnAutostartCommand('));
    expect(body, contains('RegDeleteKeyValueW('));
    expect(body, isNot(contains('RegDeleteTreeW(')));
  });
}

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_l10n.dart';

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

/// Party's notice for a game running as administrator suggests running Party
/// as administrator too. Windows then drops the messages lower-integrity
/// processes send to Party's window unless the runner lets them through: the
/// app_links hand-off of a party:// link (else a second Party starts), the
/// tray restore after Explorer restarts, and the taskbar overlay.
void main() {
  final String? compiler = Platform.isWindows ? null : _findCompiler();

  test(
    'the UIPI message filter allows the link, tray and taskbar messages',
    () async {
      final Directory out = await Directory.systemTemp.createTemp('uipi');
      addTearDown(() => out.delete(recursive: true));
      final String binary = '${out.path}/uipi_message_filter_harness';
      final ProcessResult build = await Process.run(compiler!, <String>[
        '-std=c++17',
        '-Wall',
        '-Wextra',
        '-Werror',
        '-I',
        'test/party/win32/native/stubs',
        '-I',
        'windows/runner',
        'test/party/win32/native/uipi_message_filter_harness.cpp',
        '-o',
        binary,
      ]);
      expect(build.exitCode, 0, reason: '${build.stdout}${build.stderr}');

      final ProcessResult run = await Process.run(binary, <String>[]);
      expect(run.exitCode, 0, reason: '${run.stdout}${run.stderr}');
    },
    timeout: const Timeout(Duration(minutes: 2)),
    skip: Platform.isWindows
        ? 'checks the Windows code on non-Windows hosts, against a stub '
              'Windows header; the Windows build compiles the real code'
        : compiler == null
        ? 'no C++ compiler on this host'
        : false,
  );

  test(
    'the main window applies the UIPI message filter when it is created',
    () {
      final String source = File(
        'windows/runner/flutter_window.cpp',
      ).readAsStringSync();
      expect(source, contains('#include "uipi_message_filter.h"'));

      final int onCreate = source.indexOf('bool FlutterWindow::OnCreate()');
      final int onDestroy = source.indexOf('void FlutterWindow::OnDestroy()');
      expect(onCreate, isNonNegative);
      expect(onDestroy, greaterThan(onCreate));
      final String body = source.substring(onCreate, onDestroy);
      final int call = body.indexOf(
        'AllowLowerIntegrityMessages(GetHandle());',
      );
      expect(call, isNonNegative, reason: 'OnCreate must allow the messages');
      // After the top-level window exists and before OnCreate can return early
      // past it or show the window.
      expect(call, greaterThan(body.indexOf('global_input_ =')));
      expect(call, lessThan(body.indexOf('SetChildContent(')));
    },
  );

  test('the fix copy leads with starting the game without administrator '
      'rights and names what running elevated costs', () {
    final String fix = testL10n.partyElevatedKeysFix('Party');
    final int unelevatedGame = fix.indexOf('without administrator rights');
    final int elevatedParty = fix.indexOf('run Party as administrator');
    expect(unelevatedGame, isNonNegative);
    expect(elevatedParty, greaterThan(unelevatedGame));
    // Windows blocks these for an elevated Party; the runner cannot fix them.
    expect(fix, contains('dragged'));
    expect(fix, contains('browser'));
  });
}

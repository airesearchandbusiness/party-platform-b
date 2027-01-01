import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/window/desktop_relaunch.dart';

void main() {
  // One test: after a successful relaunch the process only quits, so the
  // later steps depend on the earlier ones.
  test('a relaunch names this process on Windows only, and quits once the new '
      'copy started', () async {
    final List<List<String>> starts = <List<String>>[];
    int quits = 0;
    Future<void> relaunch({required bool isWindows, bool fail = false}) =>
        relaunchDesktopApp(
          quit: () => quits++,
          isWindows: isWindows,
          start: (String executable, List<String> arguments) async {
            starts.add(arguments);
            if (fail) {
              throw const ProcessException('party', <String>[]);
            }
          },
        );

    await relaunch(isWindows: true, fail: true);
    expect(starts, <List<String>>[
      <String>['--relaunch-after=$pid'],
    ]);
    expect(quits, 0);

    starts.clear();
    await relaunch(isWindows: false);
    expect(starts.single, isNot(contains(startsWith('--relaunch-after'))));
    expect(quits, 1);

    starts.clear();
    await relaunch(isWindows: true);
    expect(starts, isEmpty);
    expect(quits, 1);
  });
}

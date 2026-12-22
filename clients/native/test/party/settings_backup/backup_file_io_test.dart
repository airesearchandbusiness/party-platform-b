import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/settings_backup/backup_file_io.dart';

void main() {
  test('reads everything up to the limit, exactly', () async {
    expect(
      await readAtMost(
        Stream<List<int>>.fromIterable(<List<int>>[
          <int>[1, 2],
          <int>[],
          <int>[3],
        ]),
        3,
      ),
      Uint8List.fromList(<int>[1, 2, 3]),
    );
    expect(await readAtMost(const Stream<List<int>>.empty(), 3), isEmpty);
  });

  test('stops reading once a file runs past the limit', () async {
    int sent = 0;
    bool stopped = false;
    Stream<List<int>> endless() async* {
      try {
        while (true) {
          sent++;
          yield Uint8List(10);
        }
      } finally {
        stopped = true;
      }
    }

    expect(await readAtMost(endless(), 25), isNull);
    expect(sent, 3);
    expect(stopped, isTrue);
  });

  test('passes a read error on', () {
    expect(
      readAtMost(Stream<List<int>>.error(StateError('gone')), 3),
      throwsStateError,
    );
  });
}

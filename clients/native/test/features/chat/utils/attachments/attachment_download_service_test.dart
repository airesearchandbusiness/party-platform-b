import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/utils/attachments/attachment_download_service.dart';
import 'package:fluxer_app/features/chat/utils/attachments/attachment_filename_utils.dart';

const String _testAttachmentImageUrl =
    'https://fluxerusercontent.com/attachments/1427764813854588943/1531388054034460672/CleanShot_2026-07-27_at_19.49.162x.png';
const String _testAttachmentImageFilename =
    'CleanShot_2026-07-27_at_19.49.162x.png';

void main() {
  group('resolveAttachmentDownloadFilename', () {
    test('prefers explicit filename', () {
      expect(
        resolveAttachmentDownloadFilename(
          url: _testAttachmentImageUrl,
          filename: 'photo.jpg',
        ),
        'photo.jpg',
      );
    });

    test('falls back to url path segment', () {
      expect(
        resolveAttachmentDownloadFilename(
          url: '$_testAttachmentImageUrl?width=1200',
        ),
        _testAttachmentImageFilename,
      );
    });

    test('uses generic name when filename cannot be resolved', () {
      expect(
        resolveAttachmentDownloadFilename(url: 'https://example.com/download'),
        'attachment',
      );
    });

    String named(String filename, {String url = _testAttachmentImageUrl}) =>
        resolveAttachmentDownloadFilename(url: url, filename: filename);

    test('a name cannot leave the folder it is saved in', () {
      for (final String name in <String>[
        '../../databases/app.sqlite',
        '/data/user/0/app/files/app.sqlite',
        r'..\..\app.sqlite',
      ]) {
        expect(named(name), isNot(anyOf(contains('/'), contains(r'\'))));
      }
      expect(named('..'), _testAttachmentImageFilename);
      expect(named('.'), _testAttachmentImageFilename);
      expect(named('..', url: 'https://example.com/download'), 'attachment');
      expect(
        resolveAttachmentDownloadFilename(
          url: 'https://example.com/a%2F..%2F..%2Fapp.sqlite',
        ),
        isNot(contains('/')),
      );
    });

    test('a name is accepted by Windows', () {
      expect(
        named('Patch 1.2: what is new?.png'),
        'Patch 1.2_ what is new_.png',
      );
      expect(named('a<b>|"c*.png'), 'a_b___c_.png');
      expect(named('line\nbreak\tand   space.png'), 'line break and space.png');
      expect(named('To be continued...  '), 'To be continued');
      expect(named('CON'), '_CON');
      expect(named('nul.png'), '_nul.png');
      expect(named('COM1.tar.gz'), '_COM1.tar.gz');
      expect(named('console.png'), 'console.png');
    });

    test('invisible characters cannot disguise the file type', () {
      expect(named('photo\u202Egnp.exe'), 'photognp.exe');
      expect(named('\u200B\u2066a\uFEFF.png'), 'a.png');
    });

    test('a long name is cut but keeps its extension', () {
      for (final String stem in <String>['a' * 400, '\u{1F3AE}' * 200]) {
        final String name = named('$stem.png');
        expect(utf8.encode(name).length, lessThanOrEqualTo(200));
        expect(name, endsWith('.png'));
        expect(name, isNot(contains('\uFFFD')));
      }
    });

    test('ordinary names stay as they are', () {
      for (final String name in <String>[
        'photo.jpg',
        'R\u00E9sum\u00E9 (final) v1.2.pdf',
        '.gitignore',
        '\u5199\u771F.png',
        'Makefile',
      ]) {
        expect(named(name), name);
      }
    });

    test('a URL that cannot be decoded still gives a name', () {
      expect(
        resolveAttachmentDownloadFilename(url: 'https://example.com/%ff.png'),
        'attachment',
      );
    });
  });

  group('withTemporaryDownloadFile', () {
    late Directory parent;

    setUp(() => parent = Directory.systemTemp.createTempSync('party-test'));
    tearDown(() => parent.deleteSync(recursive: true));

    test('saves beside nothing and leaves nothing behind', () async {
      final File other = File('${parent.path}/photo.png')
        ..writeAsStringSync('mine');
      await withTemporaryDownloadFile(
        parent: parent,
        filename: 'photo.png',
        action: (String path) async {
          expect(path, isNot(other.path));
          File(path).writeAsStringSync('theirs');
        },
      );
      expect(other.readAsStringSync(), 'mine');
      expect(parent.listSync(), hasLength(1));
    });

    test('leaves nothing behind when the download fails', () async {
      await expectLater(
        withTemporaryDownloadFile(
          parent: parent,
          filename: 'photo.png',
          action: (String path) {
            File(path).writeAsStringSync('half');
            throw const SocketException('gone');
          },
        ),
        throwsA(isA<SocketException>()),
      );
      expect(parent.listSync(), isEmpty);
    });
  });

  test('withMediaExtension only adds one where it is missing', () {
    String named(String name, {String? type, String url = 'https://e.x/a'}) =>
        withMediaExtension(name, url: url, contentType: type);
    expect(named('Sunset', type: 'image/png'), 'Sunset.png');
    expect(named('Patch 1.2', type: 'image/jpeg; q=1'), 'Patch 1.2.jpg');
    expect(named('a.PNG', type: 'image/jpeg'), 'a.PNG');
    expect(named('Sunset', url: 'https://e.x/a.JPG?w=1'), 'Sunset.jpg');
    expect(named('Sunset', url: 'https://e.x/view.php'), 'Sunset');
    expect(
      named('Party', type: 'image/gif', url: 'https://e.x/a.gif?format=webp'),
      'Party.webp',
    );
    expect(named('Sunset', url: 'https://e.x/a.png?q=%ff'), 'Sunset.png');
  });
}

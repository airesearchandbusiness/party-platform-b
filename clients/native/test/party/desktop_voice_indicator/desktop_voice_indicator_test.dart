import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/tray/desktop_tray_icon.dart';
import 'package:fluxer_app/party/desktop_voice_indicator/desktop_voice_indicator.dart';
import 'package:image/image.dart' as img;

import '../../helpers/test_l10n.dart';

const String _p = 'Party';

void main() {
  group('resolveDesktopVoiceGlyph', () {
    // (inVoice, reconnecting, muted, deafened, dropped) -> glyph
    final List<(bool, bool, bool, bool, bool, DesktopVoiceGlyph)> table =
        <(bool, bool, bool, bool, bool, DesktopVoiceGlyph)>[
          (false, false, false, false, false, DesktopVoiceGlyph.none),
          (false, false, true, false, false, DesktopVoiceGlyph.none),
          (false, false, true, true, false, DesktopVoiceGlyph.none),
          (true, false, false, false, false, DesktopVoiceGlyph.inVoice),
          (true, false, true, false, false, DesktopVoiceGlyph.muted),
          (true, false, true, true, false, DesktopVoiceGlyph.deafened),
          (true, false, false, true, false, DesktopVoiceGlyph.deafened),
          (true, true, true, true, false, DesktopVoiceGlyph.reconnecting),
          (false, true, false, false, false, DesktopVoiceGlyph.reconnecting),
          (true, true, true, false, false, DesktopVoiceGlyph.reconnecting),
          (false, false, false, false, true, DesktopVoiceGlyph.disconnected),
          (false, false, true, true, true, DesktopVoiceGlyph.disconnected),
          (false, true, false, false, true, DesktopVoiceGlyph.reconnecting),
        ];
    for (final (bool, bool, bool, bool, bool, DesktopVoiceGlyph) row in table) {
      test('$row', () {
        expect(
          resolveDesktopVoiceGlyph(
            inVoice: row.$1,
            reconnecting: row.$2,
            muted: row.$3,
            deafened: row.$4,
            dropped: row.$5,
          ),
          row.$6,
        );
      });
    }

    test('a lost call is marked; in voice with an open mic is not', () {
      expect(
        DesktopVoiceGlyph.values.where((DesktopVoiceGlyph g) => g.marksIcon),
        <DesktopVoiceGlyph>[
          DesktopVoiceGlyph.muted,
          DesktopVoiceGlyph.deafened,
          DesktopVoiceGlyph.reconnecting,
          DesktopVoiceGlyph.disconnected,
        ],
      );
    });
  });

  group('tooltip and title', () {
    String tooltip(
      DesktopVoiceGlyph glyph, {
      bool gameMode = false,
      String? channel,
    }) => desktopVoiceTrayTooltip(
      l10n: testL10n,
      productName: _p,
      glyph: glyph,
      gameMode: gameMode,
      channelName: channel,
    );
    String title(DesktopVoiceGlyph glyph, {bool gameMode = false}) =>
        desktopVoiceWindowTitle(
          l10n: testL10n,
          productName: _p,
          glyph: glyph,
          gameMode: gameMode,
        );

    test('each state, with the channel (streamer mode off)', () {
      expect(tooltip(DesktopVoiceGlyph.none, channel: 'General'), 'Party');
      expect(
        tooltip(DesktopVoiceGlyph.inVoice, channel: 'General'),
        'Party · In voice: General',
      );
      expect(
        tooltip(DesktopVoiceGlyph.muted, channel: 'General'),
        'Party · In voice: General · Muted',
      );
      expect(
        tooltip(DesktopVoiceGlyph.deafened, channel: 'General'),
        'Party · In voice: General · Deafened',
      );
      expect(
        tooltip(DesktopVoiceGlyph.reconnecting, channel: 'General'),
        'Party · Reconnecting to voice',
      );
      expect(
        tooltip(DesktopVoiceGlyph.disconnected, channel: 'General'),
        'Party · Disconnected from voice',
      );
    });

    test('without the channel (streamer mode hides it)', () {
      expect(tooltip(DesktopVoiceGlyph.inVoice), 'Party · In voice');
      expect(tooltip(DesktopVoiceGlyph.muted), 'Party · In voice · Muted');
    });

    test('with Game mode on', () {
      expect(
        tooltip(DesktopVoiceGlyph.none, gameMode: true),
        'Party · Game mode',
      );
      expect(
        tooltip(DesktopVoiceGlyph.muted, gameMode: true),
        'Party · In voice · Muted · Game mode',
      );
      expect(
        title(DesktopVoiceGlyph.none, gameMode: true),
        'Party (Game mode)',
      );
      expect(
        title(DesktopVoiceGlyph.deafened, gameMode: true),
        'Party (Deafened · Game mode)',
      );
    });

    test('window titles never name the channel', () {
      expect(title(DesktopVoiceGlyph.none), 'Party');
      expect(title(DesktopVoiceGlyph.inVoice), 'Party (In voice)');
      expect(title(DesktopVoiceGlyph.muted), 'Party (Muted)');
      expect(title(DesktopVoiceGlyph.deafened), 'Party (Deafened)');
      expect(
        title(DesktopVoiceGlyph.reconnecting),
        'Party (Reconnecting to voice)',
      );
      expect(
        title(DesktopVoiceGlyph.disconnected),
        'Party (Disconnected from voice)',
      );
    });

    test('a long channel name is shortened to fit the tray limit', () {
      final String text = tooltip(
        DesktopVoiceGlyph.muted,
        gameMode: true,
        channel: 'x' * 300,
      );
      expect(text.length, kDesktopTrayTooltipMaxLength);
      expect(text, endsWith('… · Muted · Game mode'));
    });

    test('a shortened channel name never ends in half an emoji', () {
      for (final String lead in <String>['', 'x']) {
        final String text = tooltip(
          DesktopVoiceGlyph.muted,
          gameMode: true,
          channel: '$lead${'🎮' * 150}',
        );
        expect(text, endsWith('🎮… · Muted · Game mode'));
        expect(text.length, lessThanOrEqualTo(kDesktopTrayTooltipMaxLength));
      }
    });
  });

  group('taskbar voice overlay', () {
    test('the wire kinds match the runner', () {
      expect(
        DesktopVoiceGlyph.values.map(desktopVoiceOverlayWireKind).toList(),
        <int>[0, 0, 1, 2, 3, 4],
      );
    });

    // The runner loads IDI_VOICE_MUTED + kind - 1, so each kind needs its
    // icon resource at that id. The rule that a voice overlay wins over the
    // unread badge lives in the runner and is checked on a device.
    test('each kind has its runner icon at the id the runner loads', () {
      final String header = File(
        'windows/runner/resource.h',
      ).readAsStringSync();
      final String rc = File('windows/runner/Runner.rc').readAsStringSync();
      int idOf(String name) => int.parse(
        RegExp('#define $name +(\\d+)').firstMatch(header)!.group(1)!,
      );
      final int first = idOf('IDI_VOICE_MUTED');
      for (final DesktopVoiceGlyph glyph in DesktopVoiceGlyph.values) {
        final int kind = desktopVoiceOverlayWireKind(glyph);
        if (kind == 0) {
          continue;
        }
        final String name = 'IDI_VOICE_${glyph.name.toUpperCase()}';
        expect(idOf(name), first + kind - 1, reason: name);
        final String file = 'voice-${glyph.name}.ico';
        expect(rc, contains(RegExp('$name +ICON +"resources.+$file"')));
        expect(
          File('windows/runner/resources/voice/$file').existsSync(),
          isTrue,
          reason: file,
        );
      }
    });
  });

  group('tray icon frames', () {
    final img.Image source = img.decodePng(
      File('assets/images/tray/stable/256x256.png').readAsBytesSync(),
    )!;

    List<img.Image> frames(
      DesktopVoiceGlyph glyph, {
      required bool colored,
      bool black = false,
    }) {
      final Uint8List bytes = debugEncodeDesktopTrayIcon(
        source,
        colored: colored,
        blackTone: black,
        voiceGlyph: glyph,
      );
      final img.IcoDecoder decoder = img.IcoDecoder()..startDecode(bytes);
      return <img.Image>[
        for (int i = 0; i < decoder.numFrames(); i++) decoder.decodeFrame(i)!,
      ];
    }

    bool same(img.Image a, img.Image b) {
      for (int y = 0; y < a.height; y++) {
        for (int x = 0; x < a.width; x++) {
          if (a.getPixel(x, y) != b.getPixel(x, y)) {
            return false;
          }
        }
      }
      return true;
    }

    for (final (bool colored, bool black) mode in <(bool, bool)>[
      (true, false),
      (false, false),
      (false, true),
    ]) {
      test('every glyph differs at every size (colored: ${mode.$1}, '
          'black: ${mode.$2})', () {
        final Map<DesktopVoiceGlyph, List<img.Image>> byGlyph =
            <DesktopVoiceGlyph, List<img.Image>>{
              for (final DesktopVoiceGlyph glyph in <DesktopVoiceGlyph>[
                DesktopVoiceGlyph.none,
                DesktopVoiceGlyph.muted,
                DesktopVoiceGlyph.deafened,
                DesktopVoiceGlyph.reconnecting,
                DesktopVoiceGlyph.disconnected,
              ])
                glyph: frames(glyph, colored: mode.$1, black: mode.$2),
            };
        final List<DesktopVoiceGlyph> glyphs = byGlyph.keys.toList();
        for (final List<img.Image> list in byGlyph.values) {
          expect(
            list.map((img.Image f) => f.width).toList(),
            debugDesktopTrayIconSizes,
          );
        }
        for (int s = 0; s < debugDesktopTrayIconSizes.length; s++) {
          for (int i = 0; i < glyphs.length; i++) {
            for (int j = i + 1; j < glyphs.length; j++) {
              expect(
                same(byGlyph[glyphs[i]]![s], byGlyph[glyphs[j]]![s]),
                isFalse,
                reason:
                    '${glyphs[i]} vs ${glyphs[j]} at '
                    '${debugDesktopTrayIconSizes[s]} px',
              );
            }
          }
        }
      });
    }

    test('in voice with an open mic leaves the icon unmarked', () {
      final List<img.Image> plain = frames(
        DesktopVoiceGlyph.none,
        colored: false,
      );
      final List<img.Image> inVoice = frames(
        DesktopVoiceGlyph.inVoice,
        colored: false,
      );
      for (int s = 0; s < plain.length; s++) {
        expect(same(plain[s], inVoice[s]), isTrue);
      }
    });
  });
}

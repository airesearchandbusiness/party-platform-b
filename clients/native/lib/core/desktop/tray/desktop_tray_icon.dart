import 'dart:io';
import 'dart:isolate';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/build/app_build_config.dart';
import 'package:fluxer_app/core/build/app_build_environment.dart';
import 'package:fluxer_app/core/desktop/windows/windows_registry.dart';
import 'package:fluxer_app/features/settings/providers/preferences/desktop_behavior_preferences_provider.dart';
import 'package:fluxer_app/party/desktop_voice_indicator/desktop_voice_indicator.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

const double _kGlyphCutoutStart = 0.1;
const double _kGlyphCutoutEnd = 0.5;
const int _kMinGlyphContrast = 32;
const List<int> _kWindowsIconSizes = <int>[16, 20, 24, 32, 40, 48, 64];

String _trayChannel() =>
    AppBuildConfig.environment == AppBuildEnvironment.canary
    ? 'canary'
    : 'stable';

String _trayAssetDirectory() => 'assets/images/tray/${_trayChannel()}';

String desktopTrayIconAsset() {
  final String directory = _trayAssetDirectory();
  if (Platform.isMacOS) {
    return '$directory/FluxerTrayTemplate.png';
  }
  if (Platform.isWindows) {
    return '$directory/icon.ico';
  }
  return '$directory/256x256.png';
}

enum _TrayGlyphTone { white, black }

_TrayGlyphTone _autoTone() {
  if (!Platform.isWindows) {
    return _TrayGlyphTone.white;
  }
  final int? lightTaskbar = readCurrentUserRegistryDword(
    r'Software\Microsoft\Windows\CurrentVersion\Themes\Personalize',
    'SystemUsesLightTheme',
  );
  return lightTaskbar == 1 ? _TrayGlyphTone.black : _TrayGlyphTone.white;
}

/// Party: [voiceGlyph] adds a corner mark for muted, deafened, reconnecting
/// and disconnected, in both colour modes. Each (colour mode, tone, glyph) is
/// rendered once per run and then reused, so toggling mute does not redo
/// the image work while a game runs.
Future<String> resolveDesktopTrayIcon(
  DesktopBehaviorPreferencesState preferences, {
  DesktopVoiceGlyph voiceGlyph = DesktopVoiceGlyph.none,
}) async {
  final bool marked = voiceGlyph.marksIcon;
  if (Platform.isMacOS || (preferences.coloredTrayIcon && !marked)) {
    return desktopTrayIconAsset();
  }
  final _TrayGlyphTone? tone = preferences.coloredTrayIcon
      ? null
      : switch (preferences.monochromeTrayIconTone) {
          MonochromeTrayIconTone.white => _TrayGlyphTone.white,
          MonochromeTrayIconTone.black => _TrayGlyphTone.black,
          MonochromeTrayIconTone.auto => _autoTone(),
        };
  final _TrayIconKey key = (tone: tone, glyph: marked ? voiceGlyph : null);
  final String? cached = _renderedTrayIcons[key];
  if (cached != null && File(cached).existsSync()) {
    return cached;
  }
  try {
    final String path = await _renderTrayIcon(tone, key.glyph);
    _renderedTrayIcons[key] = path;
    return path;
  } on Object {
    return desktopTrayIconAsset();
  }
}

typedef _TrayIconKey = ({_TrayGlyphTone? tone, DesktopVoiceGlyph? glyph});

final Map<_TrayIconKey, String> _renderedTrayIcons = <_TrayIconKey, String>{};

/// Renders the tray icon: monochrome in [tone] (coloured when null), with
/// [voiceGlyph]'s corner mark when given.
Future<String> _renderTrayIcon(
  _TrayGlyphTone? tone,
  DesktopVoiceGlyph? voiceGlyph,
) async {
  final Directory support = await getApplicationSupportDirectory();
  final String extension = Platform.isWindows ? 'ico' : 'png';
  final String glyphSuffix = voiceGlyph == null ? '' : '-${voiceGlyph.name}';
  final File target = File(
    p.join(
      support.path,
      'tray',
      'tray-${_trayChannel()}-${tone?.name ?? 'color'}$glyphSuffix.$extension',
    ),
  );
  final ByteData data = await rootBundle.load(
    '${_trayAssetDirectory()}/256x256.png',
  );
  final Uint8List? bytes = await _encodeTrayIconOffThread(
    data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
    tone,
    voiceGlyph ?? DesktopVoiceGlyph.none,
  );
  if (bytes == null) {
    return desktopTrayIconAsset();
  }
  await target.parent.create(recursive: true);
  await target.writeAsBytes(bytes, flush: true);
  return target.path;
}

/// Party: the image work runs on a short-lived isolate, so a mute during a
/// match does not stall the UI thread while the marked icon is drawn.
Future<Uint8List?> _encodeTrayIconOffThread(
  Uint8List png,
  _TrayGlyphTone? tone,
  DesktopVoiceGlyph glyph,
) => Isolate.run(() => _encodeTrayIcon(png, tone, glyph));

Uint8List? _encodeTrayIcon(
  Uint8List png,
  _TrayGlyphTone? tone,
  DesktopVoiceGlyph glyph,
) {
  final img.Image? source = img.decodePng(png);
  if (source == null) {
    return null;
  }
  final img.Image base = _prepareTrayIcon(source, tone);
  if (Platform.isWindows) {
    return _encodeWindowsIcon(base, glyph);
  }
  paintDesktopVoiceMark(base, glyph);
  return img.encodePng(base);
}

img.Image _prepareTrayIcon(img.Image source, _TrayGlyphTone? tone) {
  final img.Image rgba = source.convert(numChannels: 4);
  return tone == null ? rgba : _paintMonochromeGlyph(rgba, tone);
}

/// The Windows tray icon file for [source] (the 256 pixel tray artwork):
/// coloured, or monochrome white or black, with [voiceGlyph]'s mark drawn
/// on every frame. For tests.
@visibleForTesting
Uint8List debugEncodeDesktopTrayIcon(
  img.Image source, {
  required bool colored,
  required bool blackTone,
  required DesktopVoiceGlyph voiceGlyph,
}) => _encodeWindowsIcon(
  _prepareTrayIcon(
    source,
    colored ? null : (blackTone ? _TrayGlyphTone.black : _TrayGlyphTone.white),
  ),
  voiceGlyph,
);

/// The frame sizes of the Windows tray icon. For tests.
@visibleForTesting
const List<int> debugDesktopTrayIconSizes = _kWindowsIconSizes;

Uint8List _encodeWindowsIcon(
  img.Image glyph, [
  DesktopVoiceGlyph voiceGlyph = DesktopVoiceGlyph.none,
]) {
  final List<img.Image> frames = <img.Image>[
    for (final int size in _kWindowsIconSizes)
      img.copyResize(
        glyph,
        width: size,
        height: size,
        interpolation: img.Interpolation.average,
      ),
  ];
  for (final img.Image frame in frames) {
    paintDesktopVoiceMark(frame, voiceGlyph);
  }
  final img.Image icon = frames.first;
  for (final img.Image frame in frames.skip(1)) {
    icon.addFrame(frame);
  }
  return img.encodeIco(icon);
}

double _luminance(img.Pixel pixel) =>
    0.0722 * pixel.b + 0.7152 * pixel.g + 0.2126 * pixel.r;

img.Image _paintMonochromeGlyph(img.Image image, _TrayGlyphTone tone) {
  final List<int> histogram = List<int>.filled(256, 0);
  int opaque = 0;
  double highlight = 0;
  for (final img.Pixel pixel in image) {
    final double luminance = _luminance(pixel);
    if (pixel.a >= 128 && luminance > highlight) {
      highlight = luminance;
    }
    if (pixel.a == 255) {
      histogram[luminance.round().clamp(0, 255)]++;
      opaque++;
    }
  }
  int? body;
  int seen = 0;
  for (int level = 0; level < 256 && opaque > 0; level++) {
    seen += histogram[level];
    if (seen * 2 >= opaque) {
      body = level;
      break;
    }
  }
  final double contrast = body == null ? 0 : highlight - body;
  final int glyph = tone == _TrayGlyphTone.white ? 0xff : 0x1c;
  for (final img.Pixel pixel in image) {
    double alpha = pixel.a.toDouble();
    if (body != null && contrast >= _kMinGlyphContrast) {
      final double position = (_luminance(pixel) - body) / contrast;
      final double cutout =
          ((position - _kGlyphCutoutStart) /
                  (_kGlyphCutoutEnd - _kGlyphCutoutStart))
              .clamp(0.0, 1.0);
      alpha = alpha * (1 - cutout);
    }
    pixel
      ..r = glyph
      ..g = glyph
      ..b = glyph
      ..a = alpha.round();
  }
  return image;
}

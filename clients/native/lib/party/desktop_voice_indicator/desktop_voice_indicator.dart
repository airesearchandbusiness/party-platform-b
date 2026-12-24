// What the desktop shows of the player's voice state and Game mode while
// the game is in front: the tray icon, its tooltip, the taskbar button's
// overlay icon and the window title.
//
// Pure rules on plain inputs, so they can be tested as tables. The binding
// in desktop_voice_indicator_binding.dart feeds them from the providers.

import 'dart:math' as math;

import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/text/cut_utf16.dart';
import 'package:image/image.dart' as img;

/// The voice state a desktop glance shows.
enum DesktopVoiceGlyph {
  /// Not in voice (or the indicators are turned off).
  none,

  /// In voice, microphone open.
  inVoice,

  /// In voice, muted by the player.
  muted,

  /// In voice, deafened by the player.
  deafened,

  /// The call dropped and is being restored.
  reconnecting,

  /// The call dropped and could not be restored. Shown until the player
  /// rejoins or dismisses the error, so a lost call never looks like never
  /// having joined.
  disconnected;

  /// Whether the tray icon and the taskbar button carry a corner mark for
  /// this state. Being in voice with an open microphone is the normal
  /// state and is not marked, so a mark always means "check this".
  bool get marksIcon => switch (this) {
    DesktopVoiceGlyph.muted ||
    DesktopVoiceGlyph.deafened ||
    DesktopVoiceGlyph.reconnecting ||
    DesktopVoiceGlyph.disconnected => true,
    DesktopVoiceGlyph.none || DesktopVoiceGlyph.inVoice => false,
  };
}

/// Resolves the glyph. Precedence: reconnecting, disconnected ([dropped]:
/// an established call was lost and not restored), deafened, muted, in
/// voice. A mute chosen before joining is not shown outside voice: it would
/// mark the taskbar all day for a player who is not talking to anyone.
DesktopVoiceGlyph resolveDesktopVoiceGlyph({
  required bool inVoice,
  required bool reconnecting,
  required bool muted,
  required bool deafened,
  bool dropped = false,
}) {
  if (reconnecting) {
    return DesktopVoiceGlyph.reconnecting;
  }
  if (dropped) {
    return DesktopVoiceGlyph.disconnected;
  }
  if (!inVoice) {
    return DesktopVoiceGlyph.none;
  }
  if (deafened) {
    return DesktopVoiceGlyph.deafened;
  }
  if (muted) {
    return DesktopVoiceGlyph.muted;
  }
  return DesktopVoiceGlyph.inVoice;
}

/// Separator between the parts of the tooltip and the window title.
const String kDesktopVoiceIndicatorSeparator = ' · ';

/// Windows truncates a tray tooltip longer than this.
const int kDesktopTrayTooltipMaxLength = 127;

/// The label of [glyph]'s state, or null for [DesktopVoiceGlyph.none].
String? desktopVoiceStateLabel(
  FluxerLocalizations l10n,
  DesktopVoiceGlyph glyph,
) => switch (glyph) {
  DesktopVoiceGlyph.none => null,
  DesktopVoiceGlyph.inVoice => l10n.partyVoiceGlanceInVoice,
  DesktopVoiceGlyph.muted => l10n.partyVoiceGlanceMuted,
  DesktopVoiceGlyph.deafened => l10n.partyVoiceGlanceDeafened,
  DesktopVoiceGlyph.reconnecting => l10n.partyVoiceGlanceReconnecting,
  DesktopVoiceGlyph.disconnected => l10n.partyVoiceGlanceDisconnected,
};

/// The tray icon tooltip, for example "Party · In voice: General · Muted ·
/// Game mode". Pass [channelName] only when it may be shown (streamer
/// mode's "hide personal information" is off); it is shortened so the
/// tooltip fits [kDesktopTrayTooltipMaxLength].
String desktopVoiceTrayTooltip({
  required FluxerLocalizations l10n,
  required String productName,
  required DesktopVoiceGlyph glyph,
  required bool gameMode,
  String? channelName,
}) {
  String compose(String? channel) {
    final List<String> parts = <String>[productName];
    switch (glyph) {
      case DesktopVoiceGlyph.none:
        break;
      case DesktopVoiceGlyph.reconnecting:
      case DesktopVoiceGlyph.disconnected:
        parts.add(desktopVoiceStateLabel(l10n, glyph)!);
      case DesktopVoiceGlyph.inVoice:
      case DesktopVoiceGlyph.muted:
      case DesktopVoiceGlyph.deafened:
        parts.add(
          channel == null
              ? l10n.partyVoiceGlanceInVoice
              : l10n.partyVoiceGlanceInVoiceChannel(channel),
        );
        if (glyph != DesktopVoiceGlyph.inVoice) {
          parts.add(desktopVoiceStateLabel(l10n, glyph)!);
        }
    }
    if (gameMode) {
      parts.add(l10n.partyVoiceGlanceGameMode);
    }
    return parts.join(kDesktopVoiceIndicatorSeparator);
  }

  final String? channel = channelName?.trim();
  if (channel == null || channel.isEmpty) {
    return _clip(compose(null), kDesktopTrayTooltipMaxLength);
  }
  final String full = compose(channel);
  final int excess = full.length - kDesktopTrayTooltipMaxLength;
  if (excess <= 0) {
    return full;
  }
  final int keep = channel.length - excess - 1;
  if (keep < 1) {
    return _clip(compose(null), kDesktopTrayTooltipMaxLength);
  }
  return compose('${cutUtf16(channel, keep)}…');
}

String _clip(String text, int max) =>
    text.length <= max ? text : '${cutUtf16(text, max - 1)}…';

/// The main window title, for example "Party (Muted · Game mode)", or just
/// [productName] when there is nothing to show. It never names the voice
/// channel: window pickers in capture apps show it on stream.
String desktopVoiceWindowTitle({
  required FluxerLocalizations l10n,
  required String productName,
  required DesktopVoiceGlyph glyph,
  required bool gameMode,
}) {
  final List<String> parts = <String>[
    ?desktopVoiceStateLabel(l10n, glyph),
    if (gameMode) l10n.partyVoiceGlanceGameMode,
  ];
  if (parts.isEmpty) {
    return productName;
  }
  return l10n.partyVoiceGlanceWindowTitle(
    productName,
    parts.join(kDesktopVoiceIndicatorSeparator),
  );
}

/// The voice overlay the Windows runner shows on the taskbar button, as
/// sent on the `setVoiceOverlay` call: 0 none, 1 muted, 2 deafened,
/// 3 reconnecting, 4 disconnected.
///
/// Windows shows one overlay icon per button. The runner (TaskbarBadge in
/// windows/runner/taskbar_badge.cpp) owns the choice: a voice overlay wins
/// over the unread badge, which it keeps and shows again when this returns
/// to 0. That rule is native only and is checked on a device.
int desktopVoiceOverlayWireKind(DesktopVoiceGlyph glyph) => switch (glyph) {
  DesktopVoiceGlyph.muted => 1,
  DesktopVoiceGlyph.deafened => 2,
  DesktopVoiceGlyph.reconnecting => 3,
  DesktopVoiceGlyph.disconnected => 4,
  DesktopVoiceGlyph.none || DesktopVoiceGlyph.inVoice => 0,
};

// Corner mark drawing. Each state has its own silhouette as well as its own
// colour (muted: red disc with a slash; deafened: red square with a cross;
// reconnecting: amber ring; disconnected: amber warning triangle with an
// exclamation mark), with a dark outline so it reads on light and
// dark taskbars, and a transparent gap that separates it from the icon.

/// Share of the icon's side the corner mark takes.
const double kDesktopVoiceMarkScale = 0.625;

const int _kSubsamples = 4;
const ({int r, int g, int b}) _kRed = (r: 0xED, g: 0x42, b: 0x45);
const ({int r, int g, int b}) _kAmber = (r: 0xF0, g: 0xB2, b: 0x32);
const ({int r, int g, int b}) _kWhite = (r: 0xFF, g: 0xFF, b: 0xFF);
const ({int r, int g, int b}) _kInk = (r: 0x11, g: 0x12, b: 0x14);

/// Paints [glyph]'s corner mark into the bottom-right corner of [frame], in
/// place, taking [scale] of its side. Does nothing for states without a
/// mark. Drawn at the frame's own size (not scaled down from a large
/// image) so it stays crisp at 16 pixels.
void paintDesktopVoiceMark(
  img.Image frame,
  DesktopVoiceGlyph glyph, {
  double scale = kDesktopVoiceMarkScale,
}) {
  if (!glyph.marksIcon) {
    return;
  }
  final int side = math.min(frame.width, frame.height);
  final int box = math.max(7, (side * scale).round()).clamp(1, side);
  final int left = frame.width - box;
  final int top = frame.height - box;
  final double outline = math.max<double>(1, box / 12) / box;
  final double gap = box < side ? math.max<double>(1, box / 10) / box : 0;
  final int from = math.max(0, (left - gap * box).floor());
  final int fromY = math.max(0, (top - gap * box).floor());
  for (int y = fromY; y < frame.height; y++) {
    for (int x = from; x < frame.width; x++) {
      final img.Pixel pixel = frame.getPixel(x, y);
      double r = 0;
      double g = 0;
      double b = 0;
      double a = 0;
      for (int sy = 0; sy < _kSubsamples; sy++) {
        for (int sx = 0; sx < _kSubsamples; sx++) {
          final double u = (x - left + (sx + 0.5) / _kSubsamples) / box;
          final double v = (y - top + (sy + 0.5) / _kSubsamples) / box;
          final ({int r, int g, int b})? colour = _markColour(
            glyph,
            u,
            v,
            outline,
          );
          if (colour != null) {
            r += colour.r;
            g += colour.g;
            b += colour.b;
            a += 255;
            continue;
          }
          if (_shapeDistance(glyph, u, v) < gap) {
            continue; // The transparent gap around the mark.
          }
          final double pa = pixel.a.toDouble();
          r += pixel.r * pa / 255;
          g += pixel.g * pa / 255;
          b += pixel.b * pa / 255;
          a += pa;
        }
      }
      const int samples = _kSubsamples * _kSubsamples;
      if (a <= 0) {
        pixel
          ..r = 0
          ..g = 0
          ..b = 0
          ..a = 0;
        continue;
      }
      // r, g and b are premultiplied sums; a is the summed alpha.
      pixel
        ..r = (r * 255 / a).round().clamp(0, 255)
        ..g = (g * 255 / a).round().clamp(0, 255)
        ..b = (b * 255 / a).round().clamp(0, 255)
        ..a = (a / samples).round().clamp(0, 255);
    }
  }
}

/// Signed distance (in mark units, the mark box being 1 by 1) from the
/// mark's outer edge: negative inside.
double _shapeDistance(DesktopVoiceGlyph glyph, double u, double v) {
  final double dx = u - 0.5;
  final double dy = v - 0.5;
  if (glyph == DesktopVoiceGlyph.disconnected) {
    return _triangleDistance(u, v);
  }
  if (glyph == DesktopVoiceGlyph.deafened) {
    const double half = 0.5;
    const double radius = 0.16;
    final double qx = dx.abs() - (half - radius);
    final double qy = dy.abs() - (half - radius);
    final double outside = math.sqrt(
      math.pow(math.max(qx, 0.0), 2) + math.pow(math.max(qy, 0.0), 2),
    );
    return outside + math.min(math.max(qx, qy), 0.0) - radius;
  }
  return math.sqrt(dx * dx + dy * dy) - 0.5;
}

// The warning triangle's corners, in mark units.
const (double, double) _kTriangleTop = (0.5, 0.04);
const (double, double) _kTriangleRight = (0.98, 0.93);
const (double, double) _kTriangleLeft = (0.02, 0.93);

/// Signed distance from the warning triangle's edge (negative inside):
/// exact inside, a mitred approximation outside, which is enough for the
/// gap around it.
double _triangleDistance(double u, double v) {
  double edge((double, double) a, (double, double) b) {
    // Outward normal of the edge a -> b, corners listed clockwise on
    // screen (v grows downwards).
    final double ex = b.$1 - a.$1;
    final double ey = b.$2 - a.$2;
    final double length = math.sqrt(ex * ex + ey * ey);
    return ((u - a.$1) * ey - (v - a.$2) * ex) / length;
  }

  return math.max(
    edge(_kTriangleTop, _kTriangleRight),
    math.max(
      edge(_kTriangleRight, _kTriangleLeft),
      edge(_kTriangleLeft, _kTriangleTop),
    ),
  );
}

double _segmentDistance(
  double u,
  double v,
  double ax,
  double ay,
  double bx,
  double by,
) {
  final double px = u - ax;
  final double py = v - ay;
  final double ex = bx - ax;
  final double ey = by - ay;
  final double t = ((px * ex + py * ey) / (ex * ex + ey * ey)).clamp(0.0, 1.0);
  final double qx = px - ex * t;
  final double qy = py - ey * t;
  return math.sqrt(qx * qx + qy * qy);
}

({int r, int g, int b})? _markColour(
  DesktopVoiceGlyph glyph,
  double u,
  double v,
  double outline,
) {
  final double distance = _shapeDistance(glyph, u, v);
  if (distance >= 0) {
    return null;
  }
  if (distance > -outline) {
    return _kInk;
  }
  const double stroke = 0.11;
  switch (glyph) {
    case DesktopVoiceGlyph.muted:
      return _segmentDistance(u, v, 0.27, 0.27, 0.73, 0.73) < stroke
          ? _kWhite
          : _kRed;
    case DesktopVoiceGlyph.deafened:
      final bool cross =
          _segmentDistance(u, v, 0.28, 0.28, 0.72, 0.72) < stroke ||
          _segmentDistance(u, v, 0.72, 0.28, 0.28, 0.72) < stroke;
      return cross ? _kWhite : _kRed;
    case DesktopVoiceGlyph.reconnecting:
      final double dx = u - 0.5;
      final double dy = v - 0.5;
      return math.sqrt(dx * dx + dy * dy) < 0.22 ? _kInk : _kAmber;
    case DesktopVoiceGlyph.disconnected:
      final bool mark =
          _segmentDistance(u, v, 0.5, 0.38, 0.5, 0.6) < 0.075 ||
          math.sqrt((u - 0.5) * (u - 0.5) + (v - 0.77) * (v - 0.77)) < 0.08;
      return mark ? _kInk : _kAmber;
    case DesktopVoiceGlyph.none:
    case DesktopVoiceGlyph.inVoice:
      return null;
  }
}

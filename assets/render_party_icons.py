#!/usr/bin/env python3
"""Render Party's raster icons from the geometry of assets/party-icon.svg.

assets/party-icon.svg is the single source of Party's mark. The vector
resources (Android drawables, clients/native/assets/images/party-symbol.svg)
copy its coordinates by hand; this script renders the raster files that have
no vector form. It needs Pillow and writes, under clients/native:

- assets/images/tray/{stable,canary}/256x256.png  the coloured mark
- assets/images/tray/{stable,canary}/icon.ico     the same, 16 to 256 px
- assets/images/tray/{stable,canary}/FluxerTrayTemplate{,@2x}.png
  the black macOS template silhouette, 16 and 32 px (upstream file names,
  which the tray code loads)

Run it from anywhere: python3 assets/render_party_icons.py
"""

from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[1]
TRAY = ROOT / 'clients' / 'native' / 'assets' / 'images' / 'tray'

# Coordinates of assets/party-icon.svg (viewBox 0 0 512 512).
BACKGROUND = '#102b36'
BUBBLE_COLOR = '#1fd1a5'
DOT_COLOR = '#d9fff4'
CORNER_RADIUS = 112
BUBBLE = [(112, 124), (400, 124), (400, 336), (248, 336), (158, 402), (158, 336), (112, 336)]
TRIANGLE = [(218, 173), (312, 230), (218, 287)]
DOTS = [(164, 167), (349, 291)]
DOT_RADIUS = 13

SUPERSAMPLE = 2048
ICO_SIZES = [16, 24, 32, 48, 64, 128, 256]


def scaled(points, factor, offset=(0.0, 0.0)):
    return [(x * factor + offset[0], y * factor + offset[1]) for x, y in points]


def render_mark():
    """The full-colour mark, as in party-icon.svg."""
    factor = SUPERSAMPLE / 512
    image = Image.new('RGBA', (SUPERSAMPLE, SUPERSAMPLE), (0, 0, 0, 0))
    draw = ImageDraw.Draw(image)
    draw.rounded_rectangle(
        (0, 0, SUPERSAMPLE - 1, SUPERSAMPLE - 1),
        radius=CORNER_RADIUS * factor,
        fill=BACKGROUND,
    )
    draw.polygon(scaled(BUBBLE, factor), fill=BUBBLE_COLOR)
    draw.polygon(scaled(TRIANGLE, factor), fill=BACKGROUND)
    for x, y in DOTS:
        r = DOT_RADIUS * factor
        draw.ellipse((x * factor - r, y * factor - r, x * factor + r, y * factor + r), fill=DOT_COLOR)
    return image


def render_silhouette(padding):
    """The symbol (bubble with the triangle cut out) in black, filling the
    canvas but for `padding` (a fraction of the side) on its longer axis."""
    xs = [x for x, _ in BUBBLE]
    ys = [y for _, y in BUBBLE]
    width, height = max(xs) - min(xs), max(ys) - min(ys)
    factor = SUPERSAMPLE * (1 - 2 * padding) / max(width, height)
    offset = (
        (SUPERSAMPLE - width * factor) / 2 - min(xs) * factor,
        (SUPERSAMPLE - height * factor) / 2 - min(ys) * factor,
    )
    mask = Image.new('L', (SUPERSAMPLE, SUPERSAMPLE), 0)
    draw = ImageDraw.Draw(mask)
    draw.polygon(scaled(BUBBLE, factor, offset), fill=255)
    draw.polygon(scaled(TRIANGLE, factor, offset), fill=0)
    image = Image.new('RGBA', (SUPERSAMPLE, SUPERSAMPLE), (0, 0, 0, 0))
    image.putalpha(mask)
    return image


def resized(image, size):
    return image.resize((size, size), Image.Resampling.LANCZOS)


def main():
    mark = render_mark()
    silhouette = render_silhouette(padding=1 / 16)
    for channel in ('stable', 'canary'):
        folder = TRAY / channel
        resized(mark, 256).save(folder / '256x256.png', optimize=True)
        resized(mark, 256).save(folder / 'icon.ico', sizes=[(size, size) for size in ICO_SIZES])
        resized(silhouette, 16).save(folder / 'FluxerTrayTemplate.png', optimize=True)
        resized(silhouette, 32).save(folder / 'FluxerTrayTemplate@2x.png', optimize=True)


if __name__ == '__main__':
    main()

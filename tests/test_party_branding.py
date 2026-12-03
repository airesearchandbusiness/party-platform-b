"""Party builds show Party's mark, not Fluxer's, on the surfaces the app owns.

The client was imported from Fluxer with Fluxer's artwork in its Android
splash, themed and notification icons, the launcher aliases of the icon
picker and the desktop tray. Those are Party's mark now, rendered from
assets/party-icon.svg (vectors by hand, rasters by assets/render_party_icons.py).
These checks keep Fluxer's artwork from coming back with an upstream merge.
"""

import hashlib
import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
NATIVE = ROOT / 'clients' / 'native'
ANDROID = NATIVE / 'android' / 'app' / 'src'
RES = ANDROID / 'main' / 'res'
TRAY = NATIVE / 'assets' / 'images' / 'tray'

# Starts of the path data of Fluxer's symbol and logo, as they appear in
# upstream's vectors (both spellings of the symbol, and the disc logo).
FLUXER_PATHS = ('M121.272 233.143', 'M23.18,105.14', 'M256,0c141.38')

# SHA-256 of the tray files as imported from Fluxer.
FLUXER_TRAY = {
    '87e9655e37f8507b9d020c00b00610d9d45bccab078c3e189f1a2c4b907df65f',
    'a8db79e9ede805d367b807cf454b20049bb429840eba0a71e35baf8345176771',
    'da9774ed429b944db4d1d01d2bd182dfbffdbcaf5052c4bf4740f8f410ae388e',
    'dd36c6c0696a860f4043e8dd535849ae24ede3ad3c8a97339b394c549f4c56e4',
    '5a9398f259f72da399b47799487bd521feb728ba46813fb9a5836603e4d66879',
    'fb014f291ffc4f835aabb8e0a05df4590a2f3dc47edf2038b9ca85efe87cda73',
}

# Party's mark: the speech bubble of assets/party-icon.svg.
PARTY_BUBBLE = 'M112,124 L400,124 L400,336 L248,336 L158,402 L158,336 L112,336 Z'


class AndroidResourcesTest(unittest.TestCase):
    def drawable(self, name):
        return (RES / 'drawable' / f'{name}.xml').read_text()

    def test_shown_drawables_carry_no_fluxer_artwork(self):
        # Launcher (foreground, themed), splash (pre-12 and 12+) and the
        # notification small icon.
        for name in ('ic_launcher_foreground', 'ic_launcher_monochrome',
                     'splash_logo', 'splash_icon', 'ic_stat_fluxer'):
            with self.subTest(name):
                text = self.drawable(name)
                for prefix in FLUXER_PATHS:
                    self.assertNotIn(prefix, text)

    def test_splash_and_notification_draw_party_symbol(self):
        for name in ('splash_logo', 'splash_icon', 'ic_stat_fluxer'):
            with self.subTest(name):
                self.assertIn(PARTY_BUBBLE, self.drawable(name))

    def test_themed_icon_is_a_silhouette_of_the_launcher_foreground(self):
        foreground = self.drawable('ic_launcher_foreground')
        monochrome = self.drawable('ic_launcher_monochrome')
        bubble = re.search(r'pathData="(M130,150[^"Z]*Z)', foreground)[1]
        self.assertIn(bubble, monochrome)
        self.assertIn('android:fillType="evenOdd"', monochrome)

    def test_launcher_foreground_has_the_marks_two_dots(self):
        foreground = self.drawable('ic_launcher_foreground')
        self.assertIn('#d9fff4', foreground)
        self.assertEqual(foreground.count('a11,11 0,1 1,22 0'), 2)

    def test_every_launcher_alias_shows_party_icon(self):
        # The aliases stay, so a launcher entry picked in an earlier build is
        # still enabled after an update, but all of them show Party's icon.
        for manifest in sorted(ANDROID.glob('*/AndroidManifest.xml')):
            text = manifest.read_text()
            aliases = re.findall(r'<activity-alias\b.*?>', text, re.DOTALL)
            for alias in aliases:
                # Variant manifests may only override other attributes.
                if manifest.parent.name == 'main' or 'android:icon=' in alias:
                    with self.subTest(f'{manifest.parent.name}: {alias[:80]}'):
                        self.assertIn('android:icon="@mipmap/ic_launcher"', alias)
            if manifest.parent.name == 'main':
                self.assertGreaterEqual(len(aliases), 9)
            self.assertNotIn('@mipmap/fluxer_icon_', text)


class TrayIconsTest(unittest.TestCase):
    def test_tray_icons_are_not_fluxers(self):
        files = sorted(path for path in TRAY.glob('*/*') if path.is_file())
        self.assertEqual(len(files), 8)
        for path in files:
            with self.subTest(path.relative_to(NATIVE).as_posix()):
                digest = hashlib.sha256(path.read_bytes()).hexdigest()
                self.assertNotIn(digest, FLUXER_TRAY)

    def test_tray_icons_are_party_colours(self):
        try:
            from PIL import Image
        except ImportError:
            self.skipTest('Pillow is not installed')
        for channel in ('stable', 'canary'):
            with self.subTest(channel):
                image = Image.open(TRAY / channel / '256x256.png').convert('RGB')
                self.assertEqual(image.getpixel((128, 20)), (0x10, 0x2b, 0x36))
                self.assertEqual(image.getpixel((150, 150)), (0x1f, 0xd1, 0xa5))


class FlutterSymbolTest(unittest.TestCase):
    def test_party_symbol_matches_the_mark(self):
        svg = (NATIVE / 'assets' / 'images' / 'party-symbol.svg').read_text()
        self.assertIn('viewBox="0 0 512 512"', svg)
        self.assertIn('M112 124H400V336H248L158 402V336H112Z', svg)
        for prefix in FLUXER_PATHS:
            self.assertNotIn(prefix, svg)

    def test_source_mark_geometry_is_what_the_resources_copy(self):
        source = (ROOT / 'assets' / 'party-icon.svg').read_text()
        self.assertIn('M112 124h288v212H248l-90 66v-66h-46z', source)
        self.assertIn('M218 173l94 57-94 57z', source)


if __name__ == '__main__':
    unittest.main()

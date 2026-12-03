import contextlib
import io
import sys
import tempfile
import unittest
import warnings
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZIP_STORED, ZipFile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'scripts'))

import arm64_apk

ENTRIES = [
    ('AndroidManifest.xml', b'<manifest/>' * 40, ZIP_DEFLATED),
    ('classes.dex', b'dex\n035\0' + bytes(range(256)) * 8, ZIP_DEFLATED),
    ('resources.arsc', b'\x02\x00\x0c\x00' * 64, ZIP_STORED),
    ('lib/arm64-v8a/libapp.so', b'\x7fELF arm64 ' * 100, ZIP_STORED),
    ('lib/arm64-v8a/libflutter.so', b'\x7fELF flutter ' * 100, ZIP_DEFLATED),
    ('lib/armeabi-v7a/libapp.so', b'\x7fELF arm32 ' * 100, ZIP_STORED),
    ('lib/x86_64/libapp.so', b'\x7fELF x86 ' * 100, ZIP_STORED),
    ('META-INF/MANIFEST.MF', b'Manifest-Version: 1.0\n', ZIP_DEFLATED),
    ('META-INF/CERT.SF', b'Signature-Version: 1.0\n', ZIP_DEFLATED),
    ('META-INF/CERT.RSA', b'\x30\x82', ZIP_DEFLATED),
    ('META-INF/com/android/build/gradle/app-metadata.properties', b'appMetadataVersion=1.1\n', ZIP_DEFLATED),
    ('META-INF/services/kotlinx.coroutines.CoroutineExceptionHandler', b'handler\n', ZIP_DEFLATED),
    ('assets/flutter_assets/NOTICES.Z', b'licenses ' * 50, ZIP_STORED),
]
RETAINED = [
    'AndroidManifest.xml',
    'classes.dex',
    'resources.arsc',
    'lib/arm64-v8a/libapp.so',
    'lib/arm64-v8a/libflutter.so',
    'META-INF/com/android/build/gradle/app-metadata.properties',
    'META-INF/services/kotlinx.coroutines.CoroutineExceptionHandler',
    'assets/flutter_assets/NOTICES.Z',
]


def write_apk(path, entries=ENTRIES):
    with ZipFile(path, 'w') as apk:
        for name, data, method in entries:
            apk.writestr(name, data, compress_type=method)


class Arm64ApkTest(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.dir = Path(folder.name)
        self.source = self.dir / 'universal.apk'
        self.target = self.dir / 'arm64.apk'

    def run_main(self, *args):
        out, err = io.StringIO(), io.StringIO()
        with contextlib.redirect_stdout(out), contextlib.redirect_stderr(err):
            code = arm64_apk.main([str(arg) for arg in args])
        return code, out.getvalue(), err.getvalue()

    def test_keeps_arm64_and_drops_other_abis_and_v1_signature(self):
        write_apk(self.source)
        code, out, _ = self.run_main(self.source, self.target)
        self.assertEqual(code, 0)
        self.assertIn('8 retained entries verified byte-for-byte', out)
        with ZipFile(self.target) as apk:
            self.assertEqual(apk.namelist(), RETAINED)

    def test_content_and_compression_method_are_preserved(self):
        write_apk(self.source)
        self.assertEqual(self.run_main(self.source, self.target)[0], 0)
        expected = {name: (data, method) for name, data, method in ENTRIES}
        with ZipFile(self.target) as apk:
            for entry in apk.infolist():
                data, method = expected[entry.filename]
                self.assertEqual(apk.read(entry), data, entry.filename)
                self.assertEqual(entry.compress_type, method, entry.filename)

    def test_source_is_left_untouched(self):
        write_apk(self.source)
        before = self.source.read_bytes()
        self.assertEqual(self.run_main(self.source, self.target)[0], 0)
        self.assertEqual(self.source.read_bytes(), before)

    def test_signature_names_are_matched_only_directly_under_meta_inf(self):
        self.assertTrue(arm64_apk.is_v1_signature_file('META-INF/manifest.mf'))
        self.assertTrue(arm64_apk.is_v1_signature_file('META-INF/ANDROIDD.EC'))
        self.assertFalse(arm64_apk.is_v1_signature_file('META-INF/services/CERT.RSA'))
        self.assertFalse(arm64_apk.is_v1_signature_file('assets/MANIFEST.MF'))
        self.assertTrue(arm64_apk.is_retained('library/x86/readme.txt'))

    def test_rejects_package_without_arm64_libraries(self):
        write_apk(self.source, [entry for entry in ENTRIES if 'arm64-v8a' not in entry[0]])
        code, _, err = self.run_main(self.source, self.target)
        self.assertEqual(code, 1)
        self.assertIn('no lib/arm64-v8a/ libraries', err)
        self.assertFalse(self.target.exists())

    def test_rejects_duplicate_entry_names(self):
        with warnings.catch_warnings():
            warnings.simplefilter('ignore', UserWarning)
            write_apk(self.source, [*ENTRIES, ('classes.dex', b'another dex', ZIP_DEFLATED)])
        code, _, err = self.run_main(self.source, self.target)
        self.assertEqual(code, 1)
        self.assertIn('duplicate entries', err)
        self.assertFalse(self.target.exists())

    def test_rejects_non_archive_and_keeps_existing_output(self):
        self.source.write_bytes(b'not a zip file')
        self.target.write_bytes(b'earlier output')
        code, _, err = self.run_main(self.source, self.target)
        self.assertEqual(code, 1)
        self.assertIn('error:', err)
        self.assertEqual(self.target.read_bytes(), b'earlier output')

    def test_refuses_to_overwrite_its_own_source(self):
        write_apk(self.source)
        before = self.source.read_bytes()
        code, _, err = self.run_main(self.source, self.dir / '.' / 'universal.apk')
        self.assertEqual(code, 2)
        self.assertIn('same file', err)
        self.assertEqual(self.source.read_bytes(), before)

    def test_verify_detects_changed_content_and_method(self):
        write_apk(self.source)
        tampered = [
            (name, data + b'!' if name == 'classes.dex' else data, method)
            for name, data, method in ENTRIES if name in RETAINED
        ]
        write_apk(self.target, tampered)
        with self.assertRaisesRegex(arm64_apk.ApkError, 'classes.dex: content differs'):
            arm64_apk.verify(self.source, self.target, RETAINED)
        recompressed = [
            (name, data, ZIP_DEFLATED if name == 'lib/arm64-v8a/libapp.so' else method)
            for name, data, method in ENTRIES if name in RETAINED
        ]
        write_apk(self.target, recompressed)
        with self.assertRaisesRegex(arm64_apk.ApkError, 'libapp.so: compression method changed'):
            arm64_apk.verify(self.source, self.target, RETAINED)

    def test_usage_error(self):
        code, _, err = self.run_main(self.source)
        self.assertEqual(code, 2)
        self.assertIn('Usage: arm64_apk.py', err)


if __name__ == '__main__':
    unittest.main()

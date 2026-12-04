import contextlib
import io
import os
import sys
import tempfile
import unittest
import warnings
from pathlib import Path
from unittest import mock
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


# AGP's zipflinger stores entry names as UTF-8 without setting the UTF-8 flag
# (general purpose bit 11); Python would decode such a name as cp437.
UTF8_NAME = 'assets/flutter_assets/assets/caf\u00e9.png'
PLACEHOLDER = 'assets/flutter_assets/assets/cafXX.png'


def write_zipflinger_style_apk(path, raw_name=UTF8_NAME.encode()):
    placeholder = PLACEHOLDER.encode()
    assert len(raw_name) == len(placeholder)
    write_apk(path, [*ENTRIES, (PLACEHOLDER, b'\x89PNG image', ZIP_STORED)])
    data = path.read_bytes()
    # Once in the local file header, once in the central directory; flag stays 0.
    assert data.count(placeholder) == 2
    path.write_bytes(data.replace(placeholder, raw_name))


def raw_central_names(path):
    """Entry names exactly as the central directory stores them."""
    data = path.read_bytes()
    end = data.rindex(b'PK\x05\x06')
    count = int.from_bytes(data[end + 10:end + 12], 'little')
    offset = int.from_bytes(data[end + 16:end + 20], 'little')
    names = []
    for _ in range(count):
        assert data[offset:offset + 4] == b'PK\x01\x02'
        name_length, extra_length, comment_length = (
            int.from_bytes(data[offset + at:offset + at + 2], 'little') for at in (28, 30, 32)
        )
        names.append(data[offset + 46:offset + 46 + name_length])
        offset += 46 + name_length + extra_length + comment_length
    return names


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

    def assert_refuses_same_file(self, destination, source=None):
        source = self.source if source is None else source
        before = self.source.read_bytes()
        code, _, err = self.run_main(source, destination)
        self.assertEqual(code, 2, err)
        self.assertIn('same file', err)
        self.assertEqual(self.source.read_bytes(), before)

    def test_refuses_to_overwrite_its_own_source(self):
        write_apk(self.source)
        self.assert_refuses_same_file(self.dir / '.' / 'universal.apk')
        self.assert_refuses_same_file(self.dir / 'sub' / '..' / 'universal.apk')

    def test_refuses_relative_and_absolute_paths_to_one_file(self):
        write_apk(self.source)
        previous = Path.cwd()
        os.chdir(self.dir)
        self.addCleanup(os.chdir, previous)
        self.assert_refuses_same_file(self.source.resolve(), source=Path('universal.apk'))

    def test_refuses_symbolic_link_to_its_own_source(self):
        write_apk(self.source)
        link = self.dir / 'link.apk'
        link.symlink_to(self.source)
        self.assert_refuses_same_file(link)

    def test_refuses_hard_link_to_its_own_source(self):
        write_apk(self.source)
        link = self.dir / 'hard.apk'
        os.link(self.source, link)
        self.assert_refuses_same_file(link)
        self.assertTrue(link.exists())

    def test_failed_verification_leaves_no_package(self):
        write_apk(self.source)
        with mock.patch.object(arm64_apk, 'verify', side_effect=arm64_apk.ApkError('simulated mismatch')):
            code, out, err = self.run_main(self.source, self.target)
        self.assertEqual(code, 1)
        self.assertIn('simulated mismatch', err)
        self.assertEqual(out, '')
        self.assertFalse(self.target.exists())

    def test_failed_write_leaves_no_package(self):
        write_apk(self.source)
        real_writestr = ZipFile.writestr
        calls = []

        def fail_on_third_entry(archive, *args, **kwargs):
            calls.append(args)
            if len(calls) == 3:
                raise OSError('simulated full disk')
            return real_writestr(archive, *args, **kwargs)

        with mock.patch.object(ZipFile, 'writestr', fail_on_third_entry):
            code, _, err = self.run_main(self.source, self.target)
        self.assertEqual(code, 1)
        self.assertIn('simulated full disk', err)
        self.assertFalse(self.target.exists())

    def test_keeps_utf8_entry_names_written_without_the_utf8_flag(self):
        write_zipflinger_style_apk(self.source)
        code, out, err = self.run_main(self.source, self.target)
        self.assertEqual(code, 0, err)
        self.assertIn('9 retained entries verified', out)
        expected = [name.encode() for name in RETAINED] + [UTF8_NAME.encode()]
        self.assertEqual(raw_central_names(self.target), expected)
        with ZipFile(self.target) as apk:
            self.assertEqual(apk.read(UTF8_NAME), b'\x89PNG image')

    def test_rejects_entry_name_that_is_not_utf8(self):
        write_zipflinger_style_apk(self.source, raw_name=PLACEHOLDER.encode().replace(b'XX', b'\xff\xfe'))
        code, _, err = self.run_main(self.source, self.target)
        self.assertEqual(code, 1)
        self.assertIn('not valid UTF-8', err)
        self.assertFalse(self.target.exists())

    def test_verify_detects_renamed_entry(self):
        write_zipflinger_style_apk(self.source)
        # What a cp437 reading of the source writes back: same content, other name bytes.
        misread = UTF8_NAME.encode().decode('cp437')
        retained = [entry for entry in ENTRIES if entry[0] in RETAINED]
        write_apk(self.target, [*retained, (misread, b'\x89PNG image', ZIP_STORED)])
        with self.assertRaisesRegex(arm64_apk.ApkError, 'does not contain exactly the retained entries'):
            arm64_apk.verify(self.source, self.target, [*RETAINED, misread])

    def test_verify_detects_extra_and_missing_entries(self):
        write_apk(self.source)
        retained = [entry for entry in ENTRIES if entry[0] in RETAINED]
        write_apk(self.target, [*retained, ('lib/x86_64/libapp.so', b'\x7fELF x86 ' * 100, ZIP_STORED)])
        with self.assertRaisesRegex(arm64_apk.ApkError, 'does not contain exactly the retained entries'):
            arm64_apk.verify(self.source, self.target, RETAINED)
        write_apk(self.target, [entry for entry in retained if entry[0] != 'classes.dex'])
        with self.assertRaisesRegex(arm64_apk.ApkError, 'does not contain exactly the retained entries'):
            arm64_apk.verify(self.source, self.target, RETAINED)

    def test_verify_detects_damaged_entry(self):
        write_apk(self.source)
        write_apk(self.target, [entry for entry in ENTRIES if entry[0] in RETAINED])
        data = bytearray(self.target.read_bytes())
        # A stored entry, so its bytes appear verbatim; the recorded CRC stays as it was.
        at = data.index(b'\x7fELF arm64 ')
        data[at] ^= 0xFF
        self.target.write_bytes(bytes(data))
        with self.assertRaisesRegex(arm64_apk.ApkError, 'libapp.so fails its CRC check'):
            arm64_apk.verify(self.source, self.target, RETAINED)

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

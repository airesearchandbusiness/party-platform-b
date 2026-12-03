import contextlib
import hashlib
import io
import json
import sys
import tempfile
import unittest
from pathlib import Path
from zipfile import ZipFile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'scripts'))

import release_artifacts

SETUP = 'io.github.amirx01.party-win-Setup.exe'
PORTABLE = 'io.github.amirx01.party-win-Portable.zip'
NUPKG = 'io.github.amirx01.party-0.1.1-full.nupkg'


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def write_zip(path, payload):
    with ZipFile(path, 'w') as archive:
        archive.writestr('payload.bin', payload)


class ReleaseArtifactsTest(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.incoming = Path(folder.name) / 'incoming'
        self.release = Path(folder.name) / 'release'
        self.android = self.incoming / 'party-android'
        self.windows = self.incoming / 'party-windows'
        self.android.mkdir(parents=True)
        self.windows.mkdir()

        write_zip(self.android / 'Party-Android.apk', b'apk')
        # shasum on the macOS runner records the path it was given.
        (self.android / 'SHA256SUMS.txt').write_text(
            f"{digest(self.android / 'Party-Android.apk')}  ../../artifacts/android/Party-Android.apk\n"
        )

        (self.windows / SETUP).write_bytes(b'MZ setup')
        write_zip(self.windows / PORTABLE, b'portable')
        write_zip(self.windows / NUPKG, b'nupkg')
        (self.windows / 'RELEASES').write_text('feed metadata without a checksum line')
        self.write_windows_sums()
        self.write_evidence({'startup': 'process remained running', 'working_set_bytes': 303882240, 'real_voice_test': False})

    def write_windows_sums(self, names=(SETUP, PORTABLE, NUPKG)):
        # PowerShell on the Windows runner: CRLF line endings and possibly a byte order mark.
        lines = ''.join(f'{digest(self.windows / name)}  {name}\r\n' for name in names)
        (self.windows / 'SHA256SUMS.txt').write_bytes(b'\xef\xbb\xbf' + lines.encode())

    def write_evidence(self, evidence):
        (self.windows / 'startup-smoke.json').write_bytes(b'\xef\xbb\xbf' + json.dumps(evidence).encode())

    def run_main(self):
        out, err = io.StringIO(), io.StringIO()
        with contextlib.redirect_stdout(out), contextlib.redirect_stderr(err):
            code = release_artifacts.main([str(self.incoming), str(self.release)])
        return code, out.getvalue(), err.getvalue()

    def assert_refused(self, message):
        code, _, err = self.run_main()
        self.assertEqual(code, 1, err)
        self.assertIn(message, err)
        self.assertFalse(self.release.exists(), 'nothing may be staged after a refusal')

    def test_stages_public_names_with_fresh_checksums(self):
        code, out, err = self.run_main()
        self.assertEqual(code, 0, err)
        self.assertEqual(
            sorted(path.name for path in self.release.iterdir()),
            ['Party-Android.apk', 'Party-Windows-Portable.zip', 'Party-Windows-Setup.exe',
             'SHA256SUMS.txt', 'windows-startup-smoke.json'],
        )
        expected = ''.join(
            f'{digest(self.release / name)}  {name}\n'
            for name in ('Party-Android.apk', 'Party-Windows-Portable.zip', 'Party-Windows-Setup.exe')
        )
        self.assertEqual((self.release / 'SHA256SUMS.txt').read_text(), expected)
        self.assertEqual((self.release / 'Party-Windows-Setup.exe').read_bytes(), b'MZ setup')
        self.assertEqual(digest(self.release / 'Party-Android.apk'), digest(self.android / 'Party-Android.apk'))
        self.assertIn('Windows startup evidence:', out)
        self.assertIn('Party-Android.apk', out)

    def test_refuses_modified_package(self):
        with (self.windows / SETUP).open('ab') as stream:
            stream.write(b'tampered')
        self.assert_refused(f'checksum mismatch for {SETUP}')

    def test_refuses_package_that_no_checksum_covers(self):
        self.write_windows_sums(names=(PORTABLE, NUPKG))
        self.assert_refused(f'{SETUP} has no verified checksum')

    def test_refuses_listed_file_that_is_missing(self):
        (self.windows / NUPKG).unlink()
        self.assert_refused(f'{NUPKG} is listed but missing')

    def test_refuses_artifact_without_checksum_file(self):
        (self.android / 'SHA256SUMS.txt').unlink()
        self.assert_refused('party-android: SHA256SUMS.txt is missing')

    def test_refuses_malformed_checksum_line(self):
        (self.android / 'SHA256SUMS.txt').write_text('not-a-digest  Party-Android.apk\n')
        self.assert_refused('malformed checksum line')

    def test_refuses_failed_or_missing_startup_evidence(self):
        self.write_evidence({'startup': 'exited', 'exit_code': 1})
        self.assert_refused('does not record a successful Windows startup')
        (self.windows / 'startup-smoke.json').unlink()
        self.assert_refused('startup-smoke.json is missing')

    def test_refuses_ambiguous_or_missing_installer(self):
        (self.windows / 'second-Setup.exe').write_bytes(b'MZ other')
        self.assert_refused('expected one *Setup.exe')
        (self.windows / 'second-Setup.exe').unlink()
        (self.windows / PORTABLE).unlink()
        self.write_windows_sums(names=(SETUP, NUPKG))
        self.assert_refused('expected one *Portable.zip')

    def test_refuses_package_that_is_not_an_archive(self):
        (self.android / 'Party-Android.apk').write_bytes(b'truncated download')
        (self.android / 'SHA256SUMS.txt').write_text(
            f"{digest(self.android / 'Party-Android.apk')}  Party-Android.apk\n"
        )
        self.assert_refused('Party-Android.apk is not a readable archive')

    def test_refuses_existing_release_directory(self):
        self.release.mkdir()
        code, _, err = self.run_main()
        self.assertEqual(code, 1)
        self.assertIn('already exists', err)
        self.assertEqual(list(self.release.iterdir()), [])

    def test_refuses_empty_download(self):
        for folder in (self.android, self.windows):
            for path in folder.iterdir():
                path.unlink()
            folder.rmdir()
        self.assert_refused('holds no downloaded artifacts')


if __name__ == '__main__':
    unittest.main()

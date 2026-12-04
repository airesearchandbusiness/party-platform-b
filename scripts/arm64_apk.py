"""Derive an unsigned ARM64-only APK from the reviewed universal APK.

All resources, dex files, licenses and ARM64 libraries remain byte-identical
and keep their compression method and the exact bytes of their names. The
caller must zipalign and sign the result with the same project key before
publishing. Needs Python 3.11 or later.

Usage: arm64_apk.py UNIVERSAL.apk UNSIGNED-ARM64.apk
"""
from __future__ import annotations

import copy
import os
import sys
from collections import Counter
from pathlib import Path, PurePosixPath
from zipfile import BadZipFile, ZipFile

KEPT_LIBRARIES = 'lib/arm64-v8a/'
V1_SIGNATURE_SUFFIXES = {'.SF', '.RSA', '.DSA', '.EC'}
# Android's build tools store UTF-8 names without setting the UTF-8 flag, and
# Android looks entries up by their raw name bytes. Read flagless names as UTF-8
# (Python would assume cp437) so every name is written back unchanged, and so
# verify() compares names that map one-to-one onto the stored bytes.
NAME_ENCODING = 'utf-8'


class ApkError(Exception):
    """The package cannot be reduced without changing what was reviewed."""


def is_v1_signature_file(name: str) -> bool:
    path = PurePosixPath(name)
    return path.parent == PurePosixPath('META-INF') and (
        path.name.upper() == 'MANIFEST.MF' or path.suffix.upper() in V1_SIGNATURE_SUFFIXES
    )


def is_retained(name: str) -> bool:
    """Keep everything except other ABIs' libraries and the v1 signature files.

    The v2/v3 signing block is not a ZIP entry, so rewriting the archive drops it.
    """
    if name.startswith('lib/') and not name.startswith(KEPT_LIBRARIES):
        return False
    return not is_v1_signature_file(name)


def open_apk(path: Path) -> ZipFile:
    try:
        return ZipFile(path, metadata_encoding=NAME_ENCODING)
    except UnicodeDecodeError as error:
        raise ApkError(f'{path}: an entry name is not valid UTF-8') from error


def derive(source: Path, destination: Path) -> list[str]:
    """Write the ARM64-only archive and return the entry names it must contain."""
    with open_apk(source) as src:
        names = src.namelist()
        # Two entries with one name let different readers see different content.
        duplicates = sorted(name for name, count in Counter(names).items() if count > 1)
        if duplicates:
            raise ApkError(f'duplicate entries in {source}: {", ".join(duplicates)}')
        if not any(name.startswith(KEPT_LIBRARIES) for name in names):
            raise ApkError(f'{source} contains no {KEPT_LIBRARIES} libraries')
        retained = [entry for entry in src.infolist() if is_retained(entry.filename)]
        try:
            with ZipFile(destination, 'w') as dst:
                for entry in retained:
                    # writestr() rewrites offsets and sizes on the ZipInfo it is given.
                    dst.writestr(copy.copy(entry), src.read(entry))
        except BaseException:
            destination.unlink(missing_ok=True)
            raise
    return [entry.filename for entry in retained]


def verify(source: Path, destination: Path, expected: list[str]) -> None:
    """Fail unless the derived archive is exactly the retained part of the source."""
    with open_apk(source) as src, open_apk(destination) as dst:
        damaged = dst.testzip()
        if damaged is not None:
            raise ApkError(f'{destination}: {damaged} fails its CRC check')
        # Recompute the list here too, so a naming mistake shared with derive() shows.
        retained = [name for name in src.namelist() if is_retained(name)]
        if dst.namelist() != expected or expected != retained:
            raise ApkError(f'{destination} does not contain exactly the retained entries')
        for entry in dst.infolist():
            original = src.getinfo(entry.filename)
            # Libraries stored uncompressed are mapped straight from the APK;
            # compressing one would break loading on the device.
            if entry.compress_type != original.compress_type:
                raise ApkError(f'{entry.filename}: compression method changed')
            if dst.read(entry) != src.read(original):
                raise ApkError(f'{entry.filename}: content differs from the reviewed APK')


def same_file(first: Path, second: Path) -> bool:
    """True for one file reached by two paths, including through links."""
    try:
        return os.path.samefile(first, second)
    except OSError:
        return first.resolve() == second.resolve()


def main(argv: list[str] | None = None) -> int:
    args = sys.argv[1:] if argv is None else argv
    if len(args) != 2:
        print(__doc__.strip().splitlines()[-1], file=sys.stderr)
        return 2
    source, destination = Path(args[0]), Path(args[1])
    if same_file(source, destination):
        print('error: source and destination are the same file', file=sys.stderr)
        return 2
    try:
        expected = derive(source, destination)
        try:
            verify(source, destination, expected)
        except BaseException:
            # Never leave an unverified package where the signing step would find it.
            destination.unlink(missing_ok=True)
            raise
    except (ApkError, BadZipFile, OSError) as error:
        print(f'error: {error}', file=sys.stderr)
        return 1
    print(f'{len(expected)} retained entries verified byte-for-byte against the reviewed universal APK.')
    return 0


if __name__ == '__main__':
    sys.exit(main())

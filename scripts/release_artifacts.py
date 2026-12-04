"""Verify a reviewed build's artifacts and stage them under their public names.

Usage: release_artifacts.py INCOMING_DIR RELEASE_DIR

INCOMING_DIR is what `gh run download RUN --dir INCOMING_DIR` produces: one
folder per build artifact (party-android, party-windows), each holding the
SHA256SUMS.txt its build job wrote. RELEASE_DIR must not exist yet; it receives
the packages, a fresh SHA256SUMS.txt and the Windows startup evidence.

Nothing is staged unless every listed checksum matches, every package to be
published was covered by one, and the Windows build recorded a started process.
"""
from __future__ import annotations

import hashlib
import json
import re
import shutil
import sys
import zipfile
from pathlib import Path

ANDROID = 'party-android'
WINDOWS = 'party-windows'
STARTUP_OK = 'process remained running'
SHA256 = re.compile(r'[0-9a-f]{64}')


class ArtifactError(Exception):
    """The downloaded build must not be published as it is."""


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1 << 20), b''):
            digest.update(block)
    return digest.hexdigest()


def read_checksums(folder: Path) -> dict[str, str]:
    """Map file name to the digest listed in the folder's SHA256SUMS.txt."""
    sums = folder / 'SHA256SUMS.txt'
    if not sums.is_file():
        raise ArtifactError(f'{folder.name}: SHA256SUMS.txt is missing')
    listed: dict[str, str] = {}
    # PowerShell may write a byte order mark; shasum on macOS records relative paths.
    for line in sums.read_text(encoding='utf-8-sig').splitlines():
        if not line.strip():
            continue
        parts = line.split(None, 1)
        digest = parts[0].lower()
        if len(parts) != 2 or not SHA256.fullmatch(digest):
            raise ArtifactError(f'{folder.name}: malformed checksum line {line!r}')
        name = Path(parts[1].strip().lstrip('*')).name
        if listed.setdefault(name, digest) != digest:
            raise ArtifactError(f'{folder.name}: conflicting checksums for {name}')
    if not listed:
        raise ArtifactError(f'{folder.name}: SHA256SUMS.txt lists no files')
    return listed


def verify_folder(folder: Path) -> dict[Path, str]:
    """Return the digest of every listed file after checking it against the list."""
    verified: dict[Path, str] = {}
    for name, digest in read_checksums(folder).items():
        path = folder / name
        if not path.is_file():
            raise ArtifactError(f'{folder.name}: {name} is listed but missing')
        if sha256(path) != digest:
            raise ArtifactError(f'{folder.name}: checksum mismatch for {name}')
        verified[path] = digest
    return verified


def single(folder: Path, pattern: str) -> Path:
    matches = sorted(folder.glob(pattern))
    if len(matches) != 1:
        found = [match.name for match in matches]
        raise ArtifactError(f'{folder.name}: expected one {pattern}, found {found}')
    return matches[0]


def read_startup_evidence(path: Path) -> dict:
    if not path.is_file():
        raise ArtifactError(f'{path.parent.name}: {path.name} is missing')
    try:
        evidence = json.loads(path.read_text(encoding='utf-8-sig'))
    except json.JSONDecodeError as error:
        raise ArtifactError(f'{path.name} is not valid JSON: {error}') from error
    if not isinstance(evidence, dict) or evidence.get('startup') != STARTUP_OK:
        raise ArtifactError(f'{path.name} does not record a successful Windows startup')
    return evidence


def stage(incoming: Path, release: Path) -> list[tuple[str, int, str]]:
    """Verify INCOMING and fill RELEASE; return (name, size, digest) per package."""
    folders = sorted(path for path in incoming.iterdir() if path.is_dir()) if incoming.is_dir() else []
    if not folders:
        raise ArtifactError(f'{incoming} holds no downloaded artifacts')
    verified: dict[Path, str] = {}
    for folder in folders:
        verified.update(verify_folder(folder))

    windows = incoming / WINDOWS
    evidence_file = windows / 'startup-smoke.json'
    evidence = read_startup_evidence(evidence_file)
    print('Windows startup evidence:', json.dumps(evidence))

    packages = [
        (incoming / ANDROID / 'Party-Android.apk', 'Party-Android.apk'),
        (single(windows, '*Setup.exe'), 'Party-Windows-Setup.exe'),
        (single(windows, '*Portable.zip'), 'Party-Windows-Portable.zip'),
    ]
    for source, _ in packages:
        if source not in verified:
            raise ArtifactError(f'{source.parent.name}: {source.name} has no verified checksum')
        if source.suffix in ('.zip', '.apk'):
            try:
                with zipfile.ZipFile(source) as archive:
                    damaged = archive.testzip()
            except zipfile.BadZipFile as error:
                raise ArtifactError(f'{source.name} is not a readable archive: {error}') from error
            if damaged is not None:
                raise ArtifactError(f'{source.name}: {damaged} fails its CRC check')

    try:
        release.mkdir(parents=True)
    except FileExistsError as error:
        raise ArtifactError(f'{release} already exists; stage into a new directory') from error
    staged = []
    for source, name in packages:
        target = release / name
        shutil.copyfile(source, target)
        if sha256(target) != verified[source]:
            raise ArtifactError(f'{name} changed while it was copied')
        staged.append((name, target.stat().st_size, verified[source]))
        print(name, target.stat().st_size, 'bytes')
    staged.sort()
    (release / 'SHA256SUMS.txt').write_text(
        ''.join(f'{digest}  {name}\n' for name, _, digest in staged)
    )
    shutil.copyfile(evidence_file, release / 'windows-startup-smoke.json')
    return staged


def main(argv: list[str] | None = None) -> int:
    args = sys.argv[1:] if argv is None else argv
    if len(args) != 2:
        print('usage: release_artifacts.py INCOMING_DIR RELEASE_DIR', file=sys.stderr)
        return 2
    try:
        stage(Path(args[0]), Path(args[1]))
    except (ArtifactError, OSError) as error:
        print(f'error: {error}', file=sys.stderr)
        return 1
    return 0


if __name__ == '__main__':
    sys.exit(main())

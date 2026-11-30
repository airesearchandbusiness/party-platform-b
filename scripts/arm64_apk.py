"""Derive an unsigned ARM64-only APK from the reviewed universal APK.

All resources, dex files, licenses and ARM64 libraries remain byte-identical.
The caller must zipalign and sign it with the same project key before publishing.
"""
import sys
from pathlib import PurePosixPath
from zipfile import ZipFile

source, destination = sys.argv[1:]
with ZipFile(source) as src, ZipFile(destination, 'w') as dst:
    assert any(n.startswith('lib/arm64-v8a/') for n in src.namelist())
    for entry in src.infolist():
        name = entry.filename
        if name.startswith('lib/') and not name.startswith('lib/arm64-v8a/'):
            continue
        path = PurePosixPath(name)
        if path.parent == PurePosixPath('META-INF') and (
            path.name.upper() == 'MANIFEST.MF'
            or path.suffix.upper() in {'.SF', '.RSA', '.DSA', '.EC'}
        ):
            continue
        dst.writestr(entry, src.read(name))
with ZipFile(source) as src, ZipFile(destination) as dst:
    assert dst.testzip() is None
    for name in dst.namelist():
        assert src.read(name) == dst.read(name), name
print('Retained entries verified byte-for-byte against the reviewed universal APK.')

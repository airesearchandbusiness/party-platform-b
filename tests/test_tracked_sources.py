"""Tracked source files must not be matched by the repository's ignore rules.

An ignored file that is tracked keeps working until it is deleted, moved or
regenerated: then a plain `git add` silently skips it and the next clean build
fails. The client import has lost sources this way before, so every tracked
path is checked against the ignore rules as if it were new.
"""

import re
import subprocess
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
NATIVE = ROOT / 'clients' / 'native'


def git(*args, stdin=None):
    return subprocess.run(
        ['git', *args],
        cwd=ROOT,
        input=stdin,
        capture_output=True,
        check=False,
    )


def ignored(paths):
    """Return the paths an ignore rule matches, ignoring whether they are tracked."""
    if not paths:
        return []
    result = git(
        'check-ignore', '--no-index', '-v', '-z', '--stdin',
        stdin=b'\0'.join(path.encode() for path in paths),
    )
    if result.returncode not in (0, 1):
        raise AssertionError(result.stderr.decode())
    fields = result.stdout.split(b'\0')
    matches = []
    # -v -z output: source, line number, pattern, path for every input that
    # some rule matched; a negated pattern (starting with !) un-ignores it.
    for index in range(0, len(fields) - 3, 4):
        pattern = fields[index + 2].decode()
        if not pattern.startswith('!'):
            matches.append(f'{fields[index + 3].decode()} ({fields[index].decode()}:'
                           f'{fields[index + 1].decode()} {pattern})')
    return matches


class TrackedSourcesTest(unittest.TestCase):
    def test_no_tracked_file_is_matched_by_an_ignore_rule(self):
        listed = git('ls-files', '-z')
        self.assertEqual(listed.returncode, 0, listed.stderr.decode())
        paths = [path for path in listed.stdout.decode().split('\0') if path]
        self.assertEqual(ignored(paths), [])

    def test_every_pigeon_output_is_tracked_and_not_ignored(self):
        # Pigeon outputs are committed (the build does not run pigeon), unlike
        # build_runner's *.g.dart files, which the ignore rules exclude.
        outputs = []
        for config in sorted(NATIVE.glob('packages/*/pigeons/*.dart')):
            for found in re.finditer(r"dartOut:\s*'([^']+)'", config.read_text()):
                package = config.parent.parent
                outputs.append((package / found[1]).relative_to(ROOT).as_posix())
        self.assertTrue(outputs, 'no pigeon configuration found')
        tracked = set(git('ls-files', '-z', '--', *outputs).stdout.decode().split('\0'))
        self.assertEqual([path for path in outputs if path not in tracked], [])
        self.assertEqual(ignored(outputs), [])


if __name__ == '__main__':
    unittest.main()

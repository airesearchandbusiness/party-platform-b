"""Check the committed vendored sources against upstream.lock.json.

Usage: check_upstream_lock.py [REPOSITORY_ROOT]

- platform/ must hash to the upstream tree recorded in the lock while the lock
  marks it pristine. 17,000 imported files cannot be reviewed by eye, so an
  accidental or unwanted edit shows up here instead.
- The native client's submodules must point at the recorded commits and be
  fetched from the recorded repositories.

Only committed content (HEAD) is inspected, and nothing is fetched.
"""
from __future__ import annotations

import json
import os
import subprocess
import sys
from pathlib import Path

LOCK = 'upstream.lock.json'
PLATFORM = 'platform'
SUBMODULES = {
    'native_dart_sdk': 'clients/native/dart_sdk',
    'native_fluxer_core': 'clients/native/fluxer',
}


def git(root: Path, *args: str) -> str:
    # A git hook exports GIT_DIR, GIT_INDEX_FILE and friends, which override -C;
    # the repository to inspect is ROOT, whoever called us.
    env = {key: value for key, value in os.environ.items() if not key.startswith('GIT_')}
    done = subprocess.run(
        ['git', '-C', str(root), *args], capture_output=True, text=True, check=False, env=env
    )
    if done.returncode != 0:
        raise LookupError(done.stderr.strip() or f'git {" ".join(args)} failed')
    return done.stdout.strip()


def submodule_urls(root: Path) -> dict[str, str]:
    """Map submodule path to URL as committed in .gitmodules."""
    listing = git(root, 'config', '--blob', 'HEAD:.gitmodules', '--get-regexp', r'^submodule\..*\.(path|url)$')
    entries: dict[str, dict[str, str]] = {}
    for line in listing.splitlines():
        key, value = line.split(' ', 1)
        name, field = key[len('submodule.'):].rsplit('.', 1)
        entries.setdefault(name, {})[field] = value
    return {entry['path']: entry.get('url', '') for entry in entries.values() if 'path' in entry}


def check(root: Path) -> tuple[list[str], list[str]]:
    """Return (report lines, problems)."""
    report: list[str] = []
    problems: list[str] = []
    try:
        lock = json.loads(git(root, 'show', f'HEAD:{LOCK}'))
    except (LookupError, json.JSONDecodeError) as error:
        return report, [f'{LOCK} cannot be read from HEAD: {error}']

    platform = lock.get('platform', {})
    recorded = platform.get('tree', '')
    origin = f"{platform.get('repository')}@{str(platform.get('commit', ''))[:8]}"
    try:
        actual = git(root, 'rev-parse', '--verify', f'HEAD:{PLATFORM}')
    except LookupError as error:
        actual = ''
        problems.append(f'{PLATFORM}/ is not in HEAD: {error}')
    if not recorded:
        problems.append(f'{LOCK}: platform.tree is not recorded')
    elif actual == recorded:
        report.append(f'ok: {PLATFORM}/ is identical to {origin} (tree {recorded[:8]})')
        if platform.get('pristine') is False:
            problems.append(
                f'{LOCK}: platform.pristine is false although {PLATFORM}/ matches upstream; set it to true'
            )
    elif actual and platform.get('pristine') is False:
        report.append(
            f'note: {PLATFORM}/ carries local changes on top of {origin} '
            f'(tree {actual[:8]}, upstream {recorded[:8]})'
        )
    elif actual:
        problems.append(
            f'{PLATFORM}/ (tree {actual[:8]}) no longer matches {origin} (tree {recorded[:8]}). '
            f'Revert the change, or for a new import record its commit and tree in {LOCK}; '
            f'for deliberate local changes set platform.pristine to false.'
        )

    try:
        urls = submodule_urls(root)
    except LookupError as error:
        urls = {}
        problems.append(f'.gitmodules cannot be read from HEAD: {error}')
    for key, path in SUBMODULES.items():
        entry = lock.get(key, {})
        commit, repository = entry.get('commit', ''), entry.get('repository', '')
        try:
            fields = git(root, 'ls-tree', 'HEAD', '--', path).split()
        except LookupError as error:
            problems.append(f'{path}: {error}')
            continue
        if len(fields) < 3 or fields[1] != 'commit':
            problems.append(f'{path} is not a submodule in HEAD')
            continue
        if fields[2] != commit:
            problems.append(f'{path} points at {fields[2][:8]}, but {LOCK} records {commit[:8] or "nothing"}')
            continue
        expected_url = f'https://github.com/{repository}.git'
        if urls.get(path) != expected_url:
            problems.append(f'{path}: .gitmodules fetches {urls.get(path) or "nothing"}, expected {expected_url}')
            continue
        report.append(f'ok: {path} is pinned to {repository}@{commit[:8]}')
    return report, problems


def main(argv: list[str] | None = None) -> int:
    args = sys.argv[1:] if argv is None else argv
    if len(args) > 1:
        print('usage: check_upstream_lock.py [REPOSITORY_ROOT]', file=sys.stderr)
        return 2
    root = Path(args[0]) if args else Path(__file__).resolve().parents[1]
    report, problems = check(root)
    for line in report:
        print(line)
    for problem in problems:
        print(f'error: {problem}', file=sys.stderr)
    return 1 if problems else 0


if __name__ == '__main__':
    sys.exit(main())

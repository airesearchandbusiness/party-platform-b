"""Check the committed vendored sources against upstream.lock.json.

Usage: check_upstream_lock.py [REPOSITORY_ROOT]

- platform/ must hash to the upstream tree recorded in the lock while the lock
  marks it pristine. 17,000 imported files cannot be reviewed by eye, so an
  accidental or unwanted edit shows up here instead. Once local changes are
  declared (platform.pristine false), platform/ must hash to the tree recorded
  for them as platform.local_tree, so every further edit changes the lock too.
- The native client's submodules must point at the recorded commits and be
  fetched from the recorded repositories, and there must be no other submodule.

Committed content (HEAD) is compared, and nothing is fetched. Uncommitted
changes to the checked paths fail the check, because they are not what was
compared.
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


def git(root: Path, *args: str, strip: bool = True) -> str:
    # A git hook exports GIT_DIR, GIT_INDEX_FILE and friends, which override -C;
    # the repository to inspect is ROOT, whoever called us.
    env = {key: value for key, value in os.environ.items() if not key.startswith('GIT_')}
    done = subprocess.run(
        ['git', '-C', str(root), *args], capture_output=True, text=True, check=False, env=env
    )
    if done.returncode != 0:
        raise LookupError(done.stderr.strip() or f'git {" ".join(args)} failed')
    return done.stdout.strip() if strip else done.stdout


def submodule_urls(root: Path) -> dict[str, str]:
    """Map submodule path to URL as committed in .gitmodules."""
    listing = git(root, 'config', '-z', '--blob', 'HEAD:.gitmodules', '--get-regexp', r'^submodule\..*\.(path|url)$')
    entries: dict[str, dict[str, str]] = {}
    # With -z each record is KEY, newline, VALUE, NUL; names may contain spaces.
    for record in filter(None, listing.split('\0')):
        key, _, value = record.partition('\n')
        name, field = key[len('submodule.'):].rsplit('.', 1)
        entries.setdefault(name, {})[field] = value
    return {entry['path']: entry.get('url', '') for entry in entries.values() if 'path' in entry}


def gitlinks(root: Path) -> set[str]:
    """Every submodule path recorded in HEAD's tree, at any depth."""
    listing = git(root, 'ls-tree', '-r', '-z', '--full-tree', 'HEAD', strip=False)
    return {
        record.split('\t', 1)[1]
        for record in filter(None, listing.split('\0'))
        if record.startswith('160000 ')
    }


def uncommitted(root: Path) -> list[str]:
    """Working-tree or index changes to anything this check compares."""
    paths = [PLATFORM, LOCK, '.gitmodules', *SUBMODULES.values()]
    # New commits checked out in a submodule count; files inside one do not.
    listing = git(root, 'status', '--porcelain', '-z', '--ignore-submodules=dirty', '--', *paths, strip=False)
    records = iter(listing.split('\0'))
    changed = []
    for record in records:
        if len(record) > 3:
            changed.append(record[3:])
            if 'R' in record[:2] or 'C' in record[:2]:
                # The original path of a rename or copy, in the index (X) or
                # the work tree (Y, e.g. after `git add -N`).
                next(records, None)
    return changed


def check(root: Path) -> tuple[list[str], list[str]]:
    """Return (report lines, problems)."""
    report: list[str] = []
    problems: list[str] = []
    try:
        changed = uncommitted(root)
    except LookupError as error:
        changed = []
        problems.append(f'git status failed: {error}')
    if changed:
        problems.append(
            f'uncommitted changes to {", ".join(changed)}; this check compares HEAD only, '
            f'so commit or stash them first'
        )
    try:
        lock = json.loads(git(root, 'show', f'HEAD:{LOCK}'))
    except (LookupError, json.JSONDecodeError) as error:
        return report, [*problems, f'{LOCK} cannot be read from HEAD: {error}']
    if not isinstance(lock, dict):
        return report, [*problems, f'{LOCK} is not a JSON object']

    def section(key: str) -> dict | None:
        entry = lock.get(key, {})
        if isinstance(entry, dict):
            return entry
        problems.append(f'{LOCK}: {key} is not an object')
        return None

    platform = section('platform') or {}
    recorded = platform.get('tree', '')
    local = platform.get('local_tree', '')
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
        if not local:
            problems.append(
                f'{LOCK}: platform.local_tree is not recorded. Review the local changes, then record '
                f'`git rev-parse HEAD:{PLATFORM}` (tree {actual[:8]}) as platform.local_tree.'
            )
        elif actual != local:
            problems.append(
                f'{PLATFORM}/ (tree {actual[:8]}) does not match the local changes recorded in {LOCK} '
                f'(platform.local_tree {local[:8]}). Revert the change, or review it and record '
                f'the new tree as platform.local_tree.'
            )
        else:
            report.append(
                f'note: {PLATFORM}/ carries local changes on top of {origin} '
                f'(tree {actual[:8]} as recorded in platform.local_tree, upstream {recorded[:8]})'
            )
    elif actual:
        problems.append(
            f'{PLATFORM}/ (tree {actual[:8]}) no longer matches {origin} (tree {recorded[:8]}). '
            f'Revert the change, or for a new import record its commit and tree in {LOCK}; '
            f'for deliberate local changes set platform.pristine to false and record the '
            f'changed tree as platform.local_tree.'
        )

    try:
        urls = submodule_urls(root)
    except LookupError as error:
        urls = {}
        problems.append(f'.gitmodules cannot be read from HEAD: {error}')
    try:
        linked = gitlinks(root)
    except LookupError as error:
        linked = set()
        problems.append(f'HEAD cannot be listed: {error}')
    pinned = set(SUBMODULES.values())
    for path in sorted(linked - pinned):
        problems.append(f'{path} is a submodule in HEAD, but {LOCK} does not pin it')
    for path in sorted(set(urls) - linked - pinned):
        problems.append(f'.gitmodules declares {path}, which is not a submodule in HEAD and not pinned in {LOCK}')
    for key, path in SUBMODULES.items():
        entry = section(key)
        if entry is None:
            continue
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

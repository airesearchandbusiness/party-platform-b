import contextlib
import io
import json
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'scripts'))

import check_upstream_lock as lock_check

DART_SDK = 'd8c14063b1214c2ac4393cd10db99b0280940a73'
FLUXER_CORE = '95b3f206238d382366b2c6eafa1375a75e257597'
GITMODULES = '''[submodule "native-dart-sdk"]
	path = clients/native/dart_sdk
	url = https://github.com/fluxerapp/dart_sdk.git
[submodule "native-fluxer-core"]
	path = clients/native/fluxer
	url = https://github.com/fluxerapp/fluxer.git
	shallow = true
'''


def isolated_env():
    """The caller's environment without any GIT_* variable or user/system config.

    A git hook (notably in a linked worktree) exports absolute GIT_DIR and
    GIT_INDEX_FILE, which override -C: without this the fixtures below would
    be committed into the caller's repository.
    """
    env = {key: value for key, value in os.environ.items() if not key.startswith('GIT_')}
    env.update(GIT_CONFIG_GLOBAL=os.devnull, GIT_CONFIG_NOSYSTEM='1')
    return env


def run_git(root, *args):
    done = subprocess.run(
        ['git', '-C', str(root), '-c', 'user.name=test', '-c', 'user.email=test@example.invalid',
         '-c', 'commit.gpgsign=false', *args],
        capture_output=True, text=True, check=True, env=isolated_env(),
    )
    return done.stdout.strip()


class UpstreamLockTest(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.root = Path(folder.name) / 'repo'
        self.root.mkdir()
        self.pretend_to_run_inside_a_git_hook(Path(folder.name) / 'caller')
        self.git('init', '-q')
        (self.root / 'platform').mkdir()
        (self.root / 'platform' / 'README.md').write_text('upstream snapshot\n')
        (self.root / '.gitmodules').write_text(GITMODULES)
        self.git('add', '.')
        self.gitlink('clients/native/dart_sdk', DART_SDK)
        self.gitlink('clients/native/fluxer', FLUXER_CORE)
        self.commit()
        self.lock = {
            'platform': {
                'repository': 'fluxerapp/fluxer',
                'commit': '872ed5d0543317412e9d2a22a224fddd8089ce52',
                'tree': self.git('rev-parse', 'HEAD:platform'),
                'pristine': True,
            },
            'native_dart_sdk': {'repository': 'fluxerapp/dart_sdk', 'commit': DART_SDK},
            'native_fluxer_core': {'repository': 'fluxerapp/fluxer', 'commit': FLUXER_CORE},
        }
        self.write_lock()

    def pretend_to_run_inside_a_git_hook(self, caller):
        """Point GIT_* at a decoy repository for the whole test and check it stays untouched."""
        caller.mkdir()
        run_git(caller, 'init', '-q')
        (caller / 'work.txt').write_text('the caller\'s work\n')
        run_git(caller, 'add', 'work.txt')
        run_git(caller, 'commit', '-q', '-m', 'caller commit')
        before = (run_git(caller, 'rev-parse', 'HEAD'), run_git(caller, 'ls-files', '--stage'))
        hook_env = {
            'GIT_DIR': str(caller / '.git'),
            'GIT_INDEX_FILE': str(caller / '.git' / 'index'),
            'GIT_WORK_TREE': str(caller),
            'GIT_PREFIX': '',
        }
        # Cleanups run last-in first-out: restore the environment, then inspect the decoy.
        self.addCleanup(self.assert_caller_untouched, caller, before)
        patcher = mock.patch.dict(os.environ, hook_env)
        patcher.start()
        self.addCleanup(patcher.stop)

    def assert_caller_untouched(self, caller, before):
        after = (run_git(caller, 'rev-parse', 'HEAD'), run_git(caller, 'ls-files', '--stage'))
        self.assertEqual(after, before, 'the tests changed the repository named by GIT_DIR')

    def git(self, *args):
        return run_git(self.root, *args)

    def gitlink(self, path, commit):
        self.git('update-index', '--add', '--cacheinfo', f'160000,{commit},{path}')
        # A checkout leaves an empty directory for a submodule it does not fetch.
        (self.root / path).mkdir(parents=True, exist_ok=True)

    def commit(self):
        self.git('commit', '-q', '-m', 'state under test')

    def write_lock(self):
        (self.root / 'upstream.lock.json').write_text(json.dumps(self.lock))
        self.git('add', 'upstream.lock.json')
        self.commit()

    def problems(self):
        return lock_check.check(self.root)[1]

    def exit_code(self):
        with contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()):
            return lock_check.main([str(self.root)])

    def test_pristine_snapshot_and_pinned_submodules_pass(self):
        report, problems = lock_check.check(self.root)
        self.assertEqual(problems, [])
        self.assertEqual(len(report), 3)
        self.assertIn('platform/ is identical to fluxerapp/fluxer@872ed5d0', report[0])
        self.assertEqual(self.exit_code(), 0)

    def test_committed_platform_change_is_reported(self):
        (self.root / 'platform' / 'README.md').write_text('edited\n')
        self.git('add', 'platform')
        self.commit()
        problems = self.problems()
        self.assertEqual(len(problems), 1)
        self.assertIn('no longer matches fluxerapp/fluxer@872ed5d0', problems[0])
        self.assertEqual(self.exit_code(), 1)

    def declare_local_change(self):
        (self.root / 'platform' / 'patch.txt').write_text('party change\n')
        self.git('add', 'platform')
        index_tree = self.git('write-tree')
        self.lock['platform']['pristine'] = False
        self.lock['platform']['local_tree'] = self.git('rev-parse', f'{index_tree}:platform')
        self.write_lock()

    def test_declared_local_changes_are_noted_not_failed(self):
        self.declare_local_change()
        report, problems = lock_check.check(self.root)
        self.assertEqual(problems, [])
        self.assertIn('carries local changes', report[0])
        self.assertIn('platform.local_tree', report[0])

    def test_further_change_after_declared_local_changes_is_reported(self):
        self.declare_local_change()
        (self.root / 'platform' / 'README.md').unlink()
        (self.root / 'platform' / 'b.sh').write_text('echo unreviewed\n')
        self.git('add', '-A', 'platform')
        self.commit()
        problems = self.problems()
        self.assertEqual(len(problems), 1, problems)
        self.assertIn('does not match the local changes recorded', problems[0])
        self.assertEqual(self.exit_code(), 1)

    def test_local_changes_without_recorded_tree_are_reported(self):
        (self.root / 'platform' / 'patch.txt').write_text('party change\n')
        self.git('add', 'platform')
        self.lock['platform']['pristine'] = False
        self.write_lock()
        problems = self.problems()
        self.assertEqual(len(problems), 1, problems)
        self.assertIn('platform.local_tree is not recorded', problems[0])

    def test_stale_local_changes_flag_is_reported(self):
        self.lock['platform']['pristine'] = False
        self.write_lock()
        self.assertIn('set it to true', self.problems()[0])

    def test_missing_tree_record_is_reported(self):
        del self.lock['platform']['tree']
        self.write_lock()
        self.assertIn('platform.tree is not recorded', self.problems()[0])

    def test_moved_submodule_is_reported(self):
        self.gitlink('clients/native/dart_sdk', '1' * 40)
        self.commit()
        problems = self.problems()
        self.assertEqual(len(problems), 1)
        self.assertIn('clients/native/dart_sdk points at 11111111', problems[0])

    def test_submodule_fetched_from_another_repository_is_reported(self):
        (self.root / '.gitmodules').write_text(GITMODULES.replace('fluxerapp/dart_sdk', 'someone-else/dart_sdk'))
        self.git('add', '.gitmodules')
        self.commit()
        problems = self.problems()
        self.assertEqual(len(problems), 1)
        self.assertIn('expected https://github.com/fluxerapp/dart_sdk.git', problems[0])

    def test_submodule_replaced_by_plain_files_is_reported(self):
        self.git('rm', '-q', '--cached', 'clients/native/fluxer')
        (self.root / 'clients' / 'native' / 'fluxer').mkdir(parents=True, exist_ok=True)
        (self.root / 'clients' / 'native' / 'fluxer' / 'file.txt').write_text('vendored copy\n')
        self.git('add', 'clients/native/fluxer')
        self.commit()
        self.assertIn('clients/native/fluxer is not a submodule', self.problems()[0])

    def add_submodule(self, name, path, url, commit='2' * 40):
        with (self.root / '.gitmodules').open('a') as stream:
            stream.write(f'[submodule "{name}"]\n\tpath = {path}\n\turl = {url}\n')
        self.git('add', '.gitmodules')
        self.gitlink(path, commit)
        self.commit()

    def test_unrecorded_submodule_is_reported(self):
        self.add_submodule('extra', 'clients/native/extra', 'https://elsewhere.example/c.git')
        problems = self.problems()
        self.assertEqual(len(problems), 1, problems)
        self.assertIn('clients/native/extra is a submodule', problems[0])
        self.assertIn('does not pin it', problems[0])
        self.assertEqual(self.exit_code(), 1)

    def test_gitlink_without_gitmodules_entry_is_reported(self):
        self.gitlink('tools/hidden', '3' * 40)
        self.commit()
        problems = self.problems()
        self.assertEqual(len(problems), 1, problems)
        self.assertIn('tools/hidden is a submodule', problems[0])

    def test_gitmodules_entry_without_gitlink_is_reported(self):
        with (self.root / '.gitmodules').open('a') as stream:
            stream.write('[submodule "planned"]\n\tpath = vendor/planned\n\turl = https://elsewhere.example/p.git\n')
        self.git('add', '.gitmodules')
        self.commit()
        problems = self.problems()
        self.assertEqual(len(problems), 1, problems)
        self.assertIn('.gitmodules declares vendor/planned', problems[0])

    def test_submodule_name_with_spaces_is_read(self):
        (self.root / '.gitmodules').write_text(GITMODULES.replace('"native-dart-sdk"', '"native dart sdk"'))
        self.git('add', '.gitmodules')
        self.commit()
        self.assertEqual(self.problems(), [])

    def test_uncommitted_changes_are_reported(self):
        readme = self.root / 'platform' / 'README.md'
        cases = {
            'platform/README.md': lambda: readme.write_text('edited, not committed\n'),
            'platform/new.txt': lambda: ((self.root / 'platform' / 'new.txt').write_text('x\n'),
                                         self.git('add', 'platform/new.txt')),
            'platform/untracked.txt': lambda: (self.root / 'platform' / 'untracked.txt').write_text('x\n'),
            'upstream.lock.json': lambda: (self.root / 'upstream.lock.json').write_text('{}'),
            '.gitmodules': lambda: (self.root / '.gitmodules').write_text(''),
            'platform/RENAMED.md': lambda: self.git('mv', 'platform/README.md', 'platform/RENAMED.md'),
        }
        for path, change in cases.items():
            with self.subTest(path=path):
                change()
                problems = self.problems()
                self.assertEqual(len(problems), 1, problems)
                self.assertIn(f'uncommitted changes to {path};', problems[0])
                self.assertEqual(self.exit_code(), 1)
                self.git('reset', '-q', '--hard')
                self.git('clean', '-q', '-fd')
                self.assertEqual(self.problems(), [])

    def test_rename_in_the_work_tree_column_is_reported_by_its_new_path(self):
        readme = self.root / 'platform' / 'README.md'
        readme.rename(self.root / 'platform' / 'MOVED.md')
        self.git('add', '-N', 'platform/MOVED.md')
        status = lock_check.git(self.root, 'status', '--porcelain', '--', 'platform', strip=False)
        self.assertEqual(status[:2], ' R', status)
        problems = self.problems()
        self.assertEqual(len(problems), 1, problems)
        self.assertIn('uncommitted changes to platform/MOVED.md;', problems[0])

    def check_out_submodule(self, path):
        """Make path a real checkout whose HEAD is pinned by the gitlink and the lock."""
        checkout = self.root / path
        run_git(checkout, 'init', '-q')
        (checkout / 'core.txt').write_text('core\n')
        run_git(checkout, 'add', 'core.txt')
        run_git(checkout, 'commit', '-q', '-m', 'pinned')
        head = run_git(checkout, 'rev-parse', 'HEAD')
        self.git('update-index', '--cacheinfo', f'160000,{head},{path}')
        self.lock['native_fluxer_core']['commit'] = head
        self.write_lock()
        self.assertEqual(self.problems(), [])
        return checkout

    def test_files_inside_a_pinned_submodule_are_ignored(self):
        checkout = self.check_out_submodule('clients/native/fluxer')
        (checkout / 'core.txt').write_text('edited inside the submodule\n')
        (checkout / 'untracked.txt').write_text('x\n')
        self.assertEqual(self.problems(), [])
        self.assertEqual(self.exit_code(), 0)

    def test_submodule_at_an_uncommitted_commit_is_reported(self):
        checkout = self.check_out_submodule('clients/native/fluxer')
        (checkout / 'core.txt').write_text('a newer commit\n')
        run_git(checkout, 'commit', '-q', '-am', 'not pinned')
        problems = self.problems()
        self.assertEqual(len(problems), 1, problems)
        self.assertIn('uncommitted changes to clients/native/fluxer;', problems[0])
        self.assertEqual(self.exit_code(), 1)

    def test_malformed_lock_entries_are_reported(self):
        self.lock['native_dart_sdk'] = None
        self.write_lock()
        problems = self.problems()
        self.assertEqual(len(problems), 1, problems)
        self.assertIn('native_dart_sdk is not an object', problems[0])
        (self.root / 'upstream.lock.json').write_text('[]')
        self.git('add', 'upstream.lock.json')
        self.commit()
        self.assertIn('is not a JSON object', self.problems()[0])

    def test_unreadable_lock_is_reported(self):
        (self.root / 'upstream.lock.json').write_text('{not json')
        self.git('add', 'upstream.lock.json')
        self.commit()
        self.assertIn('cannot be read from HEAD', self.problems()[0])


if __name__ == '__main__':
    unittest.main()

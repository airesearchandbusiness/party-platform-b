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

    def test_declared_local_changes_are_noted_not_failed(self):
        (self.root / 'platform' / 'patch.txt').write_text('party change\n')
        self.git('add', 'platform')
        self.lock['platform']['pristine'] = False
        self.write_lock()
        report, problems = lock_check.check(self.root)
        self.assertEqual(problems, [])
        self.assertIn('carries local changes', report[0])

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
        (self.root / 'clients' / 'native' / 'fluxer').mkdir(parents=True)
        (self.root / 'clients' / 'native' / 'fluxer' / 'file.txt').write_text('vendored copy\n')
        self.git('add', 'clients/native/fluxer')
        self.commit()
        self.assertIn('clients/native/fluxer is not a submodule', self.problems()[0])

    def test_unreadable_lock_is_reported(self):
        (self.root / 'upstream.lock.json').write_text('{not json')
        self.git('add', 'upstream.lock.json')
        self.commit()
        self.assertIn('cannot be read from HEAD', self.problems()[0])


if __name__ == '__main__':
    unittest.main()

"""Policy checks for the project's own workflows (not the imported upstream ones)."""
import json
import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
WORKFLOWS = sorted((ROOT / '.github' / 'workflows').glob('*.yml'))
USES = re.compile(r'^\s*(?:-\s*)?uses:\s*(\S+)', re.MULTILINE)
RUN_COMMAND = re.compile(r'(?:^|[\s;&|(])(?:python3?|bash|sh)\s+((?:scripts|tests|deploy)/[\w./-]+)')


class WorkflowPolicyTest(unittest.TestCase):
    def test_workflows_are_found(self):
        self.assertGreaterEqual(len(WORKFLOWS), 5)

    def test_actions_are_pinned_to_a_full_commit(self):
        for workflow in WORKFLOWS:
            for action in USES.findall(workflow.read_text()):
                if action.startswith('./'):
                    continue
                with self.subTest(workflow=workflow.name, action=action):
                    self.assertRegex(action, r'@[0-9a-f]{40}$', 'a tag or branch can be moved by its owner')

    def test_workflows_act_on_the_repository_they_run_in(self):
        # A literal owner/name breaks forks: their token cannot reach the other repository.
        for workflow in WORKFLOWS:
            for line in workflow.read_text().splitlines():
                if line.strip().startswith('GH_REPO:'):
                    with self.subTest(workflow=workflow.name):
                        self.assertEqual(line.split(':', 1)[1].strip(), '${{ github.repository }}')

    def test_checkouts_do_not_keep_the_token(self):
        for workflow in WORKFLOWS:
            text = workflow.read_text()
            with self.subTest(workflow=workflow.name):
                self.assertEqual(
                    len(re.findall(r'uses:\s*actions/checkout@', text)),
                    len(re.findall(r'persist-credentials:\s*false', text)),
                )

    def test_inputs_and_secrets_never_reach_a_shell_as_text(self):
        # ${{ }} inside run: is pasted into the script before the shell parses it.
        for workflow in WORKFLOWS:
            in_run, indent = False, 0
            for number, line in enumerate(workflow.read_text().splitlines(), 1):
                stripped = line.lstrip()
                depth = len(line) - len(stripped)
                if in_run and stripped and depth <= indent:
                    in_run = False
                if re.match(r'(-\s*)?run:', stripped):
                    in_run, indent = True, depth + (2 if stripped.startswith('-') else 0)
                    body = stripped.split('run:', 1)[1]
                else:
                    body = line if in_run else ''
                with self.subTest(workflow=workflow.name, line=number):
                    self.assertNotIn('${{', body)

    def test_referenced_repository_scripts_exist(self):
        for workflow in WORKFLOWS:
            for path in RUN_COMMAND.findall(workflow.read_text()):
                with self.subTest(workflow=workflow.name, path=path):
                    self.assertTrue((ROOT / path).is_file(), f'{path} is missing')



class AndroidSmokeWorkflowTest(unittest.TestCase):
    WORKFLOW = ROOT / '.github' / 'workflows' / 'android-smoke.yml'
    REQUIREMENTS = ROOT / 'scripts' / 'android_smoke_requirements.txt'

    def test_uiautomator2_is_installed_from_hashed_pins(self):
        text = self.WORKFLOW.read_text()
        self.assertIn('pip install --require-hashes -r scripts/android_smoke_requirements.txt', text)
        self.assertNotRegex(text, r'pip install (?!--require-hashes)', 'every install goes through the hashed file')
        requirements = re.sub(r'\\\n\s*', ' ', self.REQUIREMENTS.read_text())
        pins = [line for line in requirements.splitlines() if line and not line.startswith('#')]
        self.assertTrue(any(line.startswith('uiautomator2==') for line in pins))
        for line in pins:
            with self.subTest(line=line.split()[0]):
                self.assertTrue(re.fullmatch(r'[\w.-]+==\S+(\s+--hash=sha256:[0-9a-f]{64})+', line.strip()))

    def test_uiautomator2_is_not_the_release_without_a_device_server(self):
        # 3.8.0's wheel has no assets/u2.apk, so connect() fails on every run.
        self.assertNotIn('uiautomator2==3.8.0', self.REQUIREMENTS.read_text())

    def test_install_is_checked_before_the_emulator_boots(self):
        text = self.WORKFLOW.read_text()
        check = text.index('python3 scripts/android_login_smoke.py --check-install')
        self.assertLess(check, text.index('android-emulator-runner'))
        self.assertLess(text.index('--require-hashes'), check)

    def test_original_alpha_is_fetched_from_the_project_repository(self):
        # Forks do not inherit releases, so GH_REPO (the repository the run is in)
        # has no v0.1.0-alpha.1 there; the release lives in the project repository.
        text = self.WORKFLOW.read_text()
        download = next(line for line in text.splitlines() if 'gh release download v0.1.0-alpha.1' in line)
        self.assertIn('--repo "$alpha_repo"', download)
        self.assertIn('alpha_repo=$(jq -r .repository upstream.lock.json)', text)
        lock = json.loads((ROOT / 'upstream.lock.json').read_text())
        self.assertRegex(lock['repository'], r'^[\w.-]+/[\w.-]+$')
        self.assertIn('pass build_run', text, 'a failed download names the way out')


if __name__ == '__main__':
    unittest.main()

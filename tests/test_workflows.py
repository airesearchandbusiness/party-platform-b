"""Policy checks for the project's own workflows (not the imported upstream ones).

The workflows are parsed as YAML, so a rule holds however a step is spelled:
flow mappings, quoted keys and .yaml files are read the way GitHub reads them.
"""
import re
import tempfile
import unittest
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parents[1]
FULL_COMMIT = re.compile(r'@[0-9a-f]{40}$')
# Action inputs that the action runs as shell or script code.
SCRIPT_INPUTS = ('script',)
# A repository file run as a program: `python3 -I scripts/x.py`, `bash tool/x.sh`, `./scripts/x.sh`.
RUN_COMMAND = re.compile(
    r'(?:(?<![\w/.-])(?:python3?|bash|sh|dart)(?:\s+-[\w-]+)*\s+|(?<![\w/.-])\./)'
    r'([\w.-]+(?:/[\w.-]+)+\.(?:py|sh|dart))'
)
LITERAL_REPO = re.compile(r'(?:--repo|-R)[=\s]+["\']?[\w.-]+/[\w.-]+')
# Code built from a variable: text passed safely through env: would run as shell code again.
SHELL_FROM_TEXT = re.compile(r'(?<![\w-])eval\s|(?<![\w-])(?:ba)?sh\s+-c\s+["\']?\$')


def workflow_files(root):
    """Every file GitHub runs as a workflow or local action under root/.github."""
    files = [path for pattern in ('*.yml', '*.yaml') for path in (root / '.github' / 'workflows').glob(pattern)]
    actions = root / '.github' / 'actions'
    if actions.is_dir():
        files += [path for pattern in ('action.yml', 'action.yaml') for path in actions.rglob(pattern)]
    return sorted(files)


WORKFLOWS = workflow_files(ROOT)


def load(path):
    with path.open(encoding='utf-8') as stream:
        document = yaml.safe_load(stream)
    if not isinstance(document, dict):
        raise AssertionError(f'{path.name} is not a YAML mapping')
    return document


def steps(document):
    """Yield (location, step, job) for every step and reusable-workflow job."""
    for job_id, job in (document.get('jobs') or {}).items():
        if 'uses' in job:
            yield f'jobs.{job_id}', job, job
        for index, step in enumerate(job.get('steps') or []):
            yield f'jobs.{job_id}.steps[{index}]', step, job
    runs = document.get('runs')
    if isinstance(runs, dict):
        for index, step in enumerate(runs.get('steps') or []):
            yield f'runs.steps[{index}]', step, runs


def env_blocks(document):
    yield 'env', document.get('env') or {}
    for job_id, job in (document.get('jobs') or {}).items():
        yield f'jobs.{job_id}.env', job.get('env') or {}
    for location, step, _ in steps(document):
        yield f'{location}.env', step.get('env') or {}


def shell_texts(step):
    """Code a step hands to a shell: its run body and script-carrying action inputs."""
    if 'run' in step:
        yield 'run', str(step['run'])
    for key, value in (step.get('with') or {}).items():
        if key in SCRIPT_INPUTS:
            yield f'with.{key}', str(value)


def default_directory(owner):
    return ((owner.get('defaults') or {}).get('run') or {}).get('working-directory')


def working_directory(root, document, step, job):
    directory = step.get('working-directory') or default_directory(job) or default_directory(document)
    return root / directory if directory else root


def violations(document, root=ROOT):
    """Yield (rule, location, detail) for every policy break in one parsed workflow."""
    if 'runs' not in document:
        if not document.get('jobs'):
            yield 'structure', 'jobs', 'no jobs'
        for job_id, job in (document.get('jobs') or {}).items():
            if not ('uses' in job or job.get('steps')):
                yield 'structure', f'jobs.{job_id}', 'no steps'
    for location, env in env_blocks(document):
        # A literal owner/name breaks forks: their token cannot reach the other repository.
        if 'GH_REPO' in env and env['GH_REPO'] != '${{ github.repository }}':
            yield 'repository', location, env['GH_REPO']
    for location, step, job in steps(document):
        action = str(step.get('uses') or '')
        if action and not action.startswith('./'):
            pinned = '@sha256:' in action if action.startswith('docker://') else FULL_COMMIT.search(action)
            if not pinned:
                yield 'pinned', location, f'{action}: a tag or branch can be moved by its owner'
        if action.startswith('actions/checkout@') and (step.get('with') or {}).get('persist-credentials') is not False:
            yield 'token', location, 'checkout must set persist-credentials: false'
        for key, text in shell_texts(step):
            # ${{ }} in run: or a script input is pasted into the code before the shell parses it.
            if '${{' in text:
                yield 'expression', f'{location}.{key}', 'pass the value through env: instead'
            if SHELL_FROM_TEXT.search(text):
                yield 'expression', f'{location}.{key}', 'text from a variable is run as code'
            if LITERAL_REPO.search(text):
                yield 'repository', f'{location}.{key}', LITERAL_REPO.search(text)[0]
            for path in RUN_COMMAND.findall(text):
                # A path that climbs out of the directory follows a `cd` the test does not trace.
                if not path.startswith('../') and not (working_directory(root, document, step, job) / path).is_file():
                    yield 'script', f'{location}.{key}', f'{path} is missing'


class WorkflowPolicyTest(unittest.TestCase):
    def test_workflows_are_found(self):
        self.assertGreaterEqual(len(WORKFLOWS), 5)

    def test_project_workflows_follow_the_policy(self):
        for path in WORKFLOWS:
            with self.subTest(file=str(path.relative_to(ROOT))):
                self.assertEqual(list(violations(load(path))), [])


def parse(steps_yaml, defaults=''):
    return yaml.safe_load(f'on: push\njobs:\n  a:\n    runs-on: x\n{defaults}    steps:\n{steps_yaml}')


def rules(document):
    return [rule for rule, _, _ in violations(document)]


class PolicyCatchesEvasionTest(unittest.TestCase):
    """Spellings that GitHub accepts must not slip past the rules."""

    def test_flow_mappings_and_quoted_keys_are_read(self):
        document = parse(
            '      - { uses: some-owner/some-action@main }\n'
            '      - "uses": actions/setup-node@v4\n'
            '      - "run": echo ${{ inputs.what }}\n'
            '      - run : echo ${{ github.event.inputs.what }}\n'
        )
        self.assertEqual(rules(document), ['pinned', 'pinned', 'expression', 'expression'])

    def test_a_comment_does_not_stand_in_for_persist_credentials(self):
        document = parse(
            f'      - uses: actions/checkout@{"0" * 40}\n'
            '        # persist-credentials: false\n'
            f'      - uses: actions/checkout@{"0" * 40}\n'
            '        with:\n          persist-credentials: "false"\n'
            f'      - uses: actions/checkout@{"0" * 40}\n'
            '        with:\n          persist-credentials: false\n'
        )
        self.assertEqual(rules(document), ['token', 'token'])

    def test_script_inputs_are_shell(self):
        document = parse(
            f'      - uses: reactivecircus/android-emulator-runner@{"0" * 40}\n'
            '        with:\n          script: |\n            echo ${{ inputs.what }}\n'
        )
        self.assertEqual(rules(document), ['expression'])

    def test_text_from_env_is_not_run_as_code(self):
        document = parse(
            '      - env:\n          WHAT: ${{ inputs.what }}\n        run: eval "$WHAT"\n'
            '      - run: bash -c "$WHAT"\n'
            '      - run: echo "$WHAT"\n'
        )
        self.assertEqual(rules(document), ['expression', 'expression'])

    def test_scripts_run_with_options_or_by_path_must_exist(self):
        document = parse(
            '      - run: python3 -I scripts/missing.py && ./scripts/also_missing.sh\n'
            '      - run: python3 -I scripts/release_artifacts.py in out\n'
            '      - run: bash tool/fdroid/build.sh\n'
            '        working-directory: clients/native\n'
        )
        self.assertEqual(rules(document), ['script', 'script'])

    def test_literal_repository_in_a_command_or_env(self):
        document = parse(
            '      - run: gh release download --repo someone/party-platform\n'
            '      - run: gh release download --repo "$GH_REPO"\n'
            '      - env:\n          GH_REPO: someone/party-platform\n        run: gh release list\n'
        )
        self.assertEqual(sorted(rules(document)), ['repository', 'repository'])

    def test_yaml_extension_and_local_actions_are_read(self):
        with tempfile.TemporaryDirectory() as scratch:
            root = Path(scratch)
            (root / '.github/workflows').mkdir(parents=True)
            (root / '.github/actions/setup').mkdir(parents=True)
            for name in ('.github/workflows/a.yml', '.github/workflows/b.yaml', '.github/actions/setup/action.yaml'):
                (root / name).write_text('runs:\n  using: composite\n  steps:\n    - uses: actions/checkout@v4\n')
            found = workflow_files(root)
            self.assertEqual([path.name for path in found], ['action.yaml', 'a.yml', 'b.yaml'])
            self.assertEqual([rules(load(path)) for path in found], [['pinned', 'token']] * 3)


if __name__ == '__main__':
    unittest.main()

"""Policy checks for the project's own workflows (not the imported upstream ones).

The workflows are parsed as YAML, so a rule holds however a step is spelled:
flow mappings, quoted keys and .yaml files are read the way GitHub reads them.
"""
import json
import re
import tempfile
import unittest
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parents[1]
WORKFLOW_DIR = ROOT / '.github' / 'workflows'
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

    def test_checks_install_the_yaml_parser_these_tests_need(self):
        # The runner image does not promise PyYAML for its system python3, which runs these tests.
        commands = [str(step.get('run') or '') for step in load(WORKFLOW_DIR / 'ci.yml')['jobs']['integration']['steps']]
        tests = next(i for i, text in enumerate(commands) if 'unittest discover -s tests' in text)
        installs = [i for i, text in enumerate(commands) if re.search(r'python3 -m pip install .*\bpyyaml==\d+\.\d+\.\d+\b', text)]
        self.assertTrue(installs and installs[0] < tests, 'ci.yml must install a pinned PyYAML before the unittest step')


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


# --- Running workflow steps against a fake gh -------------------------------------

FAKE_GH = r"""#!/usr/bin/env python3
import json, os, sys
from pathlib import Path
argv = sys.argv[1:]
with open(os.environ['FAKE_GH_LOG'], 'a') as log:
    log.write(json.dumps(argv) + '\n')
for rule in json.loads(Path(os.environ['FAKE_GH_RULES']).read_text()):
    pattern = rule['argv']
    length_ok = len(argv) >= len(pattern) if rule.get('prefix') else len(argv) == len(pattern)
    if length_ok and all(p in ('*', a) for p, a in zip(pattern, argv)):
        for name, content in rule.get('files', {}).items():
            Path(name).parent.mkdir(parents=True, exist_ok=True)
            Path(name).write_text(content)
        sys.stdout.write(rule.get('stdout', ''))
        sys.stderr.write(rule.get('stderr', ''))
        sys.exit(rule.get('exit', 0))
sys.stderr.write('unexpected gh call: %r\n' % argv)
sys.exit(97)
"""


def gh(*argv, stdout='', stderr='', exit=0, files=None, prefix=False):
    """A canned answer for one gh command line ('*' matches any one argument).

    With prefix=True the rule also matches longer command lines that start with argv.
    """
    return {'argv': list(argv), 'stdout': stdout, 'stderr': stderr, 'exit': exit,
            'files': files or {}, 'prefix': prefix}


def find_step(workflow, job, name):
    document = load(WORKFLOW_DIR / workflow)
    job_spec = document['jobs'][job]
    for step in job_spec['steps']:
        if step.get('name') == name:
            return document, job_spec, step
    raise AssertionError(f'{workflow}: no step named {name!r} in {job}')


class StepRun:
    def __init__(self, result, calls, scratch):
        self.returncode = result.returncode
        self.output = result.stdout + result.stderr
        self.calls = calls
        self.scratch = scratch
        self.directory = scratch / 'work'


def run_step(workflow, job, name, env, rules, files=None, tools=None):
    """Run one step's shell body in a scratch directory with gh replaced by canned answers.

    Constant env values from the workflow, job and step are applied; values built from
    ${{ }} must be given in env. files are created in the scratch directory first, tools
    are extra executables (name -> script text) put on PATH.
    """
    import json
    import os
    import subprocess
    document, job_spec, step = find_step(workflow, job, name)
    scratch = Path(tempfile.mkdtemp(prefix='workflow-step-'))
    bin_dir = scratch / '.bin'
    bin_dir.mkdir()
    work = scratch / 'work'
    work.mkdir()
    for tool, text in {'gh': FAKE_GH, **(tools or {})}.items():
        (bin_dir / tool).write_text(text)
        (bin_dir / tool).chmod(0o755)
    for relative, content in (files or {}).items():
        (work / relative).parent.mkdir(parents=True, exist_ok=True)
        (work / relative).write_text(content)
    (scratch / 'rules.json').write_text(json.dumps(rules))
    environment = {'PATH': f'{bin_dir}:{os.environ["PATH"]}', 'HOME': str(scratch), 'LANG': 'C.UTF-8'}
    for block in (document.get('env'), job_spec.get('env'), step.get('env')):
        for key, value in (block or {}).items():
            if '${{' not in str(value):
                environment[key] = str(value)
    environment.update(env)
    environment.update(FAKE_GH_LOG=str(scratch / 'calls.jsonl'), FAKE_GH_RULES=str(scratch / 'rules.json'))
    (scratch / 'step.sh').write_text(step['run'])
    result = subprocess.run(
        ['bash', '--noprofile', '--norc', '-e', str(scratch / 'step.sh')],
        cwd=work, env=environment, capture_output=True, text=True, timeout=60,
    )
    log = scratch / 'calls.jsonl'
    calls = [json.loads(line) for line in log.read_text().splitlines()] if log.exists() else []
    return StepRun(result, calls, scratch)



class StepTestCase(unittest.TestCase):
    workflow = job = None

    def run_step(self, name, env, rules, **options):
        import shutil
        run = run_step(self.workflow, self.job, name, env, rules, **options)
        self.addCleanup(shutil.rmtree, run.scratch, ignore_errors=True)
        return run

    def assertFails(self, run, message):
        self.assertNotEqual(run.returncode, 0, run.output)
        self.assertIn(message, run.output)

    def assertPasses(self, run):
        self.assertEqual(run.returncode, 0, run.output)


SHA = '1' * 40
OTHER_SHA = '2' * 40
TAG_OBJECT = '3' * 40
REPO = 'owner/party'
TAG = 'v0.1.1-alpha.1'
NOTES = f'docs/RELEASE-{TAG}.md'
TAG_JQ = '.object.type + " " + .object.sha'
TAG_REF = f'repos/{REPO}/git/ref/tags/{TAG}'
NO_TAG = gh('api', TAG_REF, '--jq', TAG_JQ, exit=1, stderr='gh: Not Found (HTTP 404)\n')
RELEASE_VIEW = ('release', 'view', TAG, '--json', 'isDraft', '--jq', '.isDraft')
NO_RELEASE = gh(*RELEASE_VIEW, exit=1, stderr='release not found\n')
DRAFT_RELEASE = gh(*RELEASE_VIEW, stdout='true\n')
PUBLISHED_RELEASE = gh(*RELEASE_VIEW, stdout='false\n')
RELEASE_ERROR = gh(*RELEASE_VIEW, exit=1, stderr='HTTP 502: Bad Gateway\n')
PUBLISH_ENV = {'GH_REPO': REPO, 'BUILD_RUN': '123', 'BUILD_SHA': SHA, 'RELEASE_TAG': TAG,
               'NOTES_FILE': NOTES, 'GITHUB_REF_NAME': 'main'}


def tag_at(*objects):
    """Answers for a tag ref that peels through annotated tag objects to its last object."""
    rules = [gh('api', TAG_REF, '--jq', TAG_JQ, stdout=objects[0] + '\n')]
    for current, following in zip(objects, objects[1:]):
        rules.append(gh('api', f'repos/{REPO}/git/tags/{current.split()[1]}', '--jq', TAG_JQ, stdout=following + '\n'))
    return rules


class PublishInputsTest(StepTestCase):
    workflow, job = 'publish-alpha.yml', 'publish'
    step = 'Check inputs before downloading anything'

    def check(self, rules, env=None, files=None):
        return self.run_step(self.step, {**PUBLISH_ENV, **(env or {})}, rules,
                             files={NOTES: 'Notes\n'} if files is None else files)

    def test_new_tag_with_its_own_notes_passes(self):
        self.assertPasses(self.check([NO_RELEASE, NO_TAG]))

    def test_notes_of_another_release_are_refused(self):
        # The defaults name one release twice; changing only the tag must not publish old notes.
        run = self.check([NO_RELEASE, NO_TAG], env={'RELEASE_TAG': 'v0.1.2-alpha.1'})
        self.assertFails(run, 'notes_file must be docs/RELEASE-v0.1.2-alpha.1.md')

    def test_notes_outside_docs_are_refused(self):
        run = self.check([NO_RELEASE, NO_TAG], env={'NOTES_FILE': '/etc/hostname'})
        self.assertFails(run, f'notes_file must be {NOTES}')

    def test_notes_path_that_is_a_directory_is_refused(self):
        run = self.check([NO_RELEASE, NO_TAG], files={f'{NOTES}/inside': 'x'})
        self.assertFails(run, f'Release notes {NOTES} are missing')

    def test_existing_release_is_refused(self):
        for tag in ([NO_TAG], tag_at(f'commit {SHA}')):
            self.assertFails(self.check([PUBLISHED_RELEASE, *tag]), f'Release {TAG} already exists')

    def test_prepared_draft_is_accepted_with_or_without_its_tag(self):
        # GitHub creates a draft's tag only when the draft is published.
        self.assertPasses(self.check([DRAFT_RELEASE, NO_TAG]))
        self.assertPasses(self.check([DRAFT_RELEASE, *tag_at(f'commit {SHA}')]))

    def test_draft_does_not_excuse_a_tag_at_another_commit(self):
        run = self.check([DRAFT_RELEASE, *tag_at(f'commit {OTHER_SHA}')])
        self.assertFails(run, f'Tag {TAG} already exists at {OTHER_SHA}, not at {SHA}')

    def test_release_lookup_failure_is_not_taken_as_absence(self):
        self.assertFails(self.check([RELEASE_ERROR, NO_TAG]), f'Could not check whether release {TAG} exists')

    def test_tag_at_another_commit_is_refused(self):
        # GitHub would ignore --target and publish the new binaries at the old tag's commit.
        run = self.check([NO_RELEASE, *tag_at(f'commit {OTHER_SHA}')])
        self.assertFails(run, f'Tag {TAG} already exists at {OTHER_SHA}, not at {SHA}')

    def test_annotated_tag_at_another_commit_is_refused(self):
        run = self.check([NO_RELEASE, *tag_at(f'tag {TAG_OBJECT}', f'commit {OTHER_SHA}')])
        self.assertFails(run, f'already exists at {OTHER_SHA}')

    def test_leftover_tag_at_the_reviewed_commit_is_accepted(self):
        self.assertPasses(self.check([NO_RELEASE, *tag_at(f'tag {TAG_OBJECT}', f'commit {SHA}')]))

    def test_tag_lookup_failure_is_not_taken_as_absence(self):
        rules = [NO_RELEASE, gh('api', TAG_REF, '--jq', TAG_JQ, exit=1, stderr='gh: Server Error (HTTP 502)\n')]
        self.assertFails(self.check(rules), f'Could not check whether tag {TAG} exists')


class PublishReleaseTest(StepTestCase):
    workflow, job = 'publish-alpha.yml', 'publish'
    step = 'Publish prerelease'
    CREATE_TAG = gh('api', '-X', 'POST', f'repos/{REPO}/git/refs', '-f', f'ref=refs/tags/{TAG}', '-f', f'sha={SHA}')
    TAG_TAKEN = dict(CREATE_TAG, exit=1, stdout='', stderr='gh: Reference already exists (HTTP 422)\n')
    CREATE_RELEASE = gh('release', 'create', TAG, 'release/Party-Android.apk', prefix=True)

    UPLOAD = gh('release', 'upload', TAG, 'release/Party-Android.apk', '--clobber')
    EDIT = gh('release', 'edit', TAG, prefix=True)

    def publish(self, rules, release=NO_RELEASE):
        return self.run_step(self.step, PUBLISH_ENV, [*rules, release],
                             files={NOTES: 'Notes\n', 'release/Party-Android.apk': 'apk'})

    def test_release_is_created_on_a_tag_made_at_the_reviewed_commit(self):
        run = self.publish([self.CREATE_TAG, *tag_at(f'commit {SHA}'), self.CREATE_RELEASE])
        self.assertPasses(run)
        create = run.calls[-1]
        self.assertEqual(create[:4], ['release', 'create', TAG, 'release/Party-Android.apk'])
        self.assertIn('--verify-tag', create)
        self.assertNotIn('--target', create)
        self.assertEqual(run.calls[0], self.CREATE_TAG['argv'])

    def draft_rules(self, *assets):
        view = gh('release', 'view', TAG, '--json', 'assets', '--jq', '.assets[].name',
                  stdout=''.join(f'{name}\n' for name in assets))
        return [self.CREATE_TAG, *tag_at(f'commit {SHA}'), view, self.UPLOAD, self.EDIT, self.CREATE_RELEASE]

    def test_draft_is_filled_then_published_at_the_reviewed_commit(self):
        # The second case is a run interrupted between upload and publishing.
        for assets in ((), ('Party-Android.apk',)):
            with self.subTest(assets=assets):
                run = self.publish(self.draft_rules(*assets), release=DRAFT_RELEASE)
                self.assertPasses(run)
                # The draft may have had no tag: it must exist, at the reviewed commit, before publishing.
                self.assertEqual(run.calls[0], self.CREATE_TAG['argv'])
                self.assertEqual(run.calls[-2], self.UPLOAD['argv'])
                edit = run.calls[-1]
                self.assertEqual(edit[:3], ['release', 'edit', TAG])
                for option in ('--draft=false', '--prerelease', '--verify-tag'):
                    self.assertIn(option, edit)
                self.assertEqual(edit[edit.index('--notes-file') + 1], NOTES)
                self.assertNotIn('create', [call[1] for call in run.calls if call[0] == 'release'])

    def test_draft_with_a_file_of_another_origin_is_not_published(self):
        run = self.publish(self.draft_rules('Party-Android.apk', 'Other.exe'), release=DRAFT_RELEASE)
        self.assertFails(run, f'Draft {TAG} has a file this build did not make: Other.exe')
        self.assertFalse({'upload', 'edit', 'create'} & {call[1] for call in run.calls if call[0] == 'release'})

    def test_failed_upload_leaves_the_draft_unpublished(self):
        rules = [dict(rule, exit=1) if rule is self.UPLOAD else rule for rule in self.draft_rules()]
        run = self.publish(rules, release=DRAFT_RELEASE)
        self.assertNotEqual(run.returncode, 0)
        self.assertNotIn('edit', [call[1] for call in run.calls if call[0] == 'release'])

    def test_release_published_in_the_meantime_is_not_changed(self):
        run = self.publish(self.draft_rules(), release=PUBLISHED_RELEASE)
        self.assertFails(run, f'Release {TAG} is already published')
        self.assertFalse({'upload', 'edit', 'create'} & {call[1] for call in run.calls if call[0] == 'release'})

    def test_release_lookup_error_publishes_nothing(self):
        run = self.publish(self.draft_rules(), release=RELEASE_ERROR)
        self.assertFails(run, f'Could not check whether release {TAG} exists')
        self.assertFalse({'upload', 'edit', 'create'} & {call[1] for call in run.calls if call[0] == 'release'})

    def test_tag_made_elsewhere_in_the_meantime_stops_the_release(self):
        run = self.publish([self.TAG_TAKEN, *tag_at(f'commit {OTHER_SHA}'), self.CREATE_RELEASE])
        self.assertFails(run, f'Tag {TAG} is at {OTHER_SHA}, not at {SHA}')
        self.assertNotIn('create', [call[1] for call in run.calls if call[0] == 'release'])

    def test_tag_creation_error_stops_the_release(self):
        failed = dict(self.CREATE_TAG, exit=1, stderr='gh: Resource not accessible by integration (HTTP 403)\n')
        run = self.publish([failed, *tag_at(f'commit {SHA}'), self.CREATE_RELEASE])
        self.assertFails(run, 'HTTP 403')
        self.assertEqual(len(run.calls), 1)



def run_record(**changes):
    import json
    record = {'conclusion': 'success', 'head_sha': SHA, 'path': '.github/workflows/build-apps.yml',
              'event': 'workflow_dispatch', 'head_branch': 'main', 'head_repository': {'full_name': REPO}}
    return json.dumps({**record, **changes})


def check_run(workflow, **changes):
    """One entry of the workflow runs list for Client checks or Checks at the reviewed commit."""
    record = {'conclusion': 'success', 'head_sha': SHA, 'path': f'.github/workflows/{workflow}',
              'event': 'push', 'head_branch': 'main', 'head_repository': {'full_name': REPO}}
    return {**record, **changes}


def check_runs(workflow, runs):
    import json
    url = f'repos/{REPO}/actions/workflows/{workflow}/runs?head_sha={SHA}&status=success&per_page=100'
    return gh('api', url, stdout=json.dumps({'total_count': len(runs), 'workflow_runs': runs}))


class PublishReviewedRunTest(StepTestCase):
    workflow, job = 'publish-alpha.yml', 'publish'
    step = 'Verify reviewed build and download its artifacts'
    DOWNLOAD = gh('run', 'download', '123', '--name', 'party-android', '--name', 'party-windows', '--dir', 'incoming')

    def verify(self, record, status='ahead', client=None, checks=None):
        rules = [gh('api', f'repos/{REPO}/actions/runs/123', stdout=record),
                 gh('api', f'repos/{REPO}/compare/{SHA}...main', '--jq', '.status', stdout=status + '\n'),
                 check_runs('client.yml', [check_run('client.yml')] if client is None else client),
                 check_runs('ci.yml', [check_run('ci.yml')] if checks is None else checks),
                 self.DOWNLOAD]
        return self.run_step(self.step, {**PUBLISH_ENV, 'DEFAULT_BRANCH': 'main'}, rules)

    def assertRefused(self, run, message):
        self.assertFails(run, message)
        self.assertNotIn(self.DOWNLOAD['argv'], run.calls)

    def test_dispatched_default_branch_run_of_the_commit_is_accepted(self):
        for status in ('ahead', 'identical'):
            with self.subTest(status=status):
                run = self.verify(run_record(), status)
                self.assertPasses(run)
                self.assertEqual(run.calls[-1], self.DOWNLOAD['argv'])

    def test_pull_request_run_is_refused(self):
        record = run_record(event='pull_request', head_branch='patch',
                            head_repository={'full_name': 'someone/party-platform'})
        self.assertRefused(self.verify(record), "'event': 'pull_request'")

    def test_run_on_another_branch_is_refused(self):
        self.assertRefused(self.verify(run_record(head_branch='experiment')), "'head_branch': 'experiment'")

    def test_run_of_another_workflow_with_the_same_name_is_refused(self):
        record = run_record(path='.github/workflows/copy.yml', name='Build Party apps')
        self.assertRefused(self.verify(record), "'path': '.github/workflows/copy.yml'")

    def test_unsuccessful_run_or_other_commit_is_refused(self):
        self.assertRefused(self.verify(run_record(conclusion='failure')), "'conclusion': 'failure'")
        self.assertRefused(self.verify(run_record(head_sha=OTHER_SHA)), f"'head_sha': '{OTHER_SHA}'")

    def test_commit_no_longer_on_the_default_branch_is_refused(self):
        for status in ('diverged', 'behind'):
            with self.subTest(status=status):
                self.assertRefused(self.verify(run_record(), status), f'{SHA} is not on main (compare status: {status})')

    # Build Party apps runs only test/party; the full suite and Checks must have passed too.
    def test_dispatched_full_client_suite_run_is_accepted(self):
        run = self.verify(run_record(), client=[check_run('client.yml', event='workflow_dispatch')])
        self.assertPasses(run)
        self.assertEqual(run.calls[-1], self.DOWNLOAD['argv'])

    def test_commit_without_passing_client_checks_is_refused(self):
        self.assertRefused(self.verify(run_record(), client=[]),
                           f'Client checks (client.yml) has no successful run of {SHA} on main')

    def test_commit_without_passing_checks_is_refused(self):
        # A later push to main cancels the earlier commit's Checks run.
        self.assertRefused(self.verify(run_record(), checks=[]),
                           f'Checks (ci.yml) has no successful run of {SHA} on main')

    def test_both_missing_check_results_are_reported(self):
        run = self.verify(run_record(), client=[], checks=[])
        self.assertRefused(run, 'Client checks (client.yml) has no successful run')
        self.assertIn('Checks (ci.yml) has no successful run', run.output)

    def test_check_runs_that_do_not_vouch_for_the_commit_are_refused(self):
        cases = {
            'failed': {'conclusion': 'failure'},
            'cancelled': {'conclusion': 'cancelled'},
            'other commit': {'head_sha': OTHER_SHA},
            'pull request': {'event': 'pull_request', 'head_branch': 'patch'},
            'fork': {'head_repository': {'full_name': 'someone/party-platform'}},
            'other branch': {'head_branch': 'experiment'},
            'other workflow': {'path': '.github/workflows/copy.yml'},
        }
        for case, changes in cases.items():
            for workflow, title in (('client.yml', 'Client checks'), ('ci.yml', 'Checks')):
                with self.subTest(case=case, workflow=workflow):
                    runs = {'client': None, 'checks': None}
                    runs['client' if workflow == 'client.yml' else 'checks'] = [check_run(workflow, **changes)]
                    self.assertRefused(self.verify(run_record(), **runs),
                                       f'{title} ({workflow}) has no successful run of {SHA}')


SIGNER_KEY = 'a' * 64
OTHER_KEY = 'b' * 64
DEBUG_KEY = 'cd19822832a8dee097d860d92128c9c7c473a3727e63719ba7bb3b9806941f6f'


def badging(code, name):
    return (f"package: name='io.github.amirx01.party' versionCode='{code}' versionName='{name}' "
            "platformBuildVersionName='16'\nsdkVersion:'24'\n")


def signature(*keys):
    lines = ['Verifies', 'Verified using v2 scheme (APK Signature Scheme v2): true', f'Number of signers: {len(keys)}']
    for number, key in enumerate(keys, 1):
        lines += [f'Signer #{number} certificate DN: CN=Party', f'Signer #{number} certificate SHA-256 digest: {key}']
    return '\n'.join(lines) + '\n'


def published(releases, list_argv):
    """Answers for gh listing earlier releases: {tag: {asset name: content}}."""
    rules = [gh(*list_argv, stdout=''.join(f'{tag}\n' for tag in releases))]
    for tag, assets in releases.items():
        rules.append(gh('release', 'view', tag, '--json', 'assets', '--jq', '.assets[].name',
                        stdout=''.join(f'{name}\n' for name in [*assets, 'Party-Android.apk'])))
        for name, content in assets.items():
            rules.append(gh('release', 'download', tag, '--pattern', name, '--dir', f'earlier/{tag}',
                            files={f'earlier/{tag}/{name}': content}))
    return rules


RELEASE_LIST = ('release', 'list', '--exclude-drafts', '--limit', '1000', '--json', 'tagName', '--jq', '.[].tagName')
FIRST_ALPHA = {'v0.1.0-alpha.1': {'android-package.txt': badging(3, '0.1.0'),
                                  'android-signature.txt': signature(SIGNER_KEY)}}


# The original project's later alphas, with version codes from the same build workflow.
LATER_ALPHAS = {**FIRST_ALPHA, **{f'v0.1.{patch}-alpha.1': {'android-package.txt': badging(code, f'0.1.{patch}'),
                                                           'android-signature.txt': signature(SIGNER_KEY)}
                                  for patch, code in ((1, 4), (2, 6))}}


class PublishAndroidVersionTest(StepTestCase):
    workflow, job = 'publish-alpha.yml', 'publish'
    step = 'Compare Android version and signer with earlier releases'

    def compare(self, code=7, name='0.1.1', keys=(SIGNER_KEY,), releases=None, tag=TAG):
        files = {'release/android-package.txt': badging(code, name),
                 'release/android-signature.txt': signature(*keys)}
        rules = published(FIRST_ALPHA if releases is None else releases, RELEASE_LIST)
        return self.run_step(self.step, {**PUBLISH_ENV, 'RELEASE_TAG': tag}, rules, files=files)

    def test_higher_code_matching_tag_and_same_signer_pass(self):
        self.assertPasses(self.compare())

    def test_next_release_goes_above_the_original_projects_alphas(self):
        self.assertPasses(self.compare(code=7, name='0.1.4', releases=LATER_ALPHAS, tag='v0.1.4-alpha.1'))
        run = self.compare(code=6, name='0.1.4', releases=LATER_ALPHAS, tag='v0.1.4-alpha.1')
        self.assertFails(run, 'versionCode 6 is not above 6 of v0.1.2-alpha.1')

    def test_version_name_must_match_the_tag(self):
        self.assertFails(self.compare(name='0.1.0'), f'versionName 0.1.0 does not match {TAG}')

    def test_version_code_must_stay_above_the_first_alpha(self):
        self.assertFails(self.compare(code=3), 'versionCode 3 is not above 3')
        # Even when the earlier release files are gone.
        self.assertFails(self.compare(code=2, releases={}), 'the code of v0.1.0-alpha.1')

    def test_version_code_and_name_must_stay_above_every_release(self):
        releases = {**FIRST_ALPHA, TAG: {'android-package.txt': badging(9, '0.1.1'),
                                         'android-signature.txt': signature(SIGNER_KEY)}}
        run = self.compare(code=8, name='0.1.0', releases=releases, tag='v0.1.0-alpha.2')
        self.assertFails(run, f'versionCode 8 is not above 9 of {TAG}')
        self.assertIn(f'versionName 0.1.0 is below 0.1.1 of {TAG}', run.output)

    def test_signer_must_be_the_key_users_installed(self):
        self.assertFails(self.compare(keys=(OTHER_KEY,)), f"signer ['{OTHER_KEY}'] differs")

    def test_public_debug_key_is_refused(self):
        self.assertFails(self.compare(keys=(DEBUG_KEY,), releases={}), 'signed with the public debug key')

    def test_exactly_one_signer(self):
        self.assertFails(self.compare(keys=(SIGNER_KEY, OTHER_KEY)), 'exactly one signer')
        self.assertFails(self.compare(keys=()), 'exactly one signer')

    def test_earlier_releases_without_a_recorded_signer_are_not_trusted_blindly(self):
        releases = {'v0.1.0-alpha.1': {'android-package.txt': badging(3, '0.1.0')}}
        self.assertFails(self.compare(releases=releases), 'no earlier release records its Android signer')

    def test_first_release_sets_the_signer(self):
        run = self.compare(releases={})
        self.assertPasses(run)
        self.assertIn('First release', run.output)


class BuildVersionPreflightTest(StepTestCase):
    workflow, job = 'build-apps.yml', 'preflight'
    step = 'Keep the Android version above every published release'

    def preflight(self, run_number, version='0.1.1', releases=None):
        releases = {'v0.1.0-alpha.1': {'android-package.txt': badging(3, '0.1.0')}} if releases is None else releases
        rules = published(releases, RELEASE_LIST)
        env = {'GH_REPO': REPO, 'PARTY_VERSION': version, 'GITHUB_RUN_NUMBER': str(run_number)}
        return self.run_step(self.step, env, rules)

    def test_build_above_every_release_passes(self):
        self.assertPasses(self.preflight(4))

    def test_default_version_goes_above_the_original_projects_alphas(self):
        document = load(WORKFLOW_DIR / 'build-apps.yml')
        # PyYAML reads the bare key `on` as the boolean True.
        version = document.get('on', document.get(True))['workflow_dispatch']['inputs']['version']['default']
        self.assertPasses(self.preflight(7, version=version, releases=LATER_ALPHAS))
        self.assertFails(self.preflight(6, version=version, releases=LATER_ALPHAS),
                         'build number 6 is not above versionCode 6 of v0.1.2-alpha.1')
        self.assertFails(self.preflight(7, version='0.1.1', releases=LATER_ALPHAS),
                         'version 0.1.1 is below 0.1.2 of v0.1.2-alpha.1')

    def test_workflow_defaults_name_one_release(self):
        def default(workflow, name):
            document = load(WORKFLOW_DIR / workflow)
            return document.get('on', document.get(True))['workflow_dispatch']['inputs'][name]['default']
        tag = default('publish-alpha.yml', 'tag')
        self.assertEqual(default('android-arm64.yml', 'tag'), tag)
        self.assertRegex(tag, rf'^v{re.escape(default("build-apps.yml", "version"))}-')

    def test_build_number_at_or_below_the_first_alpha_is_refused(self):
        self.assertFails(self.preflight(3), 'build number 3 is not above versionCode 3 of v0.1.0-alpha.1')
        self.assertFails(self.preflight(2, releases={}), 'not above versionCode 3')

    def test_build_number_below_a_later_release_is_refused(self):
        releases = {'v0.1.1-alpha.1': {'android-package.txt': badging(12, '0.1.1')}}
        self.assertFails(self.preflight(10, releases=releases), 'build number 10 is not above versionCode 12 of v0.1.1-alpha.1')

    def test_version_below_a_release_is_refused(self):
        self.assertFails(self.preflight(20, version='0.0.9'), 'version 0.0.9 is below 0.1.0 of v0.1.0-alpha.1')



SIGNING_SECRET = re.compile(r'\$\{\{\s*secrets\.ANDROID_')
# Tools that run third-party build code: Gradle plugins, Dart build hooks, cargo build scripts.
BUILD_TOOLS = re.compile(r'(?<![\w/.-])(?:flutter|dart|gradlew?|cargo|pub|npm|pip3?)\s')


class SigningKeyIsolationTest(unittest.TestCase):
    def signing_jobs(self):
        for path in WORKFLOWS:
            for job_id, job in (load(path).get('jobs') or {}).items():
                if SIGNING_SECRET.search(yaml.safe_dump(job)):
                    yield path.name, job_id, job

    def test_signing_jobs_run_no_third_party_build_code(self):
        jobs = list(self.signing_jobs())
        self.assertIn(('build-apps.yml', 'android-sign'), [(name, job_id) for name, job_id, _ in jobs])
        for name, job_id, job in jobs:
            for index, step in enumerate(job.get('steps') or []):
                with self.subTest(workflow=name, job=job_id, step=index):
                    for _, text in shell_texts(step):
                        self.assertNotRegex(text, BUILD_TOOLS)
                        self.assertNotIn('key.properties', text)
                    self.assertNotIn('submodules', step.get('with') or {})
                    action = str(step.get('uses') or '')
                    if action:
                        self.assertRegex(action, r'^actions/(checkout|download-artifact|upload-artifact)@')

    def test_signing_secrets_reach_only_the_step_that_signs(self):
        for name, job_id, job in self.signing_jobs():
            with self.subTest(workflow=name, job=job_id):
                self.assertNotRegex(yaml.safe_dump(job.get('env') or {}), SIGNING_SECRET)
                holders = [step for step in job['steps'] if SIGNING_SECRET.search(yaml.safe_dump(step.get('env') or {}))]
                self.assertEqual(len(holders), 1)
                self.assertIn('apksigner', '\n'.join(text for _, text in shell_texts(holders[0])))
                removal = [step for step in job['steps'] if step.get('if') == 'always()' and 'rm -f' in str(step.get('run'))]
                self.assertEqual(len(removal), 1, 'the key file must be removed even when signing fails')

    def test_android_build_is_unsigned(self):
        job = load(WORKFLOW_DIR / 'build-apps.yml')['jobs']['android']
        build = '\n'.join(text for step in job['steps'] for _, text in shell_texts(step))
        self.assertIn('--android-project-arg=fluxer.fdroid=true', build)
        self.assertNotRegex(yaml.safe_dump(job), SIGNING_SECRET)




ARM64_FILES = ['Party-Android-arm64.apk', 'android-arm64-signature.txt', 'android-arm64-package.txt']
ARM64_SUMS = 'SHA256SUMS-arm64.txt'


def assets_view(*names):
    return gh('release', 'view', TAG, '--json', 'assets', '--jq', '.assets[].name',
              stdout=''.join(f'{name}\n' for name in ['Party-Android.apk', 'SHA256SUMS.txt', *names]))


def delete_asset(name):
    return gh('release', 'delete-asset', TAG, name, '--yes')


class Arm64UploadTest(StepTestCase):
    workflow, job = 'android-arm64.yml', 'package'
    ENV = {'GH_REPO': REPO, 'BUILD_RUN': '123', 'RELEASE_TAG': TAG}
    UPLOAD_FILES = gh('release', 'upload', TAG, *[f'release/{name}' for name in ARM64_FILES])
    UPLOAD_SUMS = gh('release', 'upload', TAG, f'release/{ARM64_SUMS}')

    def step(self, name, rules):
        return self.run_step(name, self.ENV, rules + [delete_asset(n) for n in ARM64_FILES + [ARM64_SUMS]])

    def test_complete_package_is_not_replaced(self):
        run = self.step('Refuse to replace a complete ARM64 package', [assets_view(*ARM64_FILES, ARM64_SUMS)])
        self.assertFails(run, f'{TAG} already has an ARM64 package')

    def test_release_without_the_checksum_list_can_take_the_package(self):
        self.assertPasses(self.step('Refuse to replace a complete ARM64 package', [assets_view(ARM64_FILES[0])]))

    def test_checksum_list_is_uploaded_after_the_files_it_covers(self):
        run = self.step('Add ARM64 files to prerelease', [assets_view(), self.UPLOAD_FILES, self.UPLOAD_SUMS])
        self.assertPasses(run)
        self.assertEqual(run.calls[1:], [self.UPLOAD_FILES['argv'], self.UPLOAD_SUMS['argv']])

    def test_files_of_an_interrupted_run_are_replaced(self):
        # gh refuses to upload over an existing asset, so a re-run used to stop here for good.
        rules = [assets_view(ARM64_FILES[0], ARM64_FILES[2]), self.UPLOAD_FILES, self.UPLOAD_SUMS]
        run = self.step('Add ARM64 files to prerelease', rules)
        self.assertPasses(run)
        self.assertEqual(run.calls[1:], [delete_asset(ARM64_FILES[0])['argv'], delete_asset(ARM64_FILES[2])['argv'],
                                         self.UPLOAD_FILES['argv'], self.UPLOAD_SUMS['argv']])

    def test_failed_upload_never_publishes_the_checksum_list(self):
        failed = dict(self.UPLOAD_FILES, exit=1, stderr='HTTP 500: boom\n')
        run = self.step('Add ARM64 files to prerelease', [assets_view(), failed, self.UPLOAD_SUMS])
        self.assertFails(run, 'boom')
        self.assertNotIn(self.UPLOAD_SUMS['argv'], run.calls)

    def test_partial_upload_is_withdrawn_without_touching_the_universal_package(self):
        _, _, step = find_step(self.workflow, self.job, 'Withdraw a partly uploaded ARM64 package')
        self.assertEqual(step['if'], "failure() && steps.upload.outcome == 'failure'")
        run = self.step('Withdraw a partly uploaded ARM64 package', [assets_view(*ARM64_FILES[:2])])
        self.assertPasses(run)
        self.assertEqual(run.calls[1:], [delete_asset(name)['argv'] for name in ARM64_FILES[:2]])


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

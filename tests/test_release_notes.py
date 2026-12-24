"""Checks for the release notes that Publish reviewed alpha posts as the release body.

GitHub shows the notes file as written: repository-relative links do not resolve
there, nothing fills in placeholders, and the workflow supplies the title. The
publish workflow refuses to run while the notes for its default tag are missing,
so a change that bumps the default tag without notes fails here first.
"""
import re
import unittest
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parents[1]
DOCS = ROOT / 'docs'
PUBLISH = ROOT / '.github' / 'workflows' / 'publish-alpha.yml'
# Written by the original project before these rules, and kept exactly as written: the
# first three were published with these texts, the fourth was prepared the same way.
PUBLISHED_BEFORE_THESE_RULES = {f'RELEASE-v0.1.{patch}-alpha.1.md' for patch in range(4)}

LINK_TARGET = re.compile(r'\]\(([^)\s]*)')
URL_HOST = re.compile(r'https?://([^/\s)>\]"\'#?:]+)', re.IGNORECASE)
PLACEHOLDERS = ('TODO', 'TBD', 'XXX', '<run', '<sha', '<fingerprint', '{{')
FLUXER_DOMAINS = ('fluxer.app', 'fluxer.gg', 'fluxer.com')
# README.md at the root, or a Markdown file under docs/.
DOC_LINK = re.compile(r'^https://github\.com/amirX01/party-platform/blob/main/((?:docs/)?[\w.-]+\.md)#(.+)$')
FENCE = re.compile(r'^\s*(```|~~~)')
HEADING = re.compile(r'^#{1,6}\s+(.*?)\s*#*\s*$')


def outside_fences(text):
    """The lines of text that are not inside a fenced code block."""
    lines, fence = [], None
    for line in text.splitlines():
        match = FENCE.match(line)
        if match:
            if fence is None:
                fence = match.group(1)
            elif match.group(1) == fence:
                fence = None
            continue
        if fence is None:
            lines.append(line)
    return lines


def slug(heading):
    """GitHub's anchor for a heading: lowercase, punctuation dropped, spaces to hyphens."""
    return re.sub(r'[^\w\- ]', '', heading.strip().lower()).replace(' ', '-')


def anchors(text):
    """Every heading anchor GitHub generates for text, with -1, -2 for repeats."""
    seen, result = {}, set()
    for line in outside_fences(text):
        match = HEADING.match(line)
        if not match:
            continue
        base = slug(match.group(1))
        count = seen.get(base, 0)
        seen[base] = count + 1
        result.add(base if count == 0 else f'{base}-{count}')
    return result


def read_doc(name):
    path = ROOT / name
    return path.read_text(encoding='utf-8') if path.is_file() else None


def problems(text: str, docs=read_doc) -> list[str]:
    """One message for each rule the release notes break; empty when they are fit to publish.

    docs(name) returns the text of the repository file name (README.md or docs/<file>.md),
    or None when it does not exist.
    """
    found = []
    targets = LINK_TARGET.findall(text)

    relative = [target for target in targets if not target.startswith(('https://', '#'))]
    if relative:
        found.append(f'(a) links must be absolute (https://) or #anchors on a release page: {relative}')

    placeholders = [marker for marker in PLACEHOLDERS if marker in text]
    if placeholders:
        found.append(f'(b) placeholders would be published as written: {placeholders}')

    titles = [line for line in outside_fences(text) if line.startswith('# ')]
    if titles:
        found.append(f'(c) the workflow supplies the title; use "## " headings only: {titles}')

    fluxer = sorted({host for host in (h.lower().rstrip('.') for h in URL_HOST.findall(text))
                     if any(host == domain or host.endswith('.' + domain) for domain in FLUXER_DOMAINS)})
    if fluxer:
        found.append(f'(d) links to Fluxer-owned hosts: {fluxer}')

    missing = []
    for target in targets:
        match = DOC_LINK.match(target)
        if not match:
            continue
        name, anchor = match.groups()
        doc = docs(name)
        if doc is None:
            missing.append(f'{name} does not exist')
        elif anchor not in anchors(doc):
            missing.append(f'{name} has no heading for #{anchor}')
    if missing:
        found.append(f'(e) anchor links name no heading: {missing}')
    return found


GUIDE = '# Guide\n\n## In voice\n\n### Am I transmitting?\n\n```sh\n# Not a heading\n```\n'
BLOB = 'https://github.com/amirX01/party-platform/blob/main/docs/'
REPO = 'https://github.com/amirX01/party-platform/blob/main/'
README = '# Party\n\n## Verifying the Android package\n'


class ProblemsTest(unittest.TestCase):
    CASES = [
        ('clean', f'Lede.\n\n## Install\n\n- See [the guide]({BLOB}GUIDE.md#in-voice).\n'
                  '- [Releases](https://github.com/amirX01/party-platform/releases) and [below](#install).\n', []),
        ('relative link', 'See [the guide](docs/GAMING.md).\n', ['(a)']),
        ('http link', 'See [the host](http://example.org/).\n', ['(a)']),
        ('todo', 'Lede.\n\nTODO: say what changed.\n', ['(b)']),
        ('run placeholder', 'Built in run <run-id>.\n', ['(b)']),
        ('template', 'Commit {{ sha }}.\n', ['(b)']),
        ('lowercase todo is prose', 'A todo list of things to try.\n', []),
        ('title', '# Party v0.1.1-alpha.1\n\nLede.\n', ['(c)']),
        ('fenced shell comment', 'Run:\n\n```sh\n# check the firewall\nsudo true\n```\n', []),
        ('unclosed-looking tilde fence', 'Run:\n\n~~~\n```\n# still code\n~~~\n', []),
        ('fluxer link', 'Get it from [Fluxer](https://web.fluxer.app/download).\n', ['(d)']),
        ('bare fluxer url', 'Old home: https://fluxer.gg\n', ['(d)']),
        ('support address in text', 'The copy still says support@fluxer.com.\n', []),
        ('look-alike host', 'See [this](https://notfluxer.com/).\n', []),
        ('missing anchor', f'See [voice]({BLOB}GUIDE.md#voice).\n', ['(e)']),
        ('anchor with punctuation', f'See [it]({BLOB}GUIDE.md#am-i-transmitting).\n', []),
        ('anchor from a fenced comment', f'See [it]({BLOB}GUIDE.md#not-a-heading).\n', ['(e)']),
        ('missing doc', f'See [it]({BLOB}NOPE.md#in-voice).\n', ['(e)']),
        ('readme anchor', f'See [it]({REPO}README.md#verifying-the-android-package).\n', []),
        ('mistyped readme anchor', f'See [it]({REPO}README.md#verify-the-apk).\n', ['(e)']),
        ('only root readme or docs', f'See [it]({REPO}clients/README.md#x).\n', []),
        ('several rules', '# Title\n\nTBD, see [guide](GAMING.md).\n', ['(a)', '(b)', '(c)']),
    ]

    def test_cases(self):
        docs = {'docs/GUIDE.md': GUIDE, 'README.md': README}.get
        for name, text, expected in self.CASES:
            with self.subTest(name):
                self.assertEqual([message[:3] for message in problems(text, docs)], expected)

    def test_slug_follows_github(self):
        self.assertEqual(slug('In a match, with Party behind the game'), 'in-a-match-with-party-behind-the-game')
        self.assertEqual(slug('Party keeps the CPU and GPU for the game'), 'party-keeps-the-cpu-and-gpu-for-the-game')
        self.assertEqual(slug('Am I transmitting?'), 'am-i-transmitting')
        self.assertEqual(anchors('## Notes\n\n## Notes\n'), {'notes', 'notes-1'})


def publish_defaults():
    data = yaml.safe_load(PUBLISH.read_text(encoding='utf-8'))
    # PyYAML reads the bare key `on` as the boolean True.
    inputs = data.get('on', data.get(True))['workflow_dispatch']['inputs']
    return inputs['tag']['default'], inputs['notes_file']['default']


class ReleaseNotesTest(unittest.TestCase):
    def test_default_release_is_held_to_the_rules(self):
        self.assertNotIn(Path(publish_defaults()[1]).name, PUBLISHED_BEFORE_THESE_RULES)

    def test_default_release_has_publishable_notes(self):
        tag, notes = publish_defaults()
        self.assertEqual(notes, f'docs/RELEASE-{tag}.md', 'publish-alpha.yml: notes_file must default to docs/RELEASE-<tag>.md')
        path = ROOT / notes
        self.assertTrue(path.is_file() and path.stat().st_size > 0,
                        f'Publish reviewed alpha defaults to {tag}; write {notes} before merging this change')
        self.assertEqual(problems(path.read_text(encoding='utf-8')), [], f'fix {notes}')

    def test_every_unpublished_notes_file_is_publishable(self):
        files = sorted(path for path in DOCS.glob('RELEASE-*.md') if path.name not in PUBLISHED_BEFORE_THESE_RULES)
        self.assertTrue(files, 'no unpublished docs/RELEASE-*.md; write the notes for the next release')
        for path in files:
            with self.subTest(path.name):
                self.assertEqual(problems(path.read_text(encoding='utf-8')), [], f'fix docs/{path.name}')


if __name__ == '__main__':
    unittest.main()

"""Exercise the shipped Android UI against the live Party QA account.

Credentials come only from CI secrets. Everything written to android-smoke/ is
uploaded as a workflow artifact, so never store unfiltered logcat, UI XML or a
screenshot that shows the account.

The login screen is the native client's LoginForm. Flutter exposes it to
Android accessibility as a heading, two text fields that each sit inside a
labelled wrapper EditText (FluxerInput's Semantics(textField: true)), the
obscured password field, and a "Log in" button whose label is its
content-desc. The script reads that structure from the UI dump rather than
relying on positions or on the field labels, which change with the instance.

A sign-in counts only when the chat UI is on screen and the app has logged that
the gateway is ready: the chat UI alone can be drawn from the local cache. The
app is then stopped and started once, and its saved session has to reconnect.
"""
from __future__ import annotations

import json
import os
import re
import subprocess
import sys
import time
import traceback
import xml.etree.ElementTree as ET
from pathlib import Path
from xml.sax.saxutils import escape

PACKAGE = 'io.github.amirx01.party'
OUT = Path('android-smoke')
EDIT_TEXT = 'android.widget.EditText'
LOG_IN = 'Log in'  # clients/native/lib/l10n/fluxer_en.arb "logIn"
OBSCURING = '\u2022'  # Flutter's default obscuringCharacter
BOUNDS = re.compile(r'\[(-?\d+),(-?\d+)\]\[(-?\d+),(-?\d+)\]')
KEYBOARD_SHOWN = re.compile(r'mInputShown=true|mIsInputViewShown=true')
LONG_VALUE = re.compile(r'[A-Za-z0-9_+/=-]{70,}')
SESSION_TOKEN = re.compile(r'flx_[A-Za-z0-9]{36}')  # platform/fluxer_api AuthUtility.generateAuthToken
# Dump attributes that describe the node rather than what it shows.
STRUCTURAL_ATTRIBUTES = frozenset({'package', 'class', 'bounds'})
SENSITIVE_LINE = re.compile(r'token|password|authorization|cookie|secret', re.IGNORECASE)
# Logged by clients/native/lib/core/gateway/gateway_event_handler.dart through
# talker, which prints; print() reaches logcat in release builds too.
GATEWAY_READY_LINE = '[Gateway] READY transaction committed successfully'
# Google's emulator images ship Google's build of the permission controller.
PERMISSION_CONTROLLERS = r'com\.(google\.)?android\.permissioncontroller'
# Dialogs that can cover the app: the text that identifies each, and the button
# that closes it. A node shows its text as text (Android) or content-desc (Flutter).
BLOCKING_DIALOGS = (
    # The launcher can stall on a busy emulator. Only the launcher's dialog is
    # listed: "Party isn't responding" must stay on screen and fail the run.
    ("Pixel Launcher isn't responding", 'Close app'),
    # package:unifiedpush_ui's notice when no push distributor is installed.
    ('You need to install a distributor', 'Close'),
    # Offered after the app was stopped (fluxer_en.arb
    # "observabilityReportingConsentTitle" and "...Decline").
    ('Help fix crashes', "Don't ask again"),
)
GATEWAY_FAILURE_TEXTS = ('Connection lost', 'Check your internet connection', "Can't connect to")


class SmokeFailure(Exception):
    """The app did not behave as this run expected."""


def secret_forms(secret: str) -> set[str]:
    """The secret as plain text and as it appears inside a UI dump's XML attributes."""
    if not secret:
        return set()
    xml = escape(secret, {'"': '&quot;'})
    return {secret, xml, xml.replace("'", '&apos;'), xml.replace("'", '&#39;')}


def scrub(text: str, username: str, password: str) -> str:
    # Password first, so a username inside it cannot leave the rest behind.
    for secret, label in ((password, '[password]'), (username, '[qa-user]')):
        # Any letter case: the app may show the account name capitalised.
        for form in sorted(secret_forms(secret), key=len, reverse=True):
            text = re.sub(re.escape(form), label, text, flags=re.IGNORECASE)
    text = SESSION_TOKEN.sub('[token]', text)
    return LONG_VALUE.sub('[long-value]', text)


def is_safe_to_picture(xml: str, username: str, password: str) -> bool:
    """True only for a readable dump of this app that shows neither credential.

    Anything else withholds the screenshot, because pixels cannot be scrubbed:
    an unreadable dump, uiautomator2's empty-hierarchy stub, another app in
    front, or a credential in any letter case or XML escaping.
    """
    root = parse_dump(xml)
    if root is None:
        return False
    nodes = list(root.iter('node'))
    if not any(node.get('package') == PACKAGE for node in nodes):
        return False
    secrets = [secret.casefold() for secret in (username, password) if secret]
    return not any(
        secret in value.casefold()  # ElementTree has undone the XML escaping
        for node in nodes
        for attribute, value in node.attrib.items()
        if attribute not in STRUCTURAL_ATTRIBUTES
        for secret in secrets
    )


def app_log_lines(raw: str) -> list[str]:
    # Keep only Flutter and app lines. This also drops the uiautomator server's
    # "Setting text to '<text>'" line, which holds the typed credential.
    return [
        line for line in raw.splitlines()
        if ('flutter' in line.lower() or PACKAGE in line) and not SENSITIVE_LINE.search(line)
    ]


def parse_dump(xml: str) -> ET.Element | None:
    try:
        return ET.fromstring(xml)
    except ET.ParseError:
        return None


def center(node: ET.Element) -> tuple[int, int]:
    match = BOUNDS.fullmatch(node.get('bounds', ''))
    if not match:
        raise SmokeFailure(f'UI node without bounds: {node.get("class")}')
    left, top, right, bottom = map(int, match.groups())
    return (left + right) // 2, (top + bottom) // 2


def utf16_length(text: str) -> int:
    # Flutter obscures one character per UTF-16 code unit.
    return len(text.encode('utf-16-le')) // 2


class LoginForm:
    """The login form's nodes in one UI dump; find() gives None when it is not on screen."""

    def __init__(self, username: ET.Element, password: ET.Element, submit: ET.Element):
        self.username, self.password, self.submit = username, password, submit

    @classmethod
    def find(cls, xml: str) -> LoginForm | None:
        root = parse_dump(xml)
        if root is None:
            return None
        nodes = [node for node in root.iter('node') if node.get('package') == PACKAGE]
        # Each real field sits inside a labelled wrapper EditText; the real one
        # has no EditText inside it.
        fields = [
            node for node in nodes
            if node.get('class') == EDIT_TEXT
            and not any(inner.get('class') == EDIT_TEXT for inner in node.iter('node') if inner is not node)
        ]
        passwords = [node for node in fields if node.get('password') == 'true']
        if len(passwords) != 1:
            return None
        plain = [node for node in fields[:fields.index(passwords[0])] if node.get('password') != 'true']
        # Exact match only: "Sign in to Party" and "Log in with a passkey" are on the same screen.
        submits = [node for node in nodes if LOG_IN in (node.get('content-desc'), node.get('text'))]
        if not plain or len(submits) != 1:
            return None
        return cls(plain[-1], passwords[0], submits[0])


def shown_text(node: ET.Element) -> tuple[str, str]:
    return node.get('text', ''), node.get('content-desc', '')


def blocking_dialog_button(xml: str) -> ET.Element | None:
    """The button that closes a known dialog over the app, or None when none is up."""
    root = parse_dump(xml)
    if root is None:
        return None
    nodes = list(root.iter('node'))
    for title, label in BLOCKING_DIALOGS:
        if any(title in text for node in nodes for text in shown_text(node)):
            for node in nodes:
                if label in shown_text(node) and node.get('clickable') == 'true':
                    return node
    return None


def is_logged_in(xml: str) -> bool:
    return (
        'Party Playtest' in xml
        or ('My friends' in xml and ('Add friend' in xml or 'Direct messages' in xml))
        # The conversation list of a phone, which the app opens after sign-in.
        or all(text in xml for text in ('Messages', 'Add friends', 'Personal notes'))
    )


def shows_gateway_failure(xml: str) -> bool:
    return any(text in xml for text in GATEWAY_FAILURE_TEXTS)


class Smoke:
    def __init__(self, device, username: str, password: str, out: Path = OUT):
        self.d = device
        self.username = username
        self.password = password
        self.out = out
        self.result: dict = {}
        self.gateway_ready = False
        self.earlier_log: list[str] = []

    def scrub(self, text: str) -> str:
        return scrub(text, self.username, self.password)

    def capture(self, name: str) -> None:
        before = self.d.dump_hierarchy()
        picture = self.d.screenshot() if is_safe_to_picture(before, self.username, self.password) else None
        # Look again after taking the picture: the screen can change in between.
        after = self.d.dump_hierarchy()
        (self.out / f'{name}.xml').write_text(self.scrub(after))
        if picture is None or not is_safe_to_picture(after, self.username, self.password):
            # Keep the sanitized XML as the evidence.
            self.result.setdefault('screenshots_withheld', []).append(name)
            return
        picture.save(self.out / f'{name}.png')

    def dismiss_blockers(self) -> None:
        for label in ('Allow', 'While using the app', 'Only this time'):
            button = self.d(packageNameMatches=PERMISSION_CONTROLLERS, text=label)
            if button.exists:
                button.click()
        button = blocking_dialog_button(self.d.dump_hierarchy())
        if button is not None:
            self.d.click(*center(button))

    def wait_for_form(self, seconds: float, ready=lambda form: True) -> LoginForm | None:
        deadline = time.time() + seconds
        while True:
            form = LoginForm.find(self.d.dump_hierarchy())
            if form is not None and ready(form):
                return form
            if time.time() >= deadline:
                return None
            time.sleep(1)

    def type_into(self, role: str, value: str, typed) -> None:
        """Tap the field, then type into the focused field: Flutter takes text only there."""
        form = self.wait_for_form(10)
        if form is None:
            raise SmokeFailure(f'Login form went away before the {role} was typed')
        self.d.click(*center(getattr(form, role)))
        if self.wait_for_form(5, lambda form: getattr(form, role).get('focused') == 'true') is None:
            raise SmokeFailure(f'The {role} field did not take focus')
        self.d(focused=True, className=EDIT_TEXT).set_text(value)
        if self.wait_for_form(10, typed) is None:
            # Stop here: the value may be in the wrong field, in clear text.
            raise SmokeFailure(f'The {role} did not land in the {role} field')

    def username_typed(self, form: LoginForm) -> bool:
        return form.username.get('text') == self.username and not form.password.get('text')

    def password_typed(self, form: LoginForm) -> bool:
        shown = form.password.get('text', '')
        return (
            form.username.get('text') == self.username
            and len(shown) == utf16_length(self.password)
            and set(shown) == {OBSCURING}
        )

    def hide_keyboard(self) -> None:
        # The keyboard can cover "Log in". Back with no keyboard up would leave
        # the login screen instead, so look first.
        if KEYBOARD_SHOWN.search(self.d.shell(['dumpsys', 'input_method']).output):
            self.d.press('back')
            time.sleep(1)

    def form_gone(self, seconds: float) -> bool:
        deadline = time.time() + seconds
        while LoginForm.find(self.d.dump_hierarchy()) is not None:
            if time.time() >= deadline:
                return False
            time.sleep(1)
        return True

    def login(self) -> None:
        self.d.app_start(PACKAGE, use_monkey=True)
        deadline = time.time() + 100
        while time.time() < deadline and LoginForm.find(self.d.dump_hierarchy()) is None:
            self.dismiss_blockers()
            time.sleep(2)
        self.capture('before-login')
        if self.wait_for_form(0) is None:
            raise SmokeFailure('Login form not found; inspect sanitized UI evidence')
        self.type_into('username', self.username, self.username_typed)
        self.type_into('password', self.password, self.password_typed)
        self.hide_keyboard()
        # "Log in" is clickable only once both fields hold text.
        form = self.wait_for_form(10, lambda form: form.submit.get('clickable') == 'true')
        if form is None:
            raise SmokeFailure(f'"{LOG_IN}" button not found or not enabled')
        self.d.click(*center(form.submit))
        if not self.form_gone(30):
            self.capture('after-submit')
            raise SmokeFailure(f'Login form still shown after pressing "{LOG_IN}"; inspect sanitized UI evidence')
        print('Submitted QA credentials through Android app UI.', flush=True)

    def clear_log(self) -> None:
        subprocess.run(['adb', 'logcat', '-c'], check=True)
        self.gateway_ready = False

    def read_log(self) -> str:
        return subprocess.run(
            ['adb', 'logcat', '-d', '-v', 'brief'], capture_output=True, text=True, check=False
        ).stdout

    def saw_gateway_ready(self) -> bool:
        # Remembered, because logcat's buffer can drop the line later.
        self.gateway_ready = self.gateway_ready or GATEWAY_READY_LINE in self.read_log()
        return self.gateway_ready

    def wait_for_chat(self, seconds: int = 100) -> bool:
        """Wait for the chat UI together with a ready gateway since the last clear_log()."""
        deadline = time.time() + seconds
        while time.time() < deadline:
            self.dismiss_blockers()
            if self.saw_gateway_ready() and is_logged_in(self.d.dump_hierarchy()):
                return True
            time.sleep(2)
        return False

    def not_ready_detail(self) -> str:
        return 'the gateway was ready' if self.gateway_ready else 'the gateway never became ready'

    def restart(self) -> None:
        """Stop and start the app; its saved session has to reconnect without a sign-in."""
        self.d.app_stop(PACKAGE)
        self.earlier_log += app_log_lines(self.read_log())
        self.clear_log()
        self.d.app_start(PACKAGE, use_monkey=True)
        restored = self.wait_for_chat()
        self.result['session_restored_after_restart'] = restored
        self.capture('after-restart')
        if not restored:
            raise SmokeFailure(f'Saved Android session did not reconnect; {self.not_ready_detail()}')
        print('PASS: saved Android session reconnected after app restart.', flush=True)

    def run(self, expect_connection_failure: bool) -> None:
        self.clear_log()
        self.login()
        self.result['authenticated_ui'] = self.wait_for_chat()
        self.result['gateway_ready'] = self.gateway_ready
        self.capture('after-login')
        if expect_connection_failure:
            # The original APK never gets a ready gateway, whatever it draws.
            reproduced = not self.gateway_ready and shows_gateway_failure(self.d.dump_hierarchy())
            self.result['expected_gateway_failure'] = reproduced
            if not reproduced:
                raise SmokeFailure('Expected the original gateway failure, not another failure')
            print('REPRODUCED: original APK cannot reach gateway after authentication.', flush=True)
        else:
            if not self.result['authenticated_ui']:
                raise SmokeFailure(f'Android did not reach authenticated chat UI; {self.not_ready_detail()}')
            print('PASS: Android APK reached authenticated chat UI.', flush=True)
            self.restart()

    def write_evidence(self) -> None:
        (self.out / 'result.json').write_text(json.dumps(self.result, indent=2))
        lines = self.earlier_log + app_log_lines(self.read_log())
        (self.out / 'app-log.txt').write_text(self.scrub('\n'.join(lines)))


def describe_error(error: Exception) -> str:
    """Where an unexpected error came from, without its message.

    uiautomator2 puts a call's arguments into its errors; for set_text those
    are the typed credential, repr-escaped so that log masking can miss it.
    """
    frames = traceback.extract_tb(error.__traceback__)[-4:]
    where = ' <- '.join(f'{Path(frame.filename).name}:{frame.lineno} {frame.name}' for frame in reversed(frames))
    return f'{type(error).__name__} (message withheld: it can hold typed credentials) at {where}'


def check_install() -> int:
    """Fail fast when uiautomator2 lacks the device server it pushes to the phone."""
    from importlib.resources import files

    assets = files('uiautomator2') / 'assets'
    servers = [name for name in ('u2.jar', 'u2.apk') if (assets / name).is_file()]
    if not servers:
        print('uiautomator2 ships no device server (assets/u2.jar or assets/u2.apk); '
              'install the release pinned in scripts/android_smoke_requirements.txt', file=sys.stderr)
        return 1
    print(f'uiautomator2 device server present: {", ".join(servers)}')
    return 0


def main(argv: list[str] | None = None) -> int:
    if (sys.argv[1:] if argv is None else argv) == ['--check-install']:
        return check_install()
    username = os.environ.get('PARTY_QA_USERNAME', '')
    password = os.environ.get('PARTY_QA_PASSWORD', '')
    if not username or not password:
        # GitHub passes an unset secret as an empty string; typing that into the
        # app would only produce a misleading login failure.
        print('PARTY_QA_USERNAME and PARTY_QA_PASSWORD secrets are required.', file=sys.stderr)
        return 2
    OUT.mkdir(exist_ok=True)
    # Built before connecting so that a failed connection still leaves result.json.
    smoke = Smoke(None, username, password, OUT)
    try:
        import uiautomator2 as u2  # needs a device; keep the helpers importable without it

        smoke.d = u2.connect()
        smoke.d.implicitly_wait(3)
        smoke.run(os.environ.get('EXPECT_CONNECTION_FAILURE') == 'true')
    except SmokeFailure as failure:
        smoke.result['failure'] = str(failure)
        print(f'FAIL: {failure}', file=sys.stderr, flush=True)
        return 1
    except Exception as error:  # uiautomator2's errors derive from Exception too
        # Never let the traceback print: see describe_error.
        smoke.result['failure'] = describe_error(error)
        print(f'FAIL: {smoke.result["failure"]}', file=sys.stderr, flush=True)
        return 1
    finally:
        smoke.write_evidence()
    return 0


if __name__ == '__main__':
    sys.exit(main())

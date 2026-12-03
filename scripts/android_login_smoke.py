"""Exercise the shipped Android UI against the live Party QA account.

Credentials come only from CI secrets. Everything written to android-smoke/ is
uploaded as a workflow artifact, so never store unfiltered logcat, UI XML or a
screenshot that shows the account.
"""
from __future__ import annotations

import json
import os
import re
import subprocess
import sys
import time
from pathlib import Path

PACKAGE = 'io.github.amirx01.party'
OUT = Path('android-smoke')
LONG_VALUE = re.compile(r'[A-Za-z0-9_+/=-]{70,}')
SENSITIVE_LINE = re.compile(r'token|password|authorization|cookie|secret', re.IGNORECASE)
GATEWAY_FAILURE_TEXTS = ('Connection lost', 'Check your internet connection', "Can't connect to")


class SmokeFailure(Exception):
    """The app did not behave as this run expected."""


def scrub(text: str, username: str, password: str) -> str:
    # str.replace('', x) would insert x between every character, so skip empties.
    for secret, label in ((password, '[password]'), (username, '[qa-user]')):
        if secret:
            text = text.replace(secret, label)
    return LONG_VALUE.sub('[long-value]', text)


def shows_secret(text: str, username: str, password: str) -> bool:
    return any(secret and secret in text for secret in (username, password))


def app_log_lines(raw: str) -> list[str]:
    return [
        line for line in raw.splitlines()
        if ('flutter' in line.lower() or PACKAGE in line) and not SENSITIVE_LINE.search(line)
    ]


def is_logged_in(xml: str) -> bool:
    return 'Party Playtest' in xml or (
        'My friends' in xml and ('Add friend' in xml or 'Direct messages' in xml)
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

    def scrub(self, text: str) -> str:
        return scrub(text, self.username, self.password)

    def capture(self, name: str) -> None:
        xml = self.d.dump_hierarchy()
        (self.out / f'{name}.xml').write_text(self.scrub(xml))
        if shows_secret(xml, self.username, self.password):
            # Pixels cannot be scrubbed. Keep the sanitized XML as the evidence.
            self.result.setdefault('screenshots_withheld', []).append(name)
            return
        self.d.screenshot(str(self.out / f'{name}.png'))

    def click_label(self, label: str) -> bool:
        d = self.d
        for selector in (d(text=label), d(description=label), d(descriptionContains=label)):
            if selector.exists:
                selector.click()
                return True
        return False

    def dismiss_permissions(self) -> None:
        for label in ('Allow', 'While using the app', 'Only this time'):
            button = self.d(packageName='com.android.permissioncontroller', text=label)
            if button.exists:
                button.click()

    def login(self) -> None:
        d = self.d
        d.app_start(PACKAGE, use_monkey=True)
        deadline = time.time() + 100
        while time.time() < deadline:
            self.dismiss_permissions()
            if d(className='android.widget.EditText').count >= 2:
                break
            self.click_label('Sign in with username')
            time.sleep(2)
        self.capture('before-login')
        fields = d(className='android.widget.EditText')
        if fields.count < 2:
            raise SmokeFailure('Login fields not found; inspect sanitized UI evidence')
        fields[0].set_text(self.username)
        fields[1].set_text(self.password)
        d.press('back')
        if not self.click_label('Sign in'):
            raise SmokeFailure('Sign-in button not found')
        print('Submitted QA credentials through Android app UI.', flush=True)

    def wait_for_chat(self, seconds: int = 100) -> bool:
        deadline = time.time() + seconds
        while time.time() < deadline:
            self.dismiss_permissions()
            if is_logged_in(self.d.dump_hierarchy()):
                return True
            if self.click_label('Tap to continue') or self.click_label('Tap anywhere to continue'):
                time.sleep(2)
            time.sleep(2)
        return False

    def run(self, expect_connection_failure: bool) -> None:
        subprocess.run(['adb', 'logcat', '-c'], check=True)
        self.login()
        self.result['authenticated_ui'] = self.wait_for_chat()
        self.capture('after-login')
        if expect_connection_failure:
            reproduced = not self.result['authenticated_ui'] and shows_gateway_failure(
                self.d.dump_hierarchy()
            )
            self.result['expected_gateway_failure'] = reproduced
            if not reproduced:
                raise SmokeFailure('Expected the original gateway failure, not another failure')
            print('REPRODUCED: original APK cannot reach gateway after authentication.', flush=True)
        else:
            if not self.result['authenticated_ui']:
                raise SmokeFailure('Android did not reach authenticated chat UI')
            print('PASS: Android APK reached authenticated chat UI.', flush=True)

    def write_evidence(self) -> None:
        (self.out / 'result.json').write_text(json.dumps(self.result, indent=2))
        raw = subprocess.run(
            ['adb', 'logcat', '-d', '-v', 'brief'], capture_output=True, text=True, check=False
        ).stdout
        (self.out / 'app-log.txt').write_text(self.scrub('\n'.join(app_log_lines(raw))))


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
    finally:
        smoke.write_evidence()
    return 0


if __name__ == '__main__':
    sys.exit(main())

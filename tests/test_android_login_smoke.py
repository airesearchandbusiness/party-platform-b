import contextlib
import io
import json
import os
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'scripts'))

import android_login_smoke as smoke

USER, PASSWORD = 'qa-account', 'correct horse battery'


class FakeSelector:
    def __init__(self, exists=False, count=0, on_click=None):
        self.exists, self.count = exists, count
        self.on_click = on_click or (lambda: None)
        self.typed = []

    def click(self):
        self.on_click()

    def __getitem__(self, index):
        field = FakeSelector()
        self.typed.append(field)
        return field

    def set_text(self, text):
        self.text = text


class FakeDevice:
    """Enough of uiautomator2 to drive the flow: a login form, then one final screen."""

    def __init__(self, after_login):
        self.after_login = after_login
        self.submitted = False
        self.fields = FakeSelector(count=2)
        self.screenshots = []

    def __call__(self, **query):
        if query.get('className') == 'android.widget.EditText':
            return self.fields
        if query.get('text') == 'Sign in' and not self.submitted:
            return FakeSelector(exists=True, on_click=lambda: setattr(self, 'submitted', True))
        return FakeSelector()

    def app_start(self, package, use_monkey=False):
        self.started = package

    def press(self, key):
        pass

    def dump_hierarchy(self):
        if not self.submitted:
            return '<node text="Sign in"/>'
        return self.after_login

    def screenshot(self, path):
        self.screenshots.append(Path(path).name)
        Path(path).write_bytes(b'png')


class HelperTest(unittest.TestCase):
    def test_scrub_replaces_credentials_and_long_values(self):
        token = 'A' * 80
        text = f'user={USER} pass={PASSWORD} session {token} short=abc'
        self.assertEqual(
            smoke.scrub(text, USER, PASSWORD),
            'user=[qa-user] pass=[password] session [long-value] short=abc',
        )

    def test_scrub_with_empty_secret_leaves_text_readable(self):
        self.assertEqual(smoke.scrub('Connection lost', '', ''), 'Connection lost')

    def test_app_log_lines_keep_app_output_and_drop_sensitive_lines(self):
        raw = '\n'.join([
            'I/flutter ( 1234): gateway connect failed',
            'D/SomethingElse( 99): unrelated',
            'I/ActivityManager: Start proc io.github.amirx01.party',
            'I/flutter ( 1234): Authorization: Bearer abc',
            'I/flutter ( 1234): saved session TOKEN refreshed',
            'W/Flutter ( 1234): frame dropped',
        ])
        self.assertEqual(smoke.app_log_lines(raw), [
            'I/flutter ( 1234): gateway connect failed',
            'I/ActivityManager: Start proc io.github.amirx01.party',
            'W/Flutter ( 1234): frame dropped',
        ])

    def test_screen_classification(self):
        self.assertTrue(smoke.is_logged_in('<node text="Party Playtest"/>'))
        self.assertTrue(smoke.is_logged_in('My friends ... Direct messages'))
        self.assertFalse(smoke.is_logged_in('My friends'))
        self.assertTrue(smoke.shows_gateway_failure("Can't connect to 65.109.219.246"))
        self.assertFalse(smoke.shows_gateway_failure('Wrong password'))


class FlowTest(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.out = Path(folder.name)
        for target in ('time.sleep', 'subprocess.run'):
            patcher = mock.patch(f'android_login_smoke.{target}')
            patcher.start()
            self.addCleanup(patcher.stop)
        smoke.subprocess.run.return_value = mock.Mock(stdout='I/flutter: ready\nI/flutter: password=x\n')

    def run_flow(self, after_login, expect_failure, seconds=0):
        device = FakeDevice(after_login)
        flow = smoke.Smoke(device, USER, PASSWORD, out=self.out)
        flow.wait_for_chat = lambda _seconds=100, original=flow.wait_for_chat: original(seconds)
        with contextlib.redirect_stdout(io.StringIO()):
            try:
                flow.run(expect_failure)
            finally:
                flow.write_evidence()
        return device, flow

    def test_successful_login_types_credentials_and_passes(self):
        device, flow = self.run_flow('<node text="Party Playtest"/>', expect_failure=False, seconds=5)
        self.assertEqual([field.text for field in device.fields.typed], [USER, PASSWORD])
        self.assertEqual(flow.result, {'authenticated_ui': True})
        self.assertEqual(device.screenshots, ['before-login.png', 'after-login.png'])
        self.assertEqual(json.loads((self.out / 'result.json').read_text()), flow.result)
        self.assertEqual((self.out / 'app-log.txt').read_text(), 'I/flutter: ready')

    def test_unexpected_login_failure_is_reported(self):
        with self.assertRaisesRegex(smoke.SmokeFailure, 'did not reach authenticated chat UI'):
            self.run_flow('<node text="Wrong password"/>', expect_failure=False)
        self.assertEqual(json.loads((self.out / 'result.json').read_text()), {'authenticated_ui': False})

    def test_expected_gateway_failure_is_reproduced(self):
        _, flow = self.run_flow('<node text="Connection lost"/>', expect_failure=True)
        self.assertEqual(flow.result, {'authenticated_ui': False, 'expected_gateway_failure': True})

    def test_other_failure_does_not_count_as_the_gateway_failure(self):
        with self.assertRaisesRegex(smoke.SmokeFailure, 'Expected the original gateway failure'):
            self.run_flow('<node text="Wrong password"/>', expect_failure=True)

    def test_working_build_does_not_count_as_the_gateway_failure(self):
        with self.assertRaisesRegex(smoke.SmokeFailure, 'Expected the original gateway failure'):
            self.run_flow('<node text="Party Playtest"/>', expect_failure=True, seconds=5)

    def test_screenshot_is_withheld_when_the_account_is_on_screen(self):
        screen = f'<node text="Party Playtest"/><node text="{USER}"/>'
        device, flow = self.run_flow(screen, expect_failure=False, seconds=5)
        self.assertEqual(device.screenshots, ['before-login.png'])
        self.assertEqual(flow.result['screenshots_withheld'], ['after-login'])
        saved = (self.out / 'after-login.xml').read_text()
        self.assertNotIn(USER, saved)
        self.assertIn('[qa-user]', saved)


def fake_uiautomator2(test, assets=(), connect=None):
    """Put a stand-in uiautomator2 package first on sys.path for one test."""
    folder = tempfile.TemporaryDirectory()
    test.addCleanup(folder.cleanup)
    package = Path(folder.name) / 'uiautomator2'
    (package / 'assets').mkdir(parents=True)
    for name in assets:
        (package / 'assets' / name).write_bytes(b'server')
    (package / '__init__.py').write_text(connect or '')
    test.addCleanup(sys.modules.pop, 'uiautomator2', None)
    sys.modules.pop('uiautomator2', None)
    patcher = mock.patch.object(sys, 'path', [folder.name, *sys.path])
    patcher.start()
    test.addCleanup(patcher.stop)


class MainTest(unittest.TestCase):
    def test_missing_secrets_stop_before_touching_a_device(self):
        for env in ({}, {'PARTY_QA_USERNAME': USER, 'PARTY_QA_PASSWORD': ''}):
            err = io.StringIO()
            with mock.patch.dict(os.environ, env, clear=True), contextlib.redirect_stderr(err):
                self.assertEqual(smoke.main([]), 2)
            self.assertIn('secrets are required', err.getvalue())

    def test_install_check_rejects_a_package_without_its_device_server(self):
        # uiautomator2 3.8.0 on PyPI ships assets/ with only .gitignore and sync.sh.
        fake_uiautomator2(self, assets=('sync.sh',))
        err = io.StringIO()
        with contextlib.redirect_stderr(err):
            self.assertEqual(smoke.main(['--check-install']), 1)
        self.assertIn('ships no device server', err.getvalue())

    def test_install_check_accepts_a_package_with_its_device_server(self):
        fake_uiautomator2(self, assets=('u2.jar', 'app-uiautomator.apk'))
        with contextlib.redirect_stdout(io.StringIO()) as out:
            self.assertEqual(smoke.main(['--check-install']), 0)
        self.assertIn('u2.jar', out.getvalue())

    def test_failed_connection_still_leaves_result_json(self):
        fake_uiautomator2(self, connect=(
            'def connect():\n'
            '    raise FileNotFoundError("Resource assets/u2.apk not found in uiautomator2 package.")\n'
        ))
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        out = Path(folder.name) / 'android-smoke'
        env = {'PARTY_QA_USERNAME': USER, 'PARTY_QA_PASSWORD': PASSWORD}
        with mock.patch.object(smoke, 'OUT', out), mock.patch.dict(os.environ, env, clear=True), \
                mock.patch('android_login_smoke.subprocess.run') as run, \
                contextlib.redirect_stderr(io.StringIO()):
            run.return_value = mock.Mock(stdout='')
            with contextlib.suppress(FileNotFoundError):
                smoke.main([])
        self.assertTrue((out / 'result.json').is_file())


if __name__ == '__main__':
    unittest.main()

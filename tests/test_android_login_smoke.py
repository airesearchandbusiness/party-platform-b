import contextlib
import io
import json
import os
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock
from xml.sax.saxutils import escape

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'scripts'))

import android_login_smoke as smoke

USER, PASSWORD = 'qa-account', 'correct horse battery'


# The login screen as uiautomator dumps it from the client's LoginForm on Android,
# modelled on the semantics tree of the real widget (Flutter 3.50, see
# clients/native/lib/features/auth/presentation/widgets/login_form.dart and
# FluxerInput's Semantics(label: name, textField: true) wrapper) mapped through
# Flutter's AccessibilityBridge: text fields carry their value as text, other
# nodes their label as content-desc, and only tappable nodes are clickable.
KEYBOARD_TOP = 1400
LOGIN_SCREEN = """<?xml version='1.0' encoding='UTF-8' standalone='yes' ?>
<hierarchy rotation="0">
  <node index="0" text="" class="android.widget.FrameLayout" package="{pkg}" content-desc="" clickable="false" focused="false" password="false" bounds="[0,0][1080,2400]">
    <node index="0" text="" class="android.view.View" package="{pkg}" content-desc="Sign in to Party" clickable="false" focused="false" password="false" bounds="[100,300][980,380]" />
    <node index="1" text="" class="android.widget.EditText" package="{pkg}" content-desc="" clickable="false" focused="false" password="false" bounds="[100,500][980,640]">
      <node index="0" text="{user}" class="android.widget.EditText" package="{pkg}" content-desc="" clickable="true" focused="{user_focused}" password="false" bounds="[100,540][980,640]" />
    </node>
    <node index="2" text="" class="android.widget.EditText" package="{pkg}" content-desc="" clickable="false" focused="false" password="false" bounds="[100,700][980,840]">
      <node index="0" text="{password}" class="android.widget.EditText" package="{pkg}" content-desc="" clickable="true" focused="{password_focused}" password="true" bounds="[100,740][900,840]" />
      <node index="1" text="" class="android.widget.Button" package="{pkg}" content-desc="Show password" clickable="true" focused="false" password="false" bounds="[900,740][980,840]" />
    </node>
    <node index="3" text="" class="android.view.View" package="{pkg}" content-desc="Forgot your password?" clickable="true" focused="false" password="false" bounds="[100,860][500,900]" />
    <node index="4" text="" class="android.widget.Button" package="{pkg}" content-desc="Log in" clickable="{can_submit}" focused="false" password="false" bounds="[100,1500][980,1600]" />
    <node index="5" text="" class="android.view.View" package="{pkg}" content-desc="OR" clickable="false" focused="false" password="false" bounds="[500,1650][580,1690]" />
    <node index="6" text="" class="android.widget.Button" package="{pkg}" content-desc="Log in with a passkey" clickable="true" focused="false" password="false" bounds="[100,1700][980,1800]" />
  </node>
</hierarchy>"""


def app_screen(*labels):
    """A dump of some other screen of the app, one node per visible label."""
    nodes = ''.join(
        f'<node text="{escape(label, {chr(34): "&quot;"})}" class="android.view.View" package="{smoke.PACKAGE}" />'
        for label in labels
    )
    return (
        "<?xml version='1.0' encoding='UTF-8' standalone='yes' ?>\n"
        f'<hierarchy rotation="0"><node text="" package="{smoke.PACKAGE}">{nodes}</node></hierarchy>'
    )


class Picture:
    def __init__(self, device):
        self.device = device

    def save(self, path):
        self.device.screenshots.append(Path(path).name)
        Path(path).write_bytes(b'png')


class FakeSelector:
    def __init__(self, exists=False, on_set_text=None):
        self.exists = exists
        self.on_set_text = on_set_text

    def click(self):
        pass

    def set_text(self, text):
        if self.on_set_text is None:
            raise AssertionError('set_text on a selector that matches nothing')
        self.on_set_text(text)


READY_LINE = 'I/flutter ( 1234): [info] | 12:00:00 | [Gateway] READY transaction committed successfully in 12ms'


def dialog(title, button, package=smoke.PACKAGE, attribute='content-desc'):
    """A dump with a dialog in front; its button is at the bottom right."""
    return (
        f'<hierarchy rotation="0"><node text="" package="{package}" clickable="false">'
        f'<node class="android.view.View" package="{package}" clickable="false" '
        f'{attribute}="{escape(title, {chr(34): "&quot;"})}" bounds="[100,900][980,1000]" />'
        f'<node class="android.widget.Button" package="{package}" clickable="true" '
        f'{attribute}="{escape(button)}" bounds="[700,1100][900,1200]" /></node></hierarchy>'
    )


class FakeDevice:
    """Enough of uiautomator2 and the app to drive the flow: the login form, then one final screen.

    Like Flutter, it accepts text only into the focused field, shows the
    keyboard over the lower screen while a field has focus, and only "Log in"
    submits the form.
    """

    def __init__(self, after_login, accepts=(USER, PASSWORD), focus_moves=True):
        self.after_login = after_login
        self.accepts = accepts
        self.focus_moves = focus_moves
        self.after_restart = after_login
        self.dialogs = []  # dumps shown in front, one after the other, after sign-in
        self.starts = 0
        self.values = {'username': '', 'password': ''}
        self.focused = None
        self.keyboard = False
        self.submitted = False
        self.left_app = False
        self.clicked = []
        self.screenshots = []

    def __call__(self, **query):
        if query == {'focused': True, 'className': 'android.widget.EditText'}:
            return FakeSelector(exists=bool(self.focused), on_set_text=self._type)
        return FakeSelector()

    def _type(self, text):
        if self.focused:
            self.values[self.focused] = text

    def app_start(self, package, use_monkey=False):
        self.started = package
        self.starts += 1
        if self.starts > 1:
            self.after_login = self.after_restart

    def app_stop(self, package):
        self.stopped = package

    def shell(self, cmd):
        return mock.Mock(output=f'  mInputShown={str(self.keyboard).lower()}\n')

    def press(self, key):
        if key != 'back':
            return
        if self.keyboard:
            self.keyboard = False
        else:
            self.left_app = True

    def click(self, x, y):
        if self.submitted and self.dialogs:
            if 700 <= x <= 900 and 1100 <= y <= 1200:
                self.clicked.append('dialog button')
                self.dialogs.pop(0)
            return
        if self.keyboard and y >= KEYBOARD_TOP:
            self.clicked.append('keyboard')
            return
        if 100 <= x <= 980 and 540 <= y <= 640:
            self.clicked.append('username')
            self.focused, self.keyboard = 'username', True
        elif 100 <= x <= 900 and 740 <= y <= 840:
            self.clicked.append('password')
            if self.focus_moves:
                self.focused = 'password'
            self.keyboard = True
        elif 100 <= x <= 980 and 1500 <= y <= 1600:
            self.clicked.append('Log in')
            if self.can_submit:
                self.submitted = (self.values['username'], self.values['password']) == self.accepts
        else:
            self.clicked.append((x, y))

    @property
    def can_submit(self):
        return bool(self.values['username'] and self.values['password'])

    def dump_hierarchy(self):
        if self.left_app:
            return '<hierarchy rotation="0"><node package="com.android.launcher" text="" /></hierarchy>'
        if self.submitted:
            return self.dialogs[0] if self.dialogs else self.after_login
        return LOGIN_SCREEN.format(
            pkg=smoke.PACKAGE,
            user=self.values['username'],
            password='\u2022' * len(self.values['password']),
            user_focused=str(self.focused == 'username').lower(),
            password_focused=str(self.focused == 'password').lower(),
            can_submit=str(self.can_submit).lower(),
        )

    def screenshot(self, path=None):
        picture = Picture(self)
        if path is None:
            return picture
        picture.save(path)


class FakeClock:
    def __init__(self):
        self.now = 1000.0

    def time(self):
        return self.now

    def sleep(self, seconds):
        self.now += seconds


class HelperTest(unittest.TestCase):
    def test_scrub_replaces_credentials_and_long_values(self):
        token = 'A' * 80
        text = f'user={USER} pass={PASSWORD} session {token} short=abc'
        self.assertEqual(
            smoke.scrub(text, USER, PASSWORD),
            'user=[qa-user] pass=[password] session [long-value] short=abc',
        )

    def test_scrub_covers_xml_escaping_and_letter_case(self):
        # A UI dump escapes & < > " inside attributes, and the app may change case.
        user, password = 'qa_account', 'p<ss&w"0rd'
        dump = '<node text="p&lt;ss&amp;w&quot;0RD" content-desc="QA_Account" />'
        self.assertEqual(
            smoke.scrub(dump, user, password),
            '<node text="[password]" content-desc="[qa-user]" />',
        )

    def test_scrub_replaces_session_tokens(self):
        token = 'flx_' + 'aZ09' * 9
        self.assertEqual(smoke.scrub(f'Authorization: {token}.', USER, PASSWORD), 'Authorization: [token].')

    def test_a_screenshot_is_safe_only_for_a_clean_dump_of_the_app(self):
        self.assertTrue(smoke.is_safe_to_picture(app_screen('Party Playtest'), USER, PASSWORD))
        unsafe = {
            'empty-hierarchy stub': "<?xml version='1.0' encoding='UTF-8' standalone='yes' ?>\r\n<hierarchy rotation=\"0\" />",
            'unreadable dump': '<hierarchy><node',
            'another app': app_screen('Party Playtest').replace(smoke.PACKAGE, 'com.android.launcher'),
            'username in other case': app_screen(USER.upper()),
            'escaped password': app_screen('p<ss&w0rd'),
            'password in a hint': app_screen('x').replace('<node text="x"', '<node hint="p&lt;ss&amp;w0rd" text="x"'),
        }
        for case, dump in unsafe.items():
            with self.subTest(case):
                self.assertFalse(smoke.is_safe_to_picture(dump, USER, 'p<ss&w0rd' if 'password' in case else PASSWORD))

    def test_a_username_inside_the_package_name_does_not_withhold_every_screenshot(self):
        self.assertTrue(smoke.is_safe_to_picture(app_screen('Direct messages'), 'amirx01', PASSWORD))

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
        self.assertTrue(smoke.is_logged_in(app_screen('Messages', 'Add friends', 'Personal notes')))
        self.assertFalse(smoke.is_logged_in(app_screen('Messages', 'Add friends')))
        self.assertTrue(smoke.shows_gateway_failure("Can't connect to 65.109.219.246"))
        self.assertFalse(smoke.shows_gateway_failure('Wrong password'))


    def test_known_dialogs_are_closed_with_their_own_button(self):
        for title, button in smoke.BLOCKING_DIALOGS:
            for attribute in ('text', 'content-desc'):
                with self.subTest(title=title, attribute=attribute):
                    found = smoke.blocking_dialog_button(dialog(f'{title} now', button, attribute=attribute))
                    self.assertEqual(found.get(attribute), button)

    def test_a_dialog_about_party_not_responding_is_left_alone(self):
        self.assertIsNone(smoke.blocking_dialog_button(
            dialog("Party isn't responding", 'Close app', package='android', attribute='text')))

    def test_an_ordinary_screen_has_no_dialog_to_close(self):
        self.assertIsNone(smoke.blocking_dialog_button(app_screen('Party Playtest', 'Close', "Don't ask again")))
        self.assertIsNone(smoke.blocking_dialog_button('<hierarchy><node'))

    def test_both_permission_controllers_are_recognised(self):
        for package in ('com.android.permissioncontroller', 'com.google.android.permissioncontroller'):
            self.assertRegex(package, f'^{smoke.PERMISSION_CONTROLLERS}$')
        self.assertNotRegex('com.other.android.permissioncontroller', f'^{smoke.PERMISSION_CONTROLLERS}$')

    def test_the_texts_the_script_waits_for_are_in_the_client(self):
        lib = Path(__file__).resolve().parents[1] / 'clients/native/lib'
        self.assertIn(smoke.GATEWAY_READY_LINE, (lib / 'core/gateway/gateway_event_handler.dart').read_text())
        strings = json.loads((lib / 'l10n/fluxer_en.arb').read_text())
        self.assertIn((strings['observabilityReportingConsentTitle'],
                       strings['observabilityReportingConsentDecline']), smoke.BLOCKING_DIALOGS)
        self.assertEqual(strings['logIn'], smoke.LOG_IN)
        self.assertTrue(smoke.is_logged_in(app_screen(
            strings['dmListMessagesTitle'], strings['dmAddFriends'], strings['personalNotesTitle'])))


class FlowTest(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.out = Path(folder.name)
        for target, value in (('time', FakeClock()), ('subprocess.run', mock.DEFAULT)):
            patcher = mock.patch(f'android_login_smoke.{target}', value)
            patcher.start()
            self.addCleanup(patcher.stop)
        # logcat for each start of the app; clearing it moves on to the next one.
        self.logs = [f'I/flutter: ready\n{READY_LINE}\nI/flutter: password=x\n', f'{READY_LINE}\n']
        self.cleared = 0
        smoke.subprocess.run.side_effect = self.adb

    def adb(self, command, **_):
        self.assertEqual(command[:2], ['adb', 'logcat'])
        if command[2] == '-c':
            self.cleared += 1
            return mock.Mock(stdout='')
        return mock.Mock(stdout=self.logs[min(self.cleared, len(self.logs)) - 1])

    def run_flow(self, after_login, expect_failure, device=None, logs=None):
        device = device or FakeDevice(after_login)
        self.logs = self.logs if logs is None else logs
        flow = smoke.Smoke(device, USER, PASSWORD, out=self.out)
        self.stdout = io.StringIO()
        with contextlib.redirect_stdout(self.stdout):
            try:
                flow.run(expect_failure)
            finally:
                flow.write_evidence()
        return device, flow

    def test_successful_login_types_credentials_and_passes(self):
        device, flow = self.run_flow(app_screen('Party Playtest'), expect_failure=False)
        self.assertEqual(device.values, {'username': USER, 'password': PASSWORD})
        self.assertEqual(device.clicked, ['username', 'password', 'Log in'])
        self.assertFalse(device.left_app)
        self.assertEqual(flow.result, {
            'authenticated_ui': True, 'gateway_ready': True, 'session_restored_after_restart': True})
        self.assertEqual(device.screenshots, ['before-login.png', 'after-login.png', 'after-restart.png'])
        self.assertEqual((device.stopped, device.starts, self.cleared), (smoke.PACKAGE, 2, 2))
        self.assertEqual(json.loads((self.out / 'result.json').read_text()), flow.result)
        # Both starts of the app, without the sensitive line.
        self.assertEqual((self.out / 'app-log.txt').read_text(), f'I/flutter: ready\n{READY_LINE}\n{READY_LINE}')
        self.assertIn('Submitted QA credentials', self.stdout.getvalue())

    def test_password_never_reaches_another_field(self):
        # If tapping the password field does not move focus, typing would land in
        # the visible username field. The run must stop before that.
        device = FakeDevice(app_screen('Party Playtest'), focus_moves=False)
        with self.assertRaisesRegex(smoke.SmokeFailure, 'password field did not take focus'):
            self.run_flow(None, expect_failure=False, device=device)
        self.assertEqual(device.values, {'username': USER, 'password': ''})
        self.assertNotIn('Log in', device.clicked)

    def test_rejected_login_is_not_reported_as_submitted(self):
        device = FakeDevice(app_screen('Party Playtest'), accepts=(USER, 'another password'))
        with self.assertRaisesRegex(smoke.SmokeFailure, 'Login form still shown after pressing "Log in"'):
            self.run_flow(None, expect_failure=False, device=device)
        self.assertNotIn('Submitted', self.stdout.getvalue())
        self.assertTrue((self.out / 'after-submit.xml').is_file())

    def test_login_screen_without_the_form_is_reported(self):
        device = FakeDevice(app_screen('Party Playtest'))
        device.left_app = True
        with self.assertRaisesRegex(smoke.SmokeFailure, 'Login form not found'):
            self.run_flow(None, expect_failure=False, device=device)
        self.assertEqual(device.clicked, [])

    def test_unexpected_login_failure_is_reported(self):
        with self.assertRaisesRegex(smoke.SmokeFailure, 'did not reach authenticated chat UI'):
            self.run_flow(app_screen('Wrong password'), expect_failure=False)
        self.assertEqual(json.loads((self.out / 'result.json').read_text()),
                         {'authenticated_ui': False, 'gateway_ready': True})

    def test_chat_ui_without_a_ready_gateway_is_not_a_login(self):
        # The chat list can come from the local cache while the gateway is unreachable.
        with self.assertRaisesRegex(smoke.SmokeFailure, 'the gateway never became ready'):
            self.run_flow(app_screen('Party Playtest'), expect_failure=False, logs=['I/flutter: connecting\n'])
        self.assertEqual(json.loads((self.out / 'result.json').read_text()),
                         {'authenticated_ui': False, 'gateway_ready': False})

    def test_ready_line_is_remembered_when_logcat_drops_it(self):
        flow = smoke.Smoke(FakeDevice(None), USER, PASSWORD, out=self.out)
        flow.clear_log()
        self.assertTrue(flow.saw_gateway_ready())
        self.logs = ['I/flutter: later lines only\n']
        self.assertTrue(flow.saw_gateway_ready())
        flow.clear_log()
        self.assertFalse(flow.saw_gateway_ready(), 'a cleared log starts over')

    def test_dialogs_over_the_app_are_closed(self):
        device = FakeDevice(app_screen('Party Playtest'))
        device.dialogs = [dialog(title, button) for title, button in smoke.BLOCKING_DIALOGS]
        self.run_flow(None, expect_failure=False, device=device)
        self.assertEqual(device.clicked, ['username', 'password', 'Log in'] + ['dialog button'] * 3)

    def test_session_that_does_not_reconnect_after_a_restart_fails(self):
        device = FakeDevice(app_screen('Party Playtest'))
        device.after_restart = app_screen('Sign in to Party')
        with self.assertRaisesRegex(smoke.SmokeFailure, 'Saved Android session did not reconnect'):
            self.run_flow(None, expect_failure=False, device=device)
        self.assertIs(json.loads((self.out / 'result.json').read_text())['session_restored_after_restart'], False)

    def test_ready_line_of_the_first_start_does_not_count_after_the_restart(self):
        with self.assertRaisesRegex(smoke.SmokeFailure, 'did not reconnect; the gateway never became ready'):
            self.run_flow(app_screen('Party Playtest'), expect_failure=False,
                          logs=[f'{READY_LINE}\n', 'I/flutter: connecting\n'])

    def test_expected_gateway_failure_is_reproduced(self):
        # Also when the old app draws the chat list with the error over it.
        for screen in (app_screen('Connection lost'), app_screen('Party Playtest', 'Connection lost')):
            with self.subTest(screen):
                device, flow = self.run_flow(screen, expect_failure=True, logs=['I/flutter: connecting\n'])
                self.assertEqual(flow.result, {
                    'authenticated_ui': False, 'gateway_ready': False, 'expected_gateway_failure': True})
                self.assertEqual(device.starts, 1)
                self.cleared = 0

    def test_error_text_with_a_ready_gateway_is_not_the_old_failure(self):
        with self.assertRaisesRegex(smoke.SmokeFailure, 'Expected the original gateway failure'):
            self.run_flow(app_screen('Connection lost'), expect_failure=True)

    def test_other_failure_does_not_count_as_the_gateway_failure(self):
        with self.assertRaisesRegex(smoke.SmokeFailure, 'Expected the original gateway failure'):
            self.run_flow(app_screen('Wrong password'), expect_failure=True)

    def test_working_build_does_not_count_as_the_gateway_failure(self):
        with self.assertRaisesRegex(smoke.SmokeFailure, 'Expected the original gateway failure'):
            self.run_flow(app_screen('Party Playtest'), expect_failure=True)

    def test_screenshot_is_withheld_when_the_account_is_on_screen(self):
        screen = app_screen('Party Playtest', USER)
        device, flow = self.run_flow(screen, expect_failure=False)
        self.assertEqual(device.screenshots, ['before-login.png'])
        self.assertEqual(flow.result['screenshots_withheld'], ['after-login', 'after-restart'])
        saved = (self.out / 'after-login.xml').read_text()
        self.assertNotIn(USER, saved)
        self.assertIn('[qa-user]', saved)


    def test_screenshot_is_dropped_when_the_screen_changes_after_the_check(self):
        class ChangingDevice(FakeDevice):
            def screenshot(self, path=None):
                picture = super().screenshot(path)
                if self.submitted:  # the account name appears just after the check
                    self.after_login = app_screen('Party Playtest', USER)
                return picture

        device, flow = self.run_flow(None, expect_failure=False, device=ChangingDevice(app_screen('Party Playtest')))
        self.assertEqual(device.screenshots, ['before-login.png'])
        self.assertEqual(flow.result['screenshots_withheld'], ['after-login', 'after-restart'])
        self.assertNotIn(USER, (self.out / 'after-login.xml').read_text())

    def test_screenshot_is_withheld_when_the_dump_is_empty(self):
        device = FakeDevice(None)
        device.dump_hierarchy = lambda: '<hierarchy rotation="0" />'
        flow = smoke.Smoke(device, USER, PASSWORD, out=self.out)
        flow.capture('empty')
        self.assertEqual(device.screenshots, [])
        self.assertEqual(flow.result['screenshots_withheld'], ['empty'])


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

    def test_device_errors_do_not_print_the_typed_credential(self):
        # uiautomator2 raises e.g. UiObjectNotFoundError(code, message, (selector, text))
        # from set_text; in a traceback the text is repr-escaped, which defeats
        # GitHub's exact-match secret masking for passwords with quotes or backslashes.
        password = 'Zq\'7"x\\Vk'
        fake_uiautomator2(self, connect=(
            'class UiObjectNotFoundError(Exception): pass\n'
            'def connect():\n'
            '    import os\n'
            '    raise UiObjectNotFoundError(-32002, "not found", '
            '({"className": "android.widget.EditText"}, os.environ["PARTY_QA_PASSWORD"]))\n'
        ))
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        out = Path(folder.name) / 'android-smoke'
        env = {'PARTY_QA_USERNAME': USER, 'PARTY_QA_PASSWORD': password}
        err = io.StringIO()
        with mock.patch.object(smoke, 'OUT', out), mock.patch.dict(os.environ, env, clear=True), \
                mock.patch('android_login_smoke.subprocess.run') as run, contextlib.redirect_stderr(err):
            run.return_value = mock.Mock(stdout='')
            self.assertEqual(smoke.main([]), 1)
        result = json.loads((out / 'result.json').read_text())
        self.assertIn('UiObjectNotFoundError', result['failure'])
        self.assertIn('UiObjectNotFoundError', err.getvalue())
        for text in (err.getvalue(), json.dumps(result), result['failure']):
            for form in (password, repr(password)[1:-1], 'Zq', 'Vk'):
                self.assertNotIn(form, text)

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
            self.assertEqual(smoke.main([]), 1)
        result = json.loads((out / 'result.json').read_text())
        self.assertIn('FileNotFoundError', result['failure'])


if __name__ == '__main__':
    unittest.main()

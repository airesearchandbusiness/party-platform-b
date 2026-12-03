"""Exercise the shipped Android UI against the live Party QA account.

Credentials come only from CI secrets. Never upload unfiltered logcat or UI XML.
"""
import json, os, re, subprocess, time
from pathlib import Path
import uiautomator2 as u2

PACKAGE = 'io.github.amirx01.party'
OUT = Path('android-smoke'); OUT.mkdir(exist_ok=True)
USERNAME = os.environ['PARTY_QA_USERNAME']
PASSWORD = os.environ['PARTY_QA_PASSWORD']
d = u2.connect()
d.implicitly_wait(3)

def scrub(text):
    text = text.replace(PASSWORD, '[password]').replace(USERNAME, '[qa-user]')
    return re.sub(r'[A-Za-z0-9_+/=-]{70,}', '[long-value]', text)

def capture(name):
    d.screenshot(str(OUT / (name + '.png')))
    (OUT / (name + '.xml')).write_text(scrub(d.dump_hierarchy()))

def click_label(label):
    for selector in (d(text=label), d(description=label), d(descriptionContains=label)):
        if selector.exists:
            selector.click(); return True
    return False

def dismiss_permissions():
    # Google emulator images use Google's permission controller package.
    for label in ('Allow', 'While using the app', 'Only this time'):
        button=d(packageNameMatches=r'com\.(google\.)?android\.permissioncontroller', text=label)
        if button.exists:
            button.click()
    # The launcher can stall while a newly booted CI emulator is busy.
    # Never dismiss an ANR belonging to Party itself.
    if d(text="Pixel Launcher isn't responding").exists:
        d(text='Close app').click()
    # This plugin uses native TextViews, whereas Flutter uses descriptions.
    if 'You need to install a distributor' in d.dump_hierarchy():
        d(className='android.widget.Button', description='Close').click()
    # Force-stopping the test app can trigger the upstream crash-report
    # consent prompt. Decline reporting for this dedicated QA account.
    if 'Help fix crashes' in d.dump_hierarchy():
        click_label("Don't ask again")

def logged_in():
    xml = d.dump_hierarchy()
    return ('Party Playtest' in xml or
            ('My friends' in xml and ('Add friend' in xml or 'Direct messages' in xml)) or
            ('Messages' in xml and 'Add friends' in xml and 'Personal notes' in xml))

def gateway_ready():
    logs=subprocess.run(['adb','logcat','-d','-v','brief'],capture_output=True,text=True,check=True).stdout
    return '[Gateway] READY transaction committed successfully' in logs

def login():
    d.app_start(PACKAGE, use_monkey=True)
    deadline = time.time() + 100
    while time.time() < deadline:
        dismiss_permissions()
        if d(className='android.widget.EditText', clickable=True).count >= 2:
            break
        if click_label('Sign in with username'):
            time.sleep(2); continue
        time.sleep(2)
    capture('before-login')
    # Flutter exposes both a semantic wrapper and an editable child for each
    # field. Select only the actual clickable editors, not duplicate wrappers.
    fields=d(className='android.widget.EditText', clickable=True)
    assert fields.count == 2, 'Login fields not found; inspect sanitized UI evidence'
    fields[0].click()
    fields[0].set_text(USERNAME)
    fields[1].click()
    fields[1].set_text(PASSWORD)
    keyboard=d.shell('dumpsys input_method').output
    if re.search(r'(?:mInputShown|isInputViewShown)=true', keyboard):
        d.press('back')
    assert click_label('Log in'), 'Log-in button not found'
    print('Submitted QA credentials through Android app UI.', flush=True)

def wait_for_chat(seconds=100):
    deadline=time.time()+seconds
    while time.time()<deadline:
        dismiss_permissions()
        if logged_in() and gateway_ready(): return True
        if click_label('Tap to continue') or click_label('Tap anywhere to continue'):
            time.sleep(2)
        time.sleep(2)
    return False

result={}
try:
    subprocess.run(['adb','logcat','-c'],check=True)
    login()
    result['authenticated_ui']=wait_for_chat()
    capture('after-login')
    if os.environ.get('EXPECT_CONNECTION_FAILURE')=='true':
        xml=d.dump_hierarchy()
        result['expected_gateway_failure']=not result['authenticated_ui'] and any(t in xml for t in ['Connection lost','Check your internet connection',"Can't connect to"])
        assert result['expected_gateway_failure'], 'Expected the original gateway failure, not another failure'
        print('REPRODUCED: original APK cannot reach gateway after authentication.',flush=True)
    else:
        assert result['authenticated_ui'], 'Android did not reach authenticated chat UI'
        print('PASS: Android APK reached authenticated chat UI.',flush=True)
        d.app_stop(PACKAGE)
        subprocess.run(['adb','logcat','-c'],check=True)
        d.app_start(PACKAGE, use_monkey=True)
        result['session_restored_after_restart']=wait_for_chat()
        capture('after-restart')
        assert result['session_restored_after_restart'], 'Saved Android session did not reconnect'
        print('PASS: saved Android session reconnected after app restart.',flush=True)
finally:
    capture('final-state')
    (OUT/'result.json').write_text(json.dumps(result,indent=2))
    raw=subprocess.run(['adb','logcat','-d','-v','brief'],capture_output=True,text=True).stdout
    lines=[line for line in raw.splitlines() if ('flutter' in line.lower() or 'io.github.amirx01.party' in line) and not re.search(r'token|password|authorization|cookie|secret',line,re.I)]
    (OUT/'app-log.txt').write_text(scrub('\n'.join(lines)))

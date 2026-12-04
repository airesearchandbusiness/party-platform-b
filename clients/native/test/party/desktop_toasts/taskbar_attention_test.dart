import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/desktop_toasts/taskbar_attention.dart';

import 'support/fake_window_attention.dart';

void main() {
  test('flash(3) flashes the taskbar button three times', () {
    final FakeTaskbar fake = FakeTaskbar();
    final TaskbarAttention taskbar = TaskbarAttention(fake.backend);

    expect(taskbar.flash(3), isTrue);

    expect(fake.calls, <FlashCall>[
      (hwnd: 42, flags: kFlashwTray, count: 3, timeoutMs: 0),
    ]);
    expect(taskbar.flashing, isTrue);
  });

  test('stopFlash sends FLASHW_STOP once, and only after a flash', () {
    final FakeTaskbar fake = FakeTaskbar();
    final TaskbarAttention taskbar = TaskbarAttention(fake.backend)
      ..stopFlash();
    expect(fake.calls, isEmpty);

    taskbar
      ..flash(3)
      ..stopFlash()
      ..stopFlash();
    expect(fake.calls.last, (
      hwnd: 42,
      flags: kFlashwStop,
      count: 0,
      timeoutMs: 0,
    ));
    expect(fake.calls, hasLength(2));
    expect(taskbar.flashing, isFalse);
  });

  test('nothing happens without the window or off Windows', () {
    final FakeTaskbar fake = FakeTaskbar()..hwnd = null;
    expect(TaskbarAttention(fake.backend).flash(3), isFalse);
    expect(fake.calls, isEmpty);

    final TaskbarAttention unavailable = TaskbarAttention((
      flashWindow: null,
      isWindowVisible: null,
      findWindow: () => 42,
      taskbarObscured: null,
    ));
    expect(unavailable.flash(3), isFalse);
    expect(unavailable.flashing, isFalse);
  });

  test('a window hidden to the tray has no button to flash', () {
    final FakeTaskbar fake = FakeTaskbar()..visible = false;
    final TaskbarAttention taskbar = TaskbarAttention(fake.backend);
    expect(taskbar.flash(3), isFalse);
    expect(taskbar.flashing, isFalse);
    expect(fake.calls, isEmpty);

    // Without IsWindowVisible the flash cannot be proven either.
    final FakeTaskbar unknown = FakeTaskbar();
    final TaskbarAttention unproven = TaskbarAttention((
      flashWindow: unknown.backend.flashWindow,
      isWindowVisible: null,
      findWindow: () => 42,
      taskbarObscured: null,
    ));
    expect(unproven.flash(3), isFalse);
    expect(unknown.calls, isEmpty);
  });

  test('a flash behind a full-screen game starts but is not seen', () {
    final FakeTaskbar fake = FakeTaskbar()..obscured = true;
    final TaskbarAttention taskbar = TaskbarAttention(fake.backend);

    expect(taskbar.flash(3), isFalse);
    // Still lit for when the player alt-tabs, and still stoppable.
    expect(fake.calls, <FlashCall>[
      (hwnd: 42, flags: kFlashwTray, count: 3, timeoutMs: 0),
    ]);
    expect(taskbar.flashing, isTrue);
    taskbar.stopFlash();
    expect(fake.calls.last.flags, kFlashwStop);

    fake.obscured = false;
    expect(taskbar.flash(3), isTrue);
  });

  test('the real backend is not loaded off Windows', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    final TaskbarFlashBackend backend = container.read(
      taskbarFlashBackendProvider,
    );
    expect(backend.flashWindow, isNull);
    expect(backend.isWindowVisible, isNull);
    expect(backend.taskbarObscured, isNull);
  }, testOn: '!windows');

  // The Windows counterpart: there user32 always opens, so the real backend
  // must carry both calls and the full-screen check.
  test('the real backend is loaded on Windows', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    final TaskbarFlashBackend backend = container.read(
      taskbarFlashBackendProvider,
    );
    expect(backend.flashWindow, isNotNull);
    expect(backend.isWindowVisible, isNotNull);
    expect(backend.taskbarObscured, isNotNull);
  }, testOn: 'windows');

  test('the flash stops when the player looks at Party', () {
    final FakeTaskbar fake = FakeTaskbar();
    final ProviderContainer container = ProviderContainer(
      overrides: [
        fake.override,
        windowAttentionProvider.overrideWith(FakeWindowAttention.new),
      ],
    );
    addTearDown(container.dispose);
    final TaskbarAttention taskbar = container.read(taskbarAttentionProvider)
      ..flash(3);

    fakeAttention(container).set(WindowAttention.visibleUnfocused);
    expect(taskbar.flashing, isTrue);

    fakeAttention(container).set(WindowAttention.focused);
    expect(taskbar.flashing, isFalse);
    expect(fake.calls.last.flags, kFlashwStop);
  });
}

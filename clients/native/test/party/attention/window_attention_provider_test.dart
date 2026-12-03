import 'package:fake_async/fake_async.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/window/desktop_window_focus_provider.dart';
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/party/attention/pause_animations_setting.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';

class _FakeWindowShown extends DesktopWindowShown {
  _FakeWindowShown(this._initial);

  final bool? _initial;

  @override
  bool? build() => _initial;

  // A setter would not read like the platform event it stands in for.
  // ignore: use_setters_to_change_properties
  void set(bool? value) => state = value;
}

class _FakeWindowFocused extends DesktopWindowFocused {
  @override
  bool build() => true;

  // A setter would not read like the platform event it stands in for.
  // ignore: use_setters_to_change_properties
  void set({required bool focused}) => state = focused;
}

class _Harness {
  _Harness({bool? shown = true}) {
    _shown = _FakeWindowShown(shown);
    container = ProviderContainer(
      overrides: [
        desktopWindowShownProvider.overrideWith(() => _shown),
        desktopWindowFocusedProvider.overrideWith(() => _focused),
      ],
    );
    container.listen<WindowAttention>(
      windowAttentionProvider,
      (WindowAttention? previous, WindowAttention next) => published.add(next),
    );
    container.listen<bool>(
      contentAnimationActiveProvider,
      (bool? previous, bool next) {},
    );
  }

  late final _FakeWindowShown _shown;
  final _FakeWindowFocused _focused = _FakeWindowFocused();
  late final ProviderContainer container;
  final List<WindowAttention> published = <WindowAttention>[];

  WindowAttention get attention => container.read(windowAttentionProvider);
  bool get contentActive => container.read(contentAnimationActiveProvider);

  void focus({required bool focused}) => _focused.set(focused: focused);
  void show({required bool shown}) => _shown.set(shown);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() {
    SchedulerBinding.instance.resetInternalState();
  });

  test('starts focused when the window is shown and focused', () {
    final _Harness h = _Harness();
    addTearDown(h.container.dispose);
    expect(h.attention, WindowAttention.focused);
    expect(h.contentActive, isTrue);
  });

  test('losing focus publishes only after the hold', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      addTearDown(h.container.dispose);
      h.focus(focused: false);
      async.flushMicrotasks();
      expect(h.attention, WindowAttention.focused);

      async.elapse(kWindowAttentionPauseHold - const Duration(milliseconds: 1));
      expect(h.attention, WindowAttention.focused);
      expect(h.contentActive, isTrue);

      async.elapse(const Duration(milliseconds: 1));
      expect(h.attention, WindowAttention.visibleUnfocused);
      expect(h.contentActive, isFalse);
      expect(h.published, <WindowAttention>[WindowAttention.visibleUnfocused]);
    });
  });

  test('a quick Alt-Tab within the hold publishes nothing', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      addTearDown(h.container.dispose);
      h.focus(focused: false);
      async.flushMicrotasks();
      h.container.read(windowAttentionProvider);
      async.elapse(const Duration(milliseconds: 150));
      h.focus(focused: true);
      async.flushMicrotasks();
      h.container.read(windowAttentionProvider);
      async.elapse(const Duration(seconds: 2));
      expect(h.attention, WindowAttention.focused);
      expect(h.published, isEmpty);
    });
  });

  test('regaining focus applies at once', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      addTearDown(h.container.dispose);
      h.focus(focused: false);
      async.flushMicrotasks();
      h.container.read(windowAttentionProvider);
      async.elapse(kWindowAttentionPauseHold);
      expect(h.contentActive, isFalse);

      h.focus(focused: true);
      async.flushMicrotasks();
      expect(h.attention, WindowAttention.focused);
      expect(h.contentActive, isTrue);
    });
  });

  test('minimising after losing focus lands on hidden after one hold', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      addTearDown(h.container.dispose);
      h.focus(focused: false);
      async.flushMicrotasks();
      h.container.read(windowAttentionProvider);
      async.elapse(const Duration(milliseconds: 100));
      h.show(shown: false);
      async.flushMicrotasks();
      h.container.read(windowAttentionProvider);
      async.elapse(
        kWindowAttentionPauseHold - const Duration(milliseconds: 100),
      );
      expect(h.attention, WindowAttention.hidden);
      expect(h.published, <WindowAttention>[WindowAttention.hidden]);
    });
  });

  test('restoring a minimised window rises to visible at once', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      addTearDown(h.container.dispose);
      h
        ..focus(focused: false)
        ..show(shown: false);
      async.flushMicrotasks();
      h.container.read(windowAttentionProvider);
      async.elapse(kWindowAttentionPauseHold);
      expect(h.attention, WindowAttention.hidden);

      h.show(shown: true);
      async.flushMicrotasks();
      expect(h.attention, WindowAttention.visibleUnfocused);
    });
  });

  test('the app leaving the foreground is hidden', () {
    fakeAsync((FakeAsync async) {
      TestWidgetsFlutterBinding.instance.handleAppLifecycleStateChanged(
        AppLifecycleState.resumed,
      );
      final _Harness h = _Harness(shown: null);
      addTearDown(h.container.dispose);
      h.container.read(appUiForegroundProvider.notifier).setResumed(true);
      async.flushMicrotasks();
      expect(h.attention, WindowAttention.focused);

      h.container.read(appUiForegroundProvider.notifier).setResumed(false);
      async.flushMicrotasks();
      h.container.read(windowAttentionProvider);
      async.elapse(kWindowAttentionPauseHold);
      expect(h.attention, WindowAttention.hidden);
      expect(h.contentActive, isFalse);
    });
  });

  test('without a desktop window, focus follows the foreground only', () {
    final _Harness h = _Harness(shown: null);
    addTearDown(h.container.dispose);
    // Not watched while untracked; read it so the fake can report a change.
    h.container.read(desktopWindowFocusedProvider);
    h.focus(focused: false);
    expect(h.attention, WindowAttention.focused);
  });

  group('pause setting', () {
    test('is device-local, prefixed and on by default', () {
      expect(
        kPauseAnimationsWhenUnfocusedSetting.name,
        'party_pause_animations_when_unfocused',
      );
      expect(kPauseAnimationsWhenUnfocusedSetting.defaultValue, isTrue);
      final ProviderContainer container = ProviderContainer();
      addTearDown(container.dispose);
      expect(container.read(pauseAnimationsWhenUnfocusedProvider), isTrue);
    });

    test('turning it off keeps content playing while unfocused', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness();
        addTearDown(h.container.dispose);
        h.container
            .read(pauseAnimationsWhenUnfocusedProvider.notifier)
            .set(enabled: false);
        h.focus(focused: false);
        async.flushMicrotasks();
        h.container.read(windowAttentionProvider);
        async.elapse(kWindowAttentionPauseHold);
        expect(h.attention, WindowAttention.visibleUnfocused);
        expect(h.contentActive, isTrue);

        h.container
            .read(pauseAnimationsWhenUnfocusedProvider.notifier)
            .set(enabled: true);
        expect(h.contentActive, isFalse);
        // Let the store's delayed write run inside the fake clock.
        async.elapse(const Duration(seconds: 1));
      });
    });
  });
}

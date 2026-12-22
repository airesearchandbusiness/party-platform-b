import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/match_check/match_check_inputs.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';

import 'support/match_check_fakes.dart';

const SelfAudioState _muted = SelfAudioState(muted: true);
const SelfAudioState _waiting = SelfAudioState(pending: true);
const SelfAudioState _clear = SelfAudioState();

/// What the check shows for each state the controls go through.
void _test(
  String name,
  void Function(
    FakeAsync async,
    void Function(SelfAudioState next) become,
    List<SelfAudioState> shown,
  )
  body,
) => test(name, () {
  FakeAsync().run((FakeAsync async) {
    final NotifierProvider<TestValue<SelfAudioState>, SelfAudioState> actual =
        testValue<SelfAudioState>(_muted);
    final ProviderContainer container = ProviderContainer.test(
      overrides: [
        selfAudioStateProvider.overrideWith((Ref ref) => ref.watch(actual)),
      ],
    );
    final List<SelfAudioState> shown = <SelfAudioState>[];
    container.listen<SelfAudioState>(
      matchCheckSelfAudioProvider,
      (SelfAudioState? _, SelfAudioState next) => shown.add(next),
      fireImmediately: true,
    );
    body(async, (SelfAudioState next) {
      container.read(actual.notifier).value = next;
      async
        ..flushMicrotasks()
        ..elapse(Duration.zero);
    }, shown);
    container.dispose();
    expect(async.nonPeriodicTimerCount, 0, reason: 'a timer was left over');
  });
});

void main() {
  _test('a quick answer goes from muted to clear with nothing between', (
    FakeAsync async,
    void Function(SelfAudioState next) become,
    List<SelfAudioState> shown,
  ) {
    become(_waiting);
    async.elapse(const Duration(milliseconds: 499));
    become(_clear);
    async.elapse(const Duration(seconds: 2));
    expect(shown, <SelfAudioState>[_muted, _clear]);
  });

  _test('a slow answer is told as waiting', (
    FakeAsync async,
    void Function(SelfAudioState next) become,
    List<SelfAudioState> shown,
  ) {
    become(_waiting);
    async.elapse(kSelfAudioWaitShownAfter);
    expect(shown, <SelfAudioState>[_muted, _waiting]);
    become(_clear);
    expect(shown.last, _clear);
  });

  _test('a change the server never took is told at once', (
    FakeAsync async,
    void Function(SelfAudioState next) become,
    List<SelfAudioState> shown,
  ) {
    const SelfAudioState unsent = SelfAudioState(pending: true, unsynced: true);
    become(_waiting);
    become(unsent);
    expect(shown, <SelfAudioState>[_muted, unsent]);
  });

  _test('muting again while waiting is told at once', (
    FakeAsync async,
    void Function(SelfAudioState next) become,
    List<SelfAudioState> shown,
  ) {
    const SelfAudioState again = SelfAudioState(muted: true, pending: true);
    become(_waiting);
    become(again);
    expect(shown, <SelfAudioState>[_muted, again]);
  });

  _test(
    'closing the check while it waits leaves nothing behind',
    (
      FakeAsync async,
      void Function(SelfAudioState next) become,
      List<SelfAudioState> shown,
    ) => become(_waiting),
  );
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_keep.dart';

import 'support/stream_saver_harness.dart';

const VoiceSessionState _inFirst = VoiceSessionState(
  isConnected: true,
  channelId: 'voice-1',
  guildId: 'g1',
);

class _Session extends VoiceSession {
  @override
  VoiceSessionState build() => _inFirst;

  // A setter would not read like the call event it stands in for.
  // ignore: use_setters_to_change_properties
  void move(VoiceSessionState next) => state = next;
}

ProviderContainer _container() {
  final ProviderContainer c = ProviderContainer(
    overrides: <Override>[
      currentUserIdProvider.overrideWith(FakeAccount.new),
      voiceSessionProvider.overrideWith(_Session.new),
    ],
  );
  addTearDown(c.dispose);
  return c;
}

void _moveSession(ProviderContainer c, VoiceSessionState next) =>
    (c.read(voiceSessionProvider.notifier) as _Session).move(next);

void _keep(ProviderContainer c, String id, {bool keep = true}) =>
    c.read(partyKeepStreamProvider.notifier).set(id, keep: keep);

void main() {
  test('adds and removes one streamer at a time', () {
    final ProviderContainer c = _container();
    expect(c.read(partyKeepStreamProvider), isEmpty);
    _keep(c, 'a');
    _keep(c, 'b');
    expect(c.read(partyKeepStreamProvider), <String>{'a', 'b'});
    _keep(c, 'a', keep: false);
    expect(c.read(partyKeepStreamProvider), <String>{'b'});
  });

  test('ignores an empty id and a choice that changes nothing', () {
    final ProviderContainer c = _container();
    int changes = 0;
    c.listen<Set<String>>(partyKeepStreamProvider, (_, _) => changes++);
    _keep(c, '');
    _keep(c, 'a', keep: false);
    expect(changes, 0);
    _keep(c, 'a');
    _keep(c, 'a');
    expect(changes, 1);
  });

  test('the exposed set cannot be changed', () {
    final ProviderContainer c = _container();
    expect(
      () => c.read(partyKeepStreamProvider).add('x'),
      throwsUnsupportedError,
    );
    _keep(c, 'a');
    expect(
      () => c.read(partyKeepStreamProvider).add('x'),
      throwsUnsupportedError,
    );
  });

  test('an account switch, a sign-out and leaving voice clear it', () {
    final Map<String, void Function(ProviderContainer)> clears =
        <String, void Function(ProviderContainer)>{
          'switch': (ProviderContainer c) =>
              c.read(currentUserIdProvider.notifier).set('other'),
          'sign-out': (ProviderContainer c) =>
              (c.read(currentUserIdProvider.notifier) as FakeAccount).signOut(),
          'leave': (ProviderContainer c) =>
              _moveSession(c, const VoiceSessionState()),
        };
    for (final MapEntry(
          key: String name,
          value: void Function(ProviderContainer) clear,
        )
        in clears.entries) {
      final ProviderContainer c = _container();
      _keep(c, 'a');
      clear(c);
      expect(c.read(partyKeepStreamProvider), isEmpty, reason: name);
    }
  });

  test('moving to another channel in the call keeps it', () {
    final ProviderContainer c = _container();
    _keep(c, 'a');
    _moveSession(
      c,
      const VoiceSessionState(
        isConnecting: true,
        channelId: 'voice-2',
        guildId: 'g1',
      ),
    );
    expect(c.read(partyKeepStreamProvider), <String>{'a'});
  });
}

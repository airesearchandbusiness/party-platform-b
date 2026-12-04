import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/os_quiet/windows_user_notification_state.dart';
import 'package:fluxer_app/party/presence/desktop_afk_fullscreen.dart';

import '../os_quiet/os_quiet_test_support.dart';

/// A sampler holding a fixed settled state; it never reads the system.
class _SettledSampler extends OsQuietSampler {
  _SettledSampler(this._state);

  final OsQuietState _state;

  @override
  OsQuietState build() => _state;
}

void main() {
  group('resolvePartyFullScreenGameInFront', () {
    final List<(bool, bool?, bool?, bool?, bool)> table =
        <(bool, bool?, bool?, bool?, bool)>[
          // (partyFocused, settledGame, fresh, expected, freshRead)
          // A settled game with Party unfocused is trusted without a read.
          (false, true, false, true, false),
          (false, true, null, true, false),
          // Party focused: the settled state may be stale, so read.
          (true, true, false, false, true),
          (true, true, true, true, true),
          // No settled game, or no sampler: the fresh reading decides.
          (false, false, true, true, true),
          (false, false, false, false, true),
          (false, null, true, true, true),
          (false, null, false, false, true),
          (false, null, null, null, true),
          (true, null, null, null, true),
        ];

    for (final (
          bool focused,
          bool? settled,
          bool? fresh,
          bool? expected,
          bool freshRead,
        )
        in table) {
      test('focused $focused, settled $settled, fresh $fresh -> '
          '$expected', () {
        int reads = 0;
        expect(
          resolvePartyFullScreenGameInFront(
            partyFocused: focused,
            settledGame: settled,
            readOnce: () {
              reads++;
              return fresh;
            },
          ),
          expected,
        );
        expect(reads, freshRead ? 1 : 0);
      });
    }
  });

  group('readPartyFullScreenGameOnce', () {
    final List<(OsQuietSample, bool?)> table = <(OsQuietSample, bool?)>[
      (const OsQuietSample(quns: Quns.runningD3dFullScreen), true),
      (const OsQuietSample(quns: Quns.busy, foregroundFullScreen: true), true),
      (const OsQuietSample(quns: Quns.busy), false),
      (
        const OsQuietSample(
          quns: Quns.acceptsNotifications,
          foregroundFullScreen: true,
        ),
        true,
      ),
      (const OsQuietSample(quns: Quns.acceptsNotifications), false),
      (
        const OsQuietSample(quns: Quns.quietTime, foregroundFullScreen: true),
        true,
      ),
      (const OsQuietSample(quns: Quns.presentationMode), false),
      (const OsQuietSample(), null),
    ];

    for (final (OsQuietSample sample, bool? expected) in table) {
      test('quns ${sample.quns}, full screen '
          '${sample.foregroundFullScreen} -> $expected', () {
        expect(readPartyFullScreenGameOnce(() => sample), expected);
      });
    }

    test('a failed reading is unknown, not an error', () {
      expect(
        readPartyFullScreenGameOnce(() => throw StateError('no shell32')),
        isNull,
      );
    });
  });

  group('partyDesktopFullScreenGameProvider', () {
    late FakeProbe probe;

    ProviderContainer container({
      bool hasProbe = true,
      OsQuietState? sampler,
      WindowAttention attention = WindowAttention.visibleUnfocused,
    }) {
      final ProviderContainer c = ProviderContainer(
        overrides: <Override>[
          osQuietProbeProvider.overrideWithValue(hasProbe ? probe.call : null),
          windowAttentionProvider.overrideWith(
            () => FakeWindowAttention(attention),
          ),
          if (sampler != null)
            osQuietSamplerProvider.overrideWith(() => _SettledSampler(sampler)),
        ],
      );
      addTearDown(c.dispose);
      if (sampler != null) {
        // Game mode auto-detection on: something keeps the sampler alive.
        c.listen<OsQuietState>(osQuietSamplerProvider, (_, _) {});
      }
      return c;
    }

    setUp(() => probe = FakeProbe());

    test('without a probe (off Windows) is unknown and reads nothing', () {
      final ProviderContainer c = container(hasProbe: false);
      expect(c.read(partyDesktopFullScreenGameProvider)(), isNull);
      expect(probe.calls, 0);
    });

    test('without the sampler takes one fresh reading per ask', () {
      final ProviderContainer c = container();
      final PartyFullScreenGameSource read = c.read(
        partyDesktopFullScreenGameProvider,
      );

      expect(read(), isFalse);
      probe.game();
      expect(read(), isTrue);
      expect(probe.calls, 2);
    });

    test('never starts the sampler', () {
      final ProviderContainer c = container();
      c.read(partyDesktopFullScreenGameProvider)();
      expect(c.read(osQuietSamplerProvider.exists), isFalse);
    });

    test("trusts the running sampler's settled game without a reading", () {
      final ProviderContainer c = container(
        sampler: const OsQuietState(fullScreenGame: true),
      );
      expect(c.read(partyDesktopFullScreenGameProvider)(), isTrue);
      expect(probe.calls, 0);
    });

    test('reads afresh when the sampler has no game, so a game brought to '
        'the front counts before the sampler settles', () {
      final ProviderContainer c = container(sampler: OsQuietState.none);
      probe.game();
      expect(c.read(partyDesktopFullScreenGameProvider)(), isTrue);
      expect(probe.calls, 1);
    });

    test('ignores a stale settled game while Party is focused', () {
      final ProviderContainer c = container(
        sampler: const OsQuietState(fullScreenGame: true),
        attention: WindowAttention.focused,
      );
      expect(c.read(partyDesktopFullScreenGameProvider)(), isFalse);
      expect(probe.calls, 1);
    });
  });
}

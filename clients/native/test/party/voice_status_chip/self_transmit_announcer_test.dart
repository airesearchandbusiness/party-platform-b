import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_announcer_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/voice_state/self_audio_state.dart';
import 'package:fluxer_app/party/voice_status_chip/self_transmit_announcer.dart';
import 'package:fluxer_app/party/voice_status_chip/voice_self_status_chip.dart';

import '../../helpers/test_l10n.dart';
import 'support/chip_test_support.dart';

final NotifierProvider<_View, SelfTransmitView?> _viewProvider =
    NotifierProvider<_View, SelfTransmitView?>(_View.new);

class _View extends Notifier<SelfTransmitView?> {
  @override
  SelfTransmitView? build() => null;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set(SelfTransmitView? next) => state = next;
}

/// Records what would be spoken, without the session listeners.
class _RecordingAnnouncer extends VoiceCallAnnouncer {
  final List<String> spoken = <String>[];

  @override
  String? build() => null;

  @override
  void announce(String message) => spoken.add(message);
}

String _said(SelfTransmitStatus status) =>
    selfTransmitSemanticsLabel(testL10n, status);

SelfTransmitView _v(
  SelfTransmitStatus status, {
  SelfAudioState audio = const SelfAudioState(),
  bool micFailed = false,
}) => SelfTransmitView(status: status, audio: audio, micFailed: micFailed);

void main() {
  group('which changes are spoken', () {
    test('a self mute, deafen and push-to-talk change', () {
      expect(
        selfTransmitChangeIsAnnounced(
          _v(SelfTransmitStatus.live),
          _v(SelfTransmitStatus.muted),
        ),
        isTrue,
      );
      expect(
        selfTransmitChangeIsAnnounced(
          _v(SelfTransmitStatus.muted),
          _v(SelfTransmitStatus.deafened),
        ),
        isTrue,
      );
      expect(
        selfTransmitChangeIsAnnounced(
          _v(SelfTransmitStatus.pttIdle),
          _v(SelfTransmitStatus.live),
        ),
        isTrue,
      );
    });

    test('not every word', () {
      expect(
        selfTransmitChangeIsAnnounced(
          _v(SelfTransmitStatus.pttIdle),
          _v(SelfTransmitStatus.pttTalking),
        ),
        isFalse,
      );
      expect(
        selfTransmitChangeIsAnnounced(
          _v(SelfTransmitStatus.liveTalking),
          _v(SelfTransmitStatus.live),
        ),
        isFalse,
      );
    });

    test('not what upstream already says', () {
      // Joining, leaving and reconnecting.
      expect(
        selfTransmitChangeIsAnnounced(null, _v(SelfTransmitStatus.live)),
        isFalse,
      );
      expect(
        selfTransmitChangeIsAnnounced(_v(SelfTransmitStatus.live), null),
        isFalse,
      );
      expect(
        selfTransmitChangeIsAnnounced(
          _v(SelfTransmitStatus.live),
          _v(SelfTransmitStatus.reconnecting),
        ),
        isFalse,
      );
      expect(
        selfTransmitChangeIsAnnounced(
          _v(SelfTransmitStatus.connecting),
          _v(SelfTransmitStatus.live),
        ),
        isFalse,
      );
      // A moderator's mute or deafen, on and off.
      expect(
        selfTransmitChangeIsAnnounced(
          _v(SelfTransmitStatus.live),
          _v(
            SelfTransmitStatus.serverMuted,
            audio: const SelfAudioState(serverMuted: true),
          ),
        ),
        isFalse,
      );
      expect(
        selfTransmitChangeIsAnnounced(
          _v(
            SelfTransmitStatus.deafened,
            audio: const SelfAudioState(serverDeafened: true),
          ),
          _v(SelfTransmitStatus.live),
        ),
        isFalse,
      );
      // A microphone error the session reports.
      expect(
        selfTransmitChangeIsAnnounced(
          _v(SelfTransmitStatus.live),
          _v(SelfTransmitStatus.micBlocked, micFailed: true),
        ),
        isFalse,
      );
    });
  });

  test('registered as a shell binding', () {
    expect(partyShellBindings, contains(selfTransmitAnnouncerBindingProvider));
  });

  testWidgets('spoken once while the oldest chip is offstage', (
    WidgetTester tester,
  ) async {
    final _RecordingAnnouncer announcer = _RecordingAnnouncer();
    final SemanticsHandle semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      chipTestApp(
        overrides: <Override>[
          selfTransmitViewProvider.overrideWith(
            (Ref ref) => ref.watch(_viewProvider),
          ),
          keybindPreferencesProvider.overrideWith(
            () => ChipTestKeybinds(kVoiceActivity),
          ),
          voiceCallAnnouncerProvider.overrideWith(() => announcer),
        ],
        // The sidebar's chip, mounted first and kept offstage as in
        // full-screen stream view, and the call screen's chip on screen.
        child: const Column(
          children: <Widget>[
            Offstage(child: VoiceSelfStatusChip(key: ValueKey<int>(1))),
            VoiceSelfStatusChip(key: ValueKey<int>(2)),
          ],
        ),
      ),
    );
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(Scaffold)),
    );
    // As the signed-in shell does.
    final ProviderSubscription<void> binding = container.listen<void>(
      selfTransmitAnnouncerBindingProvider,
      (_, _) {},
    );
    addTearDown(binding.close);

    container.read(_viewProvider.notifier).set(_v(SelfTransmitStatus.live));
    await tester.pump();
    expect(announcer.spoken, isEmpty);

    container.read(_viewProvider.notifier).set(_v(SelfTransmitStatus.muted));
    await tester.pump();
    container.read(_viewProvider.notifier).set(_v(SelfTransmitStatus.deafened));
    await tester.pump();

    expect(announcer.spoken, <String>[
      _said(SelfTransmitStatus.muted),
      _said(SelfTransmitStatus.deafened),
    ]);
    semantics.dispose();
  });
}

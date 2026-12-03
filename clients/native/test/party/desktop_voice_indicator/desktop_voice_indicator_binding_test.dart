import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/desktop_voice_indicator/desktop_voice_indicator_binding.dart';
import 'package:fluxer_app/party/desktop_voice_indicator/desktop_voice_indicator_settings.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/indicator_test_support.dart';

final String _p = InstanceRuntimeConfig.defaults.productName;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  test('the binding is a shell binding and the setting defaults on', () {
    expect(partyShellBindings, contains(desktopVoiceIndicatorBindingProvider));
    expect(kDesktopVoiceIndicators.name, 'party_desktop_voice_indicators');
    expect(kDesktopVoiceIndicators.defaultValue, isTrue);
  });

  test(
    'a mute toggle gives one tooltip, one title and one overlay update',
    () async {
      final RecordingIndicatorSink sink = RecordingIndicatorSink();
      final ProviderContainer c = await startIndicatorContainer(sink: sink);
      final List<String> tooltips = <String>[];
      c
        ..listen<String>(
          desktopVoiceIndicatorProvider.select(
            (DesktopVoiceIndicatorState s) => s.tooltip,
          ),
          (_, String next) => tooltips.add(next),
        )
        // As the shell bindings do: a listener keeps the binding running.
        ..listen<void>(desktopVoiceIndicatorBindingProvider, (_, _) {});
      voiceInputs(c).set(VoiceConnectionPhase.connected);
      await c.pump();
      expect(sink.titles, <String>[_p, '$_p (In voice)']);
      expect(c.read(desktopVoiceWindowTitleProvider).current, '$_p (In voice)');
      sink.titles.clear();
      sink.overlays.clear();
      tooltips.clear();

      voiceInputs(c).set(VoiceConnectionPhase.connected, muted: true);
      await c.pump();

      expect(tooltips, <String>['$_p · In voice: General · Muted']);
      expect(sink.titles, <String>['$_p (Muted)']);
      expect(sink.overlays, <(int, String?)>[(1, 'Muted')]);
      expect(
        c.read(desktopVoiceIndicatorProvider).glyph,
        DesktopVoiceGlyph.muted,
      );
    },
  );

  test(
    'reconnecting and deafened reach the overlay; leaving clears it',
    () async {
      final RecordingIndicatorSink sink = RecordingIndicatorSink();
      final ProviderContainer c = await startIndicatorContainer(sink: sink);
      // As the shell bindings do: a listener keeps the binding running.
      c.listen<void>(desktopVoiceIndicatorBindingProvider, (_, _) {});
      voiceInputs(c).set(VoiceConnectionPhase.connected, deaf: true);
      await c.pump();
      voiceInputs(c).set(VoiceConnectionPhase.reconnecting, deaf: true);
      await c.pump();
      voiceInputs(c).set(VoiceConnectionPhase.idle);
      await c.pump();
      expect(sink.overlays, <(int, String?)>[
        (0, null),
        (2, 'Deafened'),
        (3, 'Reconnecting to voice'),
        (0, null),
      ]);
    },
  );

  test(
    'turning the setting off clears the voice parts, not Game mode',
    () async {
      final RecordingIndicatorSink sink = RecordingIndicatorSink();
      final ProviderContainer c = await startIndicatorContainer(sink: sink);
      // As the shell bindings do: a listener keeps the binding running.
      c.listen<void>(desktopVoiceIndicatorBindingProvider, (_, _) {});
      setSetting(c, kGameModeManual, true);
      await c.pump();
      voiceInputs(c).set(VoiceConnectionPhase.connected, muted: true);
      await c.pump();
      expect(
        c.read(desktopVoiceIndicatorProvider).tooltip,
        '$_p · In voice: General · Muted · Game mode',
      );

      setSetting(c, kDesktopVoiceIndicators, false);
      await c.pump();

      final DesktopVoiceIndicatorState state = c.read(
        desktopVoiceIndicatorProvider,
      );
      expect(state.glyph, DesktopVoiceGlyph.none);
      expect(state.tooltip, '$_p · Game mode');
      expect(state.windowTitle, '$_p (Game mode)');
      expect(sink.titles.last, '$_p (Game mode)');
      expect(sink.overlays.last, (0, null));
    },
  );

  test('streamer mode hides the channel name from the tooltip', () async {
    final ProviderContainer c = await startIndicatorContainer();
    voiceInputs(c).set(VoiceConnectionPhase.connected);
    await c.pump();
    expect(
      c.read(desktopVoiceIndicatorProvider).tooltip,
      '$_p · In voice: General',
    );
    await c.read(streamerModeProvider.notifier).setManualEnabled(value: true);
    expect(c.read(desktopVoiceIndicatorProvider).tooltip, '$_p · In voice');
    expect(c.read(desktopVoiceIndicatorProvider).windowTitle, '$_p (In voice)');
  });
}

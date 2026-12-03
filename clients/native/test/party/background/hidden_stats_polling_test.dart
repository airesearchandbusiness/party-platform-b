import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';

import 'support/hidden_budget_harness.dart';

class _InVoice extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState(
    isConnected: true,
    guildId: 'g1',
    channelId: 'v1',
  );
}

class _Foreground extends AppUiForeground {
  @override
  bool build() => true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the stats poll stops while hidden with the saver on and restarts '
      'when shown', () {
    fakeAsync((FakeAsync async) {
      final HiddenBudgetInputs inputs = HiddenBudgetInputs(inVoice: true);
      final ProviderContainer container = ProviderContainer(
        overrides: [
          ...inputs.overrides,
          voiceSessionProvider.overrideWith(_InVoice.new),
          appUiForegroundProvider.overrideWith(_Foreground.new),
        ],
      )..listen<VoiceConnectionStats>(voiceConnectionStatsProvider, (_, _) {});
      async.elapse(Duration.zero);
      expect(async.periodicTimerCount, 1, reason: 'polling while shown');

      inputs.showUnfocused();
      async.elapse(Duration.zero);
      expect(async.periodicTimerCount, 1, reason: 'another monitor');

      inputs.hide();
      async.elapse(Duration.zero);
      expect(async.periodicTimerCount, 0);
      async.elapse(const Duration(minutes: 1));
      expect(async.periodicTimerCount, 0);

      inputs.focus();
      async.elapse(Duration.zero);
      expect(async.periodicTimerCount, 1);

      inputs
        ..saver(on: false)
        ..hide();
      async.elapse(Duration.zero);
      expect(async.periodicTimerCount, 1, reason: 'saver off: upstream');

      container.dispose();
    });
  });
}

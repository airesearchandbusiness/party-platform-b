import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/shell/providers/layout/shell_sidebar_width_provider.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_connection_details_popout.dart';
import 'package:fluxer_app/features/voice/providers/voice_connection_stats_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/call_time/call_time_settings.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/test_l10n.dart';
import '../voice_status_chip/support/chip_test_support.dart' show chipTestApp;
import 'support/call_time_fakes.dart';

class _NoSidebarPreference extends ShellSidebarWidth {
  @override
  double? build() => null;
}

class _NoLinkQuality extends PartyLinkQualityNotifier {
  @override
  LinkQualityView build() => LinkQualityView.hidden;
}

class _Stats extends VoiceConnectionStatsNotifier {
  @override
  VoiceConnectionStats build() =>
      const VoiceConnectionStats(currentLatencyMs: 45, participantCount: 3);

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void report(VoiceConnectionStats next) => state = next;
}

late DateTime _now;

Future<(CallTimeRig, _Stats)> _pump(
  WidgetTester tester, {
  required bool desktop,
  required Duration elapsed,
}) async {
  tester.view.physicalSize = desktop
      ? const Size(1400, 900)
      : const Size(400, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  _now = DateTime(2026, 3, 1, 20);
  final CallTimeRig rig = CallTimeRig(session: kInCall, now: () => _now);
  final _Stats stats = _Stats();
  await tester.pumpWidget(
    chipTestApp(
      overrides: <Override>[
        ...rig.overrides,
        inputModalityOverride(touch: !desktop),
        shellSidebarWidthProvider.overrideWith(_NoSidebarPreference.new),
        partyLinkQualityProvider.overrideWith(_NoLinkQuality.new),
        voiceConnectionStatsProvider.overrideWith(() => stats),
      ],
      child: Align(
        alignment: Alignment.topLeft,
        child: VoiceConnectionDetailsPopout(onClose: () {}),
      ),
    ),
  );
  await tester.pump();
  await _elapse(tester, elapsed);
  return (rig, stats);
}

Future<void> _elapse(WidgetTester tester, Duration duration) async {
  _now = _now.add(duration);
  await tester.pump(duration);
}

void main() {
  for (final bool desktop in <bool>[false, true]) {
    final String layout = desktop ? 'desktop' : 'mobile';

    testWidgets('$layout: counts hours and survives a recovery', (
      WidgetTester tester,
    ) async {
      final (CallTimeRig rig, _) = await _pump(
        tester,
        desktop: desktop,
        elapsed: const Duration(minutes: 187, seconds: 5),
      );
      expect(find.text('3h 7m 5s'), findsOneWidget);
      rig.session.go(kRecovering);
      await tester.pump();
      await _elapse(tester, const Duration(seconds: 1));
      expect(find.text('3h 7m 6s'), findsOneWidget);
      rig.session.go(kInCall);
      await tester.pump();
      expect(find.text('3h 7m 6s'), findsOneWidget);
      rig.session.go(kIdle);
      await tester.pump();
      expect(find.text(testL10n.voiceConnectionUnavailable), findsWidgets);
      expect(find.text('3h 7m 6s'), findsNothing);
      await unmount(tester);
    });

    testWidgets('$layout: shows with the sidebar label off too', (
      WidgetTester tester,
    ) async {
      await _pump(
        tester,
        desktop: desktop,
        elapsed: const Duration(minutes: 2),
      );
      containerOf(
        tester,
        find.byType(VoiceConnectionDetailsPopout),
      ).read(partySettingProvider(kCallTimeShown).notifier).set(false);
      await tester.pump();
      expect(find.text('2m 0s'), findsOneWidget);
      await unmount(tester);
    });

    testWidgets('$layout: only the duration ticks; ping and participants '
        'still update', (WidgetTester tester) async {
      final (_, _Stats stats) = await _pump(
        tester,
        desktop: desktop,
        elapsed: const Duration(seconds: 10),
      );
      final Widget ping = tester.widget(find.text('45 ms'));
      for (int i = 0; i < 5; i++) {
        await _elapse(tester, const Duration(seconds: 1));
      }
      expect(find.text('0m 15s'), findsOneWidget);
      expect(identical(tester.widget(find.text('45 ms')), ping), isTrue);

      stats.report(
        const VoiceConnectionStats(currentLatencyMs: 80, participantCount: 4),
      );
      await tester.pump();
      expect(find.text('80 ms'), findsOneWidget);
      expect(find.text('4'), findsOneWidget);
      await unmount(tester);
    });

    testWidgets('$layout: no tick while hidden', (WidgetTester tester) async {
      final (CallTimeRig rig, _) = await _pump(
        tester,
        desktop: desktop,
        elapsed: const Duration(seconds: 10),
      );
      rig.attention.set(WindowAttention.hidden);
      await tester.pump();
      await _elapse(tester, const Duration(seconds: 30));
      expect(find.text('0m 10s'), findsOneWidget);
      rig.attention.set(WindowAttention.focused);
      await tester.pump();
      expect(find.text('0m 40s'), findsOneWidget);
      await unmount(tester);
    });
  }
}

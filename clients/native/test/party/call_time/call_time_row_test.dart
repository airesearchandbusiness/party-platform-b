// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies -- family providers are overridden at the test root on purpose
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_connection_status.dart';
import 'package:fluxer_app/features/voice/providers/voice_connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/call_time/call_time_row.dart';
import 'package:fluxer_app/party/call_time/call_time_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/voice_status_chip/voice_self_status_chip.dart';

import '../../helpers/input_modality_override.dart';
import '../voice_status_chip/support/chip_test_support.dart' show chipTestApp;
import 'support/call_time_fakes.dart';

class _Channels extends ChannelListViewModel {
  @override
  ChannelListState build() => const ChannelListState(
    guild: null,
    categories: <ChannelCategory>[],
    selectedChannelId: null,
  );
}

class _Guilds extends GuildListViewModel {
  @override
  GuildListViewState build() => const GuildListViewState(guilds: <Guild>[]);
}

class _Dms extends DmViewModel {
  @override
  DmViewState build() => const DmViewState(
    conversations: [],
    friendsList: [],
    activeTab: FriendsTab.online,
    searchQuery: '',
  );
}

class _Settings extends VoiceSettings {
  @override
  VoiceSettingsState build() => const VoiceSettingsState();
}

/// What the chip shows, set by the test.
class _ChipStatus extends Notifier<SelfTransmitStatus> {
  @override
  SelfTransmitStatus build() => SelfTransmitStatus.live;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void show(SelfTransmitStatus next) => state = next;
}

final NotifierProvider<_ChipStatus, SelfTransmitStatus> _chipStatus =
    NotifierProvider<_ChipStatus, SelfTransmitStatus>(_ChipStatus.new);

const Key _panel = ValueKey<String>('panel');
final Finder _chip = find.byKey(
  const ValueKey<String>('voice-self-status-chip'),
);

class _Rig {
  _Rig(this.tester, this.call, this._now);

  final WidgetTester tester;
  final CallTimeRig call;
  final ValueNotifier<DateTime> _now;

  ProviderContainer get container => containerOf(tester, find.byKey(_panel));

  double get panelHeight => tester.getSize(find.byKey(_panel)).height;

  Future<void> status(SelfTransmitStatus status) async {
    container.read(_chipStatus.notifier).show(status);
    await tester.pump();
  }

  Future<void> showLabel({required bool on}) async {
    container.read(partySettingProvider(kCallTimeShown).notifier).set(on);
    await tester.pump();
  }

  /// Moves the clock and lets the label see it.
  Future<void> elapse(Duration duration) async {
    _now.value = _now.value.add(duration);
    await tester.pump(duration);
  }
}

/// The sidebar's voice panel, [width] wide, [elapsed] into a call.
Future<_Rig> _pump(
  WidgetTester tester, {
  double width = 270,
  double textScale = 1,
  TextDirection direction = TextDirection.ltr,
  Duration elapsed = const Duration(hours: 1, minutes: 12),
  VoiceSessionState session = kInCall,
}) async {
  await loadAppFont();
  final ValueNotifier<DateTime> now = ValueNotifier<DateTime>(
    DateTime(2026, 3, 1, 20),
  );
  addTearDown(now.dispose);
  final CallTimeRig call = CallTimeRig(session: session, now: () => now.value);
  await tester.pumpWidget(
    chipTestApp(
      overrides: <Override>[
        ...call.overrides,
        inputModalityOverride(touch: false),
        selfTransmitViewProvider.overrideWith(
          (Ref ref) => SelfTransmitView(status: ref.watch(_chipStatus)),
        ),
        voiceConnectionStatsProvider.overrideWithValue(
          const VoiceConnectionStats(currentLatencyMs: 45),
        ),
        voiceSettingsProvider.overrideWith(_Settings.new),
        channelListViewModelProvider.overrideWith(_Channels.new),
        guildListViewModelProvider.overrideWith(_Guilds.new),
        dmViewModelProvider.overrideWith(_Dms.new),
      ],
      child: Builder(
        builder: (BuildContext context) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: Directionality(
            textDirection: direction,
            child: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                key: _panel,
                width: width,
                child: const VoiceConnectionStatus(),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  final _Rig rig = _Rig(tester, call, now);
  await rig.elapse(elapsed);
  return rig;
}

void main() {
  testWidgets('shows the minutes beside the chip, through a recovery', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester);
    final Finder label = find.text('1 h 12 min');
    expect(label, findsOneWidget);
    // On the chip's line, at the other end of the panel.
    expect(
      (tester.getCenter(label).dy - tester.getCenter(_chip).dy).abs(),
      lessThan(1),
    );
    expect(tester.getRect(label).right, closeTo(270 - 8, 0.5));

    rig.call.session.go(kRecovering);
    await tester.pump();
    await rig.elapse(const Duration(minutes: 1));
    expect(find.text('1 h 13 min'), findsOneWidget);
    rig.call.session.go(kInCall);
    await tester.pump();
    expect(find.text('1 h 13 min'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('is exactly the chip while off or still joining', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester);
    await rig.showLabel(on: false);
    expect(find.text('1 h 12 min'), findsNothing);
    expect(
      find.descendant(
        of: find.byType(PartyCallTimeRow),
        matching: find.byType(Wrap),
      ),
      findsNothing,
    );
    await rig.showLabel(on: true);
    expect(find.text('1 h 12 min'), findsOneWidget);
    rig.call.session.go(kIdle);
    await tester.pump();
    rig.call.session.go(kJoining);
    await tester.pump();
    expect(find.byType(PartyCallTimeRow), findsOneWidget);
    expect(find.textContaining('min'), findsNothing);
    await unmount(tester);
  });

  testWidgets('a screen reader hears one sentence, not a live region', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await _pump(tester);
    final Finder label = find.bySemanticsLabel(
      'In this call for 1 hour 12 minutes',
    );
    expect(label, findsOneWidget);
    expect(find.bySemanticsLabel('1 h 12 min'), findsNothing);
    expect(
      tester.getSemantics(label),
      isSemantics(isLiveRegion: false, isFocusable: false, isButton: false),
    );
    handle.dispose();
    await unmount(tester);
  });

  for (final double width in <double>[200, 270]) {
    for (final double scale in <double>[1, 1.5]) {
      for (final TextDirection direction in TextDirection.values) {
        testWidgets('$width px, text ${scale}x, ${direction.name}: nothing '
            'overflows and the chip keeps its width', (
          WidgetTester tester,
        ) async {
          final _Rig rig = await _pump(
            tester,
            width: width,
            textScale: scale,
            direction: direction,
            elapsed: const Duration(hours: 12, minutes: 34),
          );
          for (final SelfTransmitStatus status in <SelfTransmitStatus>[
            SelfTransmitStatus.pttNoKey,
            SelfTransmitStatus.serverMuted,
          ]) {
            await rig.status(status);
            expect(tester.takeException(), isNull);
            final Finder label = find.text('12 h 34 min');
            expect(label, findsOneWidget);
            final Rect row = tester.getRect(find.byType(PartyCallTimeRow));
            final Rect text = tester.getRect(label);
            expect(text.left, greaterThanOrEqualTo(row.left - 0.01));
            expect(text.right, lessThanOrEqualTo(row.right + 0.01));
            final double withLabel = tester.getSize(_chip).width;
            await rig.showLabel(on: false);
            expect(tester.getSize(_chip).width, withLabel);
            await rig.showLabel(on: true);
          }
          await unmount(tester);
        });
      }
    }
  }

  testWidgets('at the default width muting never moves the sidebar', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(
      tester,
      elapsed: const Duration(hours: 12, minutes: 34),
    );
    expect(find.text('12 h 34 min'), findsOneWidget);
    final double height = rig.panelHeight;
    for (final SelfTransmitStatus status in <SelfTransmitStatus>[
      SelfTransmitStatus.live,
      SelfTransmitStatus.liveTalking,
      SelfTransmitStatus.pttIdle,
      SelfTransmitStatus.pttTalking,
      SelfTransmitStatus.muted,
      SelfTransmitStatus.deafened,
      SelfTransmitStatus.serverMuted,
    ]) {
      await rig.status(status);
      expect(rig.panelHeight, height, reason: '$status');
    }
    // The label adds no line of its own either.
    await rig.showLabel(on: false);
    expect(rig.panelHeight, height);
    await unmount(tester);
  });
}

// Drives the real DesktopTray against a container, with the tray_manager
// and window_manager channels mocked, to check what a voice change does to
// the tray: one tooltip write, one icon write with the mark, and no icon
// work at all while the tray icon is hidden.

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/tray/desktop_tray.dart';
import 'package:fluxer_app/core/desktop/tray/desktop_tray_state.dart';
import 'package:fluxer_app/core/desktop/window/desktop_main_window.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/features/settings/providers/preferences/desktop_behavior_preferences_provider.dart';
import 'package:fluxer_app/party/desktop_voice_indicator/desktop_voice_indicator_binding.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/test_l10n.dart';
import 'support/indicator_test_support.dart';

final String _p = InstanceRuntimeConfig.defaults.productName;

const MethodChannel _trayChannel = MethodChannel('tray_manager');
const MethodChannel _windowChannel = MethodChannel('window_manager');

class _HiddenTrayPreferences extends DesktopBehaviorPreferences {
  @override
  DesktopBehaviorPreferencesState build() =>
      const DesktopBehaviorPreferencesState(showTrayIcon: false);
}

/// The menu state as the app builds it, from the fake voice inputs, so a
/// mute reaches the tray through the menu listener too.
DesktopTrayMenuState _menuState(Ref ref) {
  final VoiceConnectionPhase phase = ref.watch(voiceConnectionPhaseProvider);
  final SelfAudioState audio = ref.watch(selfAudioStateProvider);
  final bool inVoice = phase == VoiceConnectionPhase.connected;
  return DesktopTrayMenuState(
    l10n: testL10n,
    productName: _p,
    signedIn: true,
    presenceStatus: 'online',
    accounts: const <DesktopTrayAccount>[],
    inVoice: inVoice,
    voiceChannelLabel: inVoice ? 'General' : null,
    selfMute: audio.muted,
    selfDeaf: audio.deafened,
    updaterEnabled: false,
    updateAvailable: false,
  );
}

/// The icon is there until [turnOff].
class _RemovableTrayPreferences extends DesktopBehaviorPreferences {
  @override
  DesktopBehaviorPreferencesState build() =>
      const DesktopBehaviorPreferencesState();

  void turnOff() =>
      state = const DesktopBehaviorPreferencesState(showTrayIcon: false);
}

class _TrayHarness {
  _TrayHarness(this.container, this.tray);

  final ProviderContainer container;
  final DesktopTray tray;
  final List<MethodCall> trayCalls = <MethodCall>[];
  final List<String> windowCalls = <String>[];
  final List<DesktopVoiceGlyph> resolved = <DesktopVoiceGlyph>[];

  List<String> get tooltips => <String>[
    for (final MethodCall call in trayCalls)
      if (call.method == 'setToolTip')
        (call.arguments as Map<Object?, Object?>)['toolTip']! as String,
  ];

  List<String> get icons => <String>[
    for (final MethodCall call in trayCalls)
      if (call.method == 'setIcon')
        (call.arguments as Map<Object?, Object?>)['iconPath']! as String,
  ];

  void clear() {
    trayCalls.clear();
    resolved.clear();
  }
}

/// Runs the frame callbacks, as the engine would after a frame.
void _frame() {
  TestWidgetsFlutterBinding.instance
    ..handleBeginFrame(null)
    ..handleDrawFrame();
}

Future<_TrayHarness> _startTray({
  bool trayHidden = false,
  DesktopBehaviorPreferences Function()? preferences,
}) async {
  final ProviderContainer container = await startIndicatorContainer(
    overrides: <Override>[
      desktopTrayMenuStateProvider.overrideWith(_menuState),
      if (preferences != null || trayHidden)
        desktopBehaviorPreferencesProvider.overrideWith(
          preferences ?? _HiddenTrayPreferences.new,
        ),
    ],
  );
  late final _TrayHarness harness;
  final DesktopTray tray = DesktopTray.debugStart(
    container,
    resolveIcon:
        (
          DesktopBehaviorPreferencesState preferences, {
          DesktopVoiceGlyph voiceGlyph = DesktopVoiceGlyph.none,
        }) async {
          harness.resolved.add(voiceGlyph);
          return 'tray-${voiceGlyph.name}.ico';
        },
  );
  harness = _TrayHarness(container, tray);
  final TestDefaultBinaryMessenger messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        ..setMockMethodCallHandler(_trayChannel, (MethodCall call) async {
          harness.trayCalls.add(call);
          return null;
        })
        ..setMockMethodCallHandler(_windowChannel, (MethodCall call) async {
          harness.windowCalls.add(call.method);
          return call.method.startsWith('is') ? false : null;
        });
  addTearDown(() {
    tray.debugStop();
    messenger
      ..setMockMethodCallHandler(_trayChannel, null)
      ..setMockMethodCallHandler(_windowChannel, null);
  });
  // Reads the mocked window: neither visible nor minimised.
  await desktopMainWindow.attach();
  await desktopMainWindow.refresh();
  // The tray attaches after the next frame.
  _frame();
  await _settle(harness);
  return harness;
}

Future<void> _settle(_TrayHarness harness) async {
  await harness.container.pump();
  // Lets the tray's own awaits (icon, channel calls) complete.
  for (int i = 0; i < 5; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  test(
    'a mute toggle writes the tooltip once and marks the icon once',
    () async {
      final _TrayHarness tray = await _startTray();
      expect(tray.icons.single, endsWith('tray-none.ico'));
      expect(tray.tooltips, <String>[_p]);

      voiceInputs(tray.container).set(VoiceConnectionPhase.connected);
      await _settle(tray);
      expect(tray.tooltips.last, '$_p · In voice: General');
      tray.clear();

      voiceInputs(
        tray.container,
      ).set(VoiceConnectionPhase.connected, muted: true);
      await _settle(tray);

      // Both the menu state and the indicator change on a mute; the tray
      // still writes the tooltip once.
      expect(tray.tooltips, <String>['$_p · In voice: General · Muted']);
      expect(tray.icons.single, endsWith('tray-muted.ico'));
      expect(tray.resolved, <DesktopVoiceGlyph>[DesktopVoiceGlyph.muted]);
      expect(
        tray.trayCalls.where((MethodCall c) => c.method == 'setContextMenu'),
        hasLength(1),
      );
    },
  );

  test('a change that keeps the glyph does not touch the icon', () async {
    final _TrayHarness tray = await _startTray();
    voiceInputs(
      tray.container,
    ).set(VoiceConnectionPhase.connected, muted: true);
    await _settle(tray);
    tray.clear();

    setSetting(tray.container, kGameModeManual, true);
    await _settle(tray);

    expect(tray.tooltips, <String>[
      '$_p · In voice: General · Muted · Game mode',
    ]);
    expect(tray.icons, isEmpty);
    expect(tray.resolved, isEmpty);
  });

  test('a voice change with the tray icon hidden renders nothing', () async {
    final _TrayHarness tray = await _startTray(trayHidden: true);
    voiceInputs(
      tray.container,
    ).set(VoiceConnectionPhase.connected, muted: true);
    await _settle(tray);
    voiceInputs(tray.container).set(VoiceConnectionPhase.reconnecting);
    await _settle(tray);

    expect(tray.resolved, isEmpty);
    expect(tray.icons, isEmpty);
    expect(tray.tooltips, isEmpty);
  });

  test('a start without a tray icon leaves the window alone', () async {
    final _TrayHarness tray = await _startTray(trayHidden: true);

    // Started with the computer, Party waits minimised; it must not come up
    // over a game that is already running.
    expect(tray.windowCalls, isNot(contains('show')));
    expect(tray.windowCalls, isNot(contains('restore')));
    expect(tray.windowCalls, isNot(contains('focus')));
  });

  test('removing the icon while hidden brings the window back', () async {
    final _TrayHarness tray = await _startTray(
      preferences: _RemovableTrayPreferences.new,
    );
    expect(tray.windowCalls, isNot(contains('show')));

    (tray.container.read(desktopBehaviorPreferencesProvider.notifier)
            as _RemovableTrayPreferences)
        .turnOff();
    await _settle(tray);

    expect(tray.windowCalls, contains('show'));
  });
}

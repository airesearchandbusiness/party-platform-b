// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'dart:async';
import 'dart:ui' show FlutterView;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/match_check/match_check_controller.dart';
import 'package:fluxer_app/party/match_check/match_check_inputs.dart';
import 'package:fluxer_app/party/match_check/match_check_model.dart';
import 'package:fluxer_app/party/match_check/match_check_view.dart';
import 'package:fluxer_app/party/match_check/mic_test_monitor.dart';

import '../../../helpers/core_test_provider_overrides.dart';
import '../../../helpers/input_modality_override.dart';
import '../../../helpers/instance_runtime_config_override.dart';
import '../../../helpers/test_l10n.dart';
import 'match_check_fakes.dart';

/// The app around a match check test: real theme and strings, and a
/// MediaQuery that follows the test view.
Widget matchCheckApp({
  required Widget child,
  required List<Override> overrides,
  GlobalKey<NavigatorState>? navigatorKey,
  double textScale = 1,
}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    retry: (int count, Object error) => null,
    overrides: mergeProviderOverrides(overrides),
    child: MaterialApp(
      navigatorKey: navigatorKey,
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      builder: (BuildContext context, Widget? child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          disableAnimations: true,
          textScaler: TextScaler.linear(textScale),
        ),
        child: child!,
      ),
      home: Scaffold(body: child),
    ),
  );
}

void useViewSize(WidgetTester tester, Size size) {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// The answers of one open check that do not come from the player.
MatchCheckInputs Function(MatchCheckSession session) inputsFrom(
  MatchCheckInputs base,
) =>
    (MatchCheckSession session) => MatchCheckInputs(
      platform: base.platform,
      inCall: base.inCall,
      micPermission: session.micPermission,
      micTest: session.micTest,
      heardInCall: session.heardInCall,
      inputDevices: base.inputDevices,
      devicesPending: !session.devicesRead,
      outputDevices: base.outputDevices,
      outputVolume: base.outputVolume,
      outputAnswer: session.outputAnswer,
      transmitMode: base.transmitMode,
      pushToTalkKeys: base.pushToTalkKeys,
      selfAudio: base.selfAudio,
      phase: base.phase,
      linkLevel: base.linkLevel,
      gateway: base.gateway,
      showGameMode: base.showGameMode,
      gameModeActive: base.gameModeActive,
      gameModeAutoFullScreen: base.gameModeAutoFullScreen,
      canDetectFullScreen: base.canDetectFullScreen,
      notificationsEnabled: base.notificationsEnabled,
      notificationsAllowed: base.notificationsAllowed,
    );

/// A check whose surroundings a test can change, with everything it says
/// aloud and every microphone test it built.
class MatchCheckBench {
  MatchCheckBench({required MatchCheckInputs inputs, MatchCheckFakes? fakes})
    : fakes = fakes ?? MatchCheckFakes(),
      inputs = testValue<MatchCheckInputs>(inputs);

  final MatchCheckFakes fakes;
  final NotifierProvider<TestValue<MatchCheckInputs>, MatchCheckInputs> inputs;
  final List<String> announcements = <String>[];
  final List<FakeMicTest> micTests = <FakeMicTest>[];

  List<Override> get overrides => <Override>[
    instanceRuntimeConfigOverride(),
    ...fakes.overrides,
    inputModalityOverride(touch: false),
    matchCheckInputsProvider.overrideWith(
      (Ref ref) => inputsFrom(ref.watch(inputs))(
        ref.watch(matchCheckControllerProvider),
      ),
    ),
    matchCheckAnnounceProvider.overrideWithValue((
      FlutterView view,
      String message,
      TextDirection direction,
    ) async {
      announcements.add(message);
    }),
    matchCheckMicTestBuilderProvider.overrideWithValue(
      (MicTestMonitor monitor) =>
          FakeMicTestSection(monitor: monitor, onBuilt: micTests.add),
    ),
  ];
}

/// What the check shows in place of the real microphone test.
class FakeMicTestSection extends StatefulWidget {
  const FakeMicTestSection({
    required this.monitor,
    required this.onBuilt,
    super.key,
  });

  final MicTestMonitor monitor;
  final void Function(FakeMicTest test) onBuilt;

  @override
  State<FakeMicTestSection> createState() => _FakeMicTestSectionState();
}

class _FakeMicTestSectionState extends State<FakeMicTestSection> {
  late final FakeMicTest _test = FakeMicTest(widget.monitor);

  @override
  void initState() {
    super.initState();
    widget.onBuilt(_test);
  }

  @override
  void dispose() {
    widget.monitor.detach(_test.stop);
    if (_test.active) {
      _test.active = false;
      scheduleMicrotask(widget.monitor.onStopped);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox(height: 40);
}

// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/route_kind.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/voice/domain/voice_media_participant.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/pip/voice_pip_layer.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/pip/voice_system_pip_view.dart';
import 'package:fluxer_app/features/voice/providers/voice_pip_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_system_pip_providers.dart';
import 'package:fluxer_app/features/voice/services/voice_system_pip_coordinator.dart';
import 'package:fluxer_app/features/voice/utils/pip/pip_morph.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_badges/pip_participant.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';

const String _tileId = 'conn|camera';

const RouteState _offCallRoute = RouteState(
  location: '/channels/g1/text',
  activeBranchLocation: '/channels/g1/text',
  activeBranchIndex: 0,
  kind: RouteKind.chat,
  guildId: 'g1',
  channelId: 'text',
);

const RouteState _onCallRoute = RouteState(
  location: '/channels/g1/v1',
  activeBranchLocation: '/channels/g1/v1',
  activeBranchIndex: 0,
  kind: RouteKind.chat,
  guildId: 'g1',
  channelId: 'v1',
);

Finder _tagFor(String tileId) => find.byWidgetPredicate(
  (Widget w) => w is PartyPipNameTag && w.tileId == tileId,
);

void main() {
  group('in-app picture-in-picture', () {
    testWidgets('the collapsed pip carries the Party label and name tag', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_harness(route: _MutableRoute(_offCallRoute)));
      await tester.pump();
      final Finder pip = find.byKey(kVoiceInAppPipKey);
      expect(pip, findsOneWidget);
      final Finder semantics = find.ancestor(
        of: pip,
        matching: find.byType(PartyPipSemantics),
      );
      expect(semantics, findsOneWidget);
      final PartyPipSemantics widget = tester.widget(semantics);
      expect(widget.tileId, _tileId);
      expect(widget.returnLabel, testL10n.voicePipReturnToCallLabel);
      expect(
        find.descendant(of: semantics, matching: _tagFor(_tileId)),
        findsOneWidget,
      );
    });

    testWidgets('no name tag during the hero flight', (
      WidgetTester tester,
    ) async {
      addTearDown(takeVoicePipSkipPhoneEnter);
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final _MutableRoute route = _MutableRoute(_offCallRoute);
      await tester.pumpWidget(_harness(route: route));
      await tester.pump();
      await tester.pump();
      expect(_tagFor(_tileId), findsOneWidget);

      route.goTo(_onCallRoute);
      await tester.pump();
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 16));
      expect(find.byKey(kVoicePipFlightKey), findsOneWidget);
      expect(find.byType(PartyPipNameTag), findsNothing);
      expect(find.byType(PartyPipSemantics), findsNothing);
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.byKey(kVoicePipFlightKey), findsOneWidget);
      expect(find.byType(PartyPipNameTag), findsNothing);
      await tester.pumpAndSettle();
    });

    testWidgets('desktop: the tag hides while the pip is hovered', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1400, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        _harness(route: _MutableRoute(_offCallRoute), desktop: true),
      );
      await tester.pump();
      final Finder pip = find.byKey(kVoiceInAppPipKey);
      expect(pip, findsOneWidget);
      expect(_tagFor(_tileId), findsOneWidget);

      final TestGesture mouse = await tester.createGesture(
        kind: PointerDeviceKind.mouse,
      );
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      expect(_tagOpacity(tester), 1);

      // Hover: the tag fades out with the overlay's panel duration (200 ms)
      // instead of vanishing in one frame.
      await mouse.moveTo(tester.getCenter(pip));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      final double fadingOut = _tagOpacity(tester);
      expect(fadingOut, greaterThan(0));
      expect(fadingOut, lessThan(1));
      await tester.pump(const Duration(milliseconds: 150));
      expect(_tagOpacity(tester), 0);

      // Mouse leaves: the tag fades back in while the overlay fades out, so
      // the two names never sit at full strength together.
      await mouse.moveTo(Offset.zero);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      final double fadingIn = _tagOpacity(tester);
      expect(fadingIn, greaterThan(0));
      expect(fadingIn, lessThan(1));
      await tester.pump(const Duration(milliseconds: 150));
      expect(_tagOpacity(tester), 1);
      expect(_tagFor(_tileId), findsOneWidget);
      await tester.pumpAndSettle();
    });
  });

  group('Android system picture-in-picture view', () {
    testWidgets('shows the name tag over the video and reports its size', (
      WidgetTester tester,
    ) async {
      final List<Size> reported = <Size>[];
      await tester.pumpWidget(
        ProviderScope(
          overrides: <Override>[
            fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
            voiceSessionProvider.overrideWith(_IdleVoice.new),
            voiceSystemPipTargetProvider.overrideWithValue(
              VoiceSystemPipTarget(
                tileId: _tileId,
                participant: _FakeMediaParticipant(),
                isScreenShare: false,
              ),
            ),
            voiceSystemPipCoordinatorProvider.overrideWith(
              (Ref ref) => _RecordingCoordinator(ref, reported),
            ),
          ],
          child: _app(
            const Center(
              child: SizedBox(
                width: 240,
                height: 135,
                child: VoiceSystemPipView(),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(_tagFor(_tileId), findsOneWidget);
      expect(reported, contains(const Size(240, 135)));
    });

    testWidgets('no tag without a target', (WidgetTester tester) async {
      final List<Size> reported = <Size>[];
      await tester.pumpWidget(
        ProviderScope(
          overrides: <Override>[
            fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
            voiceSessionProvider.overrideWith(_IdleVoice.new),
            voiceSystemPipTargetProvider.overrideWithValue(null),
            voiceSystemPipCoordinatorProvider.overrideWith(
              (Ref ref) => _RecordingCoordinator(ref, reported),
            ),
          ],
          child: _app(
            const SizedBox(
              width: 240,
              height: 135,
              child: VoiceSystemPipView(),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(find.byType(PartyPipNameTag), findsNothing);
      expect(reported, isNotEmpty);
    });
  });
}

Widget _app(Widget home) {
  final colorTheme = buildDarkColorTheme();
  return MaterialApp(
    locale: kTestLocale,
    localizationsDelegates: fluxerLocalizationsDelegates,
    supportedLocales: FluxerLocalizations.supportedLocales,
    theme: buildFluxerTheme(
      colorTheme: colorTheme,
      textTheme: FluxerTextTheme.fromColors(colorTheme),
      layoutTheme: FluxerLayoutTheme.scaled(),
    ),
    home: home,
  );
}

class _MutableRoute extends RouteStateNotifier {
  _MutableRoute(this._value);

  RouteState _value;

  @override
  RouteState build() => _value;

  void goTo(RouteState next) {
    _value = next;
    state = next;
  }
}

Widget _harness({required _MutableRoute route, bool desktop = false}) {
  return ProviderScope(
    overrides: <Override>[
      voiceSessionProvider.overrideWith(_ConnectedGuildVoice.new),
      voicePipFeaturedTileIdProvider.overrideWith(_FixedFeatured.new),
      voicePipCallViewObscuredProvider.overrideWithValue(false),
      routeStateProvider.overrideWith(() => route),
      if (desktop) ...<Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        inputModalityOverride(touch: false),
      ],
    ],
    child: _app(VoicePipLayer(child: _HeroCallSlot())),
  );
}

class _HeroCallSlot extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool onCall = ref.watch(
      routeStateProvider.select((RouteState s) => s.channelId == 'v1'),
    );
    if (!onCall) {
      return const SizedBox.expand();
    }
    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: const EdgeInsets.only(top: 72),
        child: SizedBox(
          width: 220,
          height: 320,
          child: KeyedSubtree(
            key: kVoicePipExpandSlotKey,
            child: const ColoredBox(color: Color(0xFF333333)),
          ),
        ),
      ),
    );
  }
}

class _ConnectedGuildVoice extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState(
    isConnected: true,
    guildId: 'g1',
    channelId: 'v1',
  );
}

class _IdleVoice extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

class _FixedFeatured extends VoicePipFeatured {
  @override
  String? build() => _tileId;
}

class _FakeMediaParticipant extends Fake implements VoiceMediaParticipant {}

class _RecordingCoordinator extends VoiceSystemPipCoordinator {
  // The base names it _ref; a super parameter would break
  // matching_super_parameters instead.
  // ignore: use_super_parameters
  _RecordingCoordinator(Ref ref, this.reported) : super(ref, enabled: false);

  final List<Size> reported;

  @override
  void reportPipSize(Size size) => reported.add(size);
}

/// The current opacity of the desktop name tag's fade.
double _tagOpacity(WidgetTester tester) => tester
    .widget<FadeTransition>(
      find.descendant(
        of: find.byKey(const ValueKey<String>('party-pip-name-tag-fade')),
        matching: find.byType(FadeTransition),
      ),
    )
    .opacity
    .value;

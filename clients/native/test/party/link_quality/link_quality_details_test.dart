import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/shell/providers/layout/shell_sidebar_width_provider.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_connection_details_popout.dart';
import 'package:fluxer_app/features/voice/providers/voice_connection_stats_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';
import 'package:fluxer_app/party/link_quality/link_quality_details.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';
import 'package:livekit_client/livekit_client.dart' show ConnectionQuality;

import '../../helpers/input_modality_override.dart';
import '../../helpers/test_l10n.dart';

class _FixedLinkQuality extends PartyLinkQualityNotifier {
  _FixedLinkQuality(this._view);

  final LinkQualityView _view;

  @override
  LinkQualityView build() => _view;
}

class _NoSidebarPreference extends ShellSidebarWidth {
  @override
  double? build() => null;
}

Override _linkQuality(LinkQualityView view) =>
    partyLinkQualityProvider.overrideWith(() => _FixedLinkQuality(view));

Widget _app({required List<Override> overrides, required Widget child}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: Scaffold(
        body: Align(alignment: Alignment.topLeft, child: child),
      ),
    ),
  );
}

const LinkQualityView _measured = LinkQualityView(
  level: LinkQualityLevel.fair,
  rttMs: 160,
  lossPercent: 2.26,
  jitterMs: 12.34,
  measured: true,
  serverQuality: ConnectionQuality.excellent,
);

const LinkQualityView _estimated = LinkQualityView(
  level: LinkQualityLevel.poor,
);

void main() {
  for (final bool desktop in <bool>[false, true]) {
    final String layout = desktop ? 'desktop' : 'mobile';

    group('PartyLinkQualityDetails ($layout)', () {
      testWidgets('is empty while hidden', (WidgetTester tester) async {
        await tester.pumpWidget(
          _app(
            overrides: <Override>[_linkQuality(LinkQualityView.hidden)],
            child: PartyLinkQualityDetails(desktop: desktop),
          ),
        );
        expect(find.text('Your connection'), findsNothing);
        expect(find.text('Quality'), findsNothing);
        // No gap either, so the popout around it keeps its layout.
        expect(tester.getSize(find.byType(PartyLinkQualityDetails)), Size.zero);
      });

      testWidgets('shows the measured rows without the footnote', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(
          _app(
            overrides: <Override>[_linkQuality(_measured)],
            child: SizedBox(
              width: 300,
              child: PartyLinkQualityDetails(desktop: desktop),
            ),
          ),
        );
        expect(find.text(testL10n.partyLinkQualityDetailsTitle), findsOne);
        expect(find.text('Quality'), findsOneWidget);
        expect(find.text('Fair'), findsOneWidget);
        expect(find.text('Voice server rating'), findsOneWidget);
        expect(find.text('Excellent'), findsOneWidget);
        expect(find.text('Round trip'), findsOneWidget);
        expect(find.text('160 ms'), findsOneWidget);
        expect(find.text('Packet loss'), findsOneWidget);
        expect(find.text('2.3 %'), findsOneWidget);
        expect(find.text('Jitter'), findsOneWidget);
        expect(find.text('12.3 ms'), findsOneWidget);
        expect(find.text('Not measured'), findsNothing);
        expect(find.text(testL10n.partyLinkQualityEstimatedNote), findsNothing);
      });

      testWidgets('says Not measured for each missing value, with the '
          'footnote when nothing was measured', (WidgetTester tester) async {
        await tester.pumpWidget(
          _app(
            overrides: <Override>[_linkQuality(_estimated)],
            child: SizedBox(
              width: 300,
              child: PartyLinkQualityDetails(desktop: desktop),
            ),
          ),
        );
        expect(find.text('Poor'), findsOneWidget);
        // Round trip, packet loss, jitter and the unknown server rating.
        expect(find.text('Not measured'), findsNWidgets(4));
        expect(
          find.text(
            'Estimated by the voice server; nothing could be measured from '
            'your microphone right now.',
          ),
          findsOneWidget,
        );
      });

      testWidgets('names the server rating that made the level Poor', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(
          _app(
            overrides: <Override>[
              _linkQuality(
                const LinkQualityView(
                  level: LinkQualityLevel.poor,
                  rttMs: 40,
                  lossPercent: 0,
                  jitterMs: 3,
                  measured: true,
                  serverQuality: ConnectionQuality.lost,
                ),
              ),
            ],
            child: SizedBox(
              width: 300,
              child: PartyLinkQualityDetails(desktop: desktop),
            ),
          ),
        );
        expect(find.text('Poor'), findsOneWidget);
        expect(find.text('Voice server rating'), findsOneWidget);
        expect(find.text('Lost'), findsOneWidget);
        expect(find.text('40 ms'), findsOneWidget);
      });
    });

    group('popout hook ($layout)', () {
      Future<void> pumpPopout(WidgetTester tester, LinkQualityView view) async {
        tester.view.physicalSize = desktop
            ? const Size(1400, 900)
            : const Size(400, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          _app(
            overrides: <Override>[
              inputModalityOverride(touch: !desktop),
              shellSidebarWidthProvider.overrideWith(_NoSidebarPreference.new),
              voiceConnectionStatsProvider.overrideWithValue(
                const VoiceConnectionStats(currentLatencyMs: 90),
              ),
              _linkQuality(view),
            ],
            child: VoiceConnectionDetailsPopout(onClose: () {}),
          ),
        );
        await tester.pump();
        if (desktop) {
          // The desktop Jitter row sits in the collapsed Advanced section.
          await tester.tap(find.text('Advanced'));
          await tester.pump();
        }
      }

      testWidgets('hidden: the upstream Ping row shows, no Party section', (
        WidgetTester tester,
      ) async {
        await pumpPopout(tester, LinkQualityView.hidden);
        expect(find.text('Ping'), findsOneWidget);
        expect(find.text('90 ms'), findsOneWidget);
        expect(find.text('Jitter'), findsOneWidget);
        expect(find.text('Network'), findsOneWidget);
        expect(find.text('Your connection'), findsNothing);
        await tester.pumpWidget(const SizedBox.shrink());
      });

      testWidgets('a measured round trip hides the upstream Ping row', (
        WidgetTester tester,
      ) async {
        await pumpPopout(tester, _measured);
        expect(find.text('Your connection'), findsOneWidget);
        expect(find.text('160 ms'), findsOneWidget);
        expect(find.text('Ping'), findsNothing);
        expect(find.text('90 ms'), findsNothing);
        // Only the measured jitter; the upstream row would say unavailable.
        expect(find.text('Jitter'), findsOneWidget);
        expect(find.text('12.3 ms'), findsOneWidget);
        // On mobile the Network section has no rows left, so it goes too;
        // on desktop it still lists send and receive.
        expect(find.text('Network'), desktop ? findsOneWidget : findsNothing);
        await tester.pumpWidget(const SizedBox.shrink());
      });

      testWidgets('without a round trip the upstream Ping row stays', (
        WidgetTester tester,
      ) async {
        await pumpPopout(tester, _estimated);
        expect(find.text('Your connection'), findsOneWidget);
        expect(find.text('Ping'), findsOneWidget);
        expect(find.text('90 ms'), findsOneWidget);
        // Party's jitter says Not measured, so the upstream row stays.
        expect(find.text('Jitter'), findsNWidgets(2));
        expect(find.text('Network'), findsOneWidget);
        await tester.pumpWidget(const SizedBox.shrink());
      });
    });
  }
}

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/shell/presentation/user_area.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_connection_status.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'support/compact_user_area_fakes.dart';

const Size _kView = Size(1000, 800);
const Key _kArea = Key('area');

/// The identity button (avatar, name and status) of the desktop user area.
final Finder _identity = find.byWidgetPredicate(
  (Widget w) => w.runtimeType.toString() == '_DesktopUserIdentityButton',
);

/// The status line under the name, which rolls to the hover text.
final Finder _roll = find.byWidgetPredicate(
  (Widget w) => w.runtimeType.toString() == '_UserAreaHoverRoll',
);

Future<void> _pump(
  WidgetTester tester, {
  required double textScale,
  required VoiceSessionState session,
}) async {
  tester.view
    ..physicalSize = _kView
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        inputModalityOverride(touch: false),
        ...compactUserAreaOverrides(session: CompactTestVoiceSession(session)),
      ],
      child: Builder(
        builder: (BuildContext context) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(size: _kView, textScaler: TextScaler.linear(textScale)),
          // The width of the docked channel column.
          child: const Scaffold(
            body: Align(
              alignment: Alignment.bottomLeft,
              child: SizedBox(width: 300, child: UserArea(key: _kArea)),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  for (final (String name, VoiceSessionState session)
      in <(String, VoiceSessionState)>[
        ('idle', const VoiceSessionState()),
        ('in voice', kCompactTestConnected),
      ]) {
    for (final double scale in <double>[1, 1.5, 2]) {
      testWidgets('$name at text scale $scale: nothing overflows', (
        WidgetTester tester,
      ) async {
        await _pump(tester, textScale: scale, session: session);
        expect(tester.takeException(), isNull);
        expect(
          find.byType(VoiceConnectionStatus),
          session.isInVoice ? findsOneWidget : findsNothing,
        );
        expect(find.text('Tester'), findsOneWidget);
        expect(find.text(testL10n.statusOnline), findsOneWidget);
        // Name and status both fit in the identity column.
        final Rect identity = tester.getRect(_identity);
        expect(identity.height, greaterThanOrEqualTo(32 * scale - 0.01));
        expect(
          tester.getRect(find.text('Tester')).bottom,
          lessThanOrEqualTo(
            tester.getRect(find.text(testL10n.statusOnline)).top + 0.01,
          ),
        );
        expect(
          tester.getRect(find.text(testL10n.statusOnline)).bottom,
          lessThanOrEqualTo(identity.bottom + 0.01),
        );
        await tester.pumpWidget(const SizedBox.shrink());
      }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
    }
  }

  // The app's text scale goes down to 0.8 (kAppTextScaleMin): at and below
  // 1 every size is upstream's.
  for (final double scale in <double>[0.8, 1]) {
    testWidgets(
      'at text scale $scale the layout is pixel for pixel unchanged',
      (WidgetTester tester) async {
        await _pump(
          tester,
          textScale: scale,
          session: const VoiceSessionState(),
        );
        expect(tester.getSize(_identity).height, kUserAreaDesktopContentHeight);
        // The status roll keeps upstream's 14 px.
        expect(tester.getSize(_roll).height, 14);
        // Upstream's 58 px row above its 6 px inset and 1 px rule.
        expect(
          tester.getSize(find.byKey(_kArea)).height,
          kUserAreaDesktopBoxHeight + kUserAreaDesktopBoxInset + 1,
        );
        await tester.pumpWidget(const SizedBox.shrink());
      },
      variant: TargetPlatformVariant.only(TargetPlatform.windows),
    );
  }
}

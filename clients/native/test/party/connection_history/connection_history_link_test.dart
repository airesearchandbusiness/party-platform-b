import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_fonts.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_connection_details_popout.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/connection_history/connection_history_dialog.dart';
import 'package:fluxer_app/party/connection_history/connection_history_link.dart';
import 'package:fluxer_app/party/connection_history/connection_history_provider.dart';
import 'package:fluxer_app/party/connection_history/connection_history_setting.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:livekit_client/livekit_client.dart' show ConnectionQuality;

import '../../helpers/test_l10n.dart';
import 'support/history_app.dart';

class _Measured extends PartyLinkQualityNotifier {
  @override
  LinkQualityView build() => const LinkQualityView(
    level: LinkQualityLevel.fair,
    rttMs: 160,
    lossPercent: 2.26,
    jitterMs: 12.34,
    measured: true,
    serverQuality: ConnectionQuality.excellent,
  );
}

/// The voice status line with its popout, as in the user area.
class _Status extends StatelessWidget {
  const _Status();

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.bottomLeft,
    child: FluxerPopout(
      position: FluxerPopoutPosition.above,
      contentBuilder: (BuildContext context, VoidCallback close) =>
          VoiceConnectionDetailsPopout(onClose: close),
      anchorBuilder: (_, VoidCallback toggle) => FluxerTappable(
        onTap: toggle,
        semanticLabel: 'status',
        builder: (_, _) => const Text('In voice chat'),
      ),
    ),
  );
}

List<Override> _overrides() => <Override>[
  partyLinkQualityProvider.overrideWith(_Measured.new),
  connectionHistoryProvider.overrideWith(
    () => FixedHistory(<CallHistory>[richCall()]),
  ),
];

final Finder _button = find.descendant(
  of: find.byType(PartyConnectionHistoryLink),
  matching: find.text(testL10n.partyConnectionHistoryTitle),
);

/// The app's own font: the test font is about twice as wide, which would make
/// other rows of the details overflow at 150 % text.
Future<void> _loadAppFont() async {
  final FontLoader loader = FontLoader(FluxerFonts.sans);
  for (final String weight in <String>['Regular', 'Medium', 'SemiBold']) {
    final Uint8List bytes = File(
      'assets/fonts/IBMPlexSans-$weight.ttf',
    ).readAsBytesSync();
    loader.addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

void main() {
  setUpAll(_loadAppFont);

  for (final Size size in <Size>[kDesktop, kPhone]) {
    testWidgets('closes the details and opens the history at $size', (
      WidgetTester tester,
    ) async {
      await pumpHistoryApp(
        tester,
        size: size,
        overrides: _overrides(),
        child: const _Status(),
      );
      await tester.tap(find.text('In voice chat'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(_button);
      expect(
        tester
            .getSize(
              find.descendant(
                of: find.byType(PartyConnectionHistoryLink),
                matching: find.byType(FluxerButton),
              ),
            )
            .height,
        // A full touch target on a phone.
        size == kPhone ? greaterThanOrEqualTo(44) : 32,
      );
      await tester.tap(_button);
      await tester.pumpAndSettle();
      expect(find.byType(VoiceConnectionDetailsPopout), findsNothing);
      expect(find.byType(ConnectionHistoryView), findsOneWidget);
    });
  }

  testWidgets('opens and closes with the keyboard alone', (
    WidgetTester tester,
  ) async {
    await pumpHistoryApp(
      tester,
      overrides: _overrides(),
      child: const _Status(),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(_button, findsOneWidget);

    bool onButton() {
      final BuildContext? focused =
          tester.binding.focusManager.primaryFocus?.context;
      return focused
              ?.findAncestorWidgetOfExactType<PartyConnectionHistoryLink>() !=
          null;
    }

    for (int i = 0; i < 6 && !onButton(); i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
    }
    expect(onButton(), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.byType(VoiceConnectionDetailsPopout), findsNothing);
    expect(find.byType(ConnectionHistoryView), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(ConnectionHistoryView), findsNothing);
  });

  testWidgets('a double click opens one dialog', (WidgetTester tester) async {
    await pumpHistoryApp(
      tester,
      overrides: _overrides(),
      child: const _Status(),
    );
    await tester.tap(find.text('In voice chat'));
    await tester.pumpAndSettle();
    await tester.tap(_button);
    await tester.tap(_button, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byType(ConnectionHistoryView), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(ConnectionHistoryView), findsNothing);
  });

  for (final bool desktop in <bool>[true, false]) {
    testWidgets('is empty while the setting is off, desktop: $desktop', (
      WidgetTester tester,
    ) async {
      final ProviderContainer container = await pumpHistoryApp(
        tester,
        size: desktop ? kDesktop : kPhone,
        overrides: _overrides(),
        child: Center(
          child: PartyConnectionHistoryLink(onClose: () {}, desktop: desktop),
        ),
      );
      expect(_button, findsOneWidget);
      container
          .read(partySettingProvider(kPartyConnectionHistory).notifier)
          .set(false);
      await tester.pump();
      expect(_button, findsNothing);
      expect(
        tester.getSize(find.byType(PartyConnectionHistoryLink)),
        Size.zero,
      );
    });
  }

  for (final (String name, Size size) in <(String, Size)>[
    ('phone', const Size(400, 420)),
    ('desktop', const Size(700, 420)),
  ]) {
    testWidgets('the details fit a low $name window at 150 % text', (
      WidgetTester tester,
    ) async {
      await pumpHistoryApp(
        tester,
        size: size,
        textScale: 1.5,
        overrides: _overrides(),
        child: const _Status(),
      );
      await tester.tap(find.text('In voice chat'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(_button);
      await tester.pumpAndSettle();
      expect(_button.hitTestable(), findsOneWidget);

      // Down to the last row of the opened statistics.
      final Finder advanced = find.text(testL10n.voiceConnectionAdvancedStats);
      await tester.ensureVisible(advanced);
      await tester.pumpAndSettle();
      await tester.tap(advanced);
      await tester.pumpAndSettle();
      final Finder last = find.text(testL10n.voiceConnectionReceiveLabel);
      await tester.ensureVisible(last);
      await tester.pumpAndSettle();
      expect(last.hitTestable(), findsOneWidget);
    });
  }
}

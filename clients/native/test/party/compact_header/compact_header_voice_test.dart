import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_left_section.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_toolbar.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/compact_header/compact_header_fold.dart';
import 'package:fluxer_app/party/compact_header/compact_header_scope.dart';
import 'package:fluxer_app/party/compact_header/compact_header_settings.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_stage.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

import '../narrow_voice/support/narrow_voice_fakes.dart';

void main() {
  for (final double width in <double>[400, 480, 560, 720]) {
    for (final double scale in <double>[1, 1.5]) {
      testWidgets('the voice page header fits at $width px, ${scale}x', (
        WidgetTester tester,
      ) async {
        await pumpNarrowVoicePage(
          tester,
          size: Size(width, 600),
          textScale: scale,
        );
        expect(tester.takeException(), isNull);
        expect(find.byKey(kPartyNarrowVoiceHeaderScrollKey), findsNothing);
        final PartyHeaderBar? bar = PartyHeaderBarScope.peekOf(
          tester.element(find.byType(ChannelHeaderToolbar)),
        );
        expect(bar, isNotNull);
        final PartyHeaderFold fold = partyHeaderFold(
          slots: bar!.lastSlots,
          rowWidth: bar.rowWidth,
          leadingWidth: bar.leadingWidth,
          textScale: scale,
          gap: kPartyHeaderGap,
          buttonWidth: kPartyHeaderButtonWidth,
        );
        if (width == 400) {
          // Without the fold this header would scroll sideways here.
          expect(fold.active, isTrue);
        }
        if (fold.active) {
          expect(
            find.byKey(kPartyHeaderMoreButtonKey).evaluate().isNotEmpty ||
                find.byKey(kPartyHeaderSearchButtonKey).evaluate().isNotEmpty,
            isTrue,
          );
          // The name keeps its minimum width.
          expect(
            tester.getSize(find.byType(ChannelHeaderLeftSection)).width,
            greaterThanOrEqualTo(partyHeaderMinTitleWidth(scale) - 0.01),
          );
        }
        // Nothing sits past the page's edge.
        expect(
          tester.getRect(find.byType(ChannelHeaderToolbar)).right,
          lessThanOrEqualTo(width + 0.01),
        );
        await endNarrowVoicePage(tester);
      });
    }
  }

  testWidgets('with the setting off the header scrolls sideways again', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await pumpNarrowVoicePage(tester);
    expect(find.byKey(kPartyNarrowVoiceHeaderScrollKey), findsNothing);
    container
        .read(partySettingProvider(kPartyCompactHeader).notifier)
        .set(false);
    await tester.pump();
    expect(find.byKey(kPartyNarrowVoiceHeaderScrollKey), findsOneWidget);
    expect(tester.takeException(), isNull);
    await endNarrowVoicePage(tester);
  });
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_motion_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list_overlay.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/test_l10n.dart';

void _noop() {}

Widget _overlay({required bool showUnreadBar}) {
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
    home: Scaffold(
      body: MessageListOverlay(
        body: const SizedBox.expand(),
        showUnreadBar: showUnreadBar,
        unreadCount: 3,
        isEstimated: false,
        unreadSince: null,
        onJumpToUnread: _noop,
        onMarkRead: _noop,
        showLoadErrorBar: false,
        loadErrorRetryInFlight: false,
        onRetryLoadMessages: _noop,
        scaleRatio: 1,
      ),
    ),
  );
}

Future<void> _pump(WidgetTester tester, {required bool showUnreadBar}) {
  return tester.pumpWidget(
    ProviderScope(
      overrides: [use12HourTimeFormatProvider.overrideWithValue(false)],
      child: _overlay(showUnreadBar: showUnreadBar),
    ),
  );
}

double _barOpacity(WidgetTester tester) => tester
    .widget<FadeTransition>(
      find
          .ancestor(
            of: find.byType(MessageListNewMessagesBar),
            matching: find.byType(FadeTransition),
          )
          .first,
    )
    .opacity
    .value;

void main() {
  testWidgets('unread bar fades in and out instead of cutting', (tester) async {
    await _pump(tester, showUnreadBar: false);
    expect(find.byType(MessageListNewMessagesBar), findsNothing);

    await _pump(tester, showUnreadBar: true);
    await tester.pump(FluxerMotionTheme.normalDuration ~/ 2);
    expect(_barOpacity(tester), inExclusiveRange(0, 1));

    await tester.pumpAndSettle();
    expect(_barOpacity(tester), 1);

    await _pump(tester, showUnreadBar: false);
    await tester.pump(FluxerMotionTheme.normalDuration ~/ 2);
    expect(find.byType(MessageListNewMessagesBar), findsOneWidget);
    expect(_barOpacity(tester), inExclusiveRange(0, 1));

    await tester.pumpAndSettle();
    expect(find.byType(MessageListNewMessagesBar), findsNothing);
  });

  group('Party: mention chip', () {
    Future<void> pumpBar(
      WidgetTester tester, {
      required int mentionCount,
      VoidCallback? onJumpToMention,
      double width = 800,
    }) async {
      final colorTheme = buildDarkColorTheme();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [use12HourTimeFormatProvider.overrideWithValue(false)],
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
              body: Align(
                alignment: Alignment.topCenter,
                child: SizedBox(
                  width: width,
                  child: MessageListNewMessagesBar(
                    count: 12,
                    isEstimated: false,
                    since: DateTime.utc(2026, 5, 6, 10),
                    onJumpToUnread: _noop,
                    onMarkRead: _noop,
                    mentionCount: mentionCount,
                    onJumpToMention: onJumpToMention,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    testWidgets('shows @ 3 with a jump label and calls back on tap', (
      tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      var jumps = 0;
      await pumpBar(tester, mentionCount: 3, onJumpToMention: () => jumps++);

      expect(find.text('@ 3'), findsOneWidget);
      expect(
        find.bySemanticsLabel(testL10n.partyMentionChipSemantics(3)),
        findsOneWidget,
      );
      await tester.tap(find.text('@ 3'));
      expect(jumps, 1);
      semantics.dispose();
    });

    testWidgets('reports the count without a jump when none is loaded', (
      tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      await pumpBar(tester, mentionCount: 2);

      expect(find.text('@ 2'), findsOneWidget);
      expect(
        find.bySemanticsLabel(testL10n.partyMentionChipCountOnlySemantics(2)),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey<String>('message-list-mention-chip')),
        findsNothing,
      );
      semantics.dispose();
    });

    testWidgets('is hidden at zero', (tester) async {
      await pumpBar(tester, mentionCount: 0, onJumpToMention: _noop);
      expect(find.byType(MessageListMentionChip), findsNothing);
      expect(find.textContaining('@'), findsNothing);
    });

    testWidgets('fits a 360 px side window', (tester) async {
      tester.view
        ..physicalSize = const Size(360, 640)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await pumpBar(
        tester,
        mentionCount: 99,
        onJumpToMention: _noop,
        width: 344,
      );
      expect(tester.takeException(), isNull);
      expect(find.text('@ 99'), findsOneWidget);
    });

    testWidgets('the overlay passes the count and callback to the bar', (
      tester,
    ) async {
      var jumps = 0;
      final colorTheme = buildDarkColorTheme();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [use12HourTimeFormatProvider.overrideWithValue(false)],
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
              body: MessageListOverlay(
                body: const SizedBox.expand(),
                showUnreadBar: true,
                unreadCount: 3,
                isEstimated: false,
                unreadSince: null,
                onJumpToUnread: _noop,
                onMarkRead: _noop,
                showLoadErrorBar: false,
                loadErrorRetryInFlight: false,
                onRetryLoadMessages: _noop,
                scaleRatio: 1,
                mentionCount: 1,
                onJumpToMention: () => jumps++,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('@ 1'));
      expect(jumps, 1);
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/chat_floating_button.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/test_l10n.dart';

Widget _buildTestApp(Widget child) {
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
    home: Scaffold(body: child),
  );
}

void main() {
  group('ChatJumpToBottomButton', () {
    testWidgets('calls onTap when tapped', (WidgetTester tester) async {
      var tapped = false;
      await tester.pumpWidget(
        _buildTestApp(ChatJumpToBottomButton(onTap: () => tapped = true)),
      );

      await tester.tap(find.byType(ChatJumpToBottomButton));
      expect(tapped, isTrue);
    });

    testWidgets('shows loading spinner and does not call onTap when loading', (
      WidgetTester tester,
    ) async {
      var tapped = false;
      await tester.pumpWidget(
        _buildTestApp(
          ChatJumpToBottomButton(isLoading: true, onTap: () => tapped = true),
        ),
      );

      expect(find.byType(FluxerLoadingSpinner), findsOneWidget);
      await tester.tap(find.byType(ChatJumpToBottomButton));
      expect(tapped, isFalse);
    });

    testWidgets('Party: an @ badge shows only while mentions are below', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      final Finder badge = find.byKey(
        const ValueKey<String>('chat-jump-to-bottom-mention-badge'),
      );
      await tester.pumpWidget(
        _buildTestApp(ChatJumpToBottomButton(onTap: () {})),
      );
      expect(badge, findsNothing);
      expect(find.bySemanticsLabel(testL10n.chatJumpToBottom), findsOneWidget);

      await tester.pumpWidget(
        _buildTestApp(
          ChatJumpToBottomButton(unreadMentionCount: 2, onTap: () {}),
        ),
      );
      expect(badge, findsOneWidget);
      expect(find.text('@'), findsOneWidget);
      expect(
        find.bySemanticsLabel(testL10n.partyMentionBadgeSemantics(2)),
        findsOneWidget,
      );
      semantics.dispose();
    });
  });
}

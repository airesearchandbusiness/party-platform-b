// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_markdown.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/play_times/play_time_labels.dart';
import 'package:fluxer_app/party/play_times/play_time_token.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';

import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/rendered_text_test_helpers.dart';
import '../../helpers/test_l10n.dart';

void main() {
  testWidgets('the message shows what the picker previewed', (
    WidgetTester tester,
  ) async {
    final int unix =
        unixSecondsOf(DateTime.now().add(const Duration(days: 3))) ~/ 60 * 60;
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [use12HourTimeFormatProvider.overrideWithValue(false)],
        child: Scaffold(
          body: MessageMarkdown(
            data: playTimeToken(unix),
            baseStyle: const TextStyle(),
          ),
        ),
      ),
    );
    await tester.pump();
    final String shown = renderedTextContents(tester).join(' ');
    final PlayTimeLabels labels = PlayTimeLabels(
      l10n: testL10n,
      use12Hour: false,
      offsetAt: systemUtcOffsetAt,
    );
    expect(shown, contains(labels.full(unix)));
    expect(shown, isNot(contains('<t:')));
    expect(shown, contains('in 2 days'));
  });
}

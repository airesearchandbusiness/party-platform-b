import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/composer_autocomplete_panel.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/test_l10n.dart';

Future<void> _pump(
  WidgetTester tester, {
  required bool disableAnimations,
}) async {
  final ComposerAutocompletePanelHost host = ComposerAutocompletePanelHost(
    null,
  );
  addTearDown(host.dispose);
  final ScrollController scrollController = ScrollController();
  addTearDown(scrollController.dispose);
  final colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    ProviderScope(
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Builder(
          builder: (BuildContext context) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(disableAnimations: disableAnimations),
            child: Scaffold(
              body: Center(
                child: SizedBox(
                  width: 320,
                  child: ComposerAutocompletePanelStrip(
                    host: host,
                    scrollController: scrollController,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

Duration _duration(WidgetTester tester) =>
    tester.widget<AnimatedSize>(find.byType(AnimatedSize)).duration;

void main() {
  testWidgets('the panel appears at once under reduced motion', (
    WidgetTester tester,
  ) async {
    await _pump(tester, disableAnimations: true);
    expect(_duration(tester), Duration.zero);
  });

  testWidgets('the panel still grows in 220 ms otherwise', (
    WidgetTester tester,
  ) async {
    await _pump(tester, disableAnimations: false);
    expect(_duration(tester), const Duration(milliseconds: 220));
  });
}

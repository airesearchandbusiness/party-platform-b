import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_mode.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/theme/party_comfort_colors.dart';
import 'package:fluxer_app/party/theme/party_comfort_provider.dart';
import 'package:fluxer_app/party/theme/party_comfort_settings.dart';

import '../../helpers/open_test_database.dart';

final FluxerColorTheme _light = buildLightColorTheme();
final FluxerColorTheme _dark = buildDarkColorTheme();

/// Renders what the app hook would hand to cachedFluxerTheme.
class _Probe extends ConsumerWidget {
  const _Probe({required this.css, required this.onBuild});

  final String? css;
  final void Function(FluxerColorTheme light, FluxerColorTheme dark) onBuild;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final PartyComfortColors comfort = watchPartyComfortColors(
      ref,
      context,
      customThemeCss: css,
    );
    onBuild(
      comfort(_light, FluxerThemeMode.light),
      comfort(_dark, FluxerThemeMode.dark),
    );
    return const SizedBox.shrink();
  }
}

void main() {
  late FluxerColorTheme light;
  late FluxerColorTheme dark;

  Future<ProviderContainer> pump(
    WidgetTester tester, {
    bool highContrast = false,
    String? css,
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: <Override>[
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        ],
        child: MediaQuery(
          data: MediaQueryData(highContrast: highContrast),
          child: _Probe(
            css: css,
            onBuild: (FluxerColorTheme l, FluxerColorTheme d) {
              light = l;
              dark = d;
            },
          ),
        ),
      ),
    );
    return ProviderScope.containerOf(tester.element(find.byType(_Probe)));
  }

  FluxerColorTheme expected(
    FluxerColorTheme base,
    FluxerThemeMode mode,
    PartyContrastLevel level, {
    bool softerText = false,
    Set<String> userSet = const <String>{},
  }) => applyPartyComfortColors(
    base,
    mode: mode,
    level: level,
    softerText: softerText,
    osHighContrast: false,
    userSetTokens: userSet,
  );

  testWidgets('the default lifts light theme colours', (
    WidgetTester tester,
  ) async {
    await pump(tester);
    expect(light, isNot(same(_light)));
    expect(
      light,
      same(
        expected(_light, FluxerThemeMode.light, PartyContrastLevel.standard),
      ),
    );
  });

  testWidgets('follows the level and softer text settings', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await pump(tester);

    container
        .read(partySettingProvider(kPartyContrastLevel).notifier)
        .set(PartyContrastLevel.asDesigned);
    await tester.pump();
    expect(light, same(_light));
    expect(dark, same(_dark));

    container.read(partySettingProvider(kPartySofterText).notifier).set(true);
    await tester.pump();
    expect(light, same(_light));
    expect(
      dark,
      same(
        expected(
          _dark,
          FluxerThemeMode.dark,
          PartyContrastLevel.asDesigned,
          softerText: true,
        ),
      ),
    );
  });

  testWidgets('the system high contrast setting turns Standard into High', (
    WidgetTester tester,
  ) async {
    await pump(tester, highContrast: true);
    expect(
      light,
      same(expected(_light, FluxerThemeMode.light, PartyContrastLevel.high)),
    );
  });

  testWidgets('custom CSS tokens for the mode are left alone', (
    WidgetTester tester,
  ) async {
    const String css = '.theme-light { --text-link: #33ccff; }';
    await pump(tester, css: css);
    expect(
      light,
      same(
        expected(
          _light,
          FluxerThemeMode.light,
          PartyContrastLevel.standard,
          userSet: partyCustomCssTokens(css, FluxerThemeMode.light),
        ),
      ),
    );
    expect(light.textLink, _light.textLink);
  });

  test('app.dart passes every colour theme through the hook', () {
    // The hook lives in upstream code; this guards against a merge dropping
    // it. Each cachedFluxerTheme call in _FluxerAppState.build must be fed
    // by comfort(...).
    final String source = File('lib/app.dart').readAsStringSync();
    expect(source, contains('watchPartyComfortColors('));
    expect(
      RegExp(r'cachedFluxerTheme\(\s*colorTheme: comfort\(').allMatches(source),
      hasLength(4),
    );
    expect(RegExp(r'cachedFluxerTheme\(').allMatches(source), hasLength(4));
    expect(source, contains('PartyLegibleNamesScope('));
  });
}

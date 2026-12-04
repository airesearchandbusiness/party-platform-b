// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/constants/assets.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/core/platform/alternate_app_icon_settings.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/shell/presentation/native_titlebar.dart';
import 'package:fluxer_app/features/shell/presentation/splash_reveal_overlay.dart';
import 'package:fluxer_app/features/ui/icons/instance_branding_image.dart';
import 'package:fluxer_app/material_ui.dart';

import '../helpers/test_l10n.dart';

InstanceRuntimeConfig _named(String productName) => InstanceRuntimeConfig(
  productName: productName,
  selfHosted: true,
  stripeEnabled: false,
  emailsEnabled: false,
  voiceEnabled: true,
  presignedAttachmentUploads: false,
  gifEnabled: false,
  blueskyEnabled: false,
  gifAttributionRequired: false,
  singleCommunity: false,
  directMessagesDisabled: false,
  registrationClosed: false,
  adminRegistrationUrlsEnabled: false,
  collectDateOfBirth: false,
);

Widget _wrap(Widget child, [InstanceRuntimeConfig? config]) => ProviderScope(
  overrides: [
    instanceRuntimeConfigProvider.overrideWithValue(
      config ?? InstanceRuntimeConfig.defaults,
    ),
  ],
  child: MaterialApp(
    // The title bar's pin button is localised.
    localizationsDelegates: fluxerLocalizationsDelegates,
    supportedLocales: FluxerLocalizations.supportedLocales,
    theme: buildFluxerTheme(
      colorTheme: _colors,
      textTheme: FluxerTextTheme.fromColors(_colors),
      layoutTheme: FluxerLayoutTheme.scaled(),
    ),
    home: Scaffold(body: Center(child: child)),
  ),
);

final FluxerColorTheme _colors = buildDarkColorTheme();

List<String> _svgAssets(WidgetTester tester) => <String>[
  for (final SvgPicture svg in tester.widgetList<SvgPicture>(
    find.byType(SvgPicture),
  ))
    if (svg.bytesLoader is SvgAssetLoader)
      (svg.bytesLoader as SvgAssetLoader).assetName,
];

void main() {
  group('login and app-lock wordmark', () {
    testWidgets('names Party in text when no server wordmark is set', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(const InstanceWordmark(height: 32)));

      expect(find.text('Party'), findsOneWidget);
      expect(
        _svgAssets(tester),
        isNot(contains(Assets.fluxerWordmarkMonochrome)),
      );
    });

    testWidgets('keeps the bundled wordmark for an instance named Fluxer', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(const InstanceWordmark(height: 32), _named('Fluxer')),
      );

      expect(_svgAssets(tester), contains(Assets.fluxerWordmarkMonochrome));
      expect(find.text('Fluxer'), findsNothing);
    });

    testWidgets('draws any other product name as text', (tester) async {
      await tester.pumpWidget(
        _wrap(const InstanceWordmark(height: 32), _named('Example Chat')),
      );

      expect(find.text('Example Chat'), findsOneWidget);
      expect(_svgAssets(tester), isEmpty);
    });
  });

  testWidgets('the fallback brand mark is Party symbol', (tester) async {
    await tester.pumpWidget(_wrap(const InstanceBrandMark(size: 72)));

    expect(_svgAssets(tester), <String>[Assets.partySymbol]);
  });

  testWidgets('the desktop title bar names Party, not Fluxer', (tester) async {
    await tester.pumpWidget(_wrap(const NativeTitlebar()));

    expect(find.text('Party'), findsOneWidget);
    expect(_svgAssets(tester), isNot(contains(Assets.fluxerLogoText)));
  });

  test('the splash reveal silhouette is Party symbol', () {
    final Path path = splashRevealSymbolPath();

    // The speech bubble of assets/party-icon.svg, tail included.
    expect(path.getBounds(), const Rect.fromLTRB(112, 124, 400, 402));
    expect(path.contains(const Offset(130, 140)), isTrue);
    expect(path.contains(const Offset(180, 380)), isTrue);
    // The play triangle is cut out of it.
    expect(path.contains(const Offset(240, 230)), isFalse);
  });

  test('the App Icon page, which only offers Fluxer artwork, is not offered '
      'on Android', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);

    expect(isAlternateAppIconSettingsAvailable, isFalse);
  });
}

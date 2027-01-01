import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/auth/presentation/add_account_screen.dart';
import 'package:fluxer_app/features/auth/providers/instance_selector_provider.dart';
import 'package:fluxer_app/features/auth/providers/pending_invite_code_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_l10n.dart';

void main() {
  testWidgets('closing Add account drops the invite pasted there', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = ProviderContainer(
      overrides: [fluxerDatabaseProvider.overrideWithValue(openTestDatabase())],
    );
    addTearDown(container.dispose);
    container.read(currentUserIdProvider.notifier).set('user-1');
    final colors = buildDarkColorTheme();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colors,
            textTheme: FluxerTextTheme.fromColors(colors),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: const Scaffold(),
        ),
      ),
    );
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .push(MaterialPageRoute<void>(builder: (_) => const AddAccountScreen()))
        .ignore();
    await tester.pumpAndSettle();
    await container
        .read(instanceSelectorProvider.notifier)
        .connectToUrl('https://65.109.219.246:8443/invite/abc');
    expect(container.read(pendingInviteCodeProvider), 'abc');

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();

    expect(find.byType(AddAccountScreen), findsNothing);
    expect(container.read(pendingInviteCodeProvider), isNull);
  });
}

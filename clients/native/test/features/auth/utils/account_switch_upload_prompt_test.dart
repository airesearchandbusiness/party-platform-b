import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/tray/desktop_tray_actions.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/utils/account_switch_actions.dart';
import 'package:fluxer_app/features/chat/domain/message_upload_session.dart';
import 'package:fluxer_app/features/chat/domain/pending_attachment.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';

import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_l10n.dart';

const StoredAccount _other = StoredAccount(
  userId: 'user-b',
  username: 'b',
  isValid: true,
  mediaBaseUrl: '',
);

void main() {
  testWidgets('a switch without an upload does not ask', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _Harness.create(tester, uploading: false);

    unawaited(h.actions.switchTo(_other));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.accountSwitchUploadTitle), findsNothing);
    expect(h.accounts.switched, <String>['user-b']);
  });

  testWidgets('a switch during an upload asks, and staying keeps the account', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _Harness.create(tester);

    unawaited(h.actions.switchTo(_other));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.accountSwitchUploadTitle), findsOneWidget);
    // A second key press does not stack another question.
    unawaited(h.actions.switchTo(_other));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.accountSwitchUploadTitle), findsOneWidget);

    await tester.tap(find.text(testL10n.accountSwitchUploadStay));
    await tester.pumpAndSettle();
    expect(h.accounts.switched, isEmpty);

    unawaited(h.actions.switchTo(_other));
    await tester.pumpAndSettle();
    await tester.tap(find.text(testL10n.accountSwitchUploadConfirm));
    await tester.pumpAndSettle();
    expect(h.accounts.switched, <String>['user-b']);
  });

  testWidgets('a switch key behind a game does not open an unseen question', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _Harness.create(
      tester,
      attention: WindowAttention.visibleUnfocused,
    );

    unawaited(h.actions.switchTo(_other));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.accountSwitchUploadTitle), findsNothing);
    expect(h.accounts.switched, <String>['user-b']);
  });

  testWidgets('the tray menu asks in the window it has just shown', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _Harness.create(
      tester,
      attention: WindowAttention.hidden,
    );

    unawaited(
      DesktopTrayActions(
        h.container,
        showWindow: () {},
        quit: () {},
      ).switchAccount('user-b'),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(testL10n.accountSwitchUploadStay));
    await tester.pumpAndSettle();

    expect(h.accounts.switched, isEmpty);
  });
}

class _Harness {
  _Harness._(this.container, this.accounts, this.actions);

  final ProviderContainer container;
  final _RecordingAccounts accounts;
  final AccountSwitchActions actions;

  static Future<_Harness> create(
    WidgetTester tester, {
    bool uploading = true,
    WindowAttention attention = WindowAttention.focused,
  }) async {
    final _RecordingAccounts accounts = _RecordingAccounts();
    final ProviderContainer container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        currentUserIdProvider.overrideWithValue('user-a'),
        accountManagerProvider.overrideWith(() => accounts),
        chatViewModelProvider.overrideWith(() => _UploadingChat(uploading)),
        desktopWindowShownProvider.overrideWith(_ShownWindow.new),
        rawWindowAttentionProvider.overrideWithValue(attention),
      ],
    );
    addTearDown(container.dispose);
    container.read(chatViewModelProvider);
    late final WidgetRef widgetRef;
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          navigatorKey: rootNavigatorKey,
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: Consumer(
            builder: (BuildContext context, WidgetRef ref, Widget? child) {
              widgetRef = ref;
              return const Scaffold();
            },
          ),
        ),
      ),
    );
    return _Harness._(container, accounts, AccountSwitchActions(widgetRef));
  }
}

class _RecordingAccounts extends AccountManager {
  final List<String> switched = <String>[];

  @override
  Future<void> switchToAccount(
    String userId, {
    bool ignoreIfPending = false,
  }) async => switched.add(userId);
}

class _UploadingChat extends ChatViewModel {
  _UploadingChat(this._uploading);

  final bool _uploading;

  @override
  ChatViewState build() => ChatViewState.empty;

  @override
  List<MessageUploadSession> partyUploadsUnderWay() => <MessageUploadSession>[
    if (_uploading)
      const MessageUploadSession(
        nonce: '1',
        channelId: 'c1',
        attachments: <PendingAttachment>[],
      ),
  ];
}

class _ShownWindow extends DesktopWindowShown {
  @override
  bool? build() => true;
}

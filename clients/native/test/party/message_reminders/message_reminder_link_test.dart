import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/features/bookmarks/domain/saved_messages.dart';
import 'package:fluxer_app/features/bookmarks/presentation/saved_messages_page.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/bookmarks_sheet.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/saved_messages_body.dart';
import 'package:fluxer_app/features/bookmarks/providers/saved_messages_provider.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/notifications/presentation/inbox_popout.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_binding.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_link.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_list.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_opener.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_presenter.dart';
import 'package:fluxer_app/party/message_reminders/message_reminders_settings.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';

import '../../helpers/message_item_test_overrides.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import '../quiet_status/quiet_status_test_support.dart';
import 'support/message_reminders_app.dart';
import 'support/message_reminders_support.dart';

class _Bookmarks extends SavedMessagesNotifier {
  @override
  SavedMessagesState build() =>
      const SavedMessagesState(fetched: true, hasMore: false);
}

final Override _offline = messageReminderFetchProvider.overrideWithValue(
  ({required String channelId, required String messageId}) =>
      Future<Message>.error(Exception('offline')),
);

/// The three places bookmarks are shown in.
enum _Host { page, sheet, popout }

final Finder _link = find.textContaining('Message reminders (');

Future<ProviderContainer> _pump(
  WidgetTester tester,
  Widget child, {
  List<MessageReminder> reminders = const <MessageReminder>[],
  bool isDesktop = true,
}) => pumpReminders(
  tester,
  child,
  reminders: reminders,
  isDesktop: isDesktop,
  overrides: [
    ...messageItemTestProviderOverrides(),
    savedMessagesProvider.overrideWith(_Bookmarks.new),
    _offline,
  ],
);

/// The list as the sheet shows it.
class _List extends StatefulWidget {
  const _List();

  @override
  State<_List> createState() => _ListState();
}

class _ListState extends State<_List> {
  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      MessageReminderList(scrollController: _scroll);
}

Future<void> _settle(WidgetTester tester) async {
  for (int i = 0; i < 5; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 5)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUp(useNoFallbackAccount);

  for (final _Host host in _Host.values) {
    testWidgets('leads from the bookmarks ${host.name} to the list', (
      WidgetTester tester,
    ) async {
      setTestWindow(tester);
      await _pump(
        tester,
        switch (host) {
          _Host.page => const SavedMessagesPage(),
          _Host.sheet => Builder(
            builder: (BuildContext context) => TextButton(
              onPressed: () => BookmarksSheet.show(context).ignore(),
              child: const Text('open'),
            ),
          ),
          _Host.popout => Align(
            alignment: Alignment.topRight,
            child: InboxPopoutButton(
              anchorBuilder:
                  (
                    BuildContext context, {
                    required bool isOpen,
                    required VoidCallback toggle,
                  }) =>
                      TextButton(onPressed: toggle, child: const Text('open')),
            ),
          ),
        },
        reminders: <MessageReminder>[
          reminderOf('1'),
          reminderOf('2', dueAtMs: kNow + kHour),
        ],
      );
      if (host != _Host.page) {
        await tester.tap(find.text('open'));
        await _settle(tester);
      }
      if (host == _Host.popout) {
        await tester.tap(
          find.byWidgetPredicate(
            (Widget widget) =>
                widget is FluxerTooltip &&
                widget.message == testL10n.notificationsBookmarksTooltip,
          ),
        );
        await _settle(tester);
      }
      expect(find.text('Message reminders (2)'), findsOneWidget);
      await tester.tap(_link);
      await _settle(tester);
      expect(find.byType(MessageReminderList), findsOneWidget);
      expect(
        find.byType(SavedMessagesBody),
        host == _Host.page ? findsOneWidget : findsNothing,
        reason: 'what covered the chat is closed',
      );
      await finish(tester);
    });
  }

  testWidgets('comes and goes without moving the bookmarks', (
    WidgetTester tester,
  ) async {
    setTestWindow(tester);
    final ScrollController scroll = ScrollController();
    addTearDown(scroll.dispose);
    final ProviderContainer container = await _pump(
      tester,
      PartyMessageReminderLink(
        child: ListView(
          controller: scroll,
          children: <Widget>[
            for (int i = 0; i < 100; i++)
              SizedBox(height: 50, child: Text('$i')),
          ],
        ),
      ),
    );
    expect(_link, findsNothing);
    expect(tester.getSize(find.byType(ListView)).height, 800);
    scroll.jumpTo(900);
    notifierOf(container).set(reminderOf('1'), accountId: kMe);
    await tester.pump();
    expect(find.text('Message reminders (1)'), findsOneWidget);
    expect(scroll.offset, 900);
    notifierOf(
      container,
    ).advanceStage(<String>{'1'}, MessageReminderStage.shown, accountId: kMe);
    await tester.pump();
    expect(find.text('Message reminders (1 due)'), findsOneWidget);
    await finish(tester);
  });

  testWidgets('says "due" when the time comes, though quiet holds it back', (
    WidgetTester tester,
  ) async {
    setTestWindow(tester);
    final FakeClock clock = FakeClock();
    final FakePresenter presenter = FakePresenter(
      () => throw StateError('nothing may be shown'),
    );
    final ProviderContainer container = await pumpReminders(
      tester,
      const Column(
        children: <Widget>[
          Expanded(child: PartyMessageReminderLink(child: SizedBox.shrink())),
          Expanded(child: _List()),
        ],
      ),
      clock: clock,
      reminders: <MessageReminder>[reminderOf('1')],
      overrides: [
        ...messageItemTestProviderOverrides(),
        _offline,
        messageReminderPresenterProvider.overrideWithValue(presenter),
        osQuietProbeProvider.overrideWithValue(null),
        userSettingsStatusProvider.overrideWith(
          (Ref ref) => quietTestSettings(status: 'dnd'),
        ),
      ],
    );
    final ProviderSubscription<void> shell = container.listen(
      messageReminderBindingProvider,
      (_, _) {},
    );
    await _settle(tester);
    expect(find.text('Message reminders (1)'), findsOneWidget);
    expect(find.text('Today at 21:40'), findsOneWidget);
    clock.ms = kNow + 30 * kMinute;
    await tester.pump(const Duration(seconds: 30));
    await tester.pump();
    expect(find.text('Message reminders (1 due)'), findsOneWidget);
    expect(find.text('Due'), findsOneWidget);
    expect(
      stateOf(container).reminders.single.stage,
      MessageReminderStage.waiting,
    );
    expect(presenter.notified, isEmpty);
    shell.close();
    await finish(tester);
  });

  testWidgets('a phone gets the bookmarks unchanged', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      const PartyMessageReminderLink(child: Text('bookmarks')),
      isDesktop: false,
      reminders: <MessageReminder>[reminderOf('1')],
    );
    expect(find.text('bookmarks'), findsOneWidget);
    expect(find.byType(Expanded), findsNothing);
    expect(_link, findsNothing);
    await finish(tester);
  });

  group('the settings section', () {
    Future<ProviderContainer> pump(
      WidgetTester tester, {
      required bool canDetect,
      bool isOn = true,
      FluxerDatabase? database,
    }) => pumpReminders(
      tester,
      Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? _) => ListView(
          children: kMessageRemindersSettingsEntry.builder(context, ref),
        ),
      ),
      database: database,
      reminders: <MessageReminder>[reminderOf('1')],
      overrides: [
        _offline,
        osQuietProbeProvider.overrideWithValue(
          canDetect ? () => const OsQuietSample() : null,
        ),
        partySettingProvider(
          kGameModeAutoFullScreen,
        ).overrideWithBuild((_, _) => isOn),
      ],
    );

    final Finder needsDetection = find.text(
      testL10n.partyMessageReminderNeedsDetection,
    );

    test('is on desktop only, without a switch', () {
      expect(
        partyGamingSettingsRegistry,
        contains(kMessageRemindersSettingsEntry),
      );
      expect(kMessageRemindersSettingsEntry.platforms, <PartySettingsPlatform>{
        PartySettingsPlatform.desktop,
      });
      expect(kMessageRemindersSettingsEntry.settings, isEmpty);
      expect(
        kMessageRemindersSettingsEntry.searchTerms
            .map((PartySettingsText term) => term(testL10n, 'Party'))
            .join(' '),
        contains('Remind me'),
      );
    });

    testWidgets('opens the list', (WidgetTester tester) async {
      await pump(tester, canDetect: true);
      expect(needsDetection, findsNothing);
      await tester.tap(find.text('Show reminders (1)'));
      await _settle(tester);
      expect(find.byType(MessageReminderList), findsOneWidget);
      await finish(tester);
    });

    testWidgets('says what "When I stop playing" needs, where it exists', (
      WidgetTester tester,
    ) async {
      final FluxerDatabase database = openTestDatabase();
      await pump(tester, database: database, canDetect: true, isOn: false);
      expect(needsDetection, findsOneWidget);
      await finish(tester);
      await pump(tester, database: database, canDetect: false, isOn: false);
      expect(needsDetection, findsNothing);
      await finish(tester);
    });

    test('quotes the labels as they are', () {
      expect(
        testL10n.partyMessageReminderNeedsDetection,
        allOf(
          contains('"${testL10n.partyMessageReminderAfterGame}"'),
          contains('"${testL10n.partyGameModeAutoFullScreenLabel}"'),
          contains(testL10n.partyGameModeTitle),
        ),
      );
      expect(
        testL10n.partyMessageReminderSectionText('Party'),
        contains('"${testL10n.partyMessageReminderMenu}"'),
      );
    });
  });
}

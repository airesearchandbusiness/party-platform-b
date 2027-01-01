import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/notifications/desktop_message_notification_content.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/domain/tts_notification_mode.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';
import 'package:fluxer_app/party/triage/triage_binding.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';
import 'package:fluxer_app/party/triage/triage_stats.dart';
import 'package:fluxer_dart/export.dart' show UserSettingsResponse;
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/test_l10n.dart';
import '../quiet_status/quiet_status_test_support.dart';
import 'support/triage_test_support.dart';

class _ForCurrentChannelTts extends NotificationPreferences {
  @override
  NotificationPreferencesState build() => const NotificationPreferencesState(
    ttsNotificationMode: TtsNotificationMode.forCurrentChannel,
  );
}

final Provider<TriageContext> _context = Provider<TriageContext>(
  readTriageContext,
);

/// The channel the player has open, set by the test.
class _OpenChannel extends Notifier<String?> {
  @override
  String? build() => null;

  // ignore: use_setters_to_change_properties, reads as an action in tests.
  void open(String? channelId) => state = channelId;
}

final NotifierProvider<_OpenChannel, String?> _openChannel =
    NotifierProvider<_OpenChannel, String?>(_OpenChannel.new);

/// The player's Do Not Disturb status, set by the test.
class _Dnd extends Notifier<UserSettingsResponse?> {
  @override
  UserSettingsResponse? build() => null;

  void set({required bool on}) =>
      state = on ? quietTestSettings(status: 'dnd') : null;
}

final NotifierProvider<_Dnd, UserSettingsResponse?> _dnd =
    NotifierProvider<_Dnd, UserSettingsResponse?>(_Dnd.new);

const TriageDecision _held = TriageDecision(
  toast: false,
  sound: false,
  tts: false,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  TriageDecision decide(ProviderContainer c, MessageCreated evt) =>
      c.read(partyTriageEngineProvider).decide(evt: evt, uid: kTriageTestUid);

  test('with Game mode off every alert goes through', () async {
    final ProviderContainer c = await startTriageContainer();
    expect(decide(c, triageMessage('1')), TriageDecision.allowAll);
    expect(decide(c, triageMessage('2', isDm: true)), TriageDecision.allowAll);
  });

  test('Game mode holds a server message and counts it', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeManual, true);
    c.read(heldSinceGameModeOnProvider);

    expect(decide(c, triageMessage('1', channelId: 'busy')), _held);
    expect(
      c
          .read(triageStatsProvider)
          .count(PartyUrgency.normal, TriageOutcome.held),
      1,
    );
    expect(
      c.read(heldSinceGameModeOnProvider),
      const GameModeHeldCounts(others: 1, firstHeldChannelId: 'busy'),
    );
  });

  test('Game mode lets a DM and a direct mention through', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeManual, true);
    expect(decide(c, triageMessage('1', isDm: true)), TriageDecision.allowAll);
    expect(
      decide(c, triageMessage('2', channelId: 'g', mentions: <String>['me'])),
      TriageDecision.allowAll,
    );
  });

  test('a burst of DMs alerts, goes quiet, escalates once', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeManual, true);
    final List<bool> sounds = <bool>[
      for (int i = 0; i < 6; i++)
        decide(c, triageMessage('m$i', channelId: 'dm1', isDm: true)).sound,
    ];
    expect(sounds, <bool>[true, false, true, false, false, false]);
    expect(c.read(heldSinceGameModeOnProvider).dms, 4);
  });

  test('outputs asking about the same message share one decision', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeManual, true);
    final MessageCreated first = triageMessage(
      'a',
      channelId: 'dm1',
      isDm: true,
    );
    expect(decide(c, first).sound, isTrue);
    // Toast, sound and speech each ask; the window counts the message once.
    expect(decide(c, first).sound, isTrue);
    expect(decide(c, first).toast, isTrue);
    expect(
      decide(c, triageMessage('b', channelId: 'dm1', isDm: true)).sound,
      isFalse,
    );
    expect(c.read(heldSinceGameModeOnProvider).dms, 1);
  });

  test('my own messages do not use up the conversation alert', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeManual, true);
    decide(
      c,
      triageMessage('mine', channelId: 'dm1', isDm: true, authorId: 'me'),
    );
    expect(
      decide(c, triageMessage('reply', channelId: 'dm1', isDm: true)).sound,
      isTrue,
    );
  });

  test('a call notice does not use up the DM alert', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeManual, true);
    c.read(heldSinceGameModeOnProvider);
    // MessageType.call (3), authored by the friend who rings.
    decide(c, triageMessage('call', channelId: 'dm1', isDm: true, type: 3));
    expect(
      decide(c, triageMessage('pick up', channelId: 'dm1', isDm: true)).sound,
      isTrue,
    );
    expect(c.read(heldSinceGameModeOnProvider).dms, 0);
  });

  test('a burst is quiet for speech too; the escalation speaks', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeManual, true);
    final List<bool> speech = <bool>[
      for (int i = 0; i < 4; i++)
        decide(c, triageMessage('t$i', channelId: 'dm1', isDm: true)).tts,
    ];
    expect(speech, <bool>[true, false, true, false]);
  });

  test('replying in a conversation restarts its pacing', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeManual, true);
    expect(
      decide(c, triageMessage('1', channelId: 'dm1', isDm: true)).sound,
      isTrue,
    );
    decide(
      c,
      triageMessage('mine', channelId: 'dm1', isDm: true, authorId: 'me'),
    );
    expect(
      decide(c, triageMessage('answer', channelId: 'dm1', isDm: true)).sound,
      isTrue,
      reason: 'the answer the player waits for alerts',
    );
  });

  test('opening a conversation restarts its pacing', () async {
    final ProviderContainer c = await startTriageContainer(
      overrides: <Override>[
        activeChannelIdProvider.overrideWith(
          (Ref ref) => ref.watch(_openChannel),
        ),
      ],
    );
    setPartySetting(c, kGameModeManual, true);
    expect(
      decide(c, triageMessage('1', channelId: 'dm1', isDm: true)).sound,
      isTrue,
    );
    c.read(_openChannel.notifier).open('dm1');
    expect(c.read(activeChannelIdProvider), 'dm1');
    c.read(_openChannel.notifier).open(null);
    expect(c.read(activeChannelIdProvider), isNull);
    expect(
      decide(c, triageMessage('2', channelId: 'dm1', isDm: true)).sound,
      isTrue,
    );
  });

  test('turning Game mode on again restarts every pacing', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeManual, true);
    expect(
      decide(c, triageMessage('1', channelId: 'dm1', isDm: true)).sound,
      isTrue,
    );
    setPartySetting(c, kGameModeManual, false);
    expect(c.read(gameModeStateProvider).active, isFalse);
    setPartySetting(c, kGameModeManual, true);
    expect(c.read(gameModeStateProvider).active, isTrue);
    expect(
      decide(c, triageMessage('2', channelId: 'dm1', isDm: true)).sound,
      isTrue,
    );
  });

  test('a DM silenced by Do Not Disturb waits in the summary and leaves the '
      'conversation its alert', () async {
    final ProviderContainer c = await startTriageContainer(
      overrides: <Override>[
        userSettingsStatusProvider.overrideWith((Ref ref) => ref.watch(_dnd)),
      ],
    );
    setPartySetting(c, kGameModeManual, true);
    c.read(_dnd.notifier).set(on: true);
    decide(c, triageMessage('1', channelId: 'dm1', isDm: true));
    decide(c, triageMessage('2', channelId: 'g', mentions: <String>['me']));
    decide(c, triageMessage('3', channelId: 'g'));
    expect(
      c.read(heldSinceGameModeOnProvider),
      const GameModeHeldCounts(
        dms: 1,
        mentions: 1,
        others: 1,
        firstHeldChannelId: 'dm1',
      ),
    );

    c.read(_dnd.notifier).set(on: false);
    expect(
      decide(c, triageMessage('4', channelId: 'dm1', isDm: true)),
      TriageDecision.allowAll,
      reason: 'neither DM would alert otherwise',
    );
    expect(c.read(heldSinceGameModeOnProvider).dms, 1);
  });

  test('calls only holds DMs too', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeManual, true);
    setPartySetting(c, kGameModeLetThrough, GameModeLetThrough.callsOnly);
    expect(decide(c, triageMessage('1', isDm: true)), _held);
  });

  test('chat in my voice channel keeps sound and speech', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeManual, true);
    fakeVoice(c).connect('squad');
    expect(
      decide(c, triageMessage('1', channelId: 'squad')),
      const TriageDecision(toast: false, sound: true, tts: true),
    );
    expect(decide(c, triageMessage('2', channelId: 'other')), _held);
  });

  const TriageDecision squadChat = TriageDecision(
    toast: false,
    sound: true,
    tts: true,
  );

  test('calls only: naming me in my voice channel is not quieter than other '
      'chat there, and does not wait', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeManual, true);
    setPartySetting(c, kGameModeLetThrough, GameModeLetThrough.callsOnly);
    c.read(heldSinceGameModeOnProvider);
    fakeVoice(c).connect('squad');
    expect(
      decide(
        c,
        triageMessage('1', channelId: 'squad', mentions: <String>['me']),
      ),
      squadChat,
    );
    // The player heard it, so "What waited" leaves it out, like the rest of
    // the squad's chat.
    expect(c.read(heldSinceGameModeOnProvider), GameModeHeldCounts.empty);
    expect(
      c
          .read(triageStatsProvider)
          .count(PartyUrgency.direct, TriageOutcome.alerted),
      1,
    );

    expect(
      decide(
        c,
        triageMessage('2', channelId: 'other', mentions: <String>['me']),
      ),
      _held,
    );
    expect(c.read(heldSinceGameModeOnProvider).mentions, 1);
  });

  test('a second mention in my voice channel keeps its sound and speech, '
      'without a notification', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeManual, true);
    c.read(heldSinceGameModeOnProvider);
    fakeVoice(c).connect('squad');
    TriageDecision mention(String id, {String channelId = 'squad'}) => decide(
      c,
      triageMessage(id, channelId: channelId, mentions: <String>['me']),
    );
    expect(mention('1'), TriageDecision.allowAll);
    expect(mention('2'), squadChat);
    expect(c.read(heldSinceGameModeOnProvider), GameModeHeldCounts.empty);

    expect(mention('3', channelId: 'other'), TriageDecision.allowAll);
    expect(mention('4', channelId: 'other'), _held);
  });

  test('a mention in my voice channel that Do Not Disturb silences still '
      'waits', () async {
    final ProviderContainer c = await startTriageContainer(
      overrides: <Override>[
        userSettingsStatusProvider.overrideWith((Ref ref) => ref.watch(_dnd)),
      ],
    );
    setPartySetting(c, kGameModeManual, true);
    setPartySetting(c, kGameModeLetThrough, GameModeLetThrough.callsOnly);
    c.read(_dnd.notifier).set(on: true);
    fakeVoice(c).connect('squad');
    final TriageDecision decision = decide(
      c,
      triageMessage('1', channelId: 'squad', mentions: <String>['me']),
    );
    expect(decision.toast, isFalse);
    expect(decision.tts, isFalse);
    expect(c.read(heldSinceGameModeOnProvider).mentions, 1);
  });

  test('the channel read aloud keeps its speech under Game mode', () async {
    final ProviderContainer c = await startTriageContainer(
      overrides: <Override>[
        notificationPreferencesProvider.overrideWith(_ForCurrentChannelTts.new),
        // Selected but not focused: the game has focus.
        activeChannelIdProvider.overrideWithValue('tts'),
      ],
    );
    setPartySetting(c, kGameModeManual, true);
    expect(
      decide(c, triageMessage('1', channelId: 'tts')),
      const TriageDecision(toast: false, sound: true, tts: true),
    );
    expect(decide(c, triageMessage('2', channelId: 'elsewhere')), _held);
  });

  test('streamer breakthrough is on by default', () async {
    final ProviderContainer c = await startTriageContainer();
    expect(c.read(_context).streamerBreakthrough, isTrue);
    setPartySetting(c, kStreamerBreakthrough, false);
    c.invalidate(_context);
    expect(c.read(_context).streamerBreakthrough, isFalse);
  });

  group('desktop toast', () {
    test('streamer default shows a redacted toast for a direct message', () {
      final TriageDecision direct = decideTriage(
        PartyUrgency.direct,
        const TriageContext(streamerDisablesNotifications: true),
      );
      expect(
        partyDesktopPopupsEnabled(
          notificationsEnabled: true,
          streamerDisablesNotifications: true,
          triage: direct,
        ),
        isTrue,
      );
      expect(direct.redactToast, isTrue);
    });

    test('the redacted toast hides sender, text and avatar', () {
      const DesktopMessageNotificationContent original =
          DesktopMessageNotificationContent(
            title: 'Alice (#general, Secret Server)',
            subtitle: 'Secret Server',
            body: 'my address is ...',
            guildId: 'g1',
            avatarUrl: 'https://example.invalid/a.png',
          );
      final DesktopMessageNotificationContent dm = partyRedactedToastContent(
        original,
        l10n: testL10n,
        productName: 'Party',
        isDm: true,
      );
      expect(dm.title, 'Party');
      expect(dm.body, testL10n.partyStreamerDmAlert);
      expect(dm.subtitle, isNull);
      expect(dm.avatarUrl, isNull);
      expect(dm.guildId, 'g1');
      expect(
        partyRedactedToastContent(
          original,
          l10n: testL10n,
          productName: 'Party',
          isDm: false,
        ).body,
        testL10n.partyStreamerMentionAlert,
      );
    });
  });
}

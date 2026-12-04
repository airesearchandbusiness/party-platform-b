// The widget test overrides family providers in a test container.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:clock/clock.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/profile/providers/user_presence_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/shell/presentation/user_area.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;

import '../../helpers/test_l10n.dart';

class _JoiningVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() =>
      const VoiceSessionState(isConnecting: true, channelId: 'voice-1');
}

class _IdleVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

class _ConnectedVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState(
    isConnected: true,
    channelId: 'voice-1',
    activeConnectionId: 'conn-1',
  );
}

class _UnmutedLocalVoiceState extends LocalVoiceState {
  @override
  LocalVoiceStateData build() => const LocalVoiceStateData();
}

class _FakeUserSettings extends UserSettingsViewModel {
  @override
  UserSettingsViewState build() => const UserSettingsViewState(
    userId: '1',
    username: 'tester',
    displayName: 'Tester',
    discriminator: '0001',
    avatar: null,
    avatarColor: null,
    memberSince: null,
    status: 'online',
    messageDisplayCompact: false,
    developerMode: false,
    trustedDomains: <String>[],
  );
}

class _FakeVoiceSettings extends VoiceSettings {
  @override
  VoiceSettingsState build() => const VoiceSettingsState();
}

class _EmptyDmViewModel extends DmViewModel {
  @override
  DmViewState build() => const DmViewState(
    conversations: <DmConversation>[],
    friendsList: <Friend>[],
    activeTab: FriendsTab.online,
    searchQuery: '',
  );
}

class _FakeAccountManager extends AccountManager {
  @override
  Future<void> loadAccounts() async {}
}

const SelfAudioTransition _mute = SelfAudioTransition(
  mute: true,
  deaf: false,
  mutedBeforeDeafen: false,
  cue: SelfAudioCue.mute,
);

void main() {
  test('joining with no connection id yet shows the muted intent', () {
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        voiceSessionProvider.overrideWith(_JoiningVoiceSession.new),
        localVoiceStateProvider.overrideWith(_UnmutedLocalVoiceState.new),
      ],
    );
    addTearDown(container.dispose);
    container
        .read(selfAudioIntentProvider.notifier)
        .resetForJoin(mute: true, deaf: false, mutedBeforeDeafen: false);

    final SelfAudioState state = container.read(selfAudioStateProvider);

    expect(state.muted, isTrue);
  });

  test('outside voice the saved local choice is shown', () {
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        voiceSessionProvider.overrideWith(_IdleVoiceSession.new),
        localVoiceStateProvider.overrideWith(_UnmutedLocalVoiceState.new),
      ],
    );
    addTearDown(container.dispose);
    container
        .read(selfAudioIntentProvider.notifier)
        .resetForJoin(mute: true, deaf: false, mutedBeforeDeafen: false);

    expect(container.read(selfAudioStateProvider).muted, isFalse);
  });

  test('when the window closes without a confirming echo, listeners see '
      'the choice kept and marked not synced, without a manual refresh', () {
    fakeAsync((FakeAsync async) {
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          voiceSessionProvider.overrideWith(_ConnectedVoiceSession.new),
          localVoiceStateProvider.overrideWith(_UnmutedLocalVoiceState.new),
          voiceStateForConnectionProvider(
            'conn-1',
          ).overrideWithValue(const VoiceState(userId: '1')),
        ],
      );
      final List<SelfAudioState> seen = <SelfAudioState>[];
      container.listen<SelfAudioState>(
        selfAudioStateProvider,
        (SelfAudioState? _, SelfAudioState next) => seen.add(next),
        fireImmediately: true,
      );
      container
          .read(selfAudioIntentProvider.notifier)
          .commit(_mute, now: clock.now());
      // Riverpod delivers rebuilds to listeners on a zero-delay timer.
      async.elapse(Duration.zero);

      expect(seen.last.muted, isTrue);
      expect(seen.last.pending, isTrue);
      expect(seen.last.unsynced, isFalse);

      async
        ..elapse(kSelfAudioPendingWindow)
        ..elapse(Duration.zero);

      expect(seen.last.muted, isTrue);
      expect(seen.last.pending, isFalse);
      expect(seen.last.unsynced, isTrue);
      container.dispose();
    });
  });

  testWidgets('UserArea shows the muted glyph while joining', (
    WidgetTester tester,
  ) async {
    final colorTheme = buildDarkColorTheme();
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        userSettingsViewModelProvider.overrideWith(_FakeUserSettings.new),
        userPresenceProvider(
          '1',
        ).overrideWithBuild((Ref ref, UserPresenceNotifier notifier) => null),
        voiceSessionProvider.overrideWith(_JoiningVoiceSession.new),
        localVoiceStateProvider.overrideWith(_UnmutedLocalVoiceState.new),
        voiceConnectionStatsProvider.overrideWithValue(
          const VoiceConnectionStats(),
        ),
        voiceSettingsProvider.overrideWith(_FakeVoiceSettings.new),
        accountManagerProvider.overrideWith(_FakeAccountManager.new),
        dmViewModelProvider.overrideWith(_EmptyDmViewModel.new),
      ],
    );
    addTearDown(container.dispose);
    container
        .read(selfAudioIntentProvider.notifier)
        .resetForJoin(mute: true, deaf: false, mutedBeforeDeafen: false);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: const Scaffold(body: UserArea()),
        ),
      ),
    );
    await tester.pump();

    expect(
      find.byWidgetPredicate(
        (Widget widget) =>
            widget is PhosphorIcon &&
            widget.icon == PhosphorIconsFill.microphoneSlash,
      ),
      findsOneWidget,
    );
    await tester.pumpWidget(const SizedBox.shrink());
  });

  test('the tooltip says when the choice is not synced yet', () {
    const SelfAudioState synced = SelfAudioState(muted: true);
    const SelfAudioState unsynced = SelfAudioState(muted: true, unsynced: true);

    expect(selfAudioTooltip(testL10n, 'Unmute', synced), 'Unmute');
    expect(
      selfAudioTooltip(testL10n, 'Unmute', unsynced),
      'Unmute\n${testL10n.partyVoiceSelfStateNotSynced}',
    );
    expect(
      testL10n.partyVoiceSelfStateNotSynced,
      'Not synced yet: others may still see your old state',
    );
  });

  test('the mute tooltip says when a moderator muted the player or the '
      'microphone could not open; the deafen tooltip says when a moderator '
      'deafened them', () {
    const SelfAudioState serverMuted = SelfAudioState(serverMuted: true);
    const SelfAudioState micBlocked = SelfAudioState(
      muted: true,
      micBlocked: true,
    );
    const SelfAudioState serverDeafened = SelfAudioState(serverDeafened: true);

    expect(
      selfAudioTooltip(testL10n, 'Mute', serverMuted),
      'Mute\n${testL10n.partyVoiceSelfStatusServerMutedDetail}',
    );
    expect(
      selfAudioTooltip(testL10n, 'Deafen', serverMuted, deafen: true),
      'Deafen',
    );
    expect(
      selfAudioTooltip(testL10n, 'Unmute', micBlocked),
      'Unmute\n${testL10n.partyVoiceSelfStatusMicBlockedDetail}',
    );
    expect(
      selfAudioTooltip(testL10n, 'Deafen', serverDeafened, deafen: true),
      'Deafen\n${testL10n.partyVoiceSelfStatusServerDeafenedDetail}',
    );
    expect(selfAudioTooltip(testL10n, 'Mute', serverDeafened), 'Mute');
    expect(
      selfAudioTooltip(
        testL10n,
        'Mute',
        const SelfAudioState(serverMuted: true, unsynced: true),
      ),
      'Mute\n${testL10n.partyVoiceSelfStatusServerMutedDetail}'
      '\n${testL10n.partyVoiceSelfStateNotSynced}',
    );
  });

  test('the buttons show the microphone and speaker off for a server mute '
      'and deafen, while muted stays the player choice', () {
    const SelfAudioState state = SelfAudioState(
      serverMuted: true,
      serverDeafened: true,
    );
    expect(state.muted, isFalse);
    expect(state.micOff, isTrue);
    expect(state.speakerOff, isTrue);
    expect(const SelfAudioState().micOff, isFalse);
    expect(const SelfAudioState(muted: true).micOff, isTrue);
    expect(const SelfAudioState().speakerOff, isFalse);
  });

  testWidgets('UserArea shows the microphone and speaker off, with the '
      'reason, while a moderator muted and deafened the player', (
    WidgetTester tester,
  ) async {
    final colorTheme = buildDarkColorTheme();
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        userSettingsViewModelProvider.overrideWith(_FakeUserSettings.new),
        userPresenceProvider(
          '1',
        ).overrideWithBuild((Ref ref, UserPresenceNotifier notifier) => null),
        voiceSessionProvider.overrideWith(_ConnectedVoiceSession.new),
        localVoiceStateProvider.overrideWith(_UnmutedLocalVoiceState.new),
        voiceStateForConnectionProvider('conn-1').overrideWithValue(
          const VoiceState(
            userId: '1',
            channelId: 'voice-1',
            connectionId: 'conn-1',
            mute: true,
            deaf: true,
          ),
        ),
        voiceConnectionStatsProvider.overrideWithValue(
          const VoiceConnectionStats(),
        ),
        voiceSettingsProvider.overrideWith(_FakeVoiceSettings.new),
        accountManagerProvider.overrideWith(_FakeAccountManager.new),
        dmViewModelProvider.overrideWith(_EmptyDmViewModel.new),
      ],
    );
    addTearDown(container.dispose);
    expect(container.read(selfAudioStateProvider).muted, isFalse);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: const Scaffold(body: UserArea()),
        ),
      ),
    );
    await tester.pump();

    Finder icon(PhosphorIconData data) => find.byWidgetPredicate(
      (Widget widget) => widget is PhosphorIcon && widget.icon == data,
    );
    expect(icon(PhosphorIconsFill.microphoneSlash), findsOneWidget);
    expect(icon(PhosphorIconsFill.microphone), findsNothing);
    expect(icon(PhosphorIconsFill.speakerSlash), findsOneWidget);
    expect(icon(PhosphorIconsFill.speakerHigh), findsNothing);
    final Iterable<UserPanelControlButton> buttons = tester
        .widgetList<UserPanelControlButton>(
          find.byType(UserPanelControlButton),
        );
    expect(
      buttons.map((UserPanelControlButton b) => b.tooltip),
      containsAll(<String>[
        [
          testL10n.userAreaMuteMicrophone,
          testL10n.partyVoiceSelfStatusServerMutedDetail,
        ].join('\n'),
        [
          testL10n.voiceControlDeafen,
          testL10n.partyVoiceSelfStatusServerDeafenedDetail,
        ].join('\n'),
      ]),
    );
    await tester.pumpWidget(const SizedBox.shrink());
  });
}

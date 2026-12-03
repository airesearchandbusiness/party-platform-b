import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/profile/providers/user_presence_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/shell/presentation/user_area.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_speaking/speaking_avatar_ring.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import 'support/voice_speaking_fakes.dart';

/// The player's own avatar in the desktop user area.
void main() {
  late FakeVoiceSession session;

  Future<ProviderContainer> pumpUserArea(WidgetTester tester) async {
    tester.view
      ..physicalSize = const Size(1400, 900)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    session = FakeVoiceSession(inGuildVoice);
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: <Override>[
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          inputModalityOverride(touch: false),
          userSettingsViewModelProvider.overrideWith(_FakeUserSettings.new),
          userPresenceProvider(
            '1',
          ).overrideWithBuild((Ref ref, UserPresenceNotifier notifier) => null),
          voiceSessionProvider.overrideWith(() => session),
          voiceActiveSpeakersProvider.overrideWith(
            () => FakeActiveSpeakers(const VoiceActiveSpeakersState()),
          ),
          localVoiceStateProvider.overrideWith(_FakeLocalVoiceState.new),
          selfAudioStateProvider.overrideWith(
            (Ref ref) => ref.watch(testSelfAudioProvider),
          ),
          voiceMicrophoneGateOpenProvider.overrideWith(
            (Ref ref) => ref.watch(testGateProvider),
          ),
          voiceTransmitModeProvider.overrideWithValue(TransmitMode.pushToTalk),
          dmViewModelProvider.overrideWith(_EmptyDmViewModel.new),
          voiceConnectionStatsProvider.overrideWithValue(
            const VoiceConnectionStats(),
          ),
          voiceSettingsProvider.overrideWith(FakeVoiceSettings.new),
          voiceStateForConnectionProvider(
            'conn-self',
          ).overrideWithValue(const VoiceState(userId: '1')),
          accountManagerProvider.overrideWith(_FakeAccountManager.new),
        ],
        child: const MediaQuery(
          data: MediaQueryData(size: Size(1400, 900)),
          child: Scaffold(
            body: Align(
              alignment: Alignment.bottomLeft,
              child: SizedBox(width: 320, child: UserArea()),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    return ProviderScope.containerOf(tester.element(find.byType(UserArea)));
  }

  bool ringShown(WidgetTester tester) {
    final AnimatedOpacity fade = tester.widget<AnimatedOpacity>(
      find.descendant(
        of: find.byType(PartySelfTransmitRing),
        matching: find.byType(AnimatedOpacity),
      ),
    );
    return fade.opacity > 0;
  }

  testWidgets('the own avatar ring follows the local microphone gate', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await pumpUserArea(tester);
    expect(find.byType(PartySelfTransmitRing), findsOneWidget);
    expect(ringShown(tester), isFalse);

    c.read(testGateProvider.notifier).value = true;
    await tester.pump();
    expect(ringShown(tester), isTrue);

    // No delay or thin ring once the gate closes: it reports the mic.
    c.read(testGateProvider.notifier).value = false;
    await tester.pump();
    expect(ringShown(tester), isFalse);

    c.read(testGateProvider.notifier).value = true;
    await tester.pump();
    expect(ringShown(tester), isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('the own avatar ring goes out when muted', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await pumpUserArea(tester);
    c.read(testGateProvider.notifier).value = true;
    await tester.pump();
    expect(ringShown(tester), isTrue);

    c.read(testSelfAudioProvider.notifier).value = const SelfAudioState(
      muted: true,
    );
    await tester.pump();
    expect(ringShown(tester), isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('the own avatar ring goes out when leaving voice', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await pumpUserArea(tester);
    c.read(testGateProvider.notifier).value = true;
    await tester.pump();
    expect(ringShown(tester), isTrue);

    session.value = idle;
    await tester.pump();
    expect(ringShown(tester), isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });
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

class _FakeLocalVoiceState extends LocalVoiceState {
  @override
  LocalVoiceStateData build() => const LocalVoiceStateData();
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

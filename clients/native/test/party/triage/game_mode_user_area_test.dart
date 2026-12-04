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
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/game_mode_indicator.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';

/// Where the Game mode indicator sits in the real user area: appearing must
/// not move the voice controls the player is reaching for.
void main() {
  testWidgets('turning Game mode on does not move mute, deafen or the gear', (
    WidgetTester tester,
  ) async {
    tester.view
      ..physicalSize = const Size(1400, 900)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: <Override>[
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          userSettingsViewModelProvider.overrideWith(_FakeUserSettings.new),
          userPresenceProvider(
            '1',
          ).overrideWithBuild((Ref ref, UserPresenceNotifier notifier) => null),
          voiceSessionProvider.overrideWith(_IdleVoiceSession.new),
          localVoiceStateProvider.overrideWith(_FakeLocalVoiceState.new),
          dmViewModelProvider.overrideWith(_EmptyDmViewModel.new),
          voiceConnectionStatsProvider.overrideWithValue(
            const VoiceConnectionStats(),
          ),
          voiceSettingsProvider.overrideWith(_FakeVoiceSettings.new),
          voiceStateForConnectionProvider(
            'conn-1',
          ).overrideWithValue(const VoiceState(userId: '1')),
          accountManagerProvider.overrideWith(_FakeAccountManager.new),
        ],
        child: const Scaffold(
          body: Align(
            alignment: Alignment.bottomLeft,
            child: SizedBox(width: 320, child: UserArea()),
          ),
        ),
      ),
    );
    await tester.pump();

    Finder glyph(IconData icon) => find.byWidgetPredicate(
      (Widget w) => w is PhosphorIcon && w.icon == icon,
    );
    final List<Finder> controls = <Finder>[
      glyph(PhosphorIconsFill.microphone),
      glyph(PhosphorIconsFill.speakerHigh),
      glyph(PhosphorIconsRegular.gear),
    ];
    final List<Offset> before = <Offset>[
      for (final Finder f in controls) tester.getCenter(f),
    ];
    expect(glyph(kGameModeIndicatorIcon), findsNothing);

    final ProviderContainer c = ProviderScope.containerOf(
      tester.element(find.byType(UserArea)),
    );
    c.read(partySettingProvider(kGameModeManual).notifier).set(true);
    await tester.pump();
    expect(c.read(gameModeStateProvider).active, isTrue);
    expect(glyph(kGameModeIndicatorIcon), findsOneWidget);

    final List<Offset> after = <Offset>[
      for (final Finder f in controls) tester.getCenter(f),
    ];
    expect(after, before);
    // The indicator sits at the start of the control group.
    expect(
      tester.getCenter(glyph(kGameModeIndicatorIcon)).dx,
      lessThan(before.first.dx),
    );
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

class _IdleVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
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

class _FakeVoiceSettings extends VoiceSettings {
  @override
  VoiceSettingsState build() => const VoiceSettingsState();
}

class _FakeAccountManager extends AccountManager {
  @override
  Future<void> loadAccounts() async {}
}

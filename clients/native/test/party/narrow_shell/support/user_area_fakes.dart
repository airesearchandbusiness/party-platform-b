import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/profile/providers/user_presence_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;

/// What the real UserArea needs to build outside the app, idle in voice.
List<Override> userAreaOverrides() => <Override>[
  userSettingsViewModelProvider.overrideWith(_FakeUserSettings.new),
  userPresenceProvider(
    '1',
  ).overrideWithBuild((Ref ref, UserPresenceNotifier notifier) => null),
  voiceSessionProvider.overrideWith(_IdleVoiceSession.new),
  localVoiceStateProvider.overrideWith(_FakeLocalVoiceState.new),
  dmViewModelProvider.overrideWith(_EmptyDmViewModel.new),
  voiceConnectionStatsProvider.overrideWithValue(const VoiceConnectionStats()),
  voiceSettingsProvider.overrideWith(_FakeVoiceSettings.new),
  voiceStateForConnectionProvider(
    'conn-1',
  ).overrideWithValue(const VoiceState(userId: '1')),
  accountManagerProvider.overrideWith(_FakeAccountManager.new),
];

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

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
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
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
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;
import 'package:intl/date_symbol_data_local.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/rendered_text_test_helpers.dart';
import '../../helpers/test_l10n.dart';
import 'quiet_status_test_support.dart';

/// The user area's status line: a custom status must not hide that Do Not
/// Disturb is holding alerts, and the end time shows.
Future<void> _pump(
  WidgetTester tester, {
  required UserSettingsResponse settings,
  String? customStatus,
}) async {
  tester.view
    ..physicalSize = const Size(1400, 900)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        userSettingsViewModelProvider.overrideWith(_FakeUserSettings.new),
        userSettingsStatusProvider.overrideWithValue(settings),
        streamerModeProvider.overrideWith(FixedStreamerMode.new),
        userPresenceProvider('1').overrideWithBuild(
          (Ref ref, UserPresenceNotifier notifier) => customStatus == null
              ? null
              : UserPresence(status: 'dnd', customStatus: customStatus),
        ),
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
        inputModalityOverride(touch: false),
      ],
      child: const MediaQuery(
        data: MediaQueryData(size: Size(1400, 900)),
        child: Scaffold(
          body: Align(
            alignment: Alignment.bottomLeft,
            child: SizedBox(width: 392, child: UserArea()),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  setUpAll(initializeDateFormatting);

  testWidgets('Do Not Disturb with an end time replaces a custom status', (
    WidgetTester tester,
  ) async {
    final DateTime now = DateTime.now();
    // Later today, but never past midnight, so the label has no date.
    final DateTime ends = DateTime(now.year, now.month, now.day, 23, 59);
    await _pump(
      tester,
      settings: quietTestSettings(status: 'dnd', resetsAt: ends),
      customStatus: 'Raiding until late',
    );
    expect(findRenderedTextContaining('Raiding until late'), findsNothing);
    expect(
      findRenderedTextContaining('${testL10n.statusDnd} · until '),
      findsWidgets,
    );
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('any other status keeps the custom status', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      settings: quietTestSettings(status: 'online'),
      customStatus: 'Raiding until late',
    );
    expect(findRenderedTextContaining('Raiding until late'), findsWidgets);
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
    status: 'dnd',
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

import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show SizedBox;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/call_time/call_clock_provider.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';

import '../../../helpers/open_test_database.dart';
import '../../os_quiet/os_quiet_test_support.dart';

const VoiceSessionState kIdle = VoiceSessionState();

const VoiceSessionState kJoining = VoiceSessionState(
  isConnecting: true,
  channelId: 'voice-1',
  guildId: 'guild-1',
);

const VoiceSessionState kInCall = VoiceSessionState(
  isConnected: true,
  channelId: 'voice-1',
  guildId: 'guild-1',
  activeConnectionId: 'conn-1',
);

/// What the app's own recovery writes while it reconnects.
const VoiceSessionState kRecovering = VoiceSessionState(
  isConnecting: true,
  isReconnecting: true,
  reconnectKind: VoiceReconnectKind.appRecovery,
  channelId: 'voice-1',
  guildId: 'guild-1',
);

class FakeCallSession extends VoiceSession {
  FakeCallSession([this._initial = kIdle]);

  final VoiceSessionState _initial;

  @override
  VoiceSessionState build() => _initial;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void go(VoiceSessionState next) => state = next;
}

class FakeUserId extends CurrentUserId {
  FakeUserId([this._initial = 'user-1']);

  final String? _initial;

  @override
  String? build() => _initial;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void become(String? id) => state = id;
}

/// A session whose build fails.
class ThrowingCallSession extends FakeCallSession {
  @override
  VoiceSessionState build() => throw StateError('broken');
}

/// A signed-in player with a session, an account and a window attention the
/// test moves by hand.
class CallTimeRig {
  CallTimeRig({
    VoiceSessionState session = kIdle,
    WindowAttention attention = WindowAttention.focused,
    String? userId = 'user-1',
    this.now,
    FakeCallSession? fakeSession,
  }) : session = fakeSession ?? FakeCallSession(session),
       attention = FakeWindowAttention(attention),
       user = FakeUserId(userId);

  final FakeCallSession session;
  final FakeWindowAttention attention;
  final FakeUserId user;
  final DateTime Function()? now;

  late final List<Override> overrides = <Override>[
    fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
    voiceSessionProvider.overrideWith(() => session),
    windowAttentionProvider.overrideWith(() => attention),
    currentUserIdProvider.overrideWith(() => user),
    if (now case final DateTime Function() now)
      partyCallTimeNowProvider.overrideWithValue(now),
  ];
}

/// Text widths of the real app font; the test font is one square per letter.
Future<void> loadAppFont() async {
  final FontLoader loader = FontLoader('IBMPlexSans');
  for (final String weight in <String>['Regular', 'Medium', 'SemiBold']) {
    loader.addFont(
      Future<ByteData>.value(
        ByteData.sublistView(
          File('assets/fonts/IBMPlexSans-$weight.ttf').readAsBytesSync(),
        ),
      ),
    );
  }
  await loader.load();
}

/// The container of the widget tree on screen.
ProviderContainer containerOf(WidgetTester tester, Finder finder) =>
    ProviderScope.containerOf(tester.element(finder));

Future<void> unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump();
}

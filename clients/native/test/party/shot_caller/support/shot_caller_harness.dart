// Drives the marks, inputs and binding providers under fake time, with every
// source of state replaced by a value the test sets.

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_binding.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_rules.dart';
import 'package:fluxer_app/party/shot_caller/shot_callers_provider.dart';
import 'package:fluxer_app/party/shot_caller/voice_duck_table.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_user_ids_provider.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../voice_speaking/support/voice_speaking_fakes.dart';

const String kMe = 'me';
const String kLead = 'lead';
const String kGuild = 'g-1';
const String kChannel = 'voice-1';

const VoiceSessionState kInCall = VoiceSessionState(
  isConnected: true,
  guildId: kGuild,
  channelId: kChannel,
  activeConnectionId: 'conn-me',
);

/// Saved volumes the test edits, with nothing written to disk.
class EditableVoiceSettings extends VoiceSettings {
  @override
  VoiceSettingsState build() => const VoiceSettingsState();

  // A named action reads better in a test than a setter.
  // ignore: use_setters_to_change_properties
  void put(VoiceSettingsState next) => state = next;
}

final NotifierProvider<TestValue<Set<String>>, Set<String>>
testBlockedProvider = NotifierProvider<TestValue<Set<String>>, Set<String>>(
  () => TestValue<Set<String>>(const <String>{}),
);

/// One call of the volume applier: when, and with which gain in the table.
typedef AppliedVolumes = ({int ms, double gain, Set<String> exempt});

class ShotCallerHarness {
  ShotCallerHarness(
    this.async, {
    required FluxerDatabase database,
    VoiceSessionState session = kInCall,
    List<Override> extra = const <Override>[],
  }) : session = FakeVoiceSession(session) {
    container = ProviderContainer(
      retry: (_, _) => null,
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(database),
        voiceSessionProvider.overrideWith(() => this.session),
        voiceSettingsProvider.overrideWith(() => settings),
        blockedUserIdsProvider.overrideWith(
          (Ref ref) => ref.watch(testBlockedProvider),
        ),
        selfAudioStateProvider.overrideWith(
          (Ref ref) => ref.watch(testSelfAudioProvider),
        ),
        voiceSpeakingUserIdsProvider.overrideWith((Ref ref) {
          speakingBuilds++;
          if (speakingFails) {
            throw StateError('speaking');
          }
          return ref.watch(testSpeakingProvider);
        }),
        partyShotCallerClockProvider.overrideWithValue(() => async.elapsed),
        partyVoiceDuckApplierProvider.overrideWithValue(_apply),
        ...extra,
      ],
    );
    container.read(currentUserIdProvider.notifier).set(kMe);
    for (final String id in <String>[kMe, kLead, 'a', 'b']) {
      arrive(id);
    }
  }

  final FakeAsync async;
  final FakeVoiceSession session;
  final EditableVoiceSettings settings = EditableVoiceSettings();
  late final ProviderContainer container;

  final List<AppliedVolumes> applied = <AppliedVolumes>[];

  /// While set, an apply does not finish until this completes.
  Completer<void>? gate;
  bool applyFails = false;
  bool speakingFails = false;
  int speakingBuilds = 0;

  /// Applies that have started and not finished.
  int running = 0;
  int mostRunning = 0;

  PartyVoiceDuckTable get table => container.read(partyVoiceDuckTableProvider);

  double get gain => table.gain;

  PartyShotCallersNotifier get callers =>
      container.read(partyShotCallersProvider.notifier);

  ShotCallerMarks get marks => container.read(partyShotCallersProvider);

  Future<void> _apply() async {
    applied.add((
      ms: async.elapsed.inMilliseconds,
      gain: table.gain,
      exempt: table.exemptUserIds,
    ));
    if (applyFails) {
      throw StateError('platform');
    }
    running++;
    if (running > mostRunning) {
      mostRunning = running;
    }
    await gate?.future;
    running--;
  }

  /// Subscribes to the binding, as the shell does.
  ProviderSubscription<void> bind() {
    final ProviderSubscription<void> subscription = container.listen<void>(
      shotCallerBindingProvider,
      (_, _) {},
    );
    settle();
    return subscription;
  }

  /// Binds with the leader marked, ready to talk.
  ProviderSubscription<void> bindMarked() {
    final ProviderSubscription<void> subscription = bind();
    callers.toggle(kLead);
    settle();
    return subscription;
  }

  /// Lets providers and their listeners catch up; no time passes.
  void settle() {
    for (int i = 0; i < 4; i++) {
      async.elapse(Duration.zero);
    }
  }

  void wait(int ms) {
    async.elapse(Duration(milliseconds: ms));
    settle();
  }

  void speak(Set<String> users) {
    container.read(testSpeakingProvider.notifier).value = VoiceSpeakingUserIds(
      guildId: kGuild,
      channelId: kChannel,
      speaking: users,
    );
    settle();
  }

  /// The leader talks until everyone else is down.
  void duck() {
    speak(<String>{kLead});
    wait(200);
  }

  void setSession(VoiceSessionState next) {
    session.value = next;
    settle();
  }

  void set<T>(PartySetting<T> setting, T value) {
    container.read(partySettingProvider(setting).notifier).set(value);
    settle();
  }

  /// Puts [userId] in [channelId], or out of voice when it is null. A person
  /// in a private call has no [guildId].
  void arrive(
    String userId, {
    String? guildId = kGuild,
    String? channelId = kChannel,
  }) {
    container
        .read(voiceStatesMapProvider(kMe).notifier)
        .update(
          VoiceState(
            userId: userId,
            guildId: guildId,
            channelId: channelId,
            connectionId: 'conn-$userId',
          ),
        );
  }
}

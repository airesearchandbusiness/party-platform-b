import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override, ProviderListenable;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_type_utils.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/voice_transmit/ptt_cue_controller.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/test_account_user_id.dart';
import '../support/recording_fluxer_sfx.dart';

const int _releaseDelayMs = 250;

class _Preferences extends KeybindPreferences {
  _Preferences({required this.pushToTalk});

  final bool pushToTalk;

  @override
  KeybindPreferencesState build() => KeybindPreferencesState(
    transmitMode: pushToTalk
        ? VoiceTransmitMode.pushToTalk
        : VoiceTransmitMode.voiceActivity,
    pushToTalkReleaseDelayMs: _releaseDelayMs,
    customKeybinds: <CustomKeybindEntry>[
      CustomKeybindEntry(
        id: 'ptt',
        action: keybindActionId(KeybindAction.voicePushToTalk),
        combo: const StoredKeybindCombo(key: 'v', code: 'KeyV'),
      ),
    ],
  );
}

class _Session extends VoiceSession {
  _Session({required this.inVoice});

  final bool inVoice;

  @override
  VoiceSessionState build() => inVoice
      ? const VoiceSessionState(
          isConnected: true,
          channelId: 'voice',
          activeConnectionId: 'connection',
        )
      : const VoiceSessionState();
}

class _Rig {
  _Rig(this.container, this.sfx);

  final ProviderContainer container;
  final RecordingFluxerSfx sfx;

  VoiceTransmitHold get hold =>
      container.read(voiceTransmitHoldProvider.notifier);

  List<FluxerSfxClip> get cues => sfx.oneShots;
}

_Rig _rig({
  bool pushToTalk = true,
  bool inVoice = true,
  bool selfMute = false,
  bool selfDeaf = false,
  Map<String, bool> disabledSounds = const <String, bool>{},
  bool viaShellBindings = false,
}) {
  final RecordingFluxerSfx sfx = RecordingFluxerSfx();
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      currentUserIdProvider.overrideWithValue(kTestAccountUserId),
      keybindPreferencesProvider.overrideWith(
        () => _Preferences(pushToTalk: pushToTalk),
      ),
      inputModalityOverride(touch: false),
      voiceSessionProvider.overrideWith(() => _Session(inVoice: inVoice)),
      activeSelfVoiceStateProvider.overrideWithValue(
        inVoice
            ? VoiceState(
                userId: kTestAccountUserId,
                channelId: 'voice',
                connectionId: 'connection',
                selfMute: selfMute,
                selfDeaf: selfDeaf,
              )
            : null,
      ),
      fluxerSfxProvider.overrideWithValue(sfx),
    ],
  );
  addTearDown(container.dispose);
  // applySynced sets the state synchronously; the future has nothing left.
  unawaited(
    container
        .read(soundPreferencesProvider.notifier)
        .applySynced(SoundPreferencesState(disabledSounds: disabledSounds)),
  );
  if (viaShellBindings) {
    // As the shell does: watch every registered shell binding, nothing else.
    for (final ProviderListenable<Object?> binding in partyShellBindings) {
      container.listen<Object?>(binding, (_, _) {});
    }
  } else {
    container.listen<void>(partyPttCueControllerProvider, (_, _) {});
  }
  return _Rig(container, sfx);
}

/// Presses and releases push-to-talk, letting the release delay run out.
void _pressAndRelease(FakeAsync async, _Rig rig) {
  rig.hold.pressPushToTalk();
  async.elapse(Duration.zero);
  rig.hold.releasePushToTalk();
  async
    ..elapse(const Duration(milliseconds: _releaseDelayMs + 10))
    ..elapse(Duration.zero);
}

void main() {
  test('the controller is registered as a shell binding', () {
    expect(partyShellBindings, contains(partyPttCueControllerProvider));
  });

  test('watching the shell bindings alone cues a gate edge', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _rig(viaShellBindings: true);

      rig.hold.pressPushToTalk();
      async.elapse(Duration.zero);
      expect(rig.cues, <FluxerSfxClip>[FluxerSfxClip.pttActive]);
    });
  });

  test('one on cue per press and one off cue after release', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _rig();

      rig.hold.pressPushToTalk();
      async.elapse(Duration.zero);
      expect(rig.cues, <FluxerSfxClip>[FluxerSfxClip.pttActive]);

      rig.hold.releasePushToTalk();
      async
        ..elapse(const Duration(milliseconds: _releaseDelayMs + 10))
        ..elapse(Duration.zero);
      expect(rig.cues, <FluxerSfxClip>[
        FluxerSfxClip.pttActive,
        FluxerSfxClip.pttInactive,
      ]);

      _pressAndRelease(async, rig);
      expect(rig.cues, hasLength(4));
    });
  });

  test('a re-press within the release delay makes no second cue', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _rig();

      rig.hold.pressPushToTalk();
      async.elapse(Duration.zero);
      rig.hold.releasePushToTalk();
      async
        ..elapse(const Duration(milliseconds: _releaseDelayMs ~/ 2))
        ..elapse(Duration.zero);
      rig.hold.pressPushToTalk();
      async.elapse(Duration.zero);

      expect(rig.cues, <FluxerSfxClip>[FluxerSfxClip.pttActive]);
    });
  });

  test('no cue while muted', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _rig(selfMute: true);
      _pressAndRelease(async, rig);
      expect(rig.cues, isEmpty);
    });
  });

  test('no cue while deafened', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _rig(selfDeaf: true);
      _pressAndRelease(async, rig);
      expect(rig.cues, isEmpty);
    });
  });

  test('no cue with the push-to-talk sounds turned off', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _rig(
        disabledSounds: <String, bool>{
          kSoundTypePttActive: true,
          kSoundTypePttInactive: true,
        },
      );
      _pressAndRelease(async, rig);
      expect(rig.cues, isEmpty);
    });
  });

  test('no cue when the mute sound is off and the cues inherit it', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _rig(
        disabledSounds: <String, bool>{kSoundTypeMute: true},
      );
      _pressAndRelease(async, rig);
      expect(rig.cues, isEmpty);
    });
  });

  test('no cue outside push-to-talk', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _rig(pushToTalk: false);
      rig.hold.setVoiceActivityOpen(open: false);
      async.elapse(Duration.zero);
      rig.hold.setVoiceActivityOpen(open: true);
      async.elapse(Duration.zero);
      expect(rig.cues, isEmpty);
    });
  });

  test('no cue outside voice', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _rig(inVoice: false);
      _pressAndRelease(async, rig);
      expect(rig.cues, isEmpty);
    });
  });

  test('no cue for a hold that started in a text field', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _rig();
      rig.container
          .read(pttHoldStartedTypingProvider.notifier)
          .mark(typing: true);

      rig.hold.pressPushToTalk();
      async.elapse(Duration.zero);
      expect(
        rig.container.read(voiceMicrophoneGateOpenProvider),
        isTrue,
        reason: 'the gate still opens: the player may talk while typing',
      );
      rig.hold.releasePushToTalk();
      async
        ..elapse(const Duration(milliseconds: _releaseDelayMs + 10))
        ..elapse(Duration.zero);
      expect(rig.cues, isEmpty);

      rig.container
          .read(pttHoldStartedTypingProvider.notifier)
          .mark(typing: false);
      _pressAndRelease(async, rig);
      expect(rig.cues, <FluxerSfxClip>[
        FluxerSfxClip.pttActive,
        FluxerSfxClip.pttInactive,
      ]);
    });
  });
}

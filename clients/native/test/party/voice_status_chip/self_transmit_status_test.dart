import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_state/self_audio_state.dart';
import 'package:fluxer_app/party/voice_status_chip/self_transmit_status.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../helpers/test_l10n.dart';

SelfTransmitStatus? _resolve({
  VoiceConnectionPhase phase = VoiceConnectionPhase.connected,
  SelfAudioState audio = const SelfAudioState(),
  TransmitMode mode = TransmitMode.voiceActivity,
  bool gateOpen = false,
  bool androidMicSilenced = false,
  bool gateTracksSpeech = true,
  bool pushToMuteHeld = false,
  bool micFailed = false,
}) => resolveSelfTransmitStatus(
  phase: phase,
  audio: audio,
  mode: mode,
  gateOpen: gateOpen,
  androidMicSilenced: androidMicSilenced,
  gateTracksSpeech: gateTracksSpeech,
  pushToMuteHeld: pushToMuteHeld,
  micFailed: micFailed,
);

void main() {
  group('resolveSelfTransmitStatus', () {
    test('outside a call there is no status', () {
      expect(_resolve(phase: VoiceConnectionPhase.idle), isNull);
      expect(_resolve(phase: VoiceConnectionPhase.failed), isNull);
    });

    test('joining gives connecting, whatever else is set', () {
      expect(
        _resolve(
          phase: VoiceConnectionPhase.connecting,
          audio: const SelfAudioState(muted: true, micBlocked: true),
        ),
        SelfTransmitStatus.connecting,
      );
    });

    test('reconnecting while muted gives reconnecting, and the tooltip '
        'mentions muted', () {
      const SelfAudioState audio = SelfAudioState(muted: true);
      for (final VoiceConnectionPhase phase in <VoiceConnectionPhase>[
        VoiceConnectionPhase.resuming,
        VoiceConnectionPhase.reconnecting,
        VoiceConnectionPhase.recovering,
      ]) {
        expect(
          _resolve(phase: phase, audio: audio),
          SelfTransmitStatus.reconnecting,
          reason: '$phase',
        );
      }
      final String tooltip = selfTransmitTooltip(
        testL10n,
        const SelfTransmitView(
          status: SelfTransmitStatus.reconnecting,
          audio: audio,
        ),
      );
      expect(
        tooltip,
        contains(testL10n.partyVoiceSelfStatusReconnectingDetail),
      );
      expect(tooltip, contains(testL10n.partyVoiceSelfStatusAlsoMuted));
      expect(tooltip.toLowerCase(), contains('muted'));
    });

    test('push-to-talk with no key gives pttNoKey, above any mute', () {
      expect(
        _resolve(mode: TransmitMode.pushToTalkNoKey),
        SelfTransmitStatus.pttNoKey,
      );
      expect(
        _resolve(
          mode: TransmitMode.pushToTalkNoKey,
          audio: const SelfAudioState(muted: true, serverMuted: true),
        ),
        SelfTransmitStatus.pttNoKey,
      );
    });

    test('server mute beats self mute', () {
      expect(
        _resolve(audio: const SelfAudioState(muted: true, serverMuted: true)),
        SelfTransmitStatus.serverMuted,
      );
    });

    test('deafened beats muted', () {
      expect(
        _resolve(audio: const SelfAudioState(muted: true, deafened: true)),
        SelfTransmitStatus.deafened,
      );
      expect(
        _resolve(audio: const SelfAudioState(serverDeafened: true)),
        SelfTransmitStatus.deafened,
      );
    });

    test('muted', () {
      expect(
        _resolve(audio: const SelfAudioState(muted: true), gateOpen: true),
        SelfTransmitStatus.muted,
      );
    });

    test('holding push-to-mute reads as muted', () {
      expect(
        _resolve(pushToMuteHeld: true, gateOpen: true),
        SelfTransmitStatus.muted,
      );
    });

    test('push-to-talk follows the local gate', () {
      expect(
        _resolve(mode: TransmitMode.pushToTalk),
        SelfTransmitStatus.pttIdle,
      );
      expect(
        _resolve(mode: TransmitMode.pushToTalk, gateOpen: true),
        SelfTransmitStatus.pttTalking,
      );
    });

    test('voice activity: gate closed gives live, gate open gives talking', () {
      expect(_resolve(), SelfTransmitStatus.live);
      expect(_resolve(gateOpen: true), SelfTransmitStatus.liveTalking);
    });

    test('voice activity with automatic sensitivity never claims talking: '
        'the gate stays open there', () {
      expect(
        _resolve(gateOpen: true, gateTracksSpeech: false),
        SelfTransmitStatus.live,
      );
    });

    test('androidMicSilenced gives micBlocked, as does a failed unmute', () {
      expect(
        _resolve(androidMicSilenced: true, gateOpen: true),
        SelfTransmitStatus.micBlocked,
      );
      expect(
        _resolve(audio: const SelfAudioState(micBlocked: true, muted: true)),
        SelfTransmitStatus.micBlocked,
      );
      expect(
        _resolve(androidMicSilenced: true, mode: TransmitMode.pushToTalkNoKey),
        SelfTransmitStatus.micBlocked,
      );
    });

    test('a microphone the call could not open or publish gives micBlocked, '
        'though the audio state still says unmuted', () {
      expect(_resolve(micFailed: true), SelfTransmitStatus.micBlocked);
      expect(
        _resolve(micFailed: true, mode: TransmitMode.pushToTalk),
        SelfTransmitStatus.micBlocked,
      );
      expect(
        selfTransmitTooltip(
          testL10n,
          const SelfTransmitView(
            status: SelfTransmitStatus.micBlocked,
            androidMicSilenced: true,
            micFailed: true,
          ),
        ),
        testL10n.partyVoiceSelfStatusMicBlockedDetail,
      );
    });
  });

  group('presentation', () {
    test('every status has words; only the two talking states share them', () {
      final Map<String, SelfTransmitStatus> byLabel =
          <String, SelfTransmitStatus>{};
      for (final SelfTransmitStatus status in SelfTransmitStatus.values) {
        final String label = selfTransmitLabel(testL10n, status);
        expect(label, isNotEmpty);
        final SelfTransmitStatus? other = byLabel[label];
        if (other != null) {
          expect(
            <SelfTransmitStatus>{other, status},
            <SelfTransmitStatus>{
              SelfTransmitStatus.pttTalking,
              SelfTransmitStatus.liveTalking,
            },
          );
        }
        byLabel[label] = status;
      }
    });

    test('muted states use struck-through glyphs', () {
      expect(
        selfTransmitGlyph(SelfTransmitStatus.muted),
        PhosphorIconsFill.microphoneSlash,
      );
      expect(
        selfTransmitGlyph(SelfTransmitStatus.deafened),
        PhosphorIconsFill.speakerSlash,
      );
      expect(
        selfTransmitGlyph(SelfTransmitStatus.serverMuted),
        PhosphorIconsFill.microphoneSlash,
      );
      expect(
        selfTransmitGlyph(SelfTransmitStatus.pttIdle),
        PhosphorIconsRegular.microphone,
      );
    });

    test('the screen reader hears the steady state, not every word', () {
      expect(
        selfTransmitSemanticsLabel(testL10n, SelfTransmitStatus.liveTalking),
        selfTransmitSemanticsLabel(testL10n, SelfTransmitStatus.live),
      );
      expect(
        selfTransmitSemanticsLabel(testL10n, SelfTransmitStatus.pttTalking),
        selfTransmitSemanticsLabel(testL10n, SelfTransmitStatus.pttIdle),
      );
      expect(
        selfTransmitSemanticsLabel(testL10n, SelfTransmitStatus.muted),
        testL10n.partyVoiceSelfStatusSemantics(
          testL10n.partyVoiceSelfStatusMuted,
        ),
      );
    });

    test('the tooltip names the push-to-talk key', () {
      expect(
        selfTransmitTooltip(
          testL10n,
          const SelfTransmitView(status: SelfTransmitStatus.pttIdle),
          pttKeyLabel: 'Ctrl+T',
        ),
        testL10n.partyVoiceSelfStatusPushToTalkDetail('Ctrl+T'),
      );
      expect(
        selfTransmitTooltip(
          testL10n,
          const SelfTransmitView(status: SelfTransmitStatus.pttIdle),
        ),
        testL10n.partyVoiceSelfStatusPushToTalkDetailNoKeyName,
      );
    });

    test('the tooltip says when the choice is not synced or pending', () {
      expect(
        selfTransmitTooltip(
          testL10n,
          const SelfTransmitView(
            status: SelfTransmitStatus.muted,
            audio: SelfAudioState(muted: true, unsynced: true),
          ),
        ),
        contains(testL10n.partyVoiceSelfStateNotSynced),
      );
      expect(
        selfTransmitTooltip(
          testL10n,
          const SelfTransmitView(
            status: SelfTransmitStatus.live,
            audio: SelfAudioState(pending: true),
          ),
        ),
        contains(testL10n.partyVoiceSelfStatusPending),
      );
    });

    test('a deafened tooltip does not also say muted', () {
      final String tooltip = selfTransmitTooltip(
        testL10n,
        const SelfTransmitView(
          status: SelfTransmitStatus.deafened,
          audio: SelfAudioState(muted: true, deafened: true),
        ),
      );
      expect(tooltip, testL10n.partyVoiceSelfStatusDeafenedDetail);
    });

    test('the Android tooltip says another app has the microphone', () {
      expect(
        selfTransmitTooltip(
          testL10n,
          const SelfTransmitView(
            status: SelfTransmitStatus.micBlocked,
            androidMicSilenced: true,
          ),
        ),
        testL10n.partyAudioDeviceMicSilenced,
      );
    });

    test('the screen reader hint carries the tooltip details, steady', () {
      const SelfAudioState audio = SelfAudioState(muted: true, unsynced: true);
      final String hint = selfTransmitSemanticsHint(
        testL10n,
        const SelfTransmitView(
          status: SelfTransmitStatus.reconnecting,
          audio: audio,
        ),
      );
      expect(hint, contains(testL10n.partyVoiceSelfStatusAlsoMuted));
      expect(hint, contains(testL10n.partyVoiceSelfStateNotSynced));
      expect(
        selfTransmitSemanticsHint(
          testL10n,
          const SelfTransmitView(status: SelfTransmitStatus.liveTalking),
        ),
        selfTransmitSemanticsHint(
          testL10n,
          const SelfTransmitView(status: SelfTransmitStatus.live),
        ),
      );
      expect(
        selfTransmitSemanticsHint(
          testL10n,
          const SelfTransmitView(status: SelfTransmitStatus.serverMuted),
        ),
        contains(testL10n.partyVoiceSelfStatusServerMutedDetail),
      );
    });
  });
}

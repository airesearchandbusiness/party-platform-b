import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/party/voice_badges/voice_participant_badges.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;

import '../../helpers/test_l10n.dart';

typedef B = VoiceParticipantBadge;

void main() {
  group('resolveVoiceParticipantBadges, every combination', () {
    for (int bits = 0; bits < 64; bits++) {
      final VoiceBadgeInput input = VoiceBadgeInput(
        selfMute: bits & 1 != 0,
        selfDeaf: bits & 2 != 0,
        serverMute: bits & 4 != 0,
        serverDeaf: bits & 8 != 0,
        video: bits & 16 != 0,
        streaming: bits & 32 != 0,
      );
      test('input $bits', () {
        final List<B> badges = resolveVoiceParticipantBadges(input);
        expect(
          badges.contains(B.serverMuted) && badges.contains(B.selfMuted),
          isFalse,
        );
        expect(
          badges.contains(B.serverDeafened) && badges.contains(B.selfDeafened),
          isFalse,
        );
        final B? mic = input.serverMute
            ? B.serverMuted
            : (input.selfMute ? B.selfMuted : null);
        final B? deaf = input.serverDeaf
            ? B.serverDeafened
            : (input.selfDeaf ? B.selfDeafened : null);
        expect(badges, <B>[
          ?mic,
          ?deaf,
          if (input.video) B.video,
          if (input.streaming) B.streaming,
        ]);
        // Enum order is the display order.
        final List<B> sorted = List<B>.of(badges)
          ..sort((B a, B b) => a.index.compareTo(b.index));
        expect(badges, sorted);
        expect(resolveVoiceParticipantBadges(input, includeMedia: false), <B>[
          ?mic,
          ?deaf,
        ]);
      });
    }
  });

  group('named rows', () {
    test('suppress alone is a server mute', () {
      expect(
        resolveVoiceParticipantBadges(
          VoiceBadgeInput.fromVoiceState(
            const VoiceState(userId: 'u', suppress: true),
          ),
        ),
        <B>[B.serverMuted],
      );
    });

    test('server mute wins over self mute', () {
      expect(
        resolveVoiceParticipantBadges(
          VoiceBadgeInput.fromVoiceState(
            const VoiceState(userId: 'u', mute: true, selfMute: true),
          ),
        ),
        <B>[B.serverMuted],
      );
    });

    test('server deafen wins over self deafen; mute stays shown', () {
      expect(
        resolveVoiceParticipantBadges(
          VoiceBadgeInput.fromVoiceState(
            const VoiceState(
              userId: 'u',
              deaf: true,
              selfDeaf: true,
              selfMute: true,
            ),
          ),
        ),
        <B>[B.selfMuted, B.serverDeafened],
      );
    });

    test('self deafen alone', () {
      expect(
        resolveVoiceParticipantBadges(const VoiceBadgeInput(selfDeaf: true)),
        <B>[B.selfDeafened],
      );
    });

    test('includeMedia false drops camera and streaming', () {
      const VoiceBadgeInput all = VoiceBadgeInput(
        selfMute: true,
        video: true,
        streaming: true,
      );
      expect(resolveVoiceParticipantBadges(all), <B>[
        B.selfMuted,
        B.video,
        B.streaming,
      ]);
      expect(resolveVoiceParticipantBadges(all, includeMedia: false), <B>[
        B.selfMuted,
      ]);
    });

    test('nothing set, no badges', () {
      expect(resolveVoiceParticipantBadges(const VoiceBadgeInput()), isEmpty);
    });
  });

  group('input mapping', () {
    test('fromVoiceState', () {
      expect(
        VoiceBadgeInput.fromVoiceState(
          const VoiceState(
            userId: 'u',
            selfMute: true,
            selfDeaf: true,
            mute: true,
            deaf: true,
            selfVideo: true,
            selfStream: true,
          ),
        ),
        const VoiceBadgeInput(
          selfMute: true,
          selfDeaf: true,
          serverMute: true,
          serverDeaf: true,
          video: true,
          streaming: true,
        ),
      );
      expect(
        VoiceBadgeInput.fromVoiceState(const VoiceState(userId: 'u')),
        const VoiceBadgeInput(),
      );
    });

    test('fromSidebarFlags', () {
      expect(
        VoiceBadgeInput.fromSidebarFlags(
          const VoiceSidebarVoiceFlags(
            selfMute: true,
            selfDeaf: false,
            selfVideo: true,
            selfStream: false,
            guildMute: false,
            guildDeaf: true,
          ),
        ),
        const VoiceBadgeInput(selfMute: true, serverDeaf: true, video: true),
      );
      expect(
        VoiceBadgeInput.fromSidebarFlags(
          const VoiceSidebarVoiceFlags(
            selfMute: false,
            selfDeaf: true,
            selfVideo: false,
            selfStream: true,
            guildMute: true,
            guildDeaf: false,
          ),
        ),
        const VoiceBadgeInput(
          selfDeaf: true,
          serverMute: true,
          streaming: true,
        ),
      );
    });
  });

  group('glyphs and labels', () {
    test('glyphs reuse the existing icons; streaming keeps the Live badge', () {
      expect(
        voiceParticipantBadgeGlyph(B.serverMuted),
        PhosphorIconsFill.microphoneSlash,
      );
      expect(
        voiceParticipantBadgeGlyph(B.selfMuted),
        PhosphorIconsFill.microphoneSlash,
      );
      expect(
        voiceParticipantBadgeGlyph(B.serverDeafened),
        PhosphorIconsFill.speakerSlash,
      );
      expect(
        voiceParticipantBadgeGlyph(B.selfDeafened),
        PhosphorIconsFill.speakerSlash,
      );
      expect(
        voiceParticipantBadgeGlyph(B.video),
        PhosphorIconsFill.videoCamera,
      );
      expect(voiceParticipantBadgeGlyph(B.streaming), isNull);
    });

    test('only the server badges are server imposed', () {
      expect(
        <B>[
          for (final B b in B.values)
            if (voiceParticipantBadgeIsServerImposed(b)) b,
        ],
        <B>[B.serverMuted, B.serverDeafened],
      );
    });

    test('labels', () {
      expect(
        <String>[
          for (final B b in B.values) voiceParticipantBadgeLabel(testL10n, b),
        ],
        <String>[
          'Muted by server',
          testL10n.voiceParticipantTooltipMuted,
          'Deafened by server',
          testL10n.voiceParticipantTooltipDeafened,
          'Camera on',
          'Streaming',
        ],
      );
    });

    test('state label: name, speaking, then badges in order', () {
      expect(
        voiceParticipantStateLabel(
          l10n: testL10n,
          display: 'Alex',
          badges: const <B>[B.serverMuted, B.selfDeafened, B.video],
          speaking: true,
        ),
        'Alex, Speaking, Muted by server, Deafened, Camera on',
      );
      expect(
        voiceParticipantStateLabel(
          l10n: testL10n,
          display: 'Alex',
          badges: const <B>[B.streaming],
          speaking: false,
        ),
        'Alex, Streaming',
      );
      expect(
        voiceParticipantStateLabel(
          l10n: testL10n,
          display: 'Alex',
          badges: const <B>[],
          speaking: false,
        ),
        'Alex',
      );
    });
  });
}

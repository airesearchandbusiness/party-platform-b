import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/video_quality_caps.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_target.dart';
import 'package:fluxer_app/party/share_presets/light_share.dart';
import 'package:livekit_client/livekit_client.dart';

VideoQualityCaps _caps(int height, int frameRate) => VideoQualityCaps(
  screenShareMaxHeight: height,
  screenShareMaxFrameRate: frameRate,
  cameraMaxHeight: 720,
);

ScreenShareTarget _target(
  StreamingMode mode, {
  VideoQualityCaps caps = VideoQualityCaps.full,
  ScreenShareBitrateBudget bitrate = ScreenShareBitrateBudget.automatic,
  VideoDimensions? source,
}) => resolveScreenShareTarget(
  settings: VoiceSettingsState(
    streamingMode: mode,
    screenshareResolution: ScreenshareResolution.high,
    videoFrameRate: 60,
  ),
  caps: caps,
  bitrate: bitrate,
  source: source,
);

String _summary(ScreenShareTarget target) =>
    '${target.width}x${target.height}@${target.frameRate} '
    '${target.maxBitrate} ${target.degradationPreference.name}';

const ScreenShareBitrateBudget _chosen15 = ScreenShareBitrateBudget(
  ceilingBps: 50000000,
  chosenBps: 15000000,
);

void main() {
  group('ladder', () {
    const ScreenShareQuality r720p30 = (
      resolution: ScreenshareResolution.medium,
      frameRate: 30,
    );
    const ScreenShareQuality r480p30 = (
      resolution: ScreenshareResolution.low480p,
      frameRate: 30,
    );
    const ScreenShareQuality r480p15 = (
      resolution: ScreenshareResolution.low480p,
      frameRate: 15,
    );
    final Map<String, (VideoQualityCaps, ScreenShareQuality)> table =
        <String, (VideoQualityCaps, ScreenShareQuality)>{
          'full': (VideoQualityCaps.full, r720p30),
          '1080p30': (_caps(1080, 30), r720p30),
          '720p60': (_caps(720, 60), r720p30),
          'phone': (VideoQualityCaps.phone, r720p30),
          'server default 720p30': (VideoQualityCaps.base, r480p30),
          '480p30': (_caps(480, 30), r480p15),
          '720p15': (_caps(720, 15), r480p15),
          '480p15': (_caps(480, 15), r480p15),
          '240p10': (_caps(240, 10), r480p15),
        };
    for (final MapEntry<String, (VideoQualityCaps, ScreenShareQuality)> entry
        in table.entries) {
      test('under ${entry.key}', () {
        final (VideoQualityCaps caps, ScreenShareQuality expected) =
            entry.value;
        expect(
          resolveScreenShareQuality(
            mode: StreamingMode.light,
            storedResolution: ScreenshareResolution.source,
            storedFrameRate: 120,
            caps: caps,
          ),
          expected,
        );
      });
    }
  });

  group('bitrate', () {
    int rate(ScreenShareBitrateBudget budget) =>
        _target(StreamingMode.light, bitrate: budget).maxBitrate;

    test('is the automatic rate, whatever the ceiling or a higher choice', () {
      expect(rate(ScreenShareBitrateBudget.automatic), 3000000);
      expect(
        rate(const ScreenShareBitrateBudget(ceilingBps: 50000000)),
        3000000,
      );
      expect(
        rate(
          const ScreenShareBitrateBudget(
            ceilingBps: 50000000,
            chosenBps: 50000000,
          ),
        ),
        3000000,
      );
    });

    test('respects a lower choice and a lower ceiling', () {
      expect(
        rate(
          const ScreenShareBitrateBudget(
            ceilingBps: 9000000,
            chosenBps: 1000000,
          ),
        ),
        1000000,
      );
      expect(
        rate(const ScreenShareBitrateBudget(ceilingBps: 2500000)),
        2500000,
      );
    });

    test('is 2 Mbps at 480p30', () {
      expect(
        _target(
          StreamingMode.light,
          caps: VideoQualityCaps.base,
          bitrate: _chosen15,
        ).maxBitrate,
        2000000,
      );
    });

    test('the budget keeps no chosen rate', () {
      expect(
        lightShareBitrateBudget(_chosen15),
        ScreenShareBitrateBudget.automatic,
      );
    });
  });

  group('target', () {
    test('Light keeps motion, not sharpness, and never upscales', () {
      expect(
        _summary(_target(StreamingMode.light)),
        '1280x720@30 3000000 maintainFramerate',
      );
      expect(
        _summary(
          _target(
            StreamingMode.light,
            source: const VideoDimensions(3440, 1440),
          ),
        ),
        '1482x620@30 3000000 maintainFramerate',
      );
      expect(
        _summary(
          _target(StreamingMode.light, source: const VideoDimensions(640, 360)),
        ),
        '640x360@30 2000000 maintainFramerate',
      );
      expect(_target(StreamingMode.light).tierLimited, isFalse);
    });

    // Recorded before the Light choice was added.
    final Map<
      (StreamingMode, VideoQualityCaps, ScreenShareBitrateBudget),
      String
    >
    recorded =
        <(StreamingMode, VideoQualityCaps, ScreenShareBitrateBudget), String>{
          (
            StreamingMode.gaming,
            VideoQualityCaps.full,
            ScreenShareBitrateBudget.automatic,
          ): '2560x1440@60 6000000 maintainFramerate',
          (StreamingMode.gaming, VideoQualityCaps.full, _chosen15):
              '2560x1440@60 15000000 maintainFramerate',
          (
            StreamingMode.gaming,
            VideoQualityCaps.base,
            ScreenShareBitrateBudget.automatic,
          ): '1280x720@30 3000000 maintainFramerate',
          (
            StreamingMode.screenshare,
            VideoQualityCaps.full,
            ScreenShareBitrateBudget.automatic,
          ): '1920x1080@30 4500000 maintainResolution',
          (StreamingMode.screenshare, VideoQualityCaps.full, _chosen15):
              '1920x1080@30 15000000 maintainResolution',
          (
            StreamingMode.screenshare,
            VideoQualityCaps.base,
            ScreenShareBitrateBudget.automatic,
          ): '1280x720@30 3000000 maintainResolution',
          (
            StreamingMode.custom,
            VideoQualityCaps.full,
            ScreenShareBitrateBudget.automatic,
          ): '1920x1080@60 6000000 maintainFramerate',
          (StreamingMode.custom, VideoQualityCaps.full, _chosen15):
              '1920x1080@60 15000000 maintainFramerate',
          (
            StreamingMode.custom,
            VideoQualityCaps.base,
            ScreenShareBitrateBudget.automatic,
          ): '1280x720@30 3000000 maintainFramerate',
        };
    test('the other choices send what they sent before', () {
      for (final MapEntry<
            (StreamingMode, VideoQualityCaps, ScreenShareBitrateBudget),
            String
          >
          entry
          in recorded.entries) {
        final (
          StreamingMode mode,
          VideoQualityCaps caps,
          ScreenShareBitrateBudget bitrate,
        ) = entry.key;
        expect(
          _summary(_target(mode, caps: caps, bitrate: bitrate)),
          entry.value,
          reason: '$mode',
        );
      }
      expect(
        _summary(
          _target(
            StreamingMode.gaming,
            source: const VideoDimensions(3440, 1440),
          ),
        ),
        '2966x1242@60 6000000 maintainFramerate',
      );
    });
  });

  test('picking a value while on Light keeps its other value', () {
    const VoiceSettingsState light = VoiceSettingsState(
      streamingMode: StreamingMode.light,
      screenshareResolution: ScreenshareResolution.ultra,
      videoFrameRate: 60,
    );
    expect(
      resolveScreenShareQualityPick(
        settings: light,
        caps: VideoQualityCaps.full,
        resolution: ScreenshareResolution.high,
      ),
      (resolution: ScreenshareResolution.high, frameRate: 30),
    );
    expect(
      resolveScreenShareQualityPick(
        settings: light,
        caps: VideoQualityCaps.full,
        frameRate: 60,
      ),
      (resolution: ScreenshareResolution.medium, frameRate: 60),
    );
  });

  group('saved settings', () {
    const VoiceSettingsState saved = VoiceSettingsState(
      streamingMode: StreamingMode.custom,
      screenshareResolution: ScreenshareResolution.ultra,
      videoFrameRate: 60,
    );

    test('Light survives a restart', () {
      expect(
        VoiceSettingsState.fromJson(
          saved.copyWith(streamingMode: StreamingMode.light).toJson(),
        ).streamingMode,
        StreamingMode.light,
      );
    });

    test('Custom numbers survive the other choices', () {
      VoiceSettingsState settings = saved;
      for (final StreamingMode mode in <StreamingMode>[
        StreamingMode.gaming,
        StreamingMode.screenshare,
        StreamingMode.light,
        StreamingMode.custom,
      ]) {
        settings = VoiceSettingsState.fromJson(
          settings.copyWith(streamingMode: mode).toJson(),
        );
      }
      expect(settings.streamingMode, StreamingMode.custom);
      expect(settings.screenshareResolution, ScreenshareResolution.ultra);
      expect(settings.videoFrameRate, 60);
    });

    test('a build that does not know the name uses Custom', () {
      final VoiceSettingsState settings = VoiceSettingsState.fromJson(
        saved.toJson()..['streamingMode'] = 'a-later-choice',
      );
      expect(settings.streamingMode, StreamingMode.custom);
      expect(settings.screenshareResolution, ScreenshareResolution.ultra);
      expect(settings.videoFrameRate, 60);
    });
  });
}

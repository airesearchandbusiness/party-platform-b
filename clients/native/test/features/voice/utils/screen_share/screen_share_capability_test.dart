import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_capability.dart';

void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  for (final (TargetPlatform platform, bool reusable)
      in <(TargetPlatform, bool)>[
        (TargetPlatform.iOS, false),
        (TargetPlatform.windows, true),
        (TargetPlatform.macOS, true),
        (TargetPlatform.linux, true),
      ]) {
    test('on ${platform.name} a share can${reusable ? '' : 'not'} start again '
        'without asking the player', () async {
      debugDefaultTargetPlatformOverride = platform;
      expect(await isScreenCaptureConsentReusable(), reusable);
    });
  }
}

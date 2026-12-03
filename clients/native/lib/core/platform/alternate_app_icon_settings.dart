import 'package:flutter/foundation.dart';

/// Whether the App Icon settings page is offered.
///
/// Party has one launcher icon. Upstream's Android alternatives are Fluxer
/// artwork, so Party does not offer them: every Android launcher alias shows
/// Party's icon instead (AndroidManifest.xml), which also covers users who
/// picked an alternative in an earlier build.
bool get isAlternateAppIconSettingsAvailable {
  return switch (defaultTargetPlatform) {
    TargetPlatform.iOS => true,
    _ => false,
  };
}

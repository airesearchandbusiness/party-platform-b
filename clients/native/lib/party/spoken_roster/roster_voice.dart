import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/party/spoken_roster/speak_roster_voice.dart';
import 'package:fluxer_app/party/spoken_roster/windows_roster_voice.dart';

/// How an attempt to say something ended.
enum RosterVoiceOutcome {
  /// Said to the end.
  finished,

  /// Cut off by `stop` or by something newer.
  stopped,

  /// This device has no voice to say it with.
  unavailable,

  /// It should have worked and did not.
  failed,
}

/// The computer voice that announces joins and leaves. It is separate from
/// message reading, which has no volume and does not exist on Windows.
///
/// No method ever throws. A newer [say] ends the older one, whose future
/// then completes with [RosterVoiceOutcome.stopped].
abstract interface class RosterVoice {
  /// Says [text] at [rate] (1 is normal speed) and [volume] (0 to 1), in
  /// [language] (BCP 47) where the voice can choose one. Completes when it
  /// has ended, however it ended.
  Future<RosterVoiceOutcome> say(
    String text, {
    required double rate,
    required double volume,
    String? language,
  });

  /// Falls silent at once. Does nothing when nothing is being said.
  Future<void> stop();

  /// Falls silent for good and lets go of the speech engine.
  Future<void> dispose();
}

/// Whether this device can announce joins and leaves. Not on the web, on
/// Linux (no speech engine) or on iOS (speaking there would take the audio
/// session from the call).
bool spokenRosterSupported() =>
    !kIsWeb &&
    switch (defaultTargetPlatform) {
      TargetPlatform.windows ||
      TargetPlatform.macOS ||
      TargetPlatform.android => true,
      TargetPlatform.iOS ||
      TargetPlatform.linux ||
      TargetPlatform.fuchsia => false,
    };

/// The voice of this device, or null where there is none. Creating it starts
/// no engine: that happens when something is first said. Overridden in tests.
final Provider<RosterVoice?> rosterVoiceProvider = Provider<RosterVoice?>((
  Ref ref,
) {
  if (!spokenRosterSupported()) {
    return null;
  }
  final RosterVoice voice = defaultTargetPlatform == TargetPlatform.windows
      ? WindowsRosterVoice()
      : SpeakRosterVoice();
  ref.onDispose(() => unawaited(voice.dispose()));
  return voice;
}, name: 'rosterVoice');

/// Whether the sample in the settings is being said. Announcements wait for
/// it, as they do for a message being read.
class RosterSampleActive extends Notifier<bool> {
  @override
  bool build() => false;

  /// Safe to call after the provider is gone.
  void set({required bool active}) {
    if (ref.mounted) {
      state = active;
    }
  }
}

final NotifierProvider<RosterSampleActive, bool> rosterSampleActiveProvider =
    NotifierProvider<RosterSampleActive, bool>(
      RosterSampleActive.new,
      name: 'rosterSampleActive',
    );

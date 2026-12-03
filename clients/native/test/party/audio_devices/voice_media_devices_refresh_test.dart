import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/providers/voice_media_devices_provider.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_binding.dart';
import 'package:livekit_client/livekit_client.dart';

/// The real provider (its build subscribes to device changes) with a
/// refresh that only counts.
class _CountingDevices extends VoiceMediaDevices {
  int refreshes = 0;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void seed(VoiceMediaDevicesState next) => state = next;

  @override
  Future<void> refresh() async => refreshes++;
}

const VoiceMediaDevicesState _loaded = VoiceMediaDevicesState(
  audioInputs: <VoiceMediaDeviceOption>[
    VoiceMediaDeviceOption(deviceId: 'usb-mic', label: 'USB Mic'),
  ],
);

void main() {
  late StreamController<List<MediaDevice>> changes;
  late ProviderContainer c;

  setUp(() {
    changes = StreamController<List<MediaDevice>>.broadcast();
    c = ProviderContainer(
      overrides: <Override>[
        audioDeviceChangeStreamProvider.overrideWithValue(changes.stream),
        voiceMediaDevicesProvider.overrideWith(_CountingDevices.new),
      ],
    );
    addTearDown(() async {
      c.dispose();
      await changes.close();
    });
  });

  _CountingDevices devices() =>
      c.read(voiceMediaDevicesProvider.notifier) as _CountingDevices;

  test('reads the list again once a burst of device changes settles', () {
    fakeAsync((FakeAsync async) {
      devices().seed(_loaded);
      changes
        ..add(const <MediaDevice>[])
        ..add(const <MediaDevice>[]);
      async.elapse(const Duration(milliseconds: 300));
      changes.add(const <MediaDevice>[]);
      async.elapse(const Duration(milliseconds: 400));
      expect(devices().refreshes, 0, reason: 'still within the debounce');

      async.elapse(kAudioDeviceListRefreshDebounce);
      expect(devices().refreshes, 1);
    });
  });

  test('a list nobody has asked for is not read in the background', () {
    fakeAsync((FakeAsync async) {
      devices();
      changes.add(const <MediaDevice>[]);
      async.elapse(const Duration(seconds: 1));
      expect(devices().refreshes, 0);
    });
  });

  test('phones have no device-change stream for the pickers', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final ProviderContainer phone = ProviderContainer();
    addTearDown(phone.dispose);
    expect(phone.read(audioDeviceChangeStreamProvider), isNull);
  });
}

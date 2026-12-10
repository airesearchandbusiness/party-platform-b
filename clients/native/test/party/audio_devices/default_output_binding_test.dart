import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_binding.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_notices.dart';
import 'package:fluxer_app/party/audio_devices/default_output_binding.dart';
import 'package:fluxer_app/party/audio_devices/windows_default_output_source.dart';
import 'package:livekit_client/livekit_client.dart' show MediaDevice;
import 'package:talker/talker.dart' show TalkerData;

import 'support/audio_device_test_support.dart';

const String _speakers = '{0.0.0.00000000}.{speakers}';
const String _headset = '{0.0.0.00000000}.{headset}';

MediaDevice _output(String id) => MediaDevice(id, id, 'audiooutput', null);

/// The Windows side: the default id it answers, and its change events.
class _FakeSource implements SystemDefaultOutputSource {
  String? id = _speakers;

  /// When set, the next id read waits for it.
  Completer<String?>? pending;
  int reads = 0;
  final StreamController<void> controller = StreamController<void>.broadcast();

  @override
  Future<String?> currentDefaultOutputId() {
    reads++;
    final Completer<String?>? wait = pending;
    if (wait != null) {
      pending = null;
      return wait.future;
    }
    return Future<String?>.value(id);
  }

  @override
  Stream<void> get changes => controller.stream;

  void change() => controller.add(null);
}

/// The audio engine's output list.
class _FakeEnumerator {
  List<String> outputs = <String>[_speakers, _headset];
  bool fail = false;
  int calls = 0;

  /// Lists given in turn before [outputs] (one per call).
  final List<List<String>> queued = <List<String>>[];

  Future<List<MediaDevice>?> call() async {
    calls++;
    if (fail) {
      throw StateError('enumerate failed');
    }
    final List<String> ids = queued.isNotEmpty ? queued.removeAt(0) : outputs;
    return <MediaDevice>[
      const MediaDevice('mic', 'Mic', 'audioinput', null),
      for (final String id in ids) _output(id),
    ];
  }
}

/// Records the playout selections; can be made to fail.
class _Selector {
  final List<String> selected = <String>[];
  bool fail = false;

  /// When set, each selection waits for it.
  Completer<void>? gate;

  Future<void> call(String deviceId) async {
    final Completer<void>? wait = gate;
    if (wait != null) {
      await wait.future;
    }
    if (fail) {
      throw StateError('select failed');
    }
    selected.add(deviceId);
  }
}

class _Settings extends VoiceSettings {
  _Settings(this.initial);

  final String initial;

  @override
  VoiceSettingsState build() => VoiceSettingsState(outputDeviceId: initial);

  /// A pick in the UI (the test's own write).
  void pick(String id) => state = state.copyWith(outputDeviceId: id);
}

class _Rig {
  _Rig({String output = kDefaultVoiceDeviceId, bool withSource = true}) {
    container = ProviderContainer(
      overrides: <Override>[
        systemDefaultOutputSourceProvider.overrideWithValue(
          withSource ? source : null,
        ),
        audioDeviceEnumeratorProvider.overrideWithValue(enumerator.call),
        audioOutputSelectorProvider.overrideWithValue(selector.call),
        voiceSettingsProvider.overrideWith(() => _Settings(output)),
        audioDevicesInVoiceProvider.overrideWith(
          (Ref ref) => ref.watch(inVoiceHolderProvider),
        ),
      ],
    );
    container
      ..listen<void>(defaultOutputBindingProvider, (void _, void _) {})
      ..listen<VoiceSettingsState>(voiceSettingsProvider, (
        VoiceSettingsState? _,
        VoiceSettingsState _,
      ) {
        settingsChanges++;
      });
  }

  late final ProviderContainer container;
  final _FakeSource source = _FakeSource();
  final _FakeEnumerator enumerator = _FakeEnumerator();
  final _Selector selector = _Selector();
  int settingsChanges = 0;

  void setInVoice({required bool inVoice}) =>
      container.read(inVoiceHolderProvider.notifier).set(inVoice: inVoice);

  void pick(String id) {
    (container.read(voiceSettingsProvider.notifier) as _Settings).pick(id);
    settingsChanges--;
  }

  DefaultOutputApplier get applier =>
      container.read(defaultOutputApplierProvider);

  Future<void> Function() get hook =>
      container.read(defaultAudioOutputHookProvider);
}

/// Past the change debounce, one list retry and the selection.
const Duration _settle = Duration(seconds: 2);

Iterable<String> _infoLogs() => talker.history
    .where((TalkerData d) => (d.message ?? '').contains('[Party][Audio]'))
    .map((TalkerData d) => d.message ?? '');

void main() {
  setUp(talker.cleanHistory);

  test('three changes within 300 ms give one selection of the default', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig();
      rig.source.id = _headset;

      rig.source.change();
      async.elapse(const Duration(milliseconds: 100));
      rig.source.change();
      async.elapse(const Duration(milliseconds: 100));
      rig.source.change();
      async.elapse(const Duration(milliseconds: 299));
      expect(rig.selector.selected, isEmpty);
      async.elapse(_settle);

      expect(rig.selector.selected, <String>[_headset]);
      expect(rig.applier.lastAppliedId, _headset);
      rig.container.dispose();
    });
  });

  test('the same default again is not selected again', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig();
      rig.source.id = _headset;
      rig.source.change();
      async.elapse(_settle);
      rig.source.change();
      async.elapse(_settle);

      expect(rig.selector.selected, <String>[_headset]);
      rig.container.dispose();
    });
  });

  test('a device picked by name is never moved', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig(output: _speakers);
      rig.source.id = _headset;
      rig.source.change();
      async.elapse(_settle);

      expect(rig.selector.selected, isEmpty);
      expect(rig.source.reads, 0);
      rig.container.dispose();
    });
  });

  test('outside a call nothing is selected', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig()..setInVoice(inVoice: false);
      rig.source.id = _headset;
      rig.source.change();
      async.elapse(_settle);

      expect(rig.selector.selected, isEmpty);
      rig.container.dispose();
    });
  });

  test('no Windows default: nothing selected, an info line logged', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig();
      rig.source.id = null;
      rig.source.change();
      async.elapse(_settle);

      expect(rig.selector.selected, isEmpty);
      expect(
        _infoLogs(),
        contains(contains('Default output left as it is (noSystemDefault)')),
      );
      rig.container.dispose();
    });
  });

  test('a default listed only after 500 ms is selected once', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig();
      rig.source.id = _headset;
      rig.enumerator.queued.add(<String>[_speakers]);
      rig.source.change();
      async
        ..elapse(const Duration(milliseconds: 300))
        ..flushMicrotasks();
      expect(rig.enumerator.calls, 1);
      expect(rig.selector.selected, isEmpty);
      async.elapse(const Duration(milliseconds: 500));

      expect(rig.enumerator.calls, 2);
      expect(rig.selector.selected, <String>[_headset]);
      rig.container.dispose();
    });
  });

  test('a default never listed: no selection and one retry only', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig();
      rig.source.id = _headset;
      rig.enumerator.outputs = <String>[_speakers];
      rig.source.change();
      async.elapse(const Duration(seconds: 10));

      expect(rig.selector.selected, isEmpty);
      expect(rig.enumerator.calls, 2);
      expect(
        _infoLogs(),
        contains(contains('Default output left as it is (notListed)')),
      );
      rig.container.dispose();
    });
  });

  test('a failing device list does not crash', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig();
      rig.source.id = _headset;
      rig.enumerator.fail = true;
      rig.source.change();
      async.elapse(_settle);

      expect(rig.selector.selected, isEmpty);
      expect(async.pendingTimers, isEmpty);
      rig.container.dispose();
    });
  });

  test('a failing selection does not crash, and the next change retries', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig();
      rig.source.id = _headset;
      rig.selector.fail = true;
      rig.source.change();
      async.elapse(_settle);
      expect(rig.selector.selected, isEmpty);
      expect(rig.applier.lastAppliedId, isNull);

      rig.selector.fail = false;
      rig.source.change();
      async.elapse(_settle);

      expect(rig.selector.selected, <String>[_headset]);
      rig.container.dispose();
    });
  });

  test('a device picked by name while the id is read wins', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig();
      final Completer<String?> read = Completer<String?>();
      rig.source.pending = read;
      rig.source.change();
      async.elapse(const Duration(milliseconds: 300));
      expect(rig.source.reads, 1);

      rig.pick(_speakers);
      read.complete(_headset);
      async.elapse(_settle);

      expect(rig.selector.selected, isEmpty);
      rig.container.dispose();
    });
  });

  test('a second apply while one runs gives exactly one more run', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig();
      rig.source.id = _headset;
      final Completer<void> gate = Completer<void>();
      rig.selector.gate = gate;

      unawaited(rig.applier.apply(force: true, retryWhenUnlisted: true));
      async.flushMicrotasks();
      expect(rig.source.reads, 1);
      unawaited(rig.applier.apply(force: true, retryWhenUnlisted: true));
      unawaited(rig.applier.apply(force: true, retryWhenUnlisted: true));
      async.flushMicrotasks();
      expect(rig.source.reads, 1);

      rig.selector.gate = null;
      gate.complete();
      async.elapse(_settle);

      expect(rig.source.reads, 2);
      expect(rig.selector.selected, <String>[_headset, _headset]);
      rig.container.dispose();
    });
  });

  test('the hook selects even the device it selected before', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig();
      rig.source.id = _headset;
      bool done = false;
      unawaited(rig.hook().then((_) => done = true));
      async.elapse(_settle);
      expect(done, isTrue);
      unawaited(rig.hook());
      async.elapse(_settle);

      expect(rig.selector.selected, <String>[_headset, _headset]);
      rig.container.dispose();
    });
  });

  test(
    'the hook never waits for the list retry when the default is absent',
    () {
      fakeAsync((FakeAsync async) {
        final _Rig rig = _Rig();
        rig.source.id = _headset;
        rig.enumerator.outputs = <String>[_speakers];
        bool done = false;
        unawaited(rig.hook().then((_) => done = true));
        async.flushMicrotasks();

        expect(done, isTrue);
        expect(rig.enumerator.calls, 1);
        expect(async.pendingTimers, isEmpty);
        expect(rig.selector.selected, isEmpty);
        expect(
          _infoLogs(),
          contains(contains('Default output left as it is (notListed)')),
        );
        rig.container.dispose();
      });
    },
  );

  test('the hook cuts a running list-retry wait short', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig();
      rig.source.id = _headset;
      rig.enumerator.outputs = <String>[_speakers];
      rig.source.change();
      async
        ..elapse(const Duration(milliseconds: 300))
        ..flushMicrotasks();
      // The follow binding is now waiting 500 ms for the list to catch up.
      expect(rig.enumerator.calls, 1);

      rig.enumerator.outputs = <String>[_speakers, _headset];
      bool done = false;
      unawaited(rig.hook().then((_) => done = true));
      async.flushMicrotasks();

      expect(done, isTrue);
      expect(rig.enumerator.calls, 2);
      expect(rig.selector.selected, <String>[_headset]);
      async.elapse(_settle);
      expect(rig.enumerator.calls, 2);
      expect(rig.selector.selected, <String>[_headset]);
      rig.container.dispose();
    });
  });

  test('the hook works outside a call (the mic test)', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig()..setInVoice(inVoice: false);
      rig.source.id = _headset;
      unawaited(rig.hook());
      async.elapse(_settle);

      expect(rig.selector.selected, <String>[_headset]);
      rig.container.dispose();
    });
  });

  test('without a source nothing listens and the hook does nothing', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig(withSource: false);
      expect(rig.source.controller.hasListener, isFalse);
      bool done = false;
      unawaited(rig.hook().then((_) => done = true));
      async.flushMicrotasks();

      expect(done, isTrue);
      expect(rig.enumerator.calls, 0);
      expect(rig.selector.selected, isEmpty);
      rig.container.dispose();
    });
  });

  test('the voice settings are never written', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig();
      rig.source.id = _headset;
      rig.source.change();
      async.elapse(_settle);
      unawaited(rig.hook());
      async.elapse(_settle);

      expect(rig.selector.selected, hasLength(2));
      expect(rig.settingsChanges, 0);
      expect(
        rig.container.read(voiceSettingsProvider).outputDeviceId,
        'default',
      );
      rig.container.dispose();
    });
  });

  test('dispose cancels a pending change', () {
    fakeAsync((FakeAsync async) {
      final _Rig rig = _Rig();
      rig.source.id = _headset;
      rig.source.change();
      async.elapse(const Duration(milliseconds: 100));
      rig.container.dispose();
      async.elapse(_settle);

      expect(rig.selector.selected, isEmpty);
      expect(rig.source.controller.hasListener, isFalse);
    });
  });

  group('the source', () {
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('is the Windows runner on Windows', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      final ProviderContainer container = ProviderContainer();
      addTearDown(container.dispose);

      expect(
        container.read(systemDefaultOutputSourceProvider),
        isA<WindowsDefaultOutputSource>(),
      );
    });

    test('is absent elsewhere, and the hook does nothing', () async {
      for (final TargetPlatform platform in <TargetPlatform>[
        TargetPlatform.linux,
        TargetPlatform.macOS,
        TargetPlatform.android,
        TargetPlatform.iOS,
      ]) {
        debugDefaultTargetPlatformOverride = platform;
        final _Selector selector = _Selector();
        final ProviderContainer container = ProviderContainer(
          overrides: <Override>[
            audioOutputSelectorProvider.overrideWithValue(selector.call),
          ],
        );
        addTearDown(container.dispose);

        expect(container.read(systemDefaultOutputSourceProvider), isNull);
        await container.read(defaultAudioOutputHookProvider)();
        expect(selector.selected, isEmpty);
      }
    });
  });
}

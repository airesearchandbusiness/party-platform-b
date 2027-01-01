import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/services/voice_message_recording_service.dart';
import 'package:record/record.dart';

const MethodChannel _kPathProvider = MethodChannel(
  'plugins.flutter.io/path_provider',
);

/// A microphone that is open between [startStream] and [stop].
class _FakeRecorder implements AudioRecorder {
  StreamController<Uint8List>? _open;

  /// How many of the next [stop] calls fail before the microphone closes.
  int failingStops = 0;

  bool get isOpen => _open != null;

  void speak(int samples) => _open!.add(Uint8List(samples * 2));

  @override
  Future<Stream<Uint8List>> startStream(RecordConfig config) async {
    return (_open = StreamController<Uint8List>()).stream;
  }

  @override
  Future<String?> stop() async {
    if (failingStops > 0) {
      failingStops--;
      throw PlatformException(code: 'record');
    }
    unawaited(_open?.close());
    _open = null;
    return null;
  }

  @override
  Future<void> dispose() => stop();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  final TestDefaultBinaryMessenger messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  late Directory root;
  late Directory temp;
  late _FakeRecorder recorder;
  late VoiceMessageRecordingService service;

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    root = Directory.systemTemp.createTempSync('voice_failure_test');
    temp = Directory('${root.path}/tmp')..createSync();
    messenger.setMockMethodCallHandler(
      _kPathProvider,
      (MethodCall call) async => temp.path,
    );
    recorder = _FakeRecorder();
    service = VoiceMessageRecordingService(recorder: recorder);
  });

  tearDown(() async {
    await service.dispose();
    messenger.setMockMethodCallHandler(_kPathProvider, null);
    debugDefaultTargetPlatformOverride = null;
    root.deleteSync(recursive: true);
  });

  Future<void> record({required int samples}) async {
    await service.start(maxDurationSeconds: 60);
    recorder.speak(samples);
    await Future<void>.delayed(const Duration(milliseconds: 50));
  }

  /// The next recording holds its own sound and nothing of the failed one.
  Future<void> expectFreshRecording() async {
    await record(samples: 800);
    expect(recorder.isOpen, isTrue);
    final VoiceMessagePreparedRecording? next = await service.stop();
    expect(next, isNotNull);
    const int wavHeaderBytes = 44;
    expect(File(next!.filePath).lengthSync(), wavHeaderBytes + 800 * 2);
    expect(recorder.isOpen, isFalse);
  }

  test('a recording that cannot be written closes the microphone and is '
      'forgotten', () async {
    // Without its folder the file cannot be written, as on a full disk.
    temp.deleteSync();
    await record(samples: 4000);

    await expectLater(service.stop(), throwsA(isA<FileSystemException>()));

    expect(recorder.isOpen, isFalse);
    expect(service.isRecording, isFalse);
    temp.createSync();
    await expectFreshRecording();
  });

  test('a microphone that fails to close once is closed and its recording '
      'forgotten', () async {
    await record(samples: 4000);
    recorder.failingStops = 1;

    await expectLater(service.stop(), throwsA(isA<PlatformException>()));

    expect(recorder.isOpen, isFalse);
    expect(service.isRecording, isFalse);
    expect(temp.listSync(), isEmpty);
    await expectFreshRecording();
  });

  test('throwing a recording away works when it cannot be written', () async {
    temp.deleteSync();
    await record(samples: 4000);
    recorder.failingStops = 1;

    await service.discard();

    expect(service.isRecording, isFalse);
    temp.createSync();
    await expectFreshRecording();
  });

  test('a recording that cannot be turned into a file leaves nothing '
      'behind', () async {
    await record(samples: 4000);
    // Something else has the name of the finished file.
    final String pcmPath = temp.listSync().single.path;
    Directory(
      pcmPath.replaceFirst('_pcm_', '_').replaceFirst('.pcm', '.wav'),
    ).createSync();

    await expectLater(service.stop(), throwsA(isA<FileSystemException>()));

    expect(service.isRecording, isFalse);
    expect(temp.listSync().whereType<File>(), isEmpty);
  });
}

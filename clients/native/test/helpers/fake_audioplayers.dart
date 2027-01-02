import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Stands in for the native side of audioplayers and records what each player
/// was told to do.
class FakeAudioplayers {
  FakeAudioplayers() {
    TestWidgetsFlutterBinding.ensureInitialized();
    _messenger
      ..setMockMethodCallHandler(_global, (_) async => null)
      ..setMockStreamHandler(
        _globalEvents,
        MockStreamHandler.inline(onListen: (_, _) {}),
      )
      ..setMockMethodCallHandler(_players, _onCall);
    addTearDown(() {
      _messenger
        ..setMockMethodCallHandler(_global, null)
        ..setMockStreamHandler(_globalEvents, null)
        ..setMockMethodCallHandler(_players, null);
      for (final String playerId in _events.keys) {
        _messenger.setMockStreamHandler(_eventChannel(playerId), null);
      }
    });
  }

  static const MethodChannel _global = MethodChannel(
    'xyz.luan/audioplayers.global',
  );
  static const EventChannel _globalEvents = EventChannel(
    'xyz.luan/audioplayers.global/events',
  );
  static const MethodChannel _players = MethodChannel('xyz.luan/audioplayers');

  static EventChannel _eventChannel(String playerId) =>
      EventChannel('xyz.luan/audioplayers/events/$playerId');

  static TestDefaultBinaryMessenger get _messenger =>
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  final Map<String, MockStreamHandlerEventSink?> _events =
      <String, MockStreamHandlerEventSink?>{};
  final Map<String, String> _urls = <String, String>{};
  final Set<String> _playing = <String>{};

  /// While true, a source that is set does not become ready.
  bool holdSources = false;

  /// The files that are sounding now.
  Set<String> get playing => <String>{
    for (final String playerId in _playing) _urls[playerId]!,
  };

  /// Makes the sources ready that [holdSources] held back.
  void releaseSources() {
    holdSources = false;
    _urls.keys.forEach(_prepared);
  }

  /// Lets the file at [url] play to its end.
  void complete(String url) {
    for (final MapEntry<String, String> entry in _urls.entries) {
      if (entry.value == url) {
        _playing.remove(entry.key);
        _events[entry.key]?.success(<String, Object?>{
          'event': 'audio.onComplete',
        });
      }
    }
  }

  void _prepared(String playerId) => _events[playerId]?.success(
    <String, Object?>{'event': 'audio.onPrepared', 'value': true},
  );

  Future<Object?> _onCall(MethodCall call) async {
    final Map<Object?, Object?> arguments =
        call.arguments as Map<Object?, Object?>;
    final String playerId = arguments['playerId']! as String;
    switch (call.method) {
      case 'create':
        _events[playerId] = null;
        _messenger.setMockStreamHandler(
          _eventChannel(playerId),
          MockStreamHandler.inline(
            onListen: (_, MockStreamHandlerEventSink events) =>
                _events[playerId] = events,
          ),
        );
      case 'setSourceUrl':
        _urls[playerId] = arguments['url']! as String;
        if (!holdSources) {
          _prepared(playerId);
        }
      case 'resume':
        _playing.add(playerId);
      case 'pause' || 'stop' || 'release' || 'dispose':
        _playing.remove(playerId);
    }
    return null;
  }
}

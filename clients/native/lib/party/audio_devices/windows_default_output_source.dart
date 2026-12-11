import 'dart:async';

import 'package:flutter/services.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/audio_devices/default_output_binding.dart';

/// The channel the Windows runner's `DefaultAudioOutput` class serves
/// (windows/runner/default_audio_output.cpp).
const String kPartyDefaultAudioOutputChannel = 'party/default_audio_output';

/// The Windows default playback device (eRender, eConsole), read by the
/// runner through Core Audio.
///
/// A runner without the channel, or any native failure, gives null: Default
/// then behaves as it did before this existed.
class WindowsDefaultOutputSource implements SystemDefaultOutputSource {
  WindowsDefaultOutputSource({MethodChannel? channel})
    : _channel =
          channel ?? const MethodChannel(kPartyDefaultAudioOutputChannel);

  final MethodChannel _channel;
  StreamController<void>? _changes;

  @override
  Future<String?> currentDefaultOutputId() async {
    try {
      return await _channel.invokeMethod<String>('getDefaultOutputId');
    } on MissingPluginException catch (error) {
      talker.debug('[Party][Audio] Default output unavailable: $error');
    } on PlatformException catch (error) {
      talker.debug('[Party][Audio] Default output unreadable: $error');
    }
    return null;
  }

  /// Fires when Windows changes its default playback device. The channel's
  /// handler is attached on first use.
  @override
  Stream<void> get changes {
    StreamController<void>? controller = _changes;
    if (controller == null) {
      controller = StreamController<void>.broadcast();
      _changes = controller;
      _channel.setMethodCallHandler(_handleCall);
    }
    return controller.stream;
  }

  Future<void> _handleCall(MethodCall call) async {
    if (call.method == 'onDefaultOutputChanged') {
      _changes?.add(null);
    }
  }
}

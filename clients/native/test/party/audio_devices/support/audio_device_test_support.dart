import 'package:flutter/rendering.dart' show RenderView;
import 'package:flutter/semantics.dart' show SemanticsData, SemanticsNode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_output_route.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_notices.dart';

import '../../../helpers/test_l10n.dart';

/// Whether the fake session is in voice; flip it with [InVoiceHolder.set].
class InVoiceHolder extends Notifier<bool> {
  @override
  bool build() => true;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set({required bool inVoice}) => state = inVoice;
}

final NotifierProvider<InVoiceHolder, bool> inVoiceHolderProvider =
    NotifierProvider<InVoiceHolder, bool>(InVoiceHolder.new);

/// Whether the window is shown; flip it with [WindowShownHolder.set].
class WindowShownHolder extends Notifier<bool> {
  @override
  bool build() => true;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set({required bool shown}) => state = shown;
}

final NotifierProvider<WindowShownHolder, bool> windowShownHolderProvider =
    NotifierProvider<WindowShownHolder, bool>(WindowShownHolder.new);

/// Whether the window is focused; flip it with [WindowFocusedHolder.set].
class WindowFocusedHolder extends Notifier<bool> {
  @override
  bool build() => true;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set({required bool focused}) => state = focused;
}

final NotifierProvider<WindowFocusedHolder, bool> windowFocusedHolderProvider =
    NotifierProvider<WindowFocusedHolder, bool>(WindowFocusedHolder.new);

/// Every toast message shown in [container] from now on, in order (one entry
/// per toast, however long it stays).
List<String> recordToasts(ProviderContainer container) {
  final List<String> shown = <String>[];
  final Set<int> seen = <int>{};
  container.listen<List<ToastEntry>>(toastProvider, (
    List<ToastEntry>? _,
    List<ToastEntry> next,
  ) {
    for (final ToastEntry entry in next) {
      if (entry.isVisible && seen.add(entry.id)) {
        shown.add(entry.toast.message);
      }
    }
  });
  return shown;
}

/// Records the screen-reader announcements.
class RecordedAnnouncements {
  final List<String> messages = <String>[];
}

/// A [VoiceSettings] that records output route changes.
class RecordingVoiceSettings extends VoiceSettings {
  final List<VoiceOutputRoute> routes = <VoiceOutputRoute>[];

  @override
  VoiceSettingsState build() => const VoiceSettingsState();

  @override
  Future<void> setOutputRoute(VoiceOutputRoute route) async {
    routes.add(route);
  }
}

/// Overrides for the notices and the Android microphone state: in voice
/// per [inVoiceHolderProvider], window shown per
/// [windowShownHolderProvider], focused per [windowFocusedHolderProvider],
/// English text, recorded announcements.
List<Override> audioDeviceNoticeOverrides(RecordedAnnouncements announced) =>
    <Override>[
      audioDevicesInVoiceProvider.overrideWith(
        (Ref ref) => ref.watch(inVoiceHolderProvider),
      ),
      audioDevicesWindowShownProvider.overrideWith(
        (Ref ref) => ref.watch(windowShownHolderProvider),
      ),
      audioDevicesWindowFocusedProvider.overrideWith(
        (Ref ref) => ref.watch(windowFocusedHolderProvider),
      ),
      audioDeviceAnnouncerProvider.overrideWithValue(announced.messages.add),
      appLocalizationsProvider.overrideWithValue(testL10n),
    ];

/// How many live-region nodes in the semantics tree carry [message] (a
/// screen reader reads each one when it appears). Needs
/// `tester.ensureSemantics()`.
int countLiveRegions(WidgetTester tester, String message) {
  int count = 0;
  void visit(SemanticsNode node) {
    final SemanticsData data = node.getSemanticsData();
    if (data.flagsCollection.isLiveRegion && data.label.contains(message)) {
      count++;
    }
    node.visitChildren((SemanticsNode child) {
      visit(child);
      return true;
    });
  }

  for (final RenderView view in tester.binding.renderViews) {
    final SemanticsNode? root = view.owner?.semanticsOwner?.rootSemanticsNode;
    if (root != null) {
      visit(root);
    }
  }
  return count;
}

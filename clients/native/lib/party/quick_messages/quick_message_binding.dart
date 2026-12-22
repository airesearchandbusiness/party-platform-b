import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart'
    show isDesktopKeybindPlatform;
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_handler_registry.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_controller.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_key_policy.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_picker_host.dart';

/// Whether this device has quick message keys. A seam so tests can play a
/// phone.
final Provider<bool> quickMessageKeysSupportedProvider = Provider<bool>(
  (Ref ref) => isDesktopKeybindPlatform,
  name: 'quickMessageKeysSupportedProvider',
);

/// Connects the quick message key actions to what they do, while the
/// signed-in shell is mounted.
final Provider<void> quickMessageBindingProvider = Provider<void>((Ref ref) {
  try {
    final KeybindHandlerRegistry registry =
        ref.watch(keybindHandlerRegistryProvider)
          ..register(KeybindAction.partyQuickMessages, () async {
            if (!ref.mounted) {
              return false;
            }
            return ref.read(partyQuickMessagePickerHostProvider).open();
          });
    if (!ref.watch(quickMessageKeysSupportedProvider)) {
      return;
    }
    // Watched, not read, so it exists before the first press and hears
    // about binds that change.
    final QuickMessageController controller = ref.watch(
      quickMessageControllerProvider,
    );
    for (int slot = 1; slot <= kQuickMessageSendActions.length; slot++) {
      registry.register(kQuickMessageSendActions[slot - 1], () async {
        if (!ref.mounted) {
          return false;
        }
        // Not awaited: a slow send must not hold up the key pipeline.
        unawaited(controller.sendFromKey(slot));
        return true;
      });
    }
  } on Object catch (error, stackTrace) {
    talker.warning('[Party] Quick message keys failed', error, stackTrace);
  }
}, name: 'quickMessageBindingProvider');

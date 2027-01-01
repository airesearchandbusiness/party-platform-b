import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_matcher.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_press_deduper.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo_matcher.dart';
import 'package:fluxer_app/features/input/domain/keybind_dispatch_context.dart';
import 'package:fluxer_app/features/input/domain/keybind_resolution.dart';
import 'package:fluxer_app/features/input/domain/keyboard_layout_hints.dart';
import 'package:fluxer_app/features/input/domain/mouse_button_tracker.dart';
import 'package:fluxer_app/features/input/presentation/keybind_recorder.dart';
import 'package:fluxer_app/features/input/providers/composer_focus_coordinator_provider.dart';
import 'package:fluxer_app/features/input/providers/focused_message_provider.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_handler_registry.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/providers/keyboard_layout_hints_provider.dart';
import 'package:fluxer_app/features/input/providers/keyboard_mode_provider.dart';
import 'package:fluxer_app/features/input/providers/message_keyboard_navigation_provider.dart';
import 'package:fluxer_app/features/input/providers/viewed_channel_history_provider.dart';
import 'package:fluxer_app/features/input/services/keybind_dispatcher.dart';
import 'package:fluxer_app/features/input/services/keybind_handlers.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/input/text_editing_shortcuts.dart';
import 'package:fluxer_app/features/ui/overlay/fluxer_layer_stack.dart';
import 'package:fluxer_app/features/ui/roving_focus/fluxer_roving_focus_list.dart';
import 'package:fluxer_app/features/voice/providers/pending_incoming_voice_calls_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_priority_speaker_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/keybinds/held_action_tracker.dart';
import 'package:fluxer_app/party/keybinds/keybind_action_gate.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_key_policy.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_hooks.dart';
import 'package:fluxer_app/party/search_panel/search_panel_layout.dart';
import 'package:fluxer_app/party/voice_transmit/ptt_cue_controller.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class KeybindScope extends ConsumerStatefulWidget {
  const KeybindScope({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<KeybindScope> createState() => _KeybindScopeState();
}

class _KeybindScopeState extends ConsumerState<KeybindScope>
    with WidgetsBindingObserver {
  final KeybindDispatcher _dispatcher = KeybindDispatcher();
  // Party: holds remember the key that started them (see HeldActionTracker);
  // the watchdog runs only while a keyboard hold is active.
  final HeldActionTracker _held = HeldActionTracker();
  Timer? _holdWatchdog;
  final Set<KeybindAction> _globallyHeldActions = <KeybindAction>{};
  // Party: keys down in this window whose hold the system-wide listener
  // owns; only their repeats are swallowed (see _handleKeyEvent).
  final Set<PhysicalKeyboardKey> _globalHoldKeys = <PhysicalKeyboardKey>{};
  final GlobalShortcutPressDeduper _pressDeduper = GlobalShortcutPressDeduper();
  final MouseButtonTracker _mouseButtons = MouseButtonTracker();
  late final GlobalShortcuts _globalShortcuts;
  late final KeybindHandlerRegistry _handlerRegistry;
  // Party: read in initState because dispose cannot use ref; dispose
  // releases holds through these (see _failClosedOnDispose).
  late final VoiceTransmitHold _transmitHold;
  late final VoicePrioritySpeaker _prioritySpeaker;
  bool _handlersRegistered = false;
  final Stopwatch _clock = Stopwatch()..start();
  Duration? _windowFocusedAt;

  static const Duration _kRefocusPointerThreshold = Duration(milliseconds: 100);

  @override
  void initState() {
    super.initState();
    _handlerRegistry = ref.read(keybindHandlerRegistryProvider);
    _transmitHold = ref.read(voiceTransmitHoldProvider.notifier);
    _prioritySpeaker = ref.read(voicePrioritySpeakerProvider.notifier);
    HardwareKeyboard.instance.addHandler(_handleKeyEvent);
    GestureBinding.instance.pointerRouter.addGlobalRoute(_handlePointerEvent);
    WidgetsBinding.instance.addObserver(this);
    ref
      ..read(viewedChannelHistoryProvider)
      ..read(keyboardLayoutHintsProvider);
    KeyboardLayoutHints.current.addListener(_handleLayoutHintsChanged);
    _applyKeybindPreferences(ref.read(keybindPreferencesProvider));
    ref.listenManual<KeybindPreferencesState>(
      keybindPreferencesProvider,
      (_, KeybindPreferencesState next) => _applyKeybindPreferences(next),
    );
    _globalShortcuts = ref.read(globalShortcutsProvider.notifier);
    ref.listenManual<GlobalShortcutsState>(
      globalShortcutsProvider,
      (_, GlobalShortcutsState next) => _setGlobalRouting(active: next.running),
      fireImmediately: true,
    );
    // Party: mouse binds become global only while the mouse listener works.
    // A mouse hold started under the old routing is released first: its
    // button-up would no longer match it. Keyboard holds are kept.
    ref.listenManual<bool>(
      globalShortcutsProvider.select(
        (GlobalShortcutsState s) => s.mouseButtonsActive,
      ),
      (_, _) {
        _invokeReleases(_held.releaseMouse());
        _applyKeybindPreferences(ref.read(keybindPreferencesProvider));
      },
    );
    _globalShortcuts.attach(_handleGlobalShortcut);
    // Party: leaving voice drops every hold, so none survives into the next
    // call.
    ref.listenManual<bool>(
      voiceSessionProvider.select((VoiceSessionState s) => s.isInVoice),
      (bool? previous, bool inVoice) {
        if ((previous ?? false) && !inVoice) {
          _releaseHeldActions();
          ref.read(voiceTransmitHoldProvider.notifier).reset();
        }
      },
    );
  }

  void _handleLayoutHintsChanged() {
    if (mounted) {
      _applyKeybindPreferences(ref.read(keybindPreferencesProvider));
    }
  }

  void _setGlobalRouting({required bool active}) {
    if (_dispatcher.globalRoutingActive == active) {
      return;
    }
    _releaseHeldActions();
    _dispatcher.globalRoutingActive = active;
  }

  void _handleGlobalShortcut(GlobalShortcutTransition transition) {
    // Party: context.mounted, not State.mounted: during dispose the element
    // is already unmounted (ref throws) while State.mounted is still true.
    // The releases GlobalShortcuts.detach sends from dispose land here and
    // are handled by _failClosedOnDispose instead.
    if (!context.mounted) {
      return;
    }
    final KeybindHandlerRegistry registry = ref.read(
      keybindHandlerRegistryProvider,
    );
    final KeybindAction action = transition.action;
    final bool hold = kHoldKeybindActions.contains(action);
    switch (transition.phase) {
      case GlobalShortcutPhase.press:
        // Party: the same rules as in-window presses; a release is always
        // processed below.
        if (!keybindActionAllowed(action, _buildContext())) {
          return;
        }
        // Party: only the window sees whether Ctrl+Alt typed a character
        // into its own text field, so there it decides (_handleKeyEvent).
        if (partyKeyPostsToOthers(action) && _ctrlAltInOwnTextField()) {
          return;
        }
        if (hold) {
          _globallyHeldActions.add(action);
          // Party: a hook press whose key also typed into a focused text
          // field (an unmodified letter) plays no cue, as in-window.
          _markPttCueTyping(<KeybindAction>[
            action,
          ], typing: _globalPressTypesIntoTextField());
        } else if (_pressDeduper.isDuplicate(
          action,
          GlobalShortcutPressSource.hook,
        )) {
          return;
        }
        unawaited(registry.invoke(action));
      case GlobalShortcutPhase.release:
        if (_globallyHeldActions.remove(action)) {
          registry.invokeRelease(action);
        }
    }
  }

  // Party: whether a global-hook press also reached a focused text field in
  // this window: the app is in front, a text field has focus and no Ctrl,
  // Alt or Meta is held (the same rule as decideHoldKey in-window).
  bool _globalPressTypesIntoTextField() {
    if (WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) {
      return false;
    }
    return _decideHoldKey(_buildContext(), isVoiceAction: true) ==
        HoldKeyDecision.startAndPassThrough;
  }

  // Party: whether Ctrl+Alt is held while this window types into a field.
  bool _ctrlAltInOwnTextField() {
    final HardwareKeyboard keyboard = HardwareKeyboard.instance;
    return defaultTargetPlatform == TargetPlatform.windows &&
        keyboard.isControlPressed &&
        keyboard.isAltPressed &&
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed &&
        _isTextInputFocused();
  }

  // Party: decideHoldKey for the modifiers held now.
  HoldKeyDecision _decideHoldKey(
    KeybindDispatchContext context, {
    required bool isVoiceAction,
  }) {
    final HardwareKeyboard keyboard = HardwareKeyboard.instance;
    return decideHoldKey(
      hasCtrlAltMeta:
          keyboard.isControlPressed ||
          keyboard.isAltPressed ||
          keyboard.isMetaPressed,
      textFieldFocused: context.editableHasFocus,
      isVoiceAction: isVoiceAction,
    );
  }

  void _applyKeybindPreferences(KeybindPreferencesState preferences) {
    _dispatcher.entries = resolveEffectiveKeybinds(
      defaults: buildDefaultKeybinds(),
      customKeybinds: preferences.customKeybinds,
      disableBuiltinKeybinds: preferences.disableBuiltinKeybinds,
      // Party: mouse binds are global only while the mouse listener works.
      globalMouseButtons: ref.read(globalShortcutsProvider).mouseButtonsActive,
    );
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_handleKeyEvent);
    GestureBinding.instance.pointerRouter.removeGlobalRoute(
      _handlePointerEvent,
    );
    WidgetsBinding.instance.removeObserver(this);
    KeyboardLayoutHints.current.removeListener(_handleLayoutHintsChanged);
    _globalShortcuts.detach(_handleGlobalShortcut);
    _holdWatchdog?.cancel();
    _holdWatchdog = null;
    _failClosedOnDispose();
    super.dispose();
  }

  // Party: ref (and the release handlers registered with it) cannot be used
  // in dispose, so every hold still active, in-window or global, is released
  // here through the notifiers read in initState, the same way its release
  // handler would. A hold must never outlive the scope: that is an open mic.
  // Providers cannot change while the tree is being finalised, so the
  // release runs in a microtask: right after this frame, before any input.
  void _failClosedOnDispose() {
    final Set<KeybindAction> held = <KeybindAction>{
      for (final HeldAction hold in _held.releaseAll()) hold.action,
      ..._globallyHeldActions,
    };
    _globallyHeldActions.clear();
    if (held.isEmpty) {
      return;
    }
    final VoiceTransmitHold transmitHold = _transmitHold;
    final VoicePrioritySpeaker prioritySpeaker = _prioritySpeaker;
    scheduleMicrotask(() {
      try {
        if (held.contains(KeybindAction.voicePushToTalk) ||
            held.contains(KeybindAction.voicePushToTalkPriority)) {
          transmitHold.releasePushToTalk();
        }
        if (held.contains(KeybindAction.voicePushToMute)) {
          transmitHold.setPushToMuteHeld(held: false);
        }
        if (held.contains(KeybindAction.voicePushToTalkPriority) ||
            held.contains(KeybindAction.voicePriorityVad)) {
          prioritySpeaker.setPrioritySpeakerHeld(held: false);
        }
      } on Object catch (error, stackTrace) {
        // The container itself is gone (sign-out): nothing is left to hold
        // the microphone open.
        talker.warning(
          '[Keybinds] release on dispose failed',
          error,
          stackTrace,
        );
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _windowFocusedAt = _clock.elapsed;
      return;
    }
    _releaseHeldActions();
  }

  bool _isWithinWindowRefocus() {
    if (WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) {
      return true;
    }
    final Duration? focusedAt = _windowFocusedAt;
    return focusedAt != null &&
        _clock.elapsed - focusedAt <= _kRefocusPointerThreshold;
  }

  void _releaseHeldActions() {
    _invokeReleases(_held.releaseAll());
  }

  // Party: releases by the key that started the hold (so a rebind mid-hold
  // still releases) and by the current bindings. Consumes the key-up unless
  // every released hold let its key-down type into a text field.
  bool _handleHoldRelease(KeyUpEvent event) {
    if (_held.isEmpty) {
      return false;
    }
    final List<HeldAction> released = <HeldAction>[
      ..._held.releaseKey(event.physicalKey),
      ..._held.release(_dispatcher.matchHoldActions(event)),
    ];
    _invokeReleases(released);
    return released.any((HeldAction hold) => !hold.startedWithTextFieldFocused);
  }

  bool _releaseHeld(List<KeybindAction> matched) {
    final List<HeldAction> released = _held.release(matched);
    _invokeReleases(released);
    return released.isNotEmpty;
  }

  void _invokeReleases(List<HeldAction> released) {
    for (final HeldAction hold in released) {
      _handlerRegistry.invokeRelease(hold.action);
    }
    _syncHoldWatchdog();
  }

  // Party: releases keyboard holds whose key is no longer down (a key-up
  // that never reached this scope).
  void _releaseMissingHolds() {
    if (!_held.hasKeyboardHold) {
      _syncHoldWatchdog();
      return;
    }
    _invokeReleases(
      _held.releaseMissing(HardwareKeyboard.instance.physicalKeysPressed),
    );
  }

  void _syncHoldWatchdog() {
    if (!_held.hasKeyboardHold) {
      _holdWatchdog?.cancel();
      _holdWatchdog = null;
      return;
    }
    _holdWatchdog ??= Timer.periodic(
      const Duration(seconds: 1),
      (_) => _releaseMissingHolds(),
    );
  }

  void _markPttCueTyping(List<KeybindAction> actions, {required bool typing}) {
    if (actions.contains(KeybindAction.voicePushToTalk) ||
        actions.contains(KeybindAction.voicePushToTalkPriority)) {
      ref.read(pttHoldStartedTypingProvider.notifier).mark(typing: typing);
    }
  }

  bool _isTouchPrimaryDevice() => isTouchPrimaryDevice(
    platform: defaultTargetPlatform,
    touchInput: ref.read(inputModalityProvider),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_handlersRegistered) {
      registerKeybindHandlers(ref: ref, context: context);
      _handlersRegistered = true;
    }
  }

  bool _handleKeyEvent(KeyEvent event) {
    ref.read(keyboardLayoutHintsProvider.notifier).observe(event);
    // Party: key-ups of held actions first, before the recorder and touch
    // early returns, so a hold can never stick; then the watchdog.
    if (event is! KeyRepeatEvent) {
      _globalHoldKeys.remove(event.physicalKey);
    }
    final bool holdReleased = event is KeyUpEvent && _handleHoldRelease(event);
    _releaseMissingHolds();
    if (holdReleased) {
      return true;
    }
    if (KeybindRecorder.isRecording) {
      return false;
    }
    if (FluxerLayerStack.instance.handleEscape(event)) {
      return true;
    }
    if (_isTouchPrimaryDevice()) {
      return false;
    }
    if (event is KeyUpEvent) {
      return false;
    }
    if (event is KeyRepeatEvent &&
        _globalHoldKeys.contains(event.physicalKey)) {
      return true;
    }
    if (event is KeyRepeatEvent && _held.isNotEmpty) {
      return _held.isKeyHeld(event.physicalKey) ||
          _dispatcher.matchHoldActions(event).any(_held.isHeld);
    }
    if (event is! KeyDownEvent) {
      return false;
    }
    if (event.logicalKey == LogicalKeyboardKey.escape && _isLayerOpen()) {
      return false;
    }

    final ComposerFocusCoordinator composer = ref.read(
      composerFocusCoordinatorProvider,
    );
    if (composer.composerClaimsKeyEvent(event)) {
      return false;
    }

    if (matchTextEditingShortcut(event) != null) {
      return false;
    }

    if (event.logicalKey == LogicalKeyboardKey.tab) {
      return _handleTabKey();
    }

    // Party: Escape on results covering the chat only closes them, and the
    // quick switcher's own Ctrl+Enter does not also answer a call.
    if (FluxerRovingFocusList.claimsKeyEvent(event) ||
        FluxerDesktopMenuNavigator.claimsKeyEvent(event) ||
        PartySearchPanelLayout.claimsKeyEvent(event) ||
        partyQuickSwitcherClaimsKeyEvent(ref, event)) {
      return false;
    }

    final KeybindDispatchContext contextState = _buildContext();
    // Party: the system-wide listener starts and releases this hold; here
    // the key is only consumed, or typed once into a focused text field.
    if (_dispatcher.startsGlobalHold(event: event, context: contextState)) {
      _globalHoldKeys.add(event.physicalKey);
      return _decideHoldKey(contextState, isVoiceAction: true) ==
          HoldKeyDecision.consume;
    }
    // Party: a press that types a character into a text field, such as "@"
    // with AltGr, never posts to others.
    final bool typesIntoField =
        contextState.editableHasFocus && partyKeyTypesWithCtrlAlt(event);
    final List<DefaultKeybind> entries = <DefaultKeybind>[
      for (final DefaultKeybind entry in _dispatcher.matchEntries(
        event: event,
        context: contextState,
      ))
        if (!typesIntoField || !partyKeyPostsToOthers(entry.action)) entry,
    ];
    if (entries.isEmpty) {
      if (_handleArrowUpToComposer(event)) {
        return true;
      }
      return _handleKeyboardModeNavigation(event);
    }
    if (_dispatcher.globalRoutingActive &&
        entries.first.global &&
        _pressDeduper.isDuplicate(
          entries.first.action,
          GlobalShortcutPressSource.window,
        )) {
      return true;
    }
    if (entries.first.action == KeybindAction.chatFocusTextarea &&
        isAnyKeyFocusTextareaTrigger(event)) {
      if (event.character == ' ' && _controlHasFocus()) {
        return false;
      }
      return ref
          .read(composerFocusCoordinatorProvider)
          .typeIntoComposer(event.character!);
    }

    // Party: decided synchronously, because the key is consumed (or not)
    // before the handlers run. An unmodified voice key in a text field
    // starts its action and still types.
    final List<KeybindAction> actions = <KeybindAction>[
      for (final DefaultKeybind entry in entries) entry.action,
    ];
    final bool passThrough =
        _decideHoldKey(
          contextState,
          isVoiceAction: kPassThroughVoiceActions.contains(actions.first),
        ) ==
        HoldKeyDecision.startAndPassThrough;
    _markPttCueTyping(actions, typing: passThrough);
    unawaited(
      _dispatchFirst(
        actions,
        key: event.physicalKey,
        textFieldFocused: passThrough,
      ),
    );
    return !passThrough;
  }

  void _handlePointerEvent(PointerEvent event) {
    final MouseButtonChange? change = _mouseButtons.track(event);
    if (change == null) {
      return;
    }
    for (final int button in change.released) {
      if (_held.isNotEmpty) {
        _releaseHeld(_dispatcher.matchMouseHoldActions(button));
      }
    }
    if (KeybindRecorder.isRecording) {
      return;
    }
    change.pressed.forEach(_handleMouseButtonDown);
  }

  void _handleMouseButtonDown(int button) {
    final List<DefaultKeybind> entries = _dispatcher.matchMouseEntries(
      button: button,
      context: _buildContext(),
    );
    if (entries.isEmpty) {
      return;
    }
    if (_dispatcher.globalRoutingActive &&
        entries.first.global &&
        _pressDeduper.isDuplicate(
          entries.first.action,
          GlobalShortcutPressSource.window,
        )) {
      return;
    }
    final List<KeybindAction> actions = <KeybindAction>[
      for (final DefaultKeybind entry in entries) entry.action,
    ];
    _markPttCueTyping(actions, typing: false);
    unawaited(_dispatchFirst(actions, mouseButton: button));
  }

  bool _handleTabKey() {
    final bool wasKeyboardMode = ref.read(keyboardModeProvider);
    ref.read(keyboardModeProvider.notifier).enter();
    if (wasKeyboardMode || !_canRedirectTabToComposer()) {
      return false;
    }
    ref.read(focusedMessageProvider.notifier).clear();
    ref.read(composerFocusCoordinatorProvider).requestComposerFocus();
    return true;
  }

  bool _canRedirectTabToComposer() {
    final ComposerFocusCoordinator composer = ref.read(
      composerFocusCoordinatorProvider,
    );
    if (!composer.hasComposer || _isLayerOpen()) {
      return false;
    }
    return composer.composerHasFocus() || !_isTextInputFocused();
  }

  bool _handleArrowUpToComposer(KeyEvent event) {
    if (event.logicalKey != LogicalKeyboardKey.arrowUp ||
        _hasShortcutModifier()) {
      return false;
    }
    if (ref.read(keyboardModeProvider) ||
        _controlHasFocus() ||
        _isLayerOpen()) {
      return false;
    }
    final ComposerFocusCoordinator composer = ref.read(
      composerFocusCoordinatorProvider,
    );
    if (composer.readComposerText().trim().isNotEmpty) {
      return false;
    }
    if (!composer.composerHandleArrowUpEmpty()) {
      return false;
    }
    composer.requestComposerFocus();
    return true;
  }

  bool _handleKeyboardModeNavigation(KeyEvent event) {
    if (!ref.read(keyboardModeProvider) || _isLayerOpen()) {
      return false;
    }
    if (event.logicalKey != LogicalKeyboardKey.arrowUp &&
        event.logicalKey != LogicalKeyboardKey.arrowDown) {
      return false;
    }
    if (_hasShortcutModifier()) {
      return false;
    }
    if (ref.read(composerFocusCoordinatorProvider).composerHasFocus()) {
      return false;
    }
    if (_isTextInputFocused()) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
    final MessageKeyboardNavigationCoordinator nav = ref.read(
      messageKeyboardNavigationProvider,
    );
    if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
      nav.focusPrevious();
      return nav.hasHandlers;
    }
    nav.focusNext();
    return nav.hasHandlers;
  }

  bool _hasShortcutModifier() {
    final HardwareKeyboard keyboard = HardwareKeyboard.instance;
    return keyboard.isAltPressed ||
        keyboard.isControlPressed ||
        keyboard.isMetaPressed ||
        keyboard.isShiftPressed;
  }

  bool _controlHasFocus() {
    final FocusNode? focus = FocusManager.instance.primaryFocus;
    return focus != null && focus is! FocusScopeNode;
  }

  bool _isTextInputFocused() {
    final FocusNode? focus = FocusManager.instance.primaryFocus;
    if (focus == null || !focus.hasFocus) {
      return false;
    }
    final BuildContext? focusContext = focus.context;
    if (focusContext == null) {
      return false;
    }
    return focusContext.findAncestorWidgetOfExactType<EditableText>() != null;
  }

  String _readEditableText() {
    final ComposerFocusCoordinator composer = ref.read(
      composerFocusCoordinatorProvider,
    );
    if (composer.composerHasFocus()) {
      return composer.readComposerText();
    }
    final FocusNode? focus = FocusManager.instance.primaryFocus;
    final BuildContext? focusContext = focus?.context;
    if (focusContext == null) {
      return '';
    }
    final EditableTextState? editableState = focusContext
        .findAncestorStateOfType<EditableTextState>();
    return editableState?.textEditingValue.text ?? '';
  }

  KeybindDispatchContext _buildContext() {
    final String? channelId = ref.read(activeChannelIdProvider);
    final bool channelHasUnread =
        channelId != null &&
        (ref.read(channelUnreadProvider(channelId)).value?.hasUnreadMessages ??
            false);
    return KeybindDispatchContext(
      keyboardModeEnabled: ref.read(keyboardModeProvider),
      hasMessageFocus: ref.read(focusedMessageProvider).hasFocus,
      editableHasFocus: _isTextInputFocused(),
      editableText: _readEditableText(),
      modalOpen: _isModalOpen(),
      fullscreenMediaOpen: false,
      hasIncomingCall: ref
          .read(pendingIncomingVoiceChannelIdsProvider)
          .isNotEmpty,
      channelHasUnread: channelHasUnread,
      composerHasFocus: ref
          .read(composerFocusCoordinatorProvider)
          .composerHasFocus(),
      pushToTalkActive: ref.read(voicePushToTalkActiveProvider),
      inVoice: ref.read(voiceSessionProvider).isInVoice,
    );
  }

  bool _isLayerOpen() => FluxerLayerStack.instance.hasLayers || _isModalOpen();

  bool _isModalOpen() {
    final BuildContext? rootContext = rootNavigatorKey.currentContext;
    if (rootContext == null) {
      return false;
    }
    return Navigator.of(rootContext).canPop();
  }

  Future<void> _dispatchFirst(
    List<KeybindAction> actions, {
    PhysicalKeyboardKey? key,
    int? mouseButton,
    bool textFieldFocused = false,
  }) async {
    final KeybindHandlerRegistry registry = ref.read(
      keybindHandlerRegistryProvider,
    );
    // Party: captured before the await, so a hold that lands after this
    // scope is disposed can still be dropped (fail closed).
    final VoiceTransmitHold transmitHold = ref.read(
      voiceTransmitHoldProvider.notifier,
    );
    for (final KeybindAction action in actions) {
      final bool handled = await registry.invoke(action);
      if (!mounted) {
        if (handled && kHoldKeybindActions.contains(action)) {
          transmitHold.reset();
        }
        return;
      }
      if (handled && kHoldKeybindActions.contains(action)) {
        _held.press(
          action,
          key: key,
          mouseButton: mouseButton,
          textFieldFocused: textFieldFocused,
        );
        // Party: the key may already be up; the watchdog releases it now.
        _releaseMissingHolds();
        _syncHoldWatchdog();
      }
      if (handled) {
        if (action == KeybindAction.messageFocusTextarea) {
          final bool escapeExits = ref.read(
            appearancePreferencesProvider.select(
              (state) => state.escapeExitsKeyboardMode,
            ),
          );
          if (escapeExits) {
            ref.read(keyboardModeProvider.notifier).exit();
          }
        }
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) {
        if (ref.read(keyboardModeProvider) && !_isWithinWindowRefocus()) {
          ref.read(keyboardModeProvider.notifier).exit();
          ref.read(focusedMessageProvider.notifier).clear();
        }
      },
      behavior: HitTestBehavior.translucent,
      child: widget.child,
    );
  }
}

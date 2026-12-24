import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart'
    show authStateProvider;
import 'package:fluxer_app/party/background/tray_connection.dart';

/// How often a frame is drawn for a hidden Party whose signed-in shell is
/// not up yet. Leaving the splash takes about six, so it is up in two
/// seconds.
const Duration kHiddenShellFrameInterval = Duration(milliseconds: 250);

/// The slower pace after [kHiddenShellFastFrames], when something else, such
/// as a server that does not answer, holds the shell back.
const Duration kHiddenShellSlowFrameInterval = Duration(seconds: 2);

/// How many frames are drawn at [kHiddenShellFrameInterval]: one minute.
const int kHiddenShellFastFrames = 240;

final NotifierProvider<_PartyShellMounted, bool> _partyShellMountedProvider =
    NotifierProvider<_PartyShellMounted, bool>(
      _PartyShellMounted.new,
      name: 'partyShellMounted',
    );

class _PartyShellMounted extends Notifier<bool> {
  @override
  bool build() => false;

  /// Providers and widgets may not change a provider while they build or are
  /// disposed, so the change lands right after.
  void report({required bool mounted}) => scheduleMicrotask(() {
    if (ref.mounted) {
      state = mounted;
    }
  });
}

/// Whether somebody is signed in but the shell, which carries the call ring,
/// the squad alerts and the other background bindings, is not up: during the
/// splash, or on the reconnecting page. False where Party disconnects while
/// hidden, since nothing could arrive there anyway.
final Provider<bool> partyShellAwaitedProvider = Provider<bool>(
  (Ref ref) =>
      partyStaysConnectedWhileHidden &&
      ref.watch(authStateProvider) &&
      !ref.watch(_partyShellMountedProvider),
  name: 'partyShellAwaited',
);

/// Shell binding: tells [partyShellAwaitedProvider] that the shell is up.
final Provider<void> partyShellMountedBindingProvider =
    Provider.autoDispose<void>((Ref ref) {
      final _PartyShellMounted mounted = ref.read(
        _partyShellMountedProvider.notifier,
      )..report(mounted: true);
      ref.onDispose(() => mounted.report(mounted: false));
    }, name: 'partyShellMountedBinding');

/// Draws one frame while the system keeps Party hidden.
typedef HiddenFrame = void Function();

/// Asks the engine for a frame. If it has not delivered the last one, runs
/// the frame without it.
void _drawHiddenFrame() {
  final SchedulerBinding binding = SchedulerBinding.instance;
  if (binding.framesEnabled) {
    return;
  }
  if (binding.hasScheduledFrame) {
    binding.scheduleWarmUpFrame();
  } else {
    binding.scheduleForcedFrame();
  }
}

/// Overridden in tests.
final Provider<HiddenFrame> partyHiddenFrameProvider = Provider<HiddenFrame>(
  (Ref ref) => _drawHiddenFrame,
  name: 'partyHiddenFrame',
);

/// Startup binding: brings the signed-in shell up while Party is hidden.
///
/// Party can start with the computer minimised or straight in the tray.
/// Flutter then draws no frames, and every step out of the splash needs one,
/// so without this no call rings and no squad alert comes until the player
/// opens Party. Only the shell's first appearance is driven: once it is
/// mounted, its bindings run without frames.
final Provider<void> partyHiddenShellStartProvider = Provider<void>((Ref ref) {
  if (!partyStaysConnectedWhileHidden) {
    return;
  }
  Timer? timer;
  int frames = 0;

  void next() {
    timer = Timer(
      frames < kHiddenShellFastFrames
          ? kHiddenShellFrameInterval
          : kHiddenShellSlowFrameInterval,
      () {
        frames++;
        ref.read(partyHiddenFrameProvider)();
        next();
      },
    );
  }

  // On the container: this provider is only read, and a listener of its own
  // would be paused.
  final ProviderSubscription<bool> awaited = ref.container.listen<bool>(
    partyShellAwaitedProvider,
    (bool? _, bool value) {
      timer?.cancel();
      timer = null;
      if (value) {
        frames = 0;
        next();
      }
    },
    fireImmediately: true,
  );
  ref.onDispose(() {
    timer?.cancel();
    awaited.close();
  });
}, name: 'partyHiddenShellStart');

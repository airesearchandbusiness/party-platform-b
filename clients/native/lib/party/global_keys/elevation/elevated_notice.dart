// Tells the player, once per program, when a game running as administrator
// keeps the system-wide voice keys from Party, and keeps a line in the
// Gaming settings while it does. The toast never raises Party or takes focus;
// tapping it, or the in-app toast's action, opens the Gaming settings.

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/notification/ids.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/notice_slot.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice_policy.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice_route.dart';
import 'package:fluxer_app/party/global_keys/elevation/windows_elevation.dart';
import 'package:fluxer_app/party/global_keys/global_input_support.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// How long the in-app toast stays, when it is used.
const Duration kElevatedNoticeToastDuration = Duration(seconds: 8);

/// A program that keeps the voice keys from Party right now.
@immutable
class ElevatedKeysBlock {
  const ElevatedKeysBlock({required this.pid, this.programName});

  final int pid;

  /// The program's file name; null when it could not be read.
  final String? programName;

  @override
  bool operator ==(Object other) =>
      other is ElevatedKeysBlock &&
      other.pid == pid &&
      other.programName == programName;

  @override
  int get hashCode => Object.hash(pid, programName);

  @override
  String toString() => 'ElevatedKeysBlock($pid, $programName)';
}

/// "Voice keys cannot reach Party while game.exe runs as administrator."
String elevatedKeysBlockedText(
  FluxerLocalizations l10n, {
  required String productName,
  required String? programName,
}) => programName == null
    ? l10n.partyElevatedKeysBlockedUnknown(productName)
    : l10n.partyElevatedKeysBlocked(productName, programName);

/// What is blocked and how to fix it: the toast's body and the settings
/// line.
String elevatedKeysNoticeText(
  FluxerLocalizations l10n, {
  required String productName,
  required String? programName,
}) =>
    '${elevatedKeysBlockedText(l10n, productName: productName, programName: programName)} '
    '${l10n.partyElevatedKeysFix(productName)}';

/// The program keeping the voice keys from Party, or null. The Gaming
/// settings line shows it; [ElevatedNoticeWatcher] writes it.
final NotifierProvider<ElevatedKeysBlockNotifier, ElevatedKeysBlock?>
elevatedKeysBlockProvider =
    NotifierProvider<ElevatedKeysBlockNotifier, ElevatedKeysBlock?>(
      ElevatedKeysBlockNotifier.new,
      name: 'elevatedKeysBlock',
    );

class ElevatedKeysBlockNotifier extends Notifier<ElevatedKeysBlock?> {
  @override
  ElevatedKeysBlock? build() => null;

  // A setter would hide that this publishes to the settings line.
  // ignore: use_setters_to_change_properties
  void set(ElevatedKeysBlock? block) => state = block;
}

/// The foreground reader; null where there is none (every platform but
/// Windows), and then nothing is read, no timer runs and no Windows library
/// is opened.
final Provider<ElevationProbe?> elevationProbeProvider =
    Provider<ElevationProbe?>(
      (Ref ref) => windowsElevationProbe(),
      name: 'elevationProbe',
    );

/// Whether the Windows system-wide listener runs: the voice keys are on and
/// at least one global bind it can hear exists.
final Provider<bool> elevatedNoticeKeysListeningProvider = Provider<bool>(
  (Ref ref) =>
      isWindowsGlobalInputPlatform &&
      ref.watch(
        globalShortcutsProvider.select((GlobalShortcutsState s) => s.running),
      ),
  name: 'elevatedNoticeKeysListening',
);

/// Whether the player is in (or joining) voice.
final Provider<bool> elevatedNoticeInVoiceProvider = Provider<bool>(
  (Ref ref) => ref.watch(
    voiceSessionProvider.select((VoiceSessionState s) => s.isInVoice),
  ),
  name: 'elevatedNoticeInVoice',
);

/// The in-app notice, so that the watcher knows its own toast from another
/// feature's.
class ElevatedNoticeToast extends FluxerToast {
  const ElevatedNoticeToast({
    required this.programName,
    required super.message,
    super.variant,
    super.duration,
    super.action,
    super.leading,
  });

  final String? programName;
}

/// How the notice reaches the player.
@immutable
class ElevatedNoticePresenter {
  const ElevatedNoticePresenter({
    required this.notify,
    required this.showInApp,
  });

  /// The notice as the block is found, Party not focused; see
  /// `presentElevatedNotice`. `partyVisible` is true while Party's window is
  /// on screen (a second monitor), false while it is hidden.
  final Future<void> Function(String? programName, {required bool partyVisible})
  notify;

  /// The in-app toast, now.
  final void Function(String? programName) showInApp;
}

/// Where the notice goes as the block is found: a silent Windows
/// notification, which shows over the game without raising Party, when
/// [desktopAllowed] (Party's notifications are on and streamer mode does not
/// turn them off). Otherwise, or when the Windows notification could not be
/// shown, Party's in-app toast, but only while [partyVisible]: a toast in a
/// hidden window would time out unseen. The watcher also shows the in-app
/// toast when Party is next focused, so a notice held back by Windows (Focus
/// Assist during a full-screen game) or by a hidden window is still seen.
Future<void> presentElevatedNotice({
  required String title,
  required String body,
  required bool desktopAllowed,
  required bool partyVisible,
  required Future<bool> Function(String title, String body) showDesktop,
  required void Function(String message) showInApp,
}) async {
  bool shown = false;
  if (desktopAllowed) {
    try {
      shown = await showDesktop(title, body);
    } on Object catch (error, stackTrace) {
      talker.warning('[Party][ElevatedKeys] toast failed', error, stackTrace);
    }
  }
  if (!shown && partyVisible) {
    showInApp(body);
  }
}

/// The fixed notification id of the notice: a newer notice replaces it.
final int kElevatedNoticeNotificationId = pushMessageNotificationId(
  'party-elevated-voice-keys',
);

final Provider<ElevatedNoticePresenter> elevatedNoticePresenterProvider =
    Provider<ElevatedNoticePresenter>((Ref ref) {
      String bodyFor(String? programName) => elevatedKeysNoticeText(
        ref.read(appLocalizationsProvider),
        productName: ref.read(instanceRuntimeConfigProvider).productName,
        programName: programName,
      );
      void showInApp(String? programName) {
        ref
            .read(toastProvider.notifier)
            .show(
              ElevatedNoticeToast(
                programName: programName,
                message: bodyFor(programName),
                variant: FluxerToastVariant.warning,
                duration: kElevatedNoticeToastDuration,
                leading: const Icon(PhosphorIconsBold.keyboard, size: 20),
                action: FluxerToastAction(
                  label: ref
                      .read(appLocalizationsProvider)
                      .partyElevatedKeysOpenSettings,
                  onPressed: ref.read(partyOpenGamingSettingsProvider),
                ),
              ),
            );
      }

      return ElevatedNoticePresenter(
        notify: (String? programName, {required bool partyVisible}) =>
            presentElevatedNotice(
              title: ref.read(appLocalizationsProvider).partyElevatedKeysTitle,
              body: bodyFor(programName),
              desktopAllowed:
                  ref
                      .read(notificationPreferencesProvider)
                      .notificationsEnabled &&
                  !ref.read(streamerModeProvider).shouldDisableNotifications,
              partyVisible: partyVisible,
              // A tap reveals Party on the Gaming settings page
              // (elevated_notice_route.dart); nothing raises Party before
              // the player asks.
              showDesktop: (String title, String body) =>
                  LocalPushNotifications().showDesktopMessage(
                    id: kElevatedNoticeNotificationId,
                    title: title,
                    body: body,
                    payload: kElevatedNoticePayload,
                  ),
              showInApp: (_) => showInApp(programName),
            ),
        showInApp: showInApp,
      );
    }, name: 'elevatedNoticePresenter');

/// Reads the foreground window while Party is in voice, the system-wide
/// listener runs and Party is not focused: at once when that starts (most
/// often focus leaving for the game), then every [kElevationCheckInterval].
/// Nothing runs otherwise. Each program gets one toast per session; the
/// settings line follows every reading.
///
/// When Party is focused the line is kept (the game is most likely still
/// running behind it), unless the program has exited. The first time Party
/// is focused after a notice, the in-app toast shows it once more if that
/// program still runs: Windows may have held the notification back, and an
/// in-app toast is never shown into a hidden window. It comes after any other
/// line that is up then; a notice that is itself still up counts as seen.
class ElevatedNoticeWatcher extends Notifier<void> {
  Timer? _timer;
  final Set<String> _notified = <String>{};

  /// The last notice, until it was shown in Party's focused window.
  ElevatedKeysBlock? _unseen;
  late PartyNoticeSlot _slot;

  @override
  void build() {
    ref.onDispose(_stop);
    final ElevationProbe? probe = ref.watch(elevationProbeProvider);
    if (probe == null) {
      return;
    }
    _slot = PartyNoticeSlot(
      ref,
      gap: kElevatedNoticeGap,
      onFree: () => _showUnseen((int pid) => probe.isRunning(pid) ?? false),
    );
    ref
      ..listen<bool>(
        elevatedNoticeKeysListeningProvider,
        (bool? previous, bool next) => _sync(probe),
      )
      ..listen<bool>(
        elevatedNoticeInVoiceProvider,
        (bool? previous, bool next) => _sync(probe),
      )
      ..listen<WindowAttention>(windowAttentionProvider, (
        WindowAttention? previous,
        WindowAttention next,
      ) {
        if (next == WindowAttention.focused) {
          _onFocused(probe);
        }
        _sync(probe);
      })
      ..listen<List<ToastEntry>>(toastProvider, (_, _) => _markSeen());
    // The first reading runs after build, from a timer, like every other.
    _sync(probe, clear: false);
  }

  bool _wanted() => elevationChecksWanted(
    supported: true,
    keysListening: ref.read(elevatedNoticeKeysListeningProvider),
    inVoice: ref.read(elevatedNoticeInVoiceProvider),
    attention: ref.read(windowAttentionProvider),
  );

  void _sync(ElevationProbe probe, {bool clear = true}) {
    if (_wanted()) {
      _start(probe);
      return;
    }
    _stop();
    if (clear && !_keysInVoice()) {
      _unseen = null;
      _publish(null);
    }
  }

  bool _keysInVoice() =>
      ref.read(elevatedNoticeKeysListeningProvider) &&
      ref.read(elevatedNoticeInVoiceProvider);

  void _start(ElevationProbe probe) {
    if (_timer != null) {
      return;
    }
    _timer = Timer(Duration.zero, () {
      _check(probe);
      if (_timer != null) {
        _timer = Timer.periodic(kElevationCheckInterval, (_) => _check(probe));
      }
    });
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
  }

  void _check(ElevationProbe probe) {
    if (!ref.mounted) {
      return;
    }
    final ForegroundElevation? reading = probe.readForeground();
    final String? key = reading != null && reading.blocked
        ? elevatedNoticeKey(reading)
        : null;
    final ElevatedNoticeStep step = decideElevatedNotice(
      keysListening: ref.read(elevatedNoticeKeysListeningProvider),
      inVoice: ref.read(elevatedNoticeInVoiceProvider),
      partyFocused:
          ref.read(windowAttentionProvider) == WindowAttention.focused,
      reading: reading,
      alreadyNotified: key != null && _notified.contains(key),
    );
    switch (step) {
      case ElevatedNoticeStep.keep:
        return;
      case ElevatedNoticeStep.clear:
        _publish(null);
      case ElevatedNoticeStep.showLine:
        _publish(_blockOf(reading!));
      case ElevatedNoticeStep.notify:
        final ForegroundElevation blocked = reading!;
        _notified.add(key!);
        _unseen = _blockOf(blocked);
        _publish(_unseen);
        // The file name only: a full path can name the player's folders.
        talker.info(
          '[Party][ElevatedKeys] voice keys blocked: '
          '${blocked.programName ?? 'unknown program'} runs as administrator',
        );
        unawaited(
          _present(
            blocked.programName,
            partyVisible:
                ref.read(windowAttentionProvider) ==
                WindowAttention.visibleUnfocused,
          ),
        );
    }
  }

  Future<void> _present(
    String? programName, {
    required bool partyVisible,
  }) async {
    try {
      await ref
          .read(elevatedNoticePresenterProvider)
          .notify(programName, partyVisible: partyVisible);
    } on Object catch (error, stackTrace) {
      talker.warning('[Party][ElevatedKeys] notice failed', error, stackTrace);
    }
  }

  /// On focus, drops the line when its program has exited (or cannot be
  /// found any more), so settings never blame a game that is gone; then
  /// shows an unseen notice.
  void _onFocused(ElevationProbe probe) {
    final Map<int, bool> running = <int, bool>{};
    bool runs(int pid) =>
        running.putIfAbsent(pid, () => probe.isRunning(pid) ?? false);
    final ElevatedKeysBlock? held = ref.read(elevatedKeysBlockProvider);
    if (held != null && !runs(held.pid)) {
      _publish(null);
    }
    _showUnseen(runs);
  }

  /// Drops the unseen notice while its own toast is up in Party's focused
  /// window: shown as the block was found, it must not come a second time.
  void _markSeen() {
    final ElevatedKeysBlock? unseen = _unseen;
    if (unseen == null ||
        ref.read(windowAttentionProvider) != WindowAttention.focused) {
      return;
    }
    for (final ToastEntry entry in ref.read(toastProvider)) {
      final FluxerToast toast = entry.toast;
      if (entry.isVisible &&
          toast is ElevatedNoticeToast &&
          toast.programName == unseen.programName) {
        _unseen = null;
      }
    }
  }

  /// Shows an unseen notice in-app once if its program still runs, after any
  /// other line that is up.
  void _showUnseen(bool Function(int pid) runs) {
    _markSeen();
    final ElevatedKeysBlock? unseen = _unseen;
    if (unseen == null ||
        ref.read(windowAttentionProvider) != WindowAttention.focused) {
      return;
    }
    if (!_keysInVoice() || !runs(unseen.pid)) {
      _unseen = null;
      return;
    }
    if (!_slot.isFree) {
      _slot.wait();
      return;
    }
    _unseen = null;
    try {
      ref.read(elevatedNoticePresenterProvider).showInApp(unseen.programName);
    } on Object catch (error, stackTrace) {
      talker.warning('[Party][ElevatedKeys] notice failed', error, stackTrace);
    }
  }

  static ElevatedKeysBlock _blockOf(ForegroundElevation reading) =>
      ElevatedKeysBlock(pid: reading.pid, programName: reading.programName);

  void _publish(ElevatedKeysBlock? block) {
    final ElevatedKeysBlockNotifier notifier = ref.read(
      elevatedKeysBlockProvider.notifier,
    );
    if (ref.read(elevatedKeysBlockProvider) != block) {
      notifier.set(block);
    }
  }
}

/// Shell binding: the watcher. Not auto-disposed, so the once-per-program
/// memory lasts for the app session.
final NotifierProvider<ElevatedNoticeWatcher, void>
elevatedNoticeWatcherProvider = NotifierProvider<ElevatedNoticeWatcher, void>(
  ElevatedNoticeWatcher.new,
  name: 'elevatedNoticeWatcher',
);

/// The warning line in the "Voice keys in games" section while a program
/// running as administrator keeps the voice keys from Party; empty
/// otherwise. Icon plus text, so it reads without colour.
class ElevatedKeysLine extends ConsumerWidget {
  const ElevatedKeysLine({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ElevatedKeysBlock? block = ref.watch(elevatedKeysBlockProvider);
    if (block == null) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    final colors = context.colors;
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: context.layout.s2),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(
              PhosphorIconsFill.warning,
              size: 16,
              color: colors.statusWarning,
            ),
            SizedBox(width: context.layout.s2),
            Expanded(
              child: Text(
                elevatedKeysNoticeText(
                  l10n,
                  productName: productName,
                  programName: block.programName,
                ),
                style: context.textStyles.smallText.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

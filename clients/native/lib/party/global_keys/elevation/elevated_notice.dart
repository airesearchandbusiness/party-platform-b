// Tells the player, once per program, when a game running as administrator
// keeps the system-wide voice keys from Party, and keeps a line in the
// Gaming settings while it does. The toast never raises Party or takes focus.

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/notification/ids.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice_policy.dart';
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

/// Shows the one toast for [programName] (null when unknown).
typedef ElevatedNoticePresenter = Future<void> Function(String? programName);

/// Where the toast goes: a silent Windows notification, which shows over
/// the game without raising Party; Party's own in-app toast instead when
/// streamer mode turns notifications off or the Windows notification could
/// not be shown.
Future<void> presentElevatedNotice({
  required String title,
  required String body,
  required bool streamerDisablesNotifications,
  required Future<bool> Function(String title, String body) showDesktop,
  required void Function(String message) showInApp,
}) async {
  bool shown = false;
  if (!streamerDisablesNotifications) {
    try {
      shown = await showDesktop(title, body);
    } on Object catch (error, stackTrace) {
      talker.warning('[Party][ElevatedKeys] toast failed', error, stackTrace);
    }
  }
  if (!shown) {
    showInApp(body);
  }
}

/// The fixed notification id of the notice: a newer notice replaces it.
final int kElevatedNoticeNotificationId = pushMessageNotificationId(
  'party-elevated-voice-keys',
);

final Provider<ElevatedNoticePresenter> elevatedNoticePresenterProvider =
    Provider<ElevatedNoticePresenter>((Ref ref) {
      return (String? programName) {
        final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
        final String productName = ref
            .read(instanceRuntimeConfigProvider)
            .productName;
        return presentElevatedNotice(
          title: l10n.partyElevatedKeysTitle,
          body: elevatedKeysNoticeText(
            l10n,
            productName: productName,
            programName: programName,
          ),
          streamerDisablesNotifications: ref
              .read(streamerModeProvider)
              .shouldDisableNotifications,
          // A tap reveals Party, as a message notification's does; nothing
          // raises it before the player asks.
          showDesktop: (String title, String body) =>
              LocalPushNotifications().showDesktopMessage(
                id: kElevatedNoticeNotificationId,
                title: title,
                body: body,
                payload: const <String, String>{},
              ),
          showInApp: (String message) => ref
              .read(toastProvider.notifier)
              .show(
                FluxerToast(
                  message: message,
                  variant: FluxerToastVariant.warning,
                  duration: kElevatedNoticeToastDuration,
                  leading: const Icon(PhosphorIconsBold.keyboard, size: 20),
                ),
              ),
        );
      };
    }, name: 'elevatedNoticePresenter');

/// Reads the foreground window while Party is in voice, the system-wide
/// listener runs and Party is not focused: at once when that starts (most
/// often focus leaving for the game), then every [kElevationCheckInterval].
/// Nothing runs otherwise. Each program gets one toast per session; the
/// settings line follows every reading.
///
/// When Party is focused the line is kept (the game is most likely still
/// running behind it), unless the program has exited.
class ElevatedNoticeWatcher extends Notifier<void> {
  Timer? _timer;
  final Set<String> _notified = <String>{};

  @override
  void build() {
    ref.onDispose(_stop);
    final ElevationProbe? probe = ref.watch(elevationProbeProvider);
    if (probe == null) {
      return;
    }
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
          _verifyHeld(probe);
        }
        _sync(probe);
      });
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
    if (clear &&
        (!ref.read(elevatedNoticeKeysListeningProvider) ||
            !ref.read(elevatedNoticeInVoiceProvider))) {
      _publish(null);
    }
  }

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
        _publish(_blockOf(blocked));
        // The file name only: a full path can name the player's folders.
        talker.info(
          '[Party][ElevatedKeys] voice keys blocked: '
          '${blocked.programName ?? 'unknown program'} runs as administrator',
        );
        unawaited(_present(blocked.programName));
    }
  }

  Future<void> _present(String? programName) async {
    try {
      await ref.read(elevatedNoticePresenterProvider)(programName);
    } on Object catch (error, stackTrace) {
      talker.warning('[Party][ElevatedKeys] notice failed', error, stackTrace);
    }
  }

  /// On focus, drops the line when its program has exited (or cannot be
  /// found any more), so settings never blame a game that is gone.
  void _verifyHeld(ElevationProbe probe) {
    final ElevatedKeysBlock? held = ref.read(elevatedKeysBlockProvider);
    if (held != null && probe.isRunning(held.pid) != true) {
      _publish(null);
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

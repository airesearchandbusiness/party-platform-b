// Android can take the microphone away from a call while another app records
// (Android 10+ "client silenced"). Until it gives it back, nobody hears the
// player, and nothing on screen said so. The native session reports a
// sticky micSilenced flag with every audio event, so this turns it into
// edges: when the microphone is taken, one mute cue and a banner that stays
// on the call screen; when it is back, the banner goes and a short toast
// says so. Leaving the call clears it silently.
//
// Exported for other packages (a self status chip can watch
// androidMicSilencedProvider).

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_sfx_playback.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_notices.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// True while Android has paused the call's microphone for another app.
final NotifierProvider<AndroidMicSilenced, bool> androidMicSilencedProvider =
    NotifierProvider<AndroidMicSilenced, bool>(AndroidMicSilenced.new);

class AndroidMicSilenced extends Notifier<bool> {
  @override
  bool build() {
    ref.listen<bool>(audioDevicesInVoiceProvider, (bool? _, bool inVoice) {
      if (!inVoice) {
        state = false;
      }
    });
    return false;
  }

  /// Takes the flag from a native audio session event. Only a change does
  /// anything; reports outside a call are ignored.
  void report({required bool silenced}) {
    if (silenced == state) {
      return;
    }
    if (silenced && !ref.read(audioDevicesInVoiceProvider)) {
      return;
    }
    state = silenced;
    final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
    if (silenced) {
      talker.warning('[Party][Audio] Android paused the microphone');
      _playMuteCue();
      ref.read(audioDeviceAnnouncerProvider)(l10n.partyAudioDeviceMicSilenced);
    } else {
      talker.info('[Party][Audio] Android gave the microphone back');
      ref
          .read(audioDeviceNoticesProvider.notifier)
          .postMessage(
            l10n.partyAudioDeviceMicBack,
            icon: PhosphorIconsBold.microphone,
          );
    }
  }

  void _playMuteCue() {
    unawaited(
      playFluxerSoundEffect(
        prefs: ref.read(soundPreferencesProvider),
        sfx: ref.read(fluxerSfxProvider),
        clip: FluxerSfxClip.mute,
      ).catchError((Object e, StackTrace st) {
        talker.error('[Party][Audio] Mute cue failed: $e', e, st);
      }),
    );
  }
}

/// The persistent banner (microphone-slash icon and text) shown while
/// Android has paused the microphone; empty otherwise.
class PartyMicSilencedBanner extends ConsumerWidget {
  const PartyMicSilencedBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(androidMicSilencedProvider)) {
      return const SizedBox.shrink();
    }
    final colors = context.colors;
    final layout = context.layout;
    final String message = FluxerLocalizations.of(
      context,
    ).partyAudioDeviceMicSilenced;
    // Not a live region: report() already announced it once, and a live
    // region would make the screen reader say it a second time.
    return Semantics(
      container: true,
      label: message,
      child: ExcludeSemantics(
        child: Container(
          margin: EdgeInsets.symmetric(
            horizontal: layout.s3,
            vertical: layout.s2,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: layout.s3,
            vertical: layout.s2,
          ),
          decoration: BoxDecoration(
            color: colors.backgroundSecondary,
            border: BorderDirectional(
              start: BorderSide(color: colors.accentWarning, width: 4),
            ),
            borderRadius: layout.radiusSm,
          ),
          child: Row(
            children: <Widget>[
              Icon(
                PhosphorIconsBold.microphoneSlash,
                color: colors.accentWarning,
                size: 20,
              ),
              SizedBox(width: layout.s2),
              Expanded(
                child: Text(
                  message,
                  style: context.textStyles.smallText.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Puts [PartyMicSilencedBanner] above [child] (the phone call screen) while
/// it shows. The layout is the same with or without the banner, so the call
/// screen is never rebuilt from scratch when it appears.
class PartyMicSilencedArea extends ConsumerWidget {
  const PartyMicSilencedArea({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool silenced = ref.watch(androidMicSilencedProvider);
    final Widget top = silenced
        ? const SafeArea(bottom: false, child: PartyMicSilencedBanner())
        : const SizedBox.shrink();
    final Widget body = MediaQuery.removePadding(
      context: context,
      removeTop: silenced,
      child: child,
    );
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        // The shells give the call surface a bounded height; keep a layout
        // that also works where it is not bounded.
        if (!constraints.hasBoundedHeight) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[top, body],
          );
        }
        return Column(
          children: <Widget>[
            top,
            Expanded(child: body),
          ],
        );
      },
    );
  }
}

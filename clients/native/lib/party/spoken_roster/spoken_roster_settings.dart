import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/tts/fluxer_tts_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/spoken_roster/roster_gate.dart';
import 'package:fluxer_app/party/spoken_roster/roster_phrase.dart';
import 'package:fluxer_app/party/spoken_roster/roster_tracker.dart';
import 'package:fluxer_app/party/spoken_roster/roster_voice.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Whether a computer voice says who joins and leaves the player's call.
const PartyBoolSetting kSpokenRosterEnabled = PartyBoolSetting(
  'party_spoken_roster',
  defaultValue: false,
);

/// How loud that voice is, in percent of Master volume in Notifications.
const PartyIntSetting kSpokenRosterVolume = PartyIntSetting(
  'party_spoken_roster_volume',
  defaultValue: 100,
  min: 0,
  max: 100,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partySpokenRosterTitle;
String _label(FluxerLocalizations l10n, String productName) =>
    l10n.partySpokenRosterSwitchLabel;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partySpokenRosterSwitchDescription;
String _keywords(FluxerLocalizations l10n, String productName) =>
    l10n.partySpokenRosterSearchKeywords;

/// The "Hear who joins and leaves" section of the Gaming settings page, on
/// the platforms with a voice for it.
const PartySettingsEntry kSpokenRosterSettingsEntry = PartySettingsEntry(
  id: 'party-spoken-roster',
  title: _title,
  searchTerms: <PartySettingsText>[_label, _description, _keywords],
  settings: <PartySetting<Object?>>[kSpokenRosterEnabled, kSpokenRosterVolume],
  isAvailable: spokenRosterSupported,
  builder: spokenRosterSettingsRows,
);

/// The rows of [kSpokenRosterSettingsEntry].
List<Widget> spokenRosterSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySwitchSetting(
      setting: kSpokenRosterEnabled,
      label: l10n.partySpokenRosterSwitchLabel,
      description: l10n.partySpokenRosterSwitchDescription,
    ),
    PartySliderSetting<int>(
      setting: kSpokenRosterVolume,
      label: l10n.partySpokenRosterVolumeLabel,
      description: l10n.partySpokenRosterVolumeDescription(
        l10n.notificationsMasterVolumeLabel,
        l10n.notificationsPageTitle,
        l10n.accessibilityTtsSpeechPlaybackSpeedLabel,
        l10n.userSettingsNavAccessibility,
      ),
      formatValue: l10n.partySpokenRosterVolumeValue,
      step: 10,
      enabled: ref.watch(partySettingProvider(kSpokenRosterEnabled)),
    ),
    const SpokenRosterSample(),
  ];
}

/// Plays "Ada joined" as an announcement would sound now, and stops it when
/// pressed again. It works before the switch is on and on Do Not Disturb,
/// because the player asked for it. A message being read aloud goes first:
/// it disables the button, and one that starts cuts the sample off.
///
/// Lines under the button say why there is nothing to hear, when the cause is
/// a setting the player may have forgotten: a volume of 0, or notification
/// sounds switched off. The sample still plays in the second case, so without
/// the line it would promise announcements that never come.
class SpokenRosterSample extends ConsumerStatefulWidget {
  const SpokenRosterSample({super.key});

  @override
  ConsumerState<SpokenRosterSample> createState() => _SpokenRosterSampleState();
}

class _SpokenRosterSampleState extends ConsumerState<SpokenRosterSample> {
  /// Counts the presses, so that a sample that was stopped or replaced
  /// changes nothing when its future completes.
  int _run = 0;

  /// The sample being said, or null. Kept with [_active] so that dispose can
  /// end it without `ref`.
  RosterVoice? _voice;
  RosterSampleActive? _active;
  RosterVoiceOutcome? _problem;

  bool get _playing => _voice != null;

  @override
  void dispose() {
    final RosterVoice? voice = _voice;
    final RosterSampleActive? active = _active;
    _run++;
    if (voice != null) {
      unawaited(voice.stop());
      // Providers must not change while the tree is being taken apart.
      scheduleMicrotask(() => active?.set(active: false));
    }
    super.dispose();
  }

  Future<void> _play({required double volume}) async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final RosterVoice? voice = ref.read(rosterVoiceProvider);
    final String? phrase = rosterPhrase(
      l10n,
      direction: RosterDirection.joined,
      names: <String?>[l10n.partySpokenRosterSampleName],
      hideNames: false,
    );
    if (voice == null || phrase == null) {
      setState(() => _problem = RosterVoiceOutcome.unavailable);
      return;
    }
    final int run = ++_run;
    final RosterSampleActive active = ref.read(
      rosterSampleActiveProvider.notifier,
    );
    setState(() {
      _voice = voice;
      _active = active;
      _problem = null;
    });
    // First, so that an announcement being said makes way.
    active.set(active: true);
    RosterVoiceOutcome outcome;
    try {
      outcome = await voice.say(
        phrase,
        rate: ref.read(appearancePreferencesProvider).ttsRate,
        volume: volume,
        language: rosterSpeechLanguage(
          stringsLanguage: l10n.partySpokenRosterVoiceLanguage,
          appLocale: ref.read(effectiveAppLocaleProvider),
        ),
      );
    } on Object catch (error, stackTrace) {
      talker.warning('[Party][SpokenRoster] Sample', error, stackTrace);
      outcome = RosterVoiceOutcome.failed;
    }
    if (run != _run || !mounted) {
      return;
    }
    active.set(active: false);
    setState(() {
      _voice = null;
      _problem = switch (outcome) {
        RosterVoiceOutcome.finished || RosterVoiceOutcome.stopped => null,
        RosterVoiceOutcome.unavailable || RosterVoiceOutcome.failed => outcome,
      };
    });
  }

  void _stop() {
    final RosterVoice? voice = _voice;
    if (voice == null) {
      return;
    }
    _run++;
    unawaited(voice.stop());
    _active?.set(active: false);
    setState(() => _voice = null);
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool messageBeingRead = ref.watch(
      fluxerTtsServiceProvider.select(
        (FluxerTtsSpeakingState s) => s.isSpeaking,
      ),
    );
    ref.listen<bool>(
      fluxerTtsServiceProvider.select(
        (FluxerTtsSpeakingState s) => s.isSpeaking,
      ),
      (_, bool reading) {
        if (reading) {
          _stop();
        }
      },
    );
    final (double masterPercent, bool soundsDisabled) = ref.watch(
      soundPreferencesProvider.select(
        (SoundPreferencesState s) => (s.masterVolume, s.allSoundsDisabled),
      ),
    );
    final double volume = rosterSpeechVolume(
      masterPercent: masterPercent,
      ownPercent: ref.watch(partySettingProvider(kSpokenRosterVolume)),
    );
    final bool enabled = ref.watch(partySettingProvider(kSpokenRosterEnabled));
    final List<String> quietReasons = <String>[
      if (masterPercent <= 0)
        l10n.partySpokenRosterMasterVolumeZero(
          l10n.notificationsMasterVolumeLabel,
          l10n.notificationsPageTitle,
        )
      else if (volume <= 0)
        l10n.partySpokenRosterOwnVolumeZero(l10n.partySpokenRosterVolumeLabel),
      if (enabled && soundsDisabled)
        l10n.partySpokenRosterQuietSoundsDisabled(
          l10n.notificationsDisableAllSoundsLabel,
          l10n.notificationsPageTitle,
        ),
    ];
    final String? problem = switch (_problem) {
      RosterVoiceOutcome.unavailable =>
        l10n.accessibilityTtsUnsupportedDescription,
      RosterVoiceOutcome.failed =>
        l10n.accessibilityTtsPlaybackFailedDescription,
      RosterVoiceOutcome.finished || RosterVoiceOutcome.stopped || null => null,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        FluxerButton.secondary(
          fitContent: true,
          icon: _playing ? PhosphorIconsFill.pause : PhosphorIconsFill.play,
          label: _playing
              ? l10n.accessibilityTtsSilenceSampleLabel
              : l10n.accessibilityTtsPlaySampleLabel,
          onPressed: _playing
              ? _stop
              : messageBeingRead || volume <= 0
              ? null
              : () => unawaited(_play(volume: volume)),
        ),
        // Announced by screen readers when they appear or change.
        Semantics(
          liveRegion: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              for (final (String text, Color color) in <(String, Color)>[
                if (problem != null) (problem, context.colors.textDanger),
                for (final String reason in quietReasons)
                  (reason, context.colors.textPrimaryMuted),
              ])
                Padding(
                  padding: EdgeInsets.only(top: context.layout.s1),
                  child: Text(
                    text,
                    style: context.textStyles.bodySmall.copyWith(color: color),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

/// The label beside the microphone status: "< 1 min", "12 min", "1 h",
/// "1 h 12 min". Always rounded down.
String callTimeShort(FluxerLocalizations l10n, Duration elapsed) {
  final int hours = elapsed.inHours;
  final int minutes = elapsed.inMinutes % 60;
  if (hours == 0) {
    return minutes == 0
        ? l10n.partyCallTimeShortUnderMinute
        : l10n.partyCallTimeShortMinutes(minutes);
  }
  return minutes == 0
      ? l10n.partyCallTimeShortHours(hours)
      : l10n.partyCallTimeShortHoursMinutes(hours, minutes);
}

/// The same time in words, for a sentence: "1 hour 12 minutes", "1 hour",
/// "12 minutes", "less than a minute". Always rounded down.
String callTimeWords(FluxerLocalizations l10n, Duration elapsed) {
  final int hours = elapsed.inHours;
  final int minutes = elapsed.inMinutes % 60;
  if (hours == 0) {
    return minutes == 0
        ? l10n.partyCallTimeWordsUnderMinute
        : l10n.partyCallTimeWordsMinutes(minutes);
  }
  final String hourWords = l10n.partyCallTimeWordsHours(hours);
  return minutes == 0
      ? hourWords
      : l10n.partyCallTimeWordsHoursAndMinutes(
          hourWords,
          l10n.partyCallTimeWordsMinutes(minutes),
        );
}

/// To the second, for the connection details: "7m 5s", and with hours from
/// one hour on: "3h 7m 5s".
String callTimeExact(FluxerLocalizations l10n, Duration elapsed) {
  final int minutes = elapsed.inMinutes % 60;
  final int seconds = elapsed.inSeconds % 60;
  return elapsed.inHours == 0
      ? l10n.voiceConnectionDuration(minutes, seconds)
      : l10n.partyCallTimeHoursMinutesSeconds(
          elapsed.inHours,
          minutes,
          seconds,
        );
}

/// The shortest wait a timer of this package is set for.
const Duration kCallTimeMinimumWait = Duration(milliseconds: 50);

/// Time until [elapsed] reaches its next whole [step]. At least
/// [kCallTimeMinimumWait], so a timer that fires early cannot spin.
Duration untilNextStep(Duration elapsed, Duration step) {
  final Duration left = Duration(
    microseconds:
        step.inMicroseconds - elapsed.inMicroseconds % step.inMicroseconds,
  );
  return left < kCallTimeMinimumWait ? kCallTimeMinimumWait : left;
}

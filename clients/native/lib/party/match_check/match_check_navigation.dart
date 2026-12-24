import 'dart:async';

import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_modal.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_section_scroll.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/match_check/match_check_model.dart';
import 'package:fluxer_app/party/match_check/match_check_view.dart';

/// Moves an open settings window to a section, and to a field in it.
typedef MatchCheckNavigateSection =
    void Function(UserSettingsSection section, [String? fieldId]);

/// The settings page that fixes a row: a section and, in it, the part to
/// scroll to.
@immutable
class MatchCheckTarget {
  const MatchCheckTarget(this.section, [this.fieldId]);

  final UserSettingsSection section;
  final String? fieldId;

  @override
  bool operator ==(Object other) =>
      other is MatchCheckTarget &&
      other.section == section &&
      other.fieldId == fieldId;

  @override
  int get hashCode => Object.hash(section, fieldId);

  @override
  String toString() => 'MatchCheckTarget(${section.name}, $fieldId)';
}

/// The scroll targets the check adds to the audio settings page.
const String kMatchCheckInputModeField = 'party-input-mode';
const String kMatchCheckVoiceProcessingField = 'party-voice-processing';

/// Where [action] leads, or null for one that is done inside the check.
MatchCheckTarget? matchCheckTargetFor(MatchCheckAction action) =>
    switch (action) {
      MatchCheckAction.openAudioSettings => const MatchCheckTarget(
        UserSettingsSection.audioAndVideo,
        'audio',
      ),
      MatchCheckAction.openVoiceProcessing => const MatchCheckTarget(
        UserSettingsSection.audioAndVideo,
        kMatchCheckVoiceProcessingField,
      ),
      MatchCheckAction.openInputMode => const MatchCheckTarget(
        UserSettingsSection.audioAndVideo,
        kMatchCheckInputModeField,
      ),
      MatchCheckAction.openShortcuts => const MatchCheckTarget(
        UserSettingsSection.shortcuts,
      ),
      MatchCheckAction.openVoiceKeys => const MatchCheckTarget(
        UserSettingsSection.partyGaming,
        'party-global-voice-keys',
      ),
      MatchCheckAction.openGameMode => const MatchCheckTarget(
        UserSettingsSection.partyGaming,
        'party-game-mode',
      ),
      MatchCheckAction.openStreamerMode => const MatchCheckTarget(
        UserSettingsSection.lookAndFeel,
        'streamer-mode',
      ),
      MatchCheckAction.requestMicPermission ||
      MatchCheckAction.openMicSystemSettings ||
      MatchCheckAction.playTestSound ||
      MatchCheckAction.unmute ||
      MatchCheckAction.undeafen ||
      MatchCheckAction.retryConnection ||
      MatchCheckAction.resumeGameMode ||
      MatchCheckAction.enableNotifications ||
      MatchCheckAction.openNotificationSystemSettings => null,
    };

/// Lets a Gaming section move the settings window it is shown in to another
/// section. [onNavigateSection] is null where each section is a page of its
/// own, as on phones.
class PartySettingsNavigationScope extends InheritedWidget {
  const PartySettingsNavigationScope({
    required this.onNavigateSection,
    required super.child,
    super.key,
  });

  final MatchCheckNavigateSection? onNavigateSection;

  static MatchCheckNavigateSection? maybeOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<PartySettingsNavigationScope>()
      ?.onNavigateSection;

  @override
  bool updateShouldNotify(PartySettingsNavigationScope oldWidget) =>
      oldWidget.onNavigateSection != onNavigateSection;
}

/// Where the check is open, or null. The window's navigator can be replaced
/// while it is, and the check goes away with it.
NavigatorState? _openIn;

/// Shows the check and returns the settings page the player asked for with
/// one of its buttons, or null. The check is closed by then: it always goes
/// away before the page it leads to appears.
///
/// Only one check is open at a time; a second call while it is returns null
/// right away.
Future<MatchCheckTarget?> openMatchCheck(BuildContext context) async {
  if (_openIn?.mounted ?? false) {
    return null;
  }
  final NavigatorState navigator = Navigator.of(context, rootNavigator: true);
  _openIn = navigator;
  try {
    return await showMatchCheckModal(context);
  } finally {
    if (identical(_openIn, navigator)) {
      _openIn = null;
    }
  }
}

/// Opens the check from the Gaming settings page. [context] must be inside
/// that page, and [onNavigateSection] is the scope's.
///
/// The settings scroll targets are global keys, so a page must never appear
/// a second time over itself: a Gaming target scrolls the page that is
/// already there.
Future<void> openMatchCheckFromSettings(
  BuildContext context, {
  required MatchCheckNavigateSection? onNavigateSection,
}) async {
  final MatchCheckTarget? target = await openMatchCheck(context);
  if (target == null || !context.mounted) {
    return;
  }
  final String? fieldId = target.fieldId;
  if (target.section == UserSettingsSection.partyGaming) {
    if (fieldId != null) {
      UserSettingsSectionScrollKeys.scheduleScrollToField(context, fieldId);
    }
    return;
  }
  if (onNavigateSection != null) {
    onNavigateSection(target.section, fieldId);
    return;
  }
  await UserSettingsModal.show(
    context,
    initialSection: target.section,
    initialFieldId: fieldId,
    sectionOnly: true,
  );
}

/// Opens the check from the call bar, whose menu is closing: everything
/// hangs off the root navigator, because the call bar itself can go away
/// while the check is open.
Future<void> openMatchCheckFromCall() async {
  final BuildContext? context = rootNavigatorKey.currentContext;
  if (context == null || !context.mounted) {
    return;
  }
  final MatchCheckTarget? target = await openMatchCheck(context);
  final BuildContext? settingsContext = rootNavigatorKey.currentContext;
  if (target == null || settingsContext == null || !settingsContext.mounted) {
    return;
  }
  await UserSettingsModal.show(
    settingsContext,
    initialSection: target.section,
    initialFieldId: target.fieldId,
  );
}

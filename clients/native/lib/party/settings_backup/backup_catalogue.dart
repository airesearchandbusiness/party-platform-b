import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/attention/pause_animations_setting.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quick_messages/quick_message.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings_backup/backup_list_policies.dart';

// What a settings file may hold. Saving, loading and the coverage test all
// read this file, so they cannot disagree.

/// `ref.read`, `ref.watch` or `container.read`.
typedef PartyBackupRead = T Function<T>(ProviderListenable<T> provider);

/// Whether two JSON values are the same, inside lists and objects too.
bool partyBackupJsonEquals(Object? a, Object? b) => switch ((a, b)) {
  (final List<Object?> a, final List<Object?> b) =>
    a.length == b.length &&
        a.indexed.every(
          ((int, Object?) e) => partyBackupJsonEquals(e.$2, b[e.$1]),
        ),
  (final Map<Object?, Object?> a, final Map<Object?, Object?> b) =>
    a.length == b.length &&
        a.entries.every(
          (MapEntry<Object?, Object?> e) =>
              b.containsKey(e.key) && partyBackupJsonEquals(e.value, b[e.key]),
        ),
  _ => a == b,
};

/// A checked value: [json] in the form the setting itself stores, and how
/// many entries of a list were left out.
@immutable
final class PartyBackupValue {
  const PartyBackupValue(this.json, {this.droppedEntries = 0});

  final Object? json;
  final int droppedEntries;
}

/// One value a settings file may hold. Not sealed, so a test can supply an
/// item that fails.
abstract interface class PartyBackupItem {
  /// Storage name, also the name in the file.
  String get name;

  /// The current value as JSON, not cleaned.
  Object? readRaw(PartyBackupRead read);

  /// The default value as JSON.
  Object? get defaultJson;

  /// Checks a value from a file (or the current one, when saving). Null when
  /// it is not valid. Strict: nothing is rounded or clamped into range.
  PartyBackupValue? validate(Object? json);

  /// Makes [json] the live value and queues it for storage. [json] is what
  /// [validate] or an earlier [readRaw] returned.
  void write(PartyBackupRead read, Object? json);

  /// Whether [rawRow], the stored row of this item, holds [json], a value
  /// [readRaw] returned.
  bool storedRowMatches(String? rawRow, Object? json);
}

/// A [PartySetting] in a settings file.
base class PartySettingBackupItem implements PartyBackupItem {
  const PartySettingBackupItem(this.setting);

  final PartySetting<Object?> setting;

  @override
  String get name => setting.name;

  @override
  Object? readRaw(PartyBackupRead read) =>
      setting.encode(read(partySettingProvider(setting)));

  @override
  Object? get defaultJson => setting.encode(setting.defaultValue);

  @override
  PartyBackupValue? validate(Object? json) =>
      validateBackupValue(setting, json);

  /// A value equal to the default is written as a reset, so a later change
  /// of the default still reaches this device.
  @override
  void write(PartyBackupRead read, Object? json) {
    final Object? value = _decode(json);
    final PartySettingNotifier<Object?> notifier = read(
      partySettingProvider(setting).notifier,
    );
    if (setting.isDefault(value)) {
      notifier.reset();
    } else {
      notifier.set(value);
    }
  }

  @override
  bool storedRowMatches(String? rawRow, Object? json) =>
      setting.isDefault(_decode(json))
      ? rawRow == null
      : _rowEquals(rawRow, json);

  Object? _decode(Object? json) {
    final Object? value = setting.decode(json);
    if (value == null) {
      throw ArgumentError.value(json.runtimeType, name, 'Not a valid value');
    }
    return setting.normalize(value);
  }
}

/// The quick messages. A file holds only their texts, in order.
///
/// Their ids mean nothing on another device, and the key a message is on is
/// a shortcut, which no file holds. So a file can neither put a message on a
/// key nor pass one off as the message a key already sends.
final class QuickMessagesBackupItem extends PartySettingBackupItem {
  const QuickMessagesBackupItem() : super(kQuickMessages);

  /// Takes texts, and stored messages for their text alone. An entry that is
  /// neither is dropped by itself: the other texts are still worth having.
  @override
  PartyBackupValue? validate(Object? json) {
    if (json is! List<Object?> || json.length > kPartyBackupMaxListRows) {
      return null;
    }
    final List<String> texts = <String>[
      for (final Object? row in json)
        if (row case final String text || {'text': final String text}) text,
    ];
    final PartyBackupValue? value = super.validate(texts);
    if (value == null || (texts.isEmpty && json.isNotEmpty)) {
      return null;
    }
    return PartyBackupValue(
      value.json,
      droppedEntries: value.droppedEntries + json.length - texts.length,
    );
  }

  /// A text that is already here keeps its message, with its key; any other
  /// becomes a new message without one. Stored messages, which an undo
  /// brings back, are written as they were.
  @override
  void write(PartyBackupRead read, Object? json) {
    final Map<String, QuickMessage> here = <String, QuickMessage>{
      for (final QuickMessage message in read(
        partySettingProvider(kQuickMessages),
      ))
        message.text: message,
    };
    super.write(read, <Object?>[
      for (final Object? row in json! as List<Object?>)
        if (row is String)
          (here[row] ??
                  QuickMessage(id: read(quickMessageIdProvider)(), text: row))
              .toJson()
        else
          row,
    ]);
  }
}

/// "Pause GIFs and animated images when Party is not focused": a device flag
/// outside the Gaming page with a notifier of its own.
final class PauseAnimationsBackupItem implements PartyBackupItem {
  const PauseAnimationsBackupItem();

  @override
  String get name => kPauseAnimationsWhenUnfocusedSetting.name;

  @override
  Object? readRaw(PartyBackupRead read) =>
      read(pauseAnimationsWhenUnfocusedProvider);

  @override
  Object? get defaultJson => kPauseAnimationsWhenUnfocusedSetting.defaultValue;

  @override
  PartyBackupValue? validate(Object? json) =>
      json is bool ? PartyBackupValue(json) : null;

  @override
  void write(PartyBackupRead read, Object? json) => read(
    pauseAnimationsWhenUnfocusedProvider.notifier,
  ).set(enabled: json! as bool);

  /// The notifier has no reset, so even the default leaves a row.
  @override
  bool storedRowMatches(String? rawRow, Object? json) =>
      _rowEquals(rawRow, json);
}

bool _rowEquals(String? rawRow, Object? json) {
  if (rawRow == null) {
    return false;
  }
  try {
    return partyBackupJsonEquals(jsonDecode(rawRow), json);
  } on FormatException {
    return false;
  }
}

/// Checks [json] as a value of [setting]. Unlike [PartySetting.decode],
/// which rounds, and [PartySetting.normalize], which clamps, anything out of
/// place makes the value invalid: 80.0 is a whole number, 80.6 is not.
PartyBackupValue? validateBackupValue(
  PartySetting<Object?> setting,
  Object? json,
) {
  final PartyBackupListPolicy? policy = kPartyBackupListPolicies[setting.name];
  if (policy != null) {
    return _validateList(setting, policy, json);
  }
  switch (setting) {
    case PartyBoolSetting():
      return json is bool ? PartyBackupValue(json) : null;
    case PartyIntSetting(:final int min, :final int max):
      return json is num &&
              json.isFinite &&
              json == json.roundToDouble() &&
              json >= min &&
              json <= max
          ? PartyBackupValue(json.toInt())
          : null;
    case PartyDoubleSetting(:final double min, :final double max):
      return json is num && json.isFinite && json >= min && json <= max
          ? PartyBackupValue(setting.encode(setting.coerce(json)))
          : null;
    case PartyEnumSetting<Enum>():
      return setting.decode(json) == null ? null : PartyBackupValue(json);
    case _:
      return null;
  }
}

PartyBackupValue? _validateList(
  PartySetting<Object?> setting,
  PartyBackupListPolicy policy,
  Object? json,
) {
  if (json is! List<Object?> || json.any((Object? row) => row is! String)) {
    return null;
  }
  final PartyBackupListResult? result = policy(json.cast<String>());
  // A list of nothing but rubbish is damaged; reading it as "empty" would
  // wipe the player's own list.
  if (result == null ||
      (json.isNotEmpty && result.values.isEmpty) ||
      setting.decode(result.values) == null) {
    return null;
  }
  return PartyBackupValue(result.values, droppedEntries: result.dropped);
}

/// Why a stored name never goes into a settings file.
enum PartyBackupExclusion {
  /// State of the moment, not a choice: loading must not switch it on.
  momentary,

  /// A history of what ran on this PC.
  deviceHistory,

  /// Names hardware of this PC.
  deviceIdentity,

  /// Whether a question was asked already.
  promptBookkeeping,

  /// Holds an account, a channel or a server.
  accountData,
}

/// Every `party_` storage name that stays out of settings files. A key that
/// ends in "." covers every name that starts with it.
const Map<String, PartyBackupExclusion> kPartyBackupExclusions =
    <String, PartyBackupExclusion>{
      'party_game_mode_on': PartyBackupExclusion.momentary,
      'party_now_playing_seen': PartyBackupExclusion.deviceHistory,
      'party_now_playing_record': PartyBackupExclusion.accountData,
      'party_preferred_audio_devices': PartyBackupExclusion.deviceIdentity,
      'party_global_default_keys_prompt_shown':
          PartyBackupExclusion.promptBookkeeping,
      'party_global_default_keys_prompt_attempts':
          PartyBackupExclusion.promptBookkeeping,
      'party_last_voice_channel': PartyBackupExclusion.accountData,
      'party_last_voice_dismissed_at_ms': PartyBackupExclusion.accountData,
      'party_recent_voice_channels': PartyBackupExclusion.accountData,
      'party_push_cue.': PartyBackupExclusion.accountData,
      'party_recent_squad': PartyBackupExclusion.accountData,
      'party_play_reminders': PartyBackupExclusion.accountData,
      'party_message_reminders': PartyBackupExclusion.accountData,
      'party_team_picker_lists': PartyBackupExclusion.accountData,
      'party_quick_message_pinned_channel': PartyBackupExclusion.accountData,
      'party_squad_watch_list': PartyBackupExclusion.accountData,
    };

/// Why [name] is excluded, or null when it is not.
PartyBackupExclusion? partyBackupExclusionOf(String name) {
  for (final MapEntry<String, PartyBackupExclusion> entry
      in kPartyBackupExclusions.entries) {
    if (entry.key.endsWith('.')
        ? name.startsWith(entry.key)
        : name == entry.key) {
      return entry.value;
    }
  }
  return null;
}

/// Settings whose row shows only on Windows although their section shows on
/// every desktop. Elsewhere they are neither saved nor loaded; a file from a
/// Mac would otherwise reset a choice made on Windows.
const Set<String> kPartyBackupWindowsOnlyNames = <String>{
  'party_game_mode_auto_fullscreen',
};

/// The same for settings whose row shows only on a computer: a file from a
/// phone would otherwise carry an untouched default over a PC's choice.
const Set<String> kPartyBackupDesktopOnlyNames = <String>{
  'party_quick_message_destination',
};

/// Why a loaded value starts unticked in the preview.
enum PartyBackupReviewReason {
  /// Friends would see something new about the game being played.
  friendsSee,

  /// Keys or mouse buttons would work while another app is in front.
  systemWideInput,

  /// Party would join voice by itself.
  joinsVoice,

  /// Keys would send messages to other people, or to another place.
  sendsMessages,
}

/// Settings with an effect outside Party's own window. A switch here needs
/// review only when the load turns it on; anything else on any change, except
/// to its value in [kPartyBackupReviewOffValues].
const Map<String, PartyBackupReviewReason> kPartyBackupReview =
    <String, PartyBackupReviewReason>{
      'party_now_playing_enabled': PartyBackupReviewReason.friendsSee,
      'party_now_playing_existing_status': PartyBackupReviewReason.friendsSee,
      'party_now_playing_renames': PartyBackupReviewReason.friendsSee,
      // Removing an entry can show an app the player had hidden.
      'party_now_playing_ignored': PartyBackupReviewReason.friendsSee,
      'party_global_voice_keys': PartyBackupReviewReason.systemWideInput,
      'party_global_default_keys_confirmed':
          PartyBackupReviewReason.systemWideInput,
      'party_global_mouse_buttons': PartyBackupReviewReason.systemWideInput,
      'party_rejoin_voice_on_launch': PartyBackupReviewReason.joinsVoice,
      // Keys the player set up earlier could start to send. The messages
      // themselves need no review: they arrive without a key.
      'party_quick_message_destination': PartyBackupReviewReason.sendsMessages,
    };

/// The value that turns a choice in [kPartyBackupReview] off.
const Map<String, String> kPartyBackupReviewOffValues = <String, String>{
  'party_quick_message_destination': 'none',
};

/// Whether [setting] may go into a settings file at all, on some platform.
/// Fails closed: a list or a custom type needs a policy in
/// [kPartyBackupListPolicies].
bool isPartyBackupPortable(PartySetting<Object?> setting) =>
    partyBackupExclusionOf(setting.name) == null &&
    (kPartyBackupListPolicies.containsKey(setting.name) ||
        switch (setting) {
          PartyBoolSetting() ||
          PartyNumberSetting<num>() ||
          PartyEnumSetting<Enum>() => true,
          _ => false,
        });

bool _isPortableHere(PartySetting<Object?> setting) =>
    isPartyBackupPortable(setting) &&
    (!kPartyBackupWindowsOnlyNames.contains(setting.name) ||
        defaultTargetPlatform == TargetPlatform.windows) &&
    (!kPartyBackupDesktopOnlyNames.contains(setting.name) ||
        const <TargetPlatform>{
          TargetPlatform.windows,
          TargetPlatform.macOS,
          TargetPlatform.linux,
        }.contains(defaultTargetPlatform));

/// A section of the settings file and of the preview.
@immutable
final class PartyBackupGroup {
  const PartyBackupGroup({
    required this.id,
    required this.title,
    required this.items,
  });

  /// The id of the settings section, for people who open the file. Loading
  /// finds a setting by its own name, so a setting may move section.
  final String id;

  final PartySettingsText title;
  final List<PartyBackupItem> items;
}

/// Id of the group for settings outside the Gaming page.
const String kPartyBackupOtherGroupId = 'other';

String _otherTitle(FluxerLocalizations l10n, String productName) =>
    l10n.partySettingsBackupGroupOther;

/// What can be saved and loaded on this device: one group per section shown
/// here, in page order, then the settings outside the page. Hidden sections
/// are left out, so a phone's file cannot carry untouched desktop defaults
/// over a PC's choices.
List<PartyBackupGroup> partyBackupGroups() {
  final Set<String> seen = <String>{};
  return <PartyBackupGroup>[
    for (final PartySettingsEntry entry in visiblePartyGamingSettingsEntries())
      PartyBackupGroup(
        id: entry.id,
        title: entry.title,
        items: <PartyBackupItem>[
          for (final PartySetting<Object?> setting in entry.settings)
            if (_isPortableHere(setting) && seen.add(setting.name))
              if (setting.name == kQuickMessages.name)
                const QuickMessagesBackupItem()
              else
                PartySettingBackupItem(setting),
        ],
      ),
    PartyBackupGroup(
      id: kPartyBackupOtherGroupId,
      title: _otherTitle,
      items: <PartyBackupItem>[
        if (isPauseAnimationsWhenUnfocusedAvailable &&
            seen.add(kPauseAnimationsWhenUnfocusedSetting.name))
          const PauseAnimationsBackupItem(),
      ],
    ),
  ].where((PartyBackupGroup group) => group.items.isNotEmpty).toList();
}

/// [partyBackupGroups], replaceable in tests. A function, because what is
/// visible may change while Party runs.
final Provider<List<PartyBackupGroup> Function()> partyBackupGroupsProvider =
    Provider<List<PartyBackupGroup> Function()>(
      (Ref ref) => partyBackupGroups,
      name: 'partyBackupGroups',
    );

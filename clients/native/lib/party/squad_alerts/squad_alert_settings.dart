import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_text.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Whether squad alerts are on. On by default: with an empty list nothing
/// happens, so choosing a person or a channel is the opt-in.
const PartyBoolSetting kSquadAlertsEnabled = PartyBoolSetting(
  'party_squad_alerts_enabled',
  defaultValue: true,
);

/// Whether alerts also come during Game mode instead of waiting for its end.
const PartyBoolSetting kSquadAlertsInGameMode = PartyBoolSetting(
  'party_squad_alerts_in_game_mode',
  defaultValue: false,
);

/// The most friends offered at once; typing narrows them down.
const int kSquadFriendSuggestionsMax = 8;

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partySquadAlertTitle;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partySquadAlertDescription;
String _squadTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partySquadAlertSearchSquad;
String _onlineTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partySquadAlertSearchFriendsOnline;
String _voiceTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partySquadAlertSearchVoiceAlert;

/// Why the list was not changed, for the player.
String squadWatchRejectionText(
  FluxerLocalizations l10n,
  SquadWatchRejection rejection,
) => switch (rejection) {
  SquadWatchRejection.peopleFull => l10n.partySquadAlertPeopleFull(
    kSquadWatchPeopleMax,
  ),
  SquadWatchRejection.channelsFull => l10n.partySquadAlertChannelsFull(
    kSquadWatchChannelsMax,
  ),
  SquadWatchRejection.duplicate => l10n.partySquadAlertDuplicate,
  SquadWatchRejection.self => l10n.partySquadAlertSelf,
  SquadWatchRejection.invalid => l10n.partySquadAlertInvalid,
};

/// Turns the feature on if it is off, for a player who just asked for an
/// alert. Returns whether it was off.
bool switchOnSquadAlerts(ProviderContainer container) {
  if (container.read(partySettingProvider(kSquadAlertsEnabled))) {
    return false;
  }
  container.read(partySettingProvider(kSquadAlertsEnabled).notifier).set(true);
  return true;
}

/// The rows of the squad alerts section.
List<Widget> squadAlertSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySwitchSetting(
      setting: kSquadAlertsEnabled,
      label: l10n.partySquadAlertSwitchLabel,
    ),
    PartySwitchSetting(
      setting: kSquadAlertsInGameMode,
      label: l10n.partySquadAlertGameModeLabel,
      description: l10n.partySquadAlertGameModeDescription,
    ),
    const SquadWatchEditor(),
  ];
}

/// Shows who and what is watched, adds friends and removes anything.
class SquadWatchEditor extends ConsumerStatefulWidget {
  const SquadWatchEditor({super.key});

  @override
  ConsumerState<SquadWatchEditor> createState() => _SquadWatchEditorState();
}

class _SquadWatchEditorState extends ConsumerState<SquadWatchEditor> {
  final TextEditingController _filter = TextEditingController();
  final FocusNode _filterFocus = FocusNode();

  /// Around each Remove button, by the id it removes.
  final Map<String, FocusNode> _removeScopes = <String, FocusNode>{};

  /// What the last action did, for the live region.
  String? _status;
  bool _statusIsError = false;

  @override
  void dispose() {
    _filter.dispose();
    _filterFocus.dispose();
    for (final FocusNode node in _removeScopes.values) {
      node.dispose();
    }
    super.dispose();
  }

  FocusNode _removeScope(String id) => _removeScopes[id] ??= FocusNode(
    debugLabel: 'squadWatchRemove',
    canRequestFocus: false,
    skipTraversal: true,
  );

  void _add(Friend friend, String name) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final SquadWatchRejection? rejection = ref
        .read(squadWatchListProvider.notifier)
        .edit(
          SquadWatchAddPerson(
            SquadWatchedPerson(userId: friend.id, name: friend.displayName),
          ),
        );
    // Said here too: the switch is above and can be out of view.
    final bool switchedOn =
        rejection == null && switchOnSquadAlerts(ref.container);
    setState(() {
      _statusIsError = rejection != null;
      _status = rejection != null
          ? squadWatchRejectionText(l10n, rejection)
          : switchedOn
          ? l10n.partySquadAlertAddedPersonSwitchedOn(name)
          : l10n.partySquadAlertListAdded(name);
      if (rejection == null) {
        _filter.clear();
      }
    });
    // The pressed button is gone; the field is where the next one starts.
    _filterFocus.requestFocus();
  }

  void _remove(SquadWatchEdit edit, String id, String name) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<String> before = _ids(ref.read(squadWatchListProvider));
    final int index = before.indexOf(id);
    ref.read(squadWatchListProvider.notifier).edit(edit);
    setState(() {
      _statusIsError = false;
      _status = l10n.partySquadAlertListRemoved(name);
    });
    final String? nextId = index >= 0 && index + 1 < before.length
        ? before[index + 1]
        : null;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _removeScopes.remove(id)?.dispose();
      final FocusNode? next =
          _removeScopes[nextId]?.traversalDescendants.firstOrNull;
      (next ?? _filterFocus).requestFocus();
    });
  }

  static List<String> _ids(SquadWatchList watch) => <String>[
    for (final SquadWatchedPerson p in watch.people) p.userId,
    for (final SquadWatchedChannel c in watch.channels) c.channelId,
  ];

  /// The friends by id, or loading: right after signing in the local list is
  /// empty until the gateway is ready, which does not mean "no friends".
  AsyncValue<Map<String, Friend>> _friends() {
    final AsyncValue<List<Friend>> list = ref.watch(friendsListProvider);
    final bool ready = ref.watch(gatewayReadyProvider);
    return switch (list) {
      AsyncValue<List<Friend>>(hasError: true, :final Object error) =>
        AsyncValue<Map<String, Friend>>.error(
          error,
          list.stackTrace ?? StackTrace.empty,
        ),
      AsyncValue<List<Friend>>(:final List<Friend> value?)
          when value.isNotEmpty || ready =>
        AsyncValue<Map<String, Friend>>.data(<String, Friend>{
          for (final Friend f in value)
            if (f.friendStatus == FriendStatus.accepted) f.id: f,
        }),
      _ => const AsyncValue<Map<String, Friend>>.loading(),
    };
  }

  String _personName(FluxerLocalizations l10n, Iterable<String> candidates) {
    for (final String raw in candidates) {
      final String name = cleanSquadName(raw, max: kSquadPersonNameMax);
      if (name.isNotEmpty) {
        return name;
      }
    }
    return l10n.partySquadAlertUnknownPerson;
  }

  /// Friends who can still be added and match the field, by name.
  List<(Friend, String)> _suggestions(
    FluxerLocalizations l10n,
    Map<String, Friend> friends,
    SquadWatchList watch,
  ) {
    final String query = _filter.text.trim().toLowerCase();
    return <(Friend, String)>[
      for (final Friend friend in friends.values)
        if (!watch.watchesPerson(friend.id) &&
            (query.isEmpty ||
                friend.displayName.toLowerCase().contains(query) ||
                friend.username.toLowerCase().contains(query)))
          (
            friend,
            _personName(l10n, <String>[friend.displayName, friend.username]),
          ),
    ]..sort(
      ((Friend, String) a, (Friend, String) b) =>
          a.$2.toLowerCase().compareTo(b.$2.toLowerCase()),
    );
  }

  Widget _friendPicker(
    FluxerLocalizations l10n,
    AsyncValue<Map<String, Friend>> friends,
    SquadWatchList watch,
    TextStyle noteStyle,
  ) {
    final layout = context.layout;
    switch (friends) {
      case AsyncError<Map<String, Friend>>():
        return Wrap(
          spacing: layout.s2,
          runSpacing: layout.s2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            Text(l10n.partySquadAlertFriendsError, style: noteStyle),
            FluxerButton.secondary(
              label: l10n.retry,
              fitContent: true,
              onPressed: () => ref.invalidate(friendsListProvider),
            ),
          ],
        );
      case AsyncData<Map<String, Friend>>(:final Map<String, Friend> value):
        final List<(Friend, String)> matches = _suggestions(l10n, value, watch);
        if (matches.isEmpty) {
          return Text(
            _filter.text.trim().isNotEmpty
                ? l10n.partySquadAlertFriendsNoMatch
                : value.isEmpty
                ? l10n.partySquadAlertFriendsNone
                : l10n.partySquadAlertFriendsAllAdded,
            style: noteStyle,
          );
        }
        return Wrap(
          spacing: layout.s2,
          runSpacing: layout.s2,
          children: <Widget>[
            for (final (Friend friend, String name) in matches.take(
              kSquadFriendSuggestionsMax,
            ))
              FluxerButton.secondary(
                key: ValueKey<String>('squad-add-${friend.id}'),
                label: name,
                semanticLabel: l10n.partySquadAlertAddFriendLabel(name),
                icon: PhosphorIconsBold.plus,
                size: FluxerButtonSize.small,
                fitContent: true,
                onPressed: () => _add(friend, name),
              ),
          ],
        );
      default:
        return Text(l10n.partySquadAlertFriendsLoading, style: noteStyle);
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final SquadWatchList watch = ref.watch(squadWatchListProvider);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    final AsyncValue<Map<String, Friend>> friends = _friends();
    final Map<String, Friend>? known = friends.value;
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;
    final TextStyle headingStyle = textStyles.label.copyWith(
      color: colors.textSecondary,
      fontWeight: FontWeight.bold,
    );
    final TextStyle noteStyle = textStyles.bodySmall.copyWith(
      color: colors.textPrimaryMuted,
    );
    final String? status = _status;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          l10n.partySquadAlertCounts(
            watch.people.length,
            kSquadWatchPeopleMax,
            watch.channels.length,
            kSquadWatchChannelsMax,
          ),
          style: headingStyle,
        ),
        SizedBox(height: layout.s2),
        FluxerInput(
          controller: _filter,
          focusNode: _filterFocus,
          label: l10n.partySquadAlertAddFriend,
          hint: l10n.partySquadAlertAddFriendHint,
          autocorrect: false,
          enableSuggestions: false,
          onChanged: (_) => setState(() => _status = null),
        ),
        SizedBox(height: layout.s2),
        _friendPicker(l10n, friends, watch, noteStyle),
        // Announced by screen readers when it appears or changes.
        Semantics(
          liveRegion: true,
          child: status == null
              ? const SizedBox.shrink()
              : Padding(
                  padding: EdgeInsets.only(top: layout.s2),
                  child: Text(
                    status,
                    style: textStyles.bodySmall.copyWith(
                      color: _statusIsError
                          ? colors.textDanger
                          : colors.textSecondary,
                    ),
                  ),
                ),
        ),
        SizedBox(height: layout.s3),
        Text(l10n.partySquadAlertChannelHint, style: noteStyle),
        if (watch.people.isNotEmpty) ...<Widget>[
          SizedBox(height: layout.s3),
          Text(l10n.partySquadAlertPeopleHeading, style: headingStyle),
          for (final SquadWatchedPerson person in watch.people)
            _buildPerson(l10n, person, known),
        ],
        if (watch.channels.isNotEmpty) ...<Widget>[
          SizedBox(height: layout.s3),
          Text(l10n.partySquadAlertChannelsHeading, style: headingStyle),
          for (final SquadWatchedChannel channel in watch.channels)
            _buildChannel(l10n, channel),
        ],
        SizedBox(height: layout.s3),
        Text(l10n.partySquadAlertPrivacy(productName), style: noteStyle),
      ],
    );
  }

  Widget _buildPerson(
    FluxerLocalizations l10n,
    SquadWatchedPerson person,
    Map<String, Friend>? known,
  ) {
    final Friend? friend = known?[person.userId];
    final String name = _personName(l10n, <String>[
      ?friend?.displayName,
      person.name,
    ]);
    return _WatchedRow(
      key: ValueKey<String>('squad-watch-${person.userId}'),
      name: name,
      note: known != null && friend == null
          ? l10n.partySquadAlertNoLongerFriend
          : null,
      removeLabel: l10n.partySquadAlertRemoveLabel(name),
      focusScope: _removeScope(person.userId),
      onRemove: () =>
          _remove(SquadWatchRemovePerson(person.userId), person.userId, name),
    );
  }

  Widget _buildChannel(FluxerLocalizations l10n, SquadWatchedChannel watched) {
    final AsyncValue<Channel?> live = ref.watch(
      channelByIdProvider(watched.channelId),
    );
    String name = cleanSquadName(
      live.value?.name ?? '',
      max: kSquadPlaceNameMax,
    );
    if (name.isEmpty) {
      name = cleanSquadName(watched.name, max: kSquadPlaceNameMax);
    }
    if (name.isEmpty) {
      name = l10n.partySquadAlertUnknownChannel;
    }
    final String guildName = cleanSquadName(
      watched.guildName,
      max: kSquadPlaceNameMax,
    );
    final String label = '#$name';
    return _WatchedRow(
      key: ValueKey<String>('squad-watch-${watched.channelId}'),
      name: label,
      detail: guildName.isEmpty ? null : guildName,
      note: live.hasValue && live.value == null
          ? l10n.partySquadAlertChannelMissing
          : null,
      removeLabel: l10n.partySquadAlertRemoveLabel(label),
      focusScope: _removeScope(watched.channelId),
      onRemove: () => _remove(
        SquadWatchRemoveChannel(watched.channelId),
        watched.channelId,
        label,
      ),
    );
  }
}

/// One watched person or channel with its Remove button. The text wraps, so
/// it fits a narrow window and large text.
class _WatchedRow extends StatefulWidget {
  const _WatchedRow({
    required this.name,
    required this.removeLabel,
    required this.focusScope,
    required this.onRemove,
    this.detail,
    this.note,
    super.key,
  });

  final String name;
  final String? detail;
  final String? note;
  final String removeLabel;
  final FocusNode focusScope;
  final VoidCallback onRemove;

  @override
  State<_WatchedRow> createState() => _WatchedRowState();
}

class _WatchedRowState extends State<_WatchedRow> {
  bool _removeFocused = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;
    final TextStyle smallStyle = textStyles.bodySmall.copyWith(
      color: colors.textPrimaryMuted,
    );
    return Padding(
      padding: EdgeInsets.only(top: layout.s2),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  widget.name,
                  style: textStyles.bodyMedium.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                if (widget.detail case final String detail)
                  Text(detail, style: smallStyle),
                if (widget.note case final String note)
                  Text(note, style: smallStyle),
              ],
            ),
          ),
          SizedBox(width: layout.s2),
          Focus(
            focusNode: widget.focusScope,
            canRequestFocus: false,
            skipTraversal: true,
            onFocusChange: (bool focused) =>
                setState(() => _removeFocused = focused),
            // One node per button that says what it removes; the tooltip and
            // the button would otherwise both add the label. It has to pass
            // the button's focus on itself, or a screen reader could not say
            // which Remove button focus moved to.
            child: Semantics(
              container: true,
              excludeSemantics: true,
              button: true,
              focusable: true,
              focused: _removeFocused,
              onFocus: () => widget.focusScope.traversalDescendants.firstOrNull
                  ?.requestFocus(),
              label: widget.removeLabel,
              onTap: widget.onRemove,
              child: FluxerButton.desktop(
                icon: PhosphorIconsBold.x,
                semanticLabel: widget.removeLabel,
                showTooltip: true,
                circle: true,
                extent: 32,
                iconSize: 14,
                onPressed: widget.onRemove,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The squad alerts section of the Gaming settings page (desktop: a phone in
/// the background does not hold the connection that would tell it).
const PartySettingsEntry kSquadAlertsSettingsEntry = PartySettingsEntry(
  id: 'party-squad-alerts',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[_squadTerm, _onlineTerm, _voiceTerm],
  settings: <PartySetting<Object?>>[
    kSquadAlertsEnabled,
    kSquadAlertsInGameMode,
  ],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  builder: squadAlertSettingsRows,
);

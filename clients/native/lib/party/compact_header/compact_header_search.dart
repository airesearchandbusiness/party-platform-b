import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_icon_button.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/compact_header/compact_header_scope.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// The Search button that stands in for the search field when the header
/// is too narrow for it. Pressing it (or the search shortcut) opens the
/// field across the whole header row, with a Close search button.
class PartyCollapsedHeaderSearch extends StatelessWidget {
  const PartyCollapsedHeaderSearch({super.key});

  @override
  Widget build(BuildContext context) {
    final PartyHeaderBar? bar = PartyHeaderBarScope.maybeOf(context);
    return ChannelHeaderIconButton(
      key: kPartyHeaderSearchButtonKey,
      icon: PhosphorIconsBold.magnifyingGlass,
      label: FluxerLocalizations.of(context).uiSearch,
      keybindAction: KeybindAction.miscSearch,
      onPressed: () => bar?.expandSearch(),
    );
  }
}

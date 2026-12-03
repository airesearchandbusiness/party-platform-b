import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// Resolves a user-visible string. [productName] is the instance's product
/// name, for strings that use the `{productName}` placeholder.
typedef PartySettingsText =
    String Function(FluxerLocalizations l10n, String productName);

/// Builds the rows of one section. Return an empty list to hide the section,
/// for example when every row depends on a capability this device lacks.
typedef PartySettingsRowsBuilder =
    List<Widget> Function(BuildContext context, WidgetRef ref);

/// The two platform families Party ships for.
enum PartySettingsPlatform {
  /// Windows (and the other desktop builds).
  desktop,

  /// Android (and the other phone builds).
  mobile,
}

/// Both platforms; the default for [PartySettingsEntry.platforms].
const Set<PartySettingsPlatform> kAllPartySettingsPlatforms =
    <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
      PartySettingsPlatform.mobile,
    };

/// One section of the Gaming settings page, contributed by one package.
///
/// Declare it as a `const` in the package's own file and add it, on one
/// line, to `partyGamingSettingsRegistry`. The page wraps the rows in the
/// standard settings section (header, description, spacing, phone grouping),
/// settings search finds it by [title], [description] and [searchTerms], and
/// the page's reset action resets [settings].
@immutable
final class PartySettingsEntry {
  const PartySettingsEntry({
    required this.id,
    required this.title,
    required this.builder,
    this.description,
    this.searchTerms = const <PartySettingsText>[],
    this.settings = const <PartySetting<Object?>>[],
    this.platforms = kAllPartySettingsPlatforms,
  });

  /// Stable kebab-case id starting with `party-`. Used as the scroll target
  /// for search results and as the section's outline anchor.
  final String id;

  /// Section heading.
  final PartySettingsText title;

  /// Optional line under the heading.
  final PartySettingsText? description;

  /// Extra words that find this section in settings search, typically the
  /// labels of its rows.
  final List<PartySettingsText> searchTerms;

  /// Every setting shown by this section; the page's reset action returns
  /// them to their defaults.
  final List<PartySetting<Object?>> settings;

  /// Where the section appears. Set to one platform for features that only
  /// exist there.
  final Set<PartySettingsPlatform> platforms;

  /// Builds the section's rows; must be a top-level or static function.
  final PartySettingsRowsBuilder builder;

  bool isAvailableOn(PartySettingsPlatform platform) =>
      platforms.contains(platform);
}

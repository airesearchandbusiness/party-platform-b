import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/instance/instance_endpoint_normalizer.dart';

/// Where the client's help, release and legal links lead in Party.
///
/// Every value here is a page Party actually publishes (its source
/// repository and its releases), or `null` where Party has no page of its
/// own. A `null` link hides its entry: the player never lands on another
/// company's terms, privacy policy or feedback board.
abstract final class PartyLinks {
  /// Release notes for the app the player is running: Party's releases page,
  /// which lists what changed in each build. Replaces upstream's patch notes
  /// on fluxer.com ("What's new" in settings).
  static const String releaseNotes = InstanceConstants.appReleasesUrl;

  /// A link the accessibility preview shows as its sample. It is Party's own
  /// repository so the sample never advertises another service.
  static const String linkPreviewExample = InstanceConstants.helpCenterUrl;

  /// The privacy policy of the app itself, shown on self-hosted instances
  /// next to the instance's own policy. Party's privacy notice covers Party's
  /// instance and is linked as that instance's policy; there is none for the
  /// app alone, so the entry stays hidden instead of opening upstream's.
  static const String? appPrivacyPolicy = null;

  /// Where "Give feedback" leads. Party has no documented feedback board
  /// (Help already opens the repository), so the entry stays hidden.
  static const String? feedback = null;

  /// Party has no Labs community; the upstream invite would resolve on
  /// Party's own instance and join whatever happens to use that code.
  static const bool hasLabsCommunity = false;
}

/// The terms or privacy page for an instance.
///
/// An instance's own published page always wins. When it publishes none,
/// Party's own instance links [partyPage]. Any other instance gets `null` and
/// its entry is hidden: neither Party's pages nor Fluxer's, which upstream fell
/// back to, govern somebody else's server.
///
/// Instances are compared by origin: accounts from earlier builds have Party's
/// server stored as `/api`, as it advertises itself, instead of `/api/v1`.
String? partyInstanceLegalUrl(
  String? configured, {
  required String apiBaseUrl,
  required String partyPage,
}) {
  final String url = configured?.trim() ?? '';
  if (url.isNotEmpty) {
    return url;
  }
  return const InstanceEndpointNormalizer().isDefaultInstanceInput(apiBaseUrl)
      ? partyPage
      : null;
}

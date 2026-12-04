import 'package:fluxer_app/core/instance/instance_constants.dart';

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
  /// next to the instance's own policy. Party publishes none, so the entry
  /// stays hidden instead of opening upstream's policy for its own app.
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
/// Only the instance's own published page is used. When it publishes none,
/// the result is `null` and the entry is hidden; upstream fell back to
/// Fluxer's pages, which do not govern a Party server.
String? partyInstanceLegalUrl(String? configured) {
  final String? url = configured?.trim();
  if (url == null || url.isEmpty) {
    return null;
  }
  return url;
}

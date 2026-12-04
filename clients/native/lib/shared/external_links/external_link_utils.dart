import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

/// Domains whose links open without the external-link warning. Upstream
/// lists Fluxer's own domains here, including fluxerusercontent.com, which
/// serves files any Fluxer user uploads. None of them is Party's instance,
/// so in Party they get the same warning as any other site.
const implicitlyTrustedDomains = <String>[];

bool trustAllDomains(List<String> trustedDomains) {
  return trustedDomains.contains('*');
}

bool isTrustedDomain(
  String hostname, {
  required List<String> trustedDomains,
  String currentHostname = '',
}) {
  if (hostname.isEmpty) {
    return false;
  }

  if (trustAllDomains(trustedDomains)) {
    return true;
  }

  if (currentHostname.isNotEmpty && hostname == currentHostname) {
    return true;
  }

  for (final pattern in implicitlyTrustedDomains) {
    if (matchesDomainPattern(hostname, pattern)) {
      return true;
    }
  }

  for (final pattern in trustedDomains) {
    if (matchesDomainPattern(hostname, pattern)) {
      return true;
    }
  }

  return false;
}

bool matchesDomainPattern(String hostname, String pattern) {
  if (pattern.startsWith('*.')) {
    final baseDomain = pattern.substring(2);
    return hostname == baseDomain || hostname.endsWith('.$baseDomain');
  }

  return hostname == pattern;
}

String trustedDomainsDescription({
  required FluxerLocalizations l10n,
  required bool trustAll,
  required int trustedCount,
}) {
  if (trustAll) {
    return l10n.externalLinkTrustedAllDescription;
  }

  if (trustedCount > 0) {
    return l10n.externalLinkTrustedDomainsDescription(trustedCount);
  }

  return l10n.externalLinkTrustAllDisabledDescription;
}

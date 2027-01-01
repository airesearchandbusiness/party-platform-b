/// The decoded path segments of [uri], null when an escape is not valid
/// UTF-8. Uri.tryParse accepts such a link and `pathSegments` then throws.
List<String>? decodePathSegments(Uri uri) {
  try {
    return uri.pathSegments;
  } on FormatException {
    return null;
  }
}

/// The decoded query of [uri], null as in [decodePathSegments].
Map<String, String>? decodeQueryParameters(Uri uri) {
  try {
    return uri.queryParameters;
  } on FormatException {
    return null;
  }
}

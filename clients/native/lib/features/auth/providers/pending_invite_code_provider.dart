import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pending_invite_code_provider.g.dart';

/// The invite of whoever signs in next. Only registering sends it; otherwise
/// the startup after the sign-in takes it and opens it for that account.
@Riverpod(keepAlive: true)
class PendingInviteCode extends _$PendingInviteCode {
  String? _apiBaseUrl;

  @override
  String? build() => null;

  /// [apiBaseUrl] names the server the invite was pasted for. A link does not
  /// say which server it is for.
  void store(String code, {String? apiBaseUrl}) {
    _apiBaseUrl = apiBaseUrl;
    state = code;
  }

  /// The code, unless it was pasted for a server other than [apiBaseUrl].
  String? codeFor(String apiBaseUrl) =>
      _apiBaseUrl == null || _apiBaseUrl == apiBaseUrl ? state : null;

  void dropPasted() {
    if (_apiBaseUrl != null) {
      clear();
    }
  }

  void clear() {
    _apiBaseUrl = null;
    state = null;
  }
}

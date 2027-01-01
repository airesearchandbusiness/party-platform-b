import 'package:fluxer_app/features/auth/domain/auth_session.dart';

sealed class RegistrationResult {
  const RegistrationResult();
}

class RegistrationSuccess extends RegistrationResult {
  final AuthSession session;

  /// The community the invite made the new account a member of.
  final String? joinedGuildId;
  const RegistrationSuccess(this.session, {this.joinedGuildId});
}

class RegistrationPendingApproval extends RegistrationResult {
  final String userId;
  const RegistrationPendingApproval(this.userId);
}

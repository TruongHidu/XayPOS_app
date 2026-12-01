import '../../../../core/auth/app_session.dart';
import '../../../../core/errors/account_deletion_pending.dart';

enum AuthStatus {
  initial,
  restoring,
  unauthenticated,
  authenticating,
  bootstrapping,
  authenticated,
  failure,
}

enum AuthFailureStage { login, restore, entitlement }

class AuthState {
  const AuthState({
    this.status = AuthStatus.initial,
    this.session,
    this.message,
    this.notice,
    this.fieldErrors = const {},
    this.failureStage,
    this.accountDeletionPending,
  });

  final AuthStatus status;
  final AppSession? session;
  final String? message;
  final String? notice;
  final Map<String, String> fieldErrors;
  final AuthFailureStage? failureStage;
  final AccountDeletionPendingDetails? accountDeletionPending;

  bool get isBusy =>
      status == AuthStatus.authenticating || status == AuthStatus.bootstrapping;
}

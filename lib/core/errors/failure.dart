import 'account_deletion_pending.dart';
import 'stock_shortage.dart';

export 'account_deletion_pending.dart';
export 'stock_shortage.dart';

enum FailureType {
  validation,
  unauthorized,
  notFound,
  conflict,
  invalidCredentials,
  restaurantInactive,
  invalidRefreshToken,
  subscriptionNotActive,
  featureNotEntitled,
  forbidden,
  network,
  internal,
}

class Failure {
  const Failure({
    required this.type,
    required this.message,
    this.code,
    this.fieldErrors = const {},
    this.stockShortage,
    this.subscriptionExpired = false,
    this.accountDeletionPending,
  });

  final FailureType type;
  final String message;
  final String? code;
  final Map<String, String> fieldErrors;

  /// Which dishes ran short, when the server explained an
  /// INSUFFICIENT_AVAILABLE_STOCK refusal.
  final StockShortage? stockShortage;

  /// With [FailureType.subscriptionNotActive]: the restaurant had a package
  /// that ran out, so the owner renews rather than subscribes.
  final bool subscriptionExpired;

  /// With 403 ACCOUNT_DELETION_PENDING on login: when the account is scheduled
  /// for permanent deletion and whether the whole restaurant is included.
  final AccountDeletionPendingDetails? accountDeletionPending;

  bool get isNetwork => type == FailureType.network;
}

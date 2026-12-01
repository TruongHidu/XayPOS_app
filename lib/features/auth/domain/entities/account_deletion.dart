import '../../../../core/errors/account_deletion_pending.dart';

export '../../../../core/errors/account_deletion_pending.dart'
    show AccountDeletionScope;

class AccountDeletionPreview {
  const AccountDeletionPreview({
    required this.roleCode,
    required this.scope,
    required this.gracePeriodDays,
    required this.scheduledPurgeAtPreview,
    required this.willDeleteRestaurant,
    required this.requiresRestaurantConfirmation,
    required this.activeStaffCount,
    required this.hasActiveSubscription,
    required this.subscriptionEndAt,
    required this.pendingPurchaseCount,
    required this.openTableSessionCount,
  });

  final String roleCode;
  final AccountDeletionScope scope;
  final int gracePeriodDays;
  final DateTime scheduledPurgeAtPreview;
  final bool willDeleteRestaurant;
  final bool requiresRestaurantConfirmation;
  final int activeStaffCount;
  final bool hasActiveSubscription;
  final DateTime? subscriptionEndAt;
  final int pendingPurchaseCount;
  final int openTableSessionCount;
}

class AccountDeletionRequestInput {
  const AccountDeletionRequestInput({
    required this.currentPassword,
    this.confirmRestaurantDeletion,
    this.reason,
  });

  final String currentPassword;
  final bool? confirmRestaurantDeletion;
  final String? reason;
}

class AccountDeletionRequestReceipt {
  const AccountDeletionRequestReceipt({
    required this.requestId,
    required this.scope,
    required this.status,
    required this.requestedAt,
    required this.scheduledPurgeAt,
  });

  final String requestId;
  final AccountDeletionScope scope;
  final String status;
  final DateTime requestedAt;
  final DateTime scheduledPurgeAt;
}

class AccountDeletionCancelResult {
  const AccountDeletionCancelResult({
    required this.requestId,
    required this.scope,
    required this.status,
    required this.cancelledAt,
  });

  final String requestId;
  final AccountDeletionScope scope;
  final String status;
  final DateTime cancelledAt;
}

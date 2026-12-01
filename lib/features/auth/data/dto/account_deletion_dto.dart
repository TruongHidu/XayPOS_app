import '../../domain/entities/account_deletion.dart';
import '../../domain/entities/login_credentials.dart';

class AccountDeletionPreviewDto {
  const AccountDeletionPreviewDto({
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

  factory AccountDeletionPreviewDto.fromJson(Map<String, dynamic> json) {
    final scope = AccountDeletionScope.tryParse(json['scope']);
    if (scope == null) {
      throw const FormatException('Invalid account deletion scope');
    }
    final rawSubscriptionEndAt = json['subscriptionEndAt'];
    return AccountDeletionPreviewDto(
      roleCode: json['roleCode'] as String,
      scope: scope,
      gracePeriodDays: (json['gracePeriodDays'] as num).toInt(),
      scheduledPurgeAtPreview: DateTime.parse(
        json['scheduledPurgeAtPreview'] as String,
      ),
      willDeleteRestaurant: json['willDeleteRestaurant'] as bool,
      requiresRestaurantConfirmation:
          json['requiresRestaurantConfirmation'] as bool,
      activeStaffCount: (json['activeStaffCount'] as num).toInt(),
      hasActiveSubscription: json['hasActiveSubscription'] as bool,
      subscriptionEndAt: rawSubscriptionEndAt is String
          ? DateTime.parse(rawSubscriptionEndAt)
          : null,
      pendingPurchaseCount: (json['pendingPurchaseCount'] as num).toInt(),
      openTableSessionCount: (json['openTableSessionCount'] as num).toInt(),
    );
  }

  AccountDeletionPreview toDomain() => AccountDeletionPreview(
    roleCode: roleCode,
    scope: scope,
    gracePeriodDays: gracePeriodDays,
    scheduledPurgeAtPreview: scheduledPurgeAtPreview,
    willDeleteRestaurant: willDeleteRestaurant,
    requiresRestaurantConfirmation: requiresRestaurantConfirmation,
    activeStaffCount: activeStaffCount,
    hasActiveSubscription: hasActiveSubscription,
    subscriptionEndAt: subscriptionEndAt,
    pendingPurchaseCount: pendingPurchaseCount,
    openTableSessionCount: openTableSessionCount,
  );
}

class AccountDeletionRequestDto {
  const AccountDeletionRequestDto({
    required this.currentPassword,
    this.confirmRestaurantDeletion,
    this.reason,
  });

  final String currentPassword;
  final bool? confirmRestaurantDeletion;
  final String? reason;

  factory AccountDeletionRequestDto.fromDomain(
    AccountDeletionRequestInput input,
  ) => AccountDeletionRequestDto(
    currentPassword: input.currentPassword,
    confirmRestaurantDeletion: input.confirmRestaurantDeletion,
    reason: input.reason,
  );

  /// Emits only exact schema fields (backend enables fail-on-unknown-properties).
  Map<String, dynamic> toJson() {
    final trimmedReason = reason?.trim();
    return {
      'currentPassword': currentPassword,
      if (confirmRestaurantDeletion != null)
        'confirmRestaurantDeletion': confirmRestaurantDeletion,
      if (trimmedReason != null && trimmedReason.isNotEmpty)
        'reason': trimmedReason,
    };
  }
}

class AccountDeletionReceiptDto {
  const AccountDeletionReceiptDto({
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

  factory AccountDeletionReceiptDto.fromJson(Map<String, dynamic> json) {
    final scope = AccountDeletionScope.tryParse(json['scope']);
    if (scope == null) {
      throw const FormatException('Invalid account deletion scope');
    }
    return AccountDeletionReceiptDto(
      requestId: json['requestId'] as String,
      scope: scope,
      status: json['status'] as String,
      requestedAt: DateTime.parse(json['requestedAt'] as String),
      scheduledPurgeAt: DateTime.parse(json['scheduledPurgeAt'] as String),
    );
  }

  AccountDeletionRequestReceipt toDomain() => AccountDeletionRequestReceipt(
    requestId: requestId,
    scope: scope,
    status: status,
    requestedAt: requestedAt,
    scheduledPurgeAt: scheduledPurgeAt,
  );
}

class AccountDeletionCancelRequestDto {
  const AccountDeletionCancelRequestDto({
    required this.email,
    required this.password,
  });

  final String email;
  final String password;

  factory AccountDeletionCancelRequestDto.fromDomain(
    LoginCredentials credentials,
  ) => AccountDeletionCancelRequestDto(
    email: credentials.email.trim(),
    password: credentials.password,
  );

  Map<String, dynamic> toJson() => {'email': email, 'password': password};
}

class AccountDeletionCancelResultDto {
  const AccountDeletionCancelResultDto({
    required this.requestId,
    required this.scope,
    required this.status,
    required this.cancelledAt,
  });

  final String requestId;
  final AccountDeletionScope scope;
  final String status;
  final DateTime cancelledAt;

  factory AccountDeletionCancelResultDto.fromJson(Map<String, dynamic> json) {
    final scope = AccountDeletionScope.tryParse(json['scope']);
    if (scope == null) {
      throw const FormatException('Invalid account deletion scope');
    }
    return AccountDeletionCancelResultDto(
      requestId: json['requestId'] as String,
      scope: scope,
      status: json['status'] as String,
      cancelledAt: DateTime.parse(json['cancelledAt'] as String),
    );
  }

  AccountDeletionCancelResult toDomain() => AccountDeletionCancelResult(
    requestId: requestId,
    scope: scope,
    status: status,
    cancelledAt: cancelledAt,
  );
}

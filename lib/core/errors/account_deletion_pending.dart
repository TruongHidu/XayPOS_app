enum AccountDeletionScope {
  userOnly,
  restaurantAndAllUsers;

  static AccountDeletionScope? tryParse(Object? value) {
    if (value is! String) return null;
    return switch (value.toUpperCase()) {
      'USER_ONLY' => AccountDeletionScope.userOnly,
      'RESTAURANT_AND_ALL_USERS' => AccountDeletionScope.restaurantAndAllUsers,
      _ => null,
    };
  }
}

/// `details` of a 403 ACCOUNT_DELETION_PENDING response from login.
class AccountDeletionPendingDetails {
  const AccountDeletionPendingDetails({
    required this.scope,
    required this.scheduledPurgeAt,
  });

  final AccountDeletionScope scope;
  final DateTime scheduledPurgeAt;

  static AccountDeletionPendingDetails? tryParse(Object? details) {
    if (details is! Map) return null;
    final scope = AccountDeletionScope.tryParse(details['scope']);
    final rawPurgeAt = details['scheduledPurgeAt'];
    if (scope == null || rawPurgeAt is! String) return null;
    final scheduledPurgeAt = DateTime.tryParse(rawPurgeAt);
    if (scheduledPurgeAt == null) return null;
    return AccountDeletionPendingDetails(
      scope: scope,
      scheduledPurgeAt: scheduledPurgeAt,
    );
  }
}

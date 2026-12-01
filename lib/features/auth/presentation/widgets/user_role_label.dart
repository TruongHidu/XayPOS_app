import '../../../../core/l10n/app_l10n.dart';
import '../../domain/entities/user_role.dart';

/// Localized display label for [UserRole] in the presentation layer, keeping
/// `domain/entities/user_role.dart` pure Dart.
String userRoleLabel(AppLocalizations l10n, UserRole role) => switch (role) {
  UserRole.owner => l10n.roleOwner,
  UserRole.manager => l10n.roleManager,
  UserRole.waiter => l10n.roleWaiter,
  UserRole.kitchen => l10n.roleKitchen,
  UserRole.cashier => l10n.roleCashier,
  UserRole.superAdmin => l10n.roleSuperAdmin,
  UserRole.unsupported => role.name,
};

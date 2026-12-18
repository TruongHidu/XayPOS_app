import 'package:flutter/foundation.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/auth/app_session.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';

class KitchenController extends ChangeNotifier {
  KitchenController({required this.session, this.onAccessDenied})
    : scope = AccessPolicy.kitchenScope(session());
  final AppSession? Function() session;
  final Object? scope;
  final Future<void> Function(Failure)? onAccessDenied;
  bool _disposed = false;
  bool get current =>
      !_disposed && scope == AccessPolicy.kitchenScope(session());

  /// Kitchen grants, plus handing dishes over, which is an order grant.
  bool can(String permission) =>
      current &&
      (permission == 'ORDER_MARK_SERVED'
          ? AccessPolicy.canOrders(session(), permission)
          : AccessPolicy.canKitchen(session(), permission));

  bool get canMarkMenuOutOfStock =>
      current && AccessPolicy.canMenu(session(), 'MENU_AVAILABILITY_UPDATE');

  bool get canCancelTrackedCooking =>
      current && AccessPolicy.canOrders(session(), 'ORDER_CANCEL');
  void changed() {
    if (current) notifyListeners();
  }

  Future<void> report(Failure f) async {
    if (current &&
        const {
          FailureType.unauthorized,
          FailureType.forbidden,
          FailureType.featureNotEntitled,
          FailureType.subscriptionNotActive,
          FailureType.restaurantInactive,
        }.contains(f.type)) {
      await onAccessDenied?.call(f);
    }
  }

  static Failure get denied => Failure(
    type: FailureType.forbidden,
    code: 'KITCHEN_ACCESS_CHANGED',
    message: currentL10n.kitchenErrAccessChanged,
  );
  static Failure get busy => Failure(
    type: FailureType.conflict,
    code: 'KITCHEN_BUSY',
    message: currentL10n.kitchenErrBusy,
  );
  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

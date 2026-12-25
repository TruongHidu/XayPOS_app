import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/errors/failure.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../data/data_sources/promotion_remote_data_source.dart';
import '../../data/repositories/promotion_repository_impl.dart';
import '../../domain/repositories/promotion_repository.dart';
import '../../domain/use_cases/promotion_use_cases.dart';
import '../controllers/promotion_list_controller.dart';

final promotionScopeProvider = authControllerProvider.select(
  (auth) => AccessPolicy.promotionScope(auth.state.session),
);

final promotionNoticeProvider = StateProvider<String?>((ref) => null);

final promotionRepositoryProvider = Provider<PromotionRepository>(
  (ref) => PromotionRepositoryImpl(
    PromotionRemoteDataSource(ref.watch(apiClientsProvider).authenticated),
  ),
);

class PromotionAccessRecovery {
  PromotionAccessRecovery(this._auth, this._notice);

  final AuthController _auth;
  final void Function(String) _notice;
  final Set<Object?> _handled = {};
  Future<void>? _pending;

  Future<void> handle(Failure failure) async {
    _notice(failure.message);
    if (!_handled.add(AccessPolicy.promotionScope(_auth.state.session))) return;
    if (_pending != null) {
      await _pending;
      return;
    }
    final future = _auth.revalidateAccess();
    _pending = future;
    try {
      await future;
    } finally {
      _pending = null;
    }
  }
}

final promotionRecoveryProvider = Provider<PromotionAccessRecovery>(
  (ref) => PromotionAccessRecovery(
    ref.read(authControllerProvider),
    (message) => ref.read(promotionNoticeProvider.notifier).state = message,
  ),
);

final promotionListControllerProvider =
    ChangeNotifierProvider.autoDispose<PromotionListController>((ref) {
      ref.watch(promotionScopeProvider);
      final auth = ref.read(authControllerProvider);
      final repo = ref.watch(promotionRepositoryProvider);
      final controller = PromotionListController(
        session: () => auth.state.session,
        getPromotions: GetPromotions(repo),
        getPromotionDetail: GetPromotionDetail(repo),
        createPromotion: CreatePromotion(repo),
        updatePromotion: UpdatePromotion(repo),
        changePromotionStatus: ChangePromotionStatus(repo),
        onAccessDenied: ref.read(promotionRecoveryProvider).handle,
      );
      Future.microtask(controller.loadInitial);
      return controller;
    });

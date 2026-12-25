import '../../../../core/result/result.dart';
import '../entities/promotion_entities.dart';
import '../entities/promotion_inputs.dart';

abstract interface class PromotionRepository {
  Future<Result<PromotionPage>> list(PromotionQuery query);
  Future<Result<PromotionDetail>> detail(String promotionId);
  Future<Result<PromotionDetail>> create(CreatePromotionInput input);
  Future<Result<PromotionDetail>> update(
    String promotionId,
    UpdatePromotionInput input,
  );
  Future<Result<PromotionDetail>> changeStatus(
    String promotionId,
    ChangePromotionStatusInput input,
  );
}

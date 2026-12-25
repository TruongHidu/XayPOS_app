import '../../../../core/result/result.dart';
import '../entities/promotion_entities.dart';
import '../entities/promotion_inputs.dart';
import '../repositories/promotion_repository.dart';

class GetPromotions {
  const GetPromotions(this._repository);
  final PromotionRepository _repository;

  Future<Result<PromotionPage>> call(PromotionQuery query) =>
      _repository.list(query);
}

class GetPromotionDetail {
  const GetPromotionDetail(this._repository);
  final PromotionRepository _repository;

  Future<Result<PromotionDetail>> call(String promotionId) =>
      _repository.detail(promotionId);
}

class CreatePromotion {
  const CreatePromotion(this._repository);
  final PromotionRepository _repository;

  Future<Result<PromotionDetail>> call(CreatePromotionInput input) =>
      _repository.create(input);
}

class UpdatePromotion {
  const UpdatePromotion(this._repository);
  final PromotionRepository _repository;

  Future<Result<PromotionDetail>> call(
    String promotionId,
    UpdatePromotionInput input,
  ) => _repository.update(promotionId, input);
}

class ChangePromotionStatus {
  const ChangePromotionStatus(this._repository);
  final PromotionRepository _repository;

  Future<Result<PromotionDetail>> call(
    String promotionId,
    ChangePromotionStatusInput input,
  ) => _repository.changeStatus(promotionId, input);
}

import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/network/api_error_mapper.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/promotion_entities.dart';
import '../../domain/entities/promotion_inputs.dart';
import '../../domain/repositories/promotion_repository.dart';
import '../data_sources/promotion_remote_data_source.dart';

class PromotionRepositoryImpl implements PromotionRepository {
  const PromotionRepositoryImpl(this._remote);

  final PromotionRemoteDataSource _remote;

  Future<Result<T>> _guard<T>(Future<T> Function() operation) async {
    try {
      return Success(await operation());
    } on FormatException {
      return Error(
        Failure(
          type: FailureType.internal,
          code: 'INVALID_PROMOTION_RESPONSE',
          message: currentL10n.promotionErrInvalidResponse,
        ),
      );
    } on Object catch (error) {
      return Error(ApiErrorMapper.fromException(error));
    }
  }

  @override
  Future<Result<PromotionPage>> list(PromotionQuery query) =>
      _guard(() => _remote.list(query));

  @override
  Future<Result<PromotionDetail>> detail(String promotionId) =>
      _guard(() => _remote.detail(promotionId));

  @override
  Future<Result<PromotionDetail>> create(CreatePromotionInput input) =>
      _guard(() => _remote.create(input));

  @override
  Future<Result<PromotionDetail>> update(
    String promotionId,
    UpdatePromotionInput input,
  ) => _guard(() => _remote.update(promotionId, input));

  @override
  Future<Result<PromotionDetail>> changeStatus(
    String promotionId,
    ChangePromotionStatusInput input,
  ) => _guard(() => _remote.changeStatus(promotionId, input));
}

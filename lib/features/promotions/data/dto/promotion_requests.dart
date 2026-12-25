import '../../../menu/domain/entities/menu_price.dart';
import '../../domain/entities/promotion_enums.dart';
import '../../domain/entities/promotion_inputs.dart';

abstract final class PromotionRequests {
  static Map<String, dynamic> create(CreatePromotionInput input) => {
    'code': input.normalizedCode,
    'name': input.normalizedName,
    'description': input.normalizedDescription,
    'discountType': input.discountType.code,
    'discountValue': input.discountValue.toNumber(),
    'maxDiscountAmount': input.discountType == DiscountType.fixedAmount
        ? null
        : input.maxDiscountAmount?.toNumber(),
    'minOrderAmount': (input.minOrderAmount ?? MenuPrice.zero).toNumber(),
    'startDate': input.startDate.toIso8601Date(),
    'endDate': input.endDate.toIso8601Date(),
    'usageLimit': input.usageLimit,
  };

  static Map<String, dynamic> update(UpdatePromotionInput input) => {
    'expectedVersion': input.expectedVersion,
    'name': input.normalizedName,
    'description': input.normalizedDescription,
    'discountType': input.discountType.code,
    'discountValue': input.discountValue.toNumber(),
    'maxDiscountAmount': input.discountType == DiscountType.fixedAmount
        ? null
        : input.maxDiscountAmount?.toNumber(),
    'minOrderAmount': (input.minOrderAmount ?? MenuPrice.zero).toNumber(),
    'startDate': input.startDate.toIso8601Date(),
    'endDate': input.endDate.toIso8601Date(),
    'usageLimit': input.usageLimit,
  };

  static Map<String, dynamic> changeStatus(ChangePromotionStatusInput input) =>
      {'expectedVersion': input.expectedVersion, 'status': input.status.code};
}

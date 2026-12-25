import '../../../menu/domain/entities/menu_price.dart';
import '../../../promotions/domain/entities/promotion_enums.dart';
import '../../../reports/domain/entities/report_date.dart';

class AppliedOrderPromotion {
  const AppliedOrderPromotion({
    required this.promotionId,
    required this.code,
    required this.name,
    required this.discountType,
    required this.discountValue,
    required this.maxDiscountAmount,
    required this.minOrderAmount,
    required this.appliedDiscountAmount,
    required this.appliedAt,
  });

  final String promotionId;
  final String code;
  final String name;
  final DiscountType discountType;
  final MenuPrice discountValue;
  final MenuPrice? maxDiscountAmount;
  final MenuPrice minOrderAmount;
  final MenuPrice appliedDiscountAmount;
  final DateTime appliedAt;
}

class EligibleOrderPromotion {
  const EligibleOrderPromotion({
    required this.promotionId,
    required this.code,
    required this.name,
    required this.description,
    required this.discountType,
    required this.discountValue,
    required this.maxDiscountAmount,
    required this.minOrderAmount,
    required this.startDate,
    required this.endDate,
    required this.usageLimit,
    required this.remainingUsage,
    required this.estimatedDiscountAmount,
  });

  final String promotionId;
  final String code;
  final String name;
  final String? description;
  final DiscountType discountType;
  final MenuPrice discountValue;
  final MenuPrice? maxDiscountAmount;
  final MenuPrice minOrderAmount;
  final ReportDate startDate;
  final ReportDate endDate;
  final int? usageLimit;
  final int? remainingUsage;
  final MenuPrice estimatedDiscountAmount;
}

class ApplyOrderPromotionInput {
  const ApplyOrderPromotionInput._({
    required this.expectedVersion,
    this.promotionId,
    this.code,
  });

  factory ApplyOrderPromotionInput.byPromotionId({
    required int expectedVersion,
    required String promotionId,
  }) => ApplyOrderPromotionInput._(
    expectedVersion: expectedVersion,
    promotionId: promotionId.trim(),
  );

  factory ApplyOrderPromotionInput.byCode({
    required int expectedVersion,
    required String code,
  }) => ApplyOrderPromotionInput._(
    expectedVersion: expectedVersion,
    code: code.trim().toUpperCase(),
  );

  final int expectedVersion;
  final String? promotionId;
  final String? code;
}

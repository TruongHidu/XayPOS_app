import '../../../menu/domain/entities/menu_price.dart';
import '../../../reports/domain/entities/report_date.dart';
import 'promotion_enums.dart';

class PromotionSummary {
  const PromotionSummary({
    required this.id,
    required this.code,
    required this.name,
    required this.discountType,
    required this.discountValue,
    required this.maxDiscountAmount,
    required this.minOrderAmount,
    required this.currencyCode,
    required this.startDate,
    required this.endDate,
    required this.usageLimit,
    required this.usedCount,
    required this.remainingUsage,
    required this.status,
    required this.effectiveStatus,
    required this.updatedAt,
    required this.version,
  });

  final String id;
  final String code;
  final String name;
  final DiscountType discountType;
  final MenuPrice discountValue;
  final MenuPrice? maxDiscountAmount;
  final MenuPrice minOrderAmount;
  final String currencyCode;
  final ReportDate startDate;
  final ReportDate endDate;
  final int? usageLimit;
  final int usedCount;
  final int? remainingUsage;
  final PromotionStatus status;
  final PromotionEffectiveStatus effectiveStatus;
  final DateTime updatedAt;
  final int version;

  bool get isArchived => status == PromotionStatus.archived;
  bool get isEditable => !isArchived;
  bool get canPause => status == PromotionStatus.active;
  bool get canActivate => status == PromotionStatus.paused;
  bool get canArchive => !isArchived;
}

class PromotionDetail extends PromotionSummary {
  const PromotionDetail({
    required super.id,
    required super.code,
    required super.name,
    required this.description,
    required super.discountType,
    required super.discountValue,
    required super.maxDiscountAmount,
    required super.minOrderAmount,
    required super.currencyCode,
    required super.startDate,
    required super.endDate,
    required super.usageLimit,
    required super.usedCount,
    required super.remainingUsage,
    required super.status,
    required super.effectiveStatus,
    required this.createdBy,
    required this.updatedBy,
    required this.createdAt,
    required super.updatedAt,
    required super.version,
  });

  final String? description;
  final String createdBy;
  final String updatedBy;
  final DateTime createdAt;
}

class PromotionPage {
  PromotionPage({
    required List<PromotionSummary> content,
    required this.page,
    required this.size,
    required this.totalElements,
    required this.totalPages,
  }) : content = List.unmodifiable(content);

  final List<PromotionSummary> content;
  final int page;
  final int size;
  final int totalElements;
  final int totalPages;
}

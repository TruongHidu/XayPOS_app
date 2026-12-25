import '../../../menu/domain/entities/menu_price.dart';
import '../../../reports/domain/entities/report_date.dart';
import 'promotion_enums.dart';

class PromotionQuery {
  const PromotionQuery({
    this.q = '',
    this.status,
    this.discountType,
    this.activeOnDate,
    this.page = 0,
    this.size = 20,
    this.sortBy = PromotionSortBy.startDate,
    this.direction = PromotionSortDirection.desc,
  });

  final String q;
  final PromotionStatus? status;
  final DiscountType? discountType;
  final ReportDate? activeOnDate;
  final int page;
  final int size;
  final PromotionSortBy sortBy;
  final PromotionSortDirection direction;

  int get activeFilterCount {
    var count = 0;
    if (status != null) count++;
    if (discountType != null) count++;
    if (activeOnDate != null) count++;
    if (sortBy != PromotionSortBy.startDate ||
        direction != PromotionSortDirection.desc) {
      count++;
    }
    return count;
  }

  PromotionQuery copyWith({
    String? q,
    Object? status = _sentinel,
    Object? discountType = _sentinel,
    Object? activeOnDate = _sentinel,
    int? page,
    int? size,
    PromotionSortBy? sortBy,
    PromotionSortDirection? direction,
  }) {
    return PromotionQuery(
      q: q ?? this.q,
      status: identical(status, _sentinel)
          ? this.status
          : status as PromotionStatus?,
      discountType: identical(discountType, _sentinel)
          ? this.discountType
          : discountType as DiscountType?,
      activeOnDate: identical(activeOnDate, _sentinel)
          ? this.activeOnDate
          : activeOnDate as ReportDate?,
      page: page ?? this.page,
      size: size ?? this.size,
      sortBy: sortBy ?? this.sortBy,
      direction: direction ?? this.direction,
    );
  }
}

const Object _sentinel = Object();

class CreatePromotionInput {
  const CreatePromotionInput({
    required this.code,
    required this.name,
    this.description,
    required this.discountType,
    required this.discountValue,
    this.maxDiscountAmount,
    this.minOrderAmount,
    required this.startDate,
    required this.endDate,
    this.usageLimit,
  });

  final String code;
  final String name;
  final String? description;
  final DiscountType discountType;
  final MenuPrice discountValue;
  final MenuPrice? maxDiscountAmount;
  final MenuPrice? minOrderAmount;
  final ReportDate startDate;
  final ReportDate endDate;
  final int? usageLimit;

  String get normalizedCode => code.trim().toUpperCase();
  String get normalizedName => name.trim();
  String? get normalizedDescription {
    final trimmed = description?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}

class UpdatePromotionInput {
  const UpdatePromotionInput({
    required this.expectedVersion,
    required this.name,
    this.description,
    required this.discountType,
    required this.discountValue,
    this.maxDiscountAmount,
    this.minOrderAmount,
    required this.startDate,
    required this.endDate,
    this.usageLimit,
  });

  final int expectedVersion;
  final String name;
  final String? description;
  final DiscountType discountType;
  final MenuPrice discountValue;
  final MenuPrice? maxDiscountAmount;
  final MenuPrice? minOrderAmount;
  final ReportDate startDate;
  final ReportDate endDate;
  final int? usageLimit;

  String get normalizedName => name.trim();
  String? get normalizedDescription {
    final trimmed = description?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}

class ChangePromotionStatusInput {
  const ChangePromotionStatusInput({
    required this.expectedVersion,
    required this.status,
  });

  final int expectedVersion;
  final PromotionStatus status;
}

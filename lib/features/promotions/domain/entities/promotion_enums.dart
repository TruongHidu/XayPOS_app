enum DiscountType {
  fixedAmount('FIXED_AMOUNT', 'Giảm thẳng tiền'),
  percentage('PERCENTAGE', 'Giảm theo %');

  const DiscountType(this.code, this.label);

  final String code;
  final String label;

  static DiscountType fromCode(String code) {
    for (final value in values) {
      if (value.code == code) return value;
    }
    throw FormatException('Unknown DiscountType: $code');
  }
}

enum PromotionStatus {
  active('ACTIVE', 'Đang bật'),
  paused('PAUSED', 'Tạm dừng'),
  archived('ARCHIVED', 'Đã lưu trữ');

  const PromotionStatus(this.code, this.label);

  final String code;
  final String label;

  static PromotionStatus fromCode(String code) {
    for (final value in values) {
      if (value.code == code) return value;
    }
    throw FormatException('Unknown PromotionStatus: $code');
  }
}

enum PromotionEffectiveStatus {
  scheduled('SCHEDULED', 'Chưa bắt đầu'),
  running('RUNNING', 'Đang chạy'),
  exhausted('EXHAUSTED', 'Hết lượt'),
  expired('EXPIRED', 'Hết hạn'),
  paused('PAUSED', 'Tạm dừng'),
  archived('ARCHIVED', 'Đã lưu trữ');

  const PromotionEffectiveStatus(this.code, this.label);

  final String code;
  final String label;

  static PromotionEffectiveStatus fromCode(String code) {
    for (final value in values) {
      if (value.code == code) return value;
    }
    throw FormatException('Unknown PromotionEffectiveStatus: $code');
  }
}

enum PromotionSortBy {
  startDate('startDate'),
  endDate('endDate'),
  createdAt('createdAt'),
  updatedAt('updatedAt'),
  code('code'),
  name('name');

  const PromotionSortBy(this.apiValue);

  final String apiValue;
}

enum PromotionSortDirection {
  desc('desc'),
  asc('asc');

  const PromotionSortDirection(this.apiValue);

  final String apiValue;
}

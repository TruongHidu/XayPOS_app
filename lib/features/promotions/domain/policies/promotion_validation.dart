import '../../../menu/domain/entities/menu_price.dart';
import '../../../reports/domain/entities/report_date.dart';
import '../entities/promotion_enums.dart';
import '../entities/promotion_inputs.dart';

/// Pure-Dart validation mirroring backend OpenAPI & business constraints.
abstract final class PromotionValidation {
  static final RegExp codePattern = RegExp(r'^[A-Za-z0-9_-]{2,50}$');
  static const int maxNameLength = 150;
  static const int maxDescriptionLength = 500;
  static const int maxPercentExclusiveMinor = 10000; // 100.00%

  /// Parses a user-entered decimal string (accepting Vietnamese `.` thousands
  /// separators or `,` / `.` decimal separator) into [MenuPrice].
  static MenuPrice? tryParseAmount(String raw) {
    var text = raw.replaceAll(RegExp(r'\s'), '');
    if (text.isEmpty) return null;
    if (text.startsWith('-')) return null;

    if (text.contains(',')) {
      // Vietnamese format: dots are thousands separators, comma is decimal.
      final parts = text.split(',');
      if (parts.length != 2) return null;
      final whole = parts[0].replaceAll('.', '');
      final fraction = parts[1];
      if (!RegExp(r'^\d+$').hasMatch(whole) ||
          !RegExp(r'^\d{0,2}$').hasMatch(fraction)) {
        return null;
      }
      text = fraction.isEmpty ? whole : '$whole.$fraction';
    } else if (RegExp(r'^\d{1,3}(?:\.\d{3})+$').hasMatch(text)) {
      // Grouped thousands without decimals (e.g. 50.000 or 1.250.000).
      text = text.replaceAll('.', '');
    }

    try {
      return MenuPrice.parse(text);
    } on FormatException {
      return null;
    }
  }

  static int? tryParsePositiveInt(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    final digits = trimmed.replaceAll('.', '');
    final value = int.tryParse(digits);
    return value;
  }

  static Map<String, String> validateCreate(CreatePromotionInput input) {
    final errors = <String, String>{};
    final code = input.normalizedCode;
    if (code.isEmpty) {
      errors['code'] = 'Vui lòng nhập mã khuyến mãi.';
    } else if (!codePattern.hasMatch(code)) {
      errors['code'] =
          'Mã phải dài 2–50 ký tự, chỉ gồm chữ cái A-Z, số 0-9, _ và -.';
    }
    errors.addAll(
      _validateCommon(
        name: input.normalizedName,
        description: input.normalizedDescription,
        discountType: input.discountType,
        discountValue: input.discountValue,
        maxDiscountAmount: input.maxDiscountAmount,
        minOrderAmount: input.minOrderAmount,
        startDate: input.startDate,
        endDate: input.endDate,
        usageLimit: input.usageLimit,
      ),
    );
    return errors;
  }

  static Map<String, String> validateUpdate(
    UpdatePromotionInput input, {
    int usedCount = 0,
  }) {
    final errors = <String, String>{};
    if (input.expectedVersion < 0) {
      errors['expectedVersion'] = 'Phiên bản dữ liệu không hợp lệ.';
    }
    errors.addAll(
      _validateCommon(
        name: input.normalizedName,
        description: input.normalizedDescription,
        discountType: input.discountType,
        discountValue: input.discountValue,
        maxDiscountAmount: input.maxDiscountAmount,
        minOrderAmount: input.minOrderAmount,
        startDate: input.startDate,
        endDate: input.endDate,
        usageLimit: input.usageLimit,
        usedCount: usedCount,
      ),
    );
    return errors;
  }

  static Map<String, String> _validateCommon({
    required String name,
    required String? description,
    required DiscountType discountType,
    required MenuPrice discountValue,
    required MenuPrice? maxDiscountAmount,
    required MenuPrice? minOrderAmount,
    required ReportDate startDate,
    required ReportDate endDate,
    required int? usageLimit,
    int usedCount = 0,
  }) {
    final errors = <String, String>{};

    if (name.isEmpty) {
      errors['name'] = 'Vui lòng nhập tên chương trình.';
    } else if (name.length > maxNameLength) {
      errors['name'] = 'Tên chương trình tối đa $maxNameLength ký tự.';
    }

    if (description != null && description.length > maxDescriptionLength) {
      errors['description'] = 'Mô tả tối đa $maxDescriptionLength ký tự.';
    }

    switch (discountType) {
      case DiscountType.percentage:
        if (discountValue.minorUnits <= 0 ||
            discountValue.minorUnits >= maxPercentExclusiveMinor) {
          errors['discountValue'] =
              'Phần trăm giảm phải lớn hơn 0 và nhỏ hơn 100.';
        }
        if (maxDiscountAmount != null && maxDiscountAmount.minorUnits <= 0) {
          errors['maxDiscountAmount'] = 'Mức giảm tối đa phải lớn hơn 0.';
        }
      case DiscountType.fixedAmount:
        if (discountValue.minorUnits <= 0) {
          errors['discountValue'] = 'Số tiền giảm phải lớn hơn 0.';
        }
        if (maxDiscountAmount != null) {
          errors['maxDiscountAmount'] =
              'Loại giảm thẳng tiền không được đặt mức giảm tối đa.';
        }
    }

    if (minOrderAmount != null && minOrderAmount.minorUnits < 0) {
      errors['minOrderAmount'] = 'Giá trị đơn tối thiểu không được âm.';
    }

    if (endDate < startDate) {
      errors['endDate'] = 'Ngày kết thúc phải lớn hơn hoặc bằng ngày bắt đầu.';
    }

    if (usageLimit != null) {
      if (usageLimit < 1) {
        errors['usageLimit'] =
            'Giới hạn số lượt phải là số nguyên từ 1 trở lên.';
      } else if (usageLimit < usedCount) {
        errors['usageLimit'] =
            'Giới hạn mới không được nhỏ hơn $usedCount lượt đã dùng.';
      }
    }

    return errors;
  }
}

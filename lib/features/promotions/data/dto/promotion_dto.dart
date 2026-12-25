import '../../../menu/domain/entities/menu_price.dart';
import '../../../reports/domain/entities/report_date.dart';
import '../../domain/entities/promotion_entities.dart';
import '../../domain/entities/promotion_enums.dart';

abstract final class PromotionDto {
  static PromotionSummary summary(Object? value) {
    final j = _object(value);
    final currency = _string(j, 'currencyCode');
    if (!RegExp(r'^[A-Z]{3}$').hasMatch(currency)) {
      throw const FormatException('Invalid currencyCode');
    }
    final usageLimit = _nullableNonNegativeInt(j, 'usageLimit');
    if (usageLimit != null && usageLimit < 1) {
      throw const FormatException('Invalid usageLimit');
    }
    return PromotionSummary(
      id: _string(j, 'id'),
      code: _string(j, 'code'),
      name: _string(j, 'name'),
      discountType: DiscountType.fromCode(_string(j, 'discountType')),
      discountValue: _money(j, 'discountValue'),
      maxDiscountAmount: _nullableMoney(j, 'maxDiscountAmount'),
      minOrderAmount: _money(j, 'minOrderAmount'),
      currencyCode: currency,
      startDate: ReportDate.parse(_string(j, 'startDate')),
      endDate: ReportDate.parse(_string(j, 'endDate')),
      usageLimit: usageLimit,
      usedCount: _nonNegativeInt(j, 'usedCount'),
      remainingUsage: _nullableNonNegativeInt(j, 'remainingUsage'),
      status: PromotionStatus.fromCode(_string(j, 'status')),
      effectiveStatus: PromotionEffectiveStatus.fromCode(
        _string(j, 'effectiveStatus'),
      ),
      updatedAt: _dateTime(j, 'updatedAt'),
      version: _nonNegativeInt(j, 'version'),
    );
  }

  static PromotionDetail detail(Object? value) {
    final j = _object(value);
    final base = summary(j);
    return PromotionDetail(
      id: base.id,
      code: base.code,
      name: base.name,
      description: _nullableString(j, 'description'),
      discountType: base.discountType,
      discountValue: base.discountValue,
      maxDiscountAmount: base.maxDiscountAmount,
      minOrderAmount: base.minOrderAmount,
      currencyCode: base.currencyCode,
      startDate: base.startDate,
      endDate: base.endDate,
      usageLimit: base.usageLimit,
      usedCount: base.usedCount,
      remainingUsage: base.remainingUsage,
      status: base.status,
      effectiveStatus: base.effectiveStatus,
      createdBy: _string(j, 'createdBy'),
      updatedBy: _string(j, 'updatedBy'),
      createdAt: _dateTime(j, 'createdAt'),
      updatedAt: base.updatedAt,
      version: base.version,
    );
  }

  static PromotionPage page(Object? value) {
    final j = _object(value);
    final content = j['content'];
    final size = _nonNegativeInt(j, 'size');
    if (content is! List || size < 1 || size > 100 || content.length > size) {
      throw const FormatException('Invalid promotion page');
    }
    return PromotionPage(
      content: content.map(summary).toList(),
      page: _nonNegativeInt(j, 'page'),
      size: size,
      totalElements: _nonNegativeInt(j, 'totalElements'),
      totalPages: _nonNegativeInt(j, 'totalPages'),
    );
  }

  static Map<String, dynamic> _object(Object? value) {
    if (value is! Map<String, dynamic>) {
      throw const FormatException('Invalid promotion object');
    }
    return value;
  }

  static String _string(Map<String, dynamic> j, String key) {
    final v = j[key];
    if (v is! String || v.trim().isEmpty) {
      throw FormatException('Invalid $key');
    }
    return v;
  }

  static String? _nullableString(Map<String, dynamic> j, String key) {
    if (!j.containsKey(key)) throw FormatException('Missing $key');
    final v = j[key];
    if (v != null && v is! String) throw FormatException('Invalid $key');
    return v as String?;
  }

  static int _nonNegativeInt(Map<String, dynamic> j, String key) {
    final v = j[key];
    if (v is! int || v < 0) throw FormatException('Invalid $key');
    return v;
  }

  static int? _nullableNonNegativeInt(Map<String, dynamic> j, String key) {
    if (!j.containsKey(key)) throw FormatException('Missing $key');
    final v = j[key];
    if (v == null) return null;
    if (v is! int || v < 0) throw FormatException('Invalid $key');
    return v;
  }

  static MenuPrice _money(Map<String, dynamic> j, String key) {
    final v = j[key];
    if (v is! num) throw FormatException('Invalid $key');
    return MenuPrice.fromNumber(v);
  }

  static MenuPrice? _nullableMoney(Map<String, dynamic> j, String key) {
    if (!j.containsKey(key)) throw FormatException('Missing $key');
    final v = j[key];
    if (v == null) return null;
    if (v is! num) throw FormatException('Invalid $key');
    return MenuPrice.fromNumber(v);
  }

  static DateTime _dateTime(Map<String, dynamic> j, String key) {
    final text = _string(j, key);
    if (!RegExp(
      r'^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d+)?(?:Z|[+-]\d{2}:\d{2})$',
    ).hasMatch(text)) {
      throw FormatException('Invalid $key');
    }
    final parsed = DateTime.tryParse(text);
    if (parsed == null) throw FormatException('Invalid $key');
    return parsed;
  }
}

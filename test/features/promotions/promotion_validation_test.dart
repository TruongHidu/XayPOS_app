import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/features/menu/domain/entities/menu_price.dart';
import 'package:pos_saas_app/features/promotions/domain/entities/promotion_enums.dart';
import 'package:pos_saas_app/features/promotions/domain/entities/promotion_inputs.dart';
import 'package:pos_saas_app/features/promotions/domain/policies/promotion_validation.dart';
import 'package:pos_saas_app/features/reports/domain/entities/report_date.dart';

void main() {
  test('tryParseAmount parses Vietnamese and standard decimal formats', () {
    expect(
      PromotionValidation.tryParseAmount('50.000')?.minorUnits,
      5000000,
    );
    expect(
      PromotionValidation.tryParseAmount('1.250.000,5')?.minorUnits,
      125000050,
    );
    expect(PromotionValidation.tryParseAmount('15.5')?.minorUnits, 1550);
    expect(PromotionValidation.tryParseAmount('0')?.minorUnits, 0);
    expect(PromotionValidation.tryParseAmount('-10'), isNull);
    expect(PromotionValidation.tryParseAmount('abc'), isNull);
  });

  test('validateCreate accepts valid PERCENTAGE and FIXED_AMOUNT payloads', () {
    final percentErrors = PromotionValidation.validateCreate(
      CreatePromotionInput(
        code: ' sale_15-a ',
        name: 'Giảm 15% tối đa 50k',
        description: 'Áp dụng cho hóa đơn từ 150k',
        discountType: DiscountType.percentage,
        discountValue: MenuPrice.parse('15'),
        maxDiscountAmount: MenuPrice.parse('50000'),
        minOrderAmount: MenuPrice.parse('150000'),
        startDate: const ReportDate(2026, 12, 23),
        endDate: const ReportDate(2026, 12, 31),
        usageLimit: 100,
      ),
    );
    expect(percentErrors, isEmpty);

    final fixedErrors = PromotionValidation.validateCreate(
      CreatePromotionInput(
        code: 'GIAM20K',
        name: 'Giảm 20k',
        discountType: DiscountType.fixedAmount,
        discountValue: MenuPrice.parse('20000'),
        maxDiscountAmount: null,
        minOrderAmount: MenuPrice.zero,
        startDate: const ReportDate(2026, 12, 23),
        endDate: const ReportDate(2026, 12, 23),
        usageLimit: null,
      ),
    );
    expect(fixedErrors, isEmpty);
  });

  test('validateCreate catches code, discount, date range, and quota errors', () {
    final invalidPercent = PromotionValidation.validateCreate(
      CreatePromotionInput(
        code: 'a',
        name: '   ',
        discountType: DiscountType.percentage,
        discountValue: MenuPrice.parse('100'),
        maxDiscountAmount: MenuPrice.zero,
        startDate: const ReportDate(2026, 12, 31),
        endDate: const ReportDate(2026, 12, 23),
        usageLimit: 0,
      ),
    );
    expect(
      invalidPercent.keys,
      containsAll([
        'code',
        'name',
        'discountValue',
        'maxDiscountAmount',
        'endDate',
        'usageLimit',
      ]),
    );

    final fixedWithCap = PromotionValidation.validateCreate(
      CreatePromotionInput(
        code: 'FIXED10',
        name: 'Giảm thẳng',
        discountType: DiscountType.fixedAmount,
        discountValue: MenuPrice.parse('10000'),
        maxDiscountAmount: MenuPrice.parse('5000'),
        startDate: const ReportDate(2026, 12, 23),
        endDate: const ReportDate(2026, 12, 24),
      ),
    );
    expect(fixedWithCap.containsKey('maxDiscountAmount'), isTrue);
  });

  test('validateUpdate blocks usageLimit below usedCount', () {
    final errors = PromotionValidation.validateUpdate(
      UpdatePromotionInput(
        expectedVersion: 2,
        name: 'Giảm 20%',
        discountType: DiscountType.percentage,
        discountValue: MenuPrice.parse('20'),
        startDate: const ReportDate(2026, 12, 23),
        endDate: const ReportDate(2026, 12, 31),
        usageLimit: 5,
      ),
      usedCount: 6,
    );
    expect(errors.containsKey('usageLimit'), isTrue);
  });
}

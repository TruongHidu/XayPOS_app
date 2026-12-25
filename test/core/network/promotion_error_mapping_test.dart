import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/network/api_error_mapper.dart';

Failure _mapPromotion(
  String code, {
  int statusCode = 409,
  Map<String, dynamic> fieldErrors = const {},
}) => ApiErrorMapper.fromException(
  DioException(
    requestOptions: RequestOptions(path: '/api/v1/promotions'),
    response: Response(
      requestOptions: RequestOptions(),
      statusCode: statusCode,
      data: {
        'code': code,
        'message': 'Raw server message',
        'fieldErrors': fieldErrors,
      },
    ),
    type: DioExceptionType.badResponse,
  ),
);

void main() {
  test('maps promotion validation and not-found codes to Vietnamese', () {
    final dateRange = _mapPromotion(
      'INVALID_PROMOTION_DATE_RANGE',
      statusCode: 400,
    );
    expect(dateRange.type, FailureType.validation);
    expect(dateRange.code, 'INVALID_PROMOTION_DATE_RANGE');
    expect(dateRange.fieldErrors['endDate'], dateRange.message);

    final discountConfig = _mapPromotion(
      'INVALID_PROMOTION_DISCOUNT_CONFIG',
      statusCode: 400,
    );
    expect(discountConfig.type, FailureType.validation);
    expect(discountConfig.message, contains('giảm giá'));

    final notFound = _mapPromotion('PROMOTION_NOT_FOUND', statusCode: 404);
    expect(notFound.type, FailureType.notFound);
    expect(notFound.message, contains('Không tìm thấy'));
  });

  test('maps all promotion and order-promotion conflict codes', () {
    const conflictCodes = [
      'PROMOTION_CODE_ALREADY_EXISTS',
      'PROMOTION_USAGE_LIMIT_BELOW_USED',
      'PROMOTION_ARCHIVED',
      'PROMOTION_NOT_ACTIVE',
      'PROMOTION_NOT_STARTED',
      'PROMOTION_EXPIRED',
      'PROMOTION_QUOTA_EXHAUSTED',
      'PROMOTION_MIN_ORDER_NOT_MET',
      'PROMOTION_DISCOUNT_EXCEEDS_ORDER_TOTAL',
      'ORDER_ALREADY_HAS_PROMOTION',
      'ORDER_HAS_NO_PROMOTION',
      'ORDER_NOT_PROMOTABLE',
      'CONCURRENT_PROMOTION_UPDATE',
      'ORDER_HAS_FINANCIAL_OBLIGATIONS',
      'CONCURRENT_ORDER_UPDATE',
    ];

    for (final code in conflictCodes) {
      final failure = _mapPromotion(code);
      expect(failure.type, FailureType.conflict, reason: code);
      expect(failure.code, code);
      expect(failure.message, isNot('Raw server message'), reason: code);
    }

    expect(
      _mapPromotion('PROMOTION_CODE_ALREADY_EXISTS').fieldErrors['code'],
      isNotNull,
    );
    expect(
      _mapPromotion(
        'PROMOTION_USAGE_LIMIT_BELOW_USED',
      ).fieldErrors['usageLimit'],
      isNotNull,
    );
  });
}

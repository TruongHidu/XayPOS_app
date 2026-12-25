import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/order/data/data_sources/order_remote_data_source.dart';
import 'package:pos_saas_app/features/order/data/dto/order_dto.dart';
import 'package:pos_saas_app/features/order/data/repositories/order_repository_impl.dart';
import 'package:pos_saas_app/features/order/domain/entities/order_promotion.dart';
import 'package:pos_saas_app/features/promotions/domain/entities/promotion_enums.dart';

import 'order_fakes.dart';

Dio _dioFor(Response<Object?> Function(RequestOptions options) handler) {
  final dio = Dio();
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, interceptorHandler) {
        interceptorHandler.resolve(handler(options));
      },
    ),
  );
  return dio;
}

Map<String, dynamic> _appliedPromotionJson() => {
  'promotionId': 'promo-1',
  'code': 'SALE15',
  'name': 'Giảm 15% tối đa 50k',
  'discountType': 'PERCENTAGE',
  'discountValue': 15.0,
  'maxDiscountAmount': 50000.0,
  'minOrderAmount': 150000.0,
  'appliedDiscountAmount': 30000.0,
  'appliedAt': '2026-12-23T07:05:00Z',
};

void main() {
  test('OrderDto.detail parses optional appliedPromotion cleanly', () {
    final withoutField = OrderDto.detail(orderJson());
    expect(withoutField.appliedPromotion, isNull);

    final withNull = OrderDto.detail(orderJson()..['appliedPromotion'] = null);
    expect(withNull.appliedPromotion, isNull);

    final withPromo = OrderDto.detail(
      orderJson()
        ..['subtotalAmount'] = 200000
        ..['discountAmount'] = 30000
        ..['totalAmount'] = 170000
        ..['appliedPromotion'] = _appliedPromotionJson(),
    );
    expect(withPromo.appliedPromotion, isNotNull);
    expect(withPromo.appliedPromotion!.code, 'SALE15');
    expect(withPromo.appliedPromotion!.discountType, DiscountType.percentage);
    expect(withPromo.appliedPromotion!.appliedDiscountAmount.minorUnits, 3000000);
  });

  test('listEligiblePromotions, applyPromotion, and removePromotion hit exact contracts', () async {
    final calls = <RequestOptions>[];
    final repo = OrderRepositoryImpl(
      OrderRemoteDataSource(
        _dioFor((options) {
          calls.add(options);
          if (options.method == 'GET') {
            return Response<Object?>(
              requestOptions: options,
              statusCode: 200,
              data: [
                {
                  'promotionId': 'promo-1',
                  'code': 'SALE15',
                  'name': 'Giảm 15% tối đa 50k',
                  'description': 'Áp dụng cho hóa đơn từ 150k',
                  'discountType': 'PERCENTAGE',
                  'discountValue': 15.0,
                  'maxDiscountAmount': 50000.0,
                  'minOrderAmount': 150000.0,
                  'startDate': '2026-12-23',
                  'endDate': '2026-12-31',
                  'usageLimit': 100,
                  'remainingUsage': 99,
                  'estimatedDiscountAmount': 30000.0,
                },
              ],
            );
          }
          if (options.method == 'POST') {
            return Response<Object?>(
              requestOptions: options,
              statusCode: 200,
              data: orderJson(version: 6)
                ..['subtotalAmount'] = 200000
                ..['discountAmount'] = 30000
                ..['totalAmount'] = 170000
                ..['appliedPromotion'] = _appliedPromotionJson(),
            );
          }
          return Response<Object?>(
            requestOptions: options,
            statusCode: 200,
            data: orderJson(version: 7)
              ..['subtotalAmount'] = 200000
              ..['discountAmount'] = 0
              ..['totalAmount'] = 200000
              ..['appliedPromotion'] = null,
          );
        }),
      ),
    );

    final eligible = await repo.listEligiblePromotions('o1');
    expect(eligible, isA<Success>());
    expect((eligible as Success).value.single.estimatedDiscountAmount.minorUnits, 3000000);
    expect(calls[0].method, 'GET');
    expect(calls[0].path, '/api/v1/orders/o1/eligible-promotions');

    final applied = await repo.applyPromotion(
      'o1',
      ApplyOrderPromotionInput.byCode(expectedVersion: 5, code: ' sale15 '),
    );
    expect(applied, isA<Success>());
    expect((applied as Success).value.appliedPromotion?.code, 'SALE15');
    expect(calls[1].method, 'POST');
    expect(calls[1].path, '/api/v1/orders/o1/promotion');
    expect(calls[1].data, {'expectedVersion': 5, 'code': 'SALE15'});

    final removed = await repo.removePromotion('o1', 6);
    expect(removed, isA<Success>());
    expect((removed as Success).value.appliedPromotion, isNull);
    expect(calls[2].method, 'DELETE');
    expect(calls[2].path, '/api/v1/orders/o1/promotion');
    expect(calls[2].data, {'expectedVersion': 6});
  });
}

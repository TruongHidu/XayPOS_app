import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/menu/domain/entities/menu_price.dart';
import 'package:pos_saas_app/features/promotions/data/data_sources/promotion_remote_data_source.dart';
import 'package:pos_saas_app/features/promotions/data/repositories/promotion_repository_impl.dart';
import 'package:pos_saas_app/features/promotions/domain/entities/promotion_enums.dart';
import 'package:pos_saas_app/features/promotions/domain/entities/promotion_inputs.dart';
import 'package:pos_saas_app/features/reports/domain/entities/report_date.dart';

Map<String, dynamic> _promotionDetailJson({
  String id = 'p1',
  String status = 'ACTIVE',
  String effectiveStatus = 'RUNNING',
  int version = 0,
}) => {
  'id': id,
  'code': 'SALE15',
  'name': 'Giảm 15% tối đa 50k',
  'description': 'Áp dụng cho hóa đơn từ 150k',
  'discountType': 'PERCENTAGE',
  'discountValue': 15.0,
  'maxDiscountAmount': 50000.0,
  'minOrderAmount': 150000.0,
  'currencyCode': 'VND',
  'startDate': '2026-12-23',
  'endDate': '2026-12-31',
  'usageLimit': 100,
  'usedCount': 5,
  'remainingUsage': 95,
  'status': status,
  'effectiveStatus': effectiveStatus,
  'createdBy': 'u1',
  'updatedBy': 'u1',
  'createdAt': '2026-12-23T07:00:00Z',
  'updatedAt': '2026-12-23T07:00:00Z',
  'version': version,
};

Dio _dioFor(
  Response<Object?> Function(RequestOptions options) handler,
) {
  final dio = Dio();
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, interceptorHandler) {
        try {
          interceptorHandler.resolve(handler(options));
        } on DioException catch (e) {
          interceptorHandler.reject(e);
        }
      },
    ),
  );
  return dio;
}

void main() {
  test('list sends query parameters and parses PromotionPage', () async {
    late RequestOptions captured;
    final repo = PromotionRepositoryImpl(
      PromotionRemoteDataSource(
        _dioFor((options) {
          captured = options;
          return Response<Object?>(
            requestOptions: options,
            statusCode: 200,
            data: {
              'content': [_promotionDetailJson()],
              'page': 0,
              'size': 20,
              'totalElements': 1,
              'totalPages': 1,
            },
          );
        }),
      ),
    );

    final result = await repo.list(
      const PromotionQuery(
        q: 'SALE',
        status: PromotionStatus.active,
        discountType: DiscountType.percentage,
        activeOnDate: ReportDate(2026, 12, 23),
        sortBy: PromotionSortBy.code,
        direction: PromotionSortDirection.asc,
      ),
    );

    expect(captured.method, 'GET');
    expect(captured.path, '/api/v1/promotions');
    expect(captured.queryParameters, {
      'status': 'ACTIVE',
      'discountType': 'PERCENTAGE',
      'activeOnDate': '2026-12-23',
      'q': 'SALE',
      'page': 0,
      'size': 20,
      'sortBy': 'code',
      'direction': 'asc',
    });
    expect(result, isA<Success>());
    final page = (result as Success).value;
    expect(page.content.single.code, 'SALE15');
    expect(page.content.single.effectiveStatus, PromotionEffectiveStatus.running);
  });

  test('create uppercases code and forces null maxDiscountAmount for FIXED_AMOUNT', () async {
    late RequestOptions captured;
    final repo = PromotionRepositoryImpl(
      PromotionRemoteDataSource(
        _dioFor((options) {
          captured = options;
          return Response<Object?>(
            requestOptions: options,
            statusCode: 201,
            data: _promotionDetailJson(id: 'p-new'),
          );
        }),
      ),
    );

    final result = await repo.create(
      CreatePromotionInput(
        code: ' giam20k ',
        name: 'Giảm 20k',
        description: '  ',
        discountType: DiscountType.fixedAmount,
        discountValue: MenuPrice.parse('20000'),
        maxDiscountAmount: MenuPrice.parse('99999'),
        startDate: const ReportDate(2026, 12, 23),
        endDate: const ReportDate(2026, 12, 31),
      ),
    );

    expect(captured.method, 'POST');
    expect(captured.data, {
      'code': 'GIAM20K',
      'name': 'Giảm 20k',
      'description': null,
      'discountType': 'FIXED_AMOUNT',
      'discountValue': 20000,
      'maxDiscountAmount': null,
      'minOrderAmount': 0,
      'startDate': '2026-12-23',
      'endDate': '2026-12-31',
      'usageLimit': null,
    });
    expect(result, isA<Success>());
  });

  test('update and changeStatus send expectedVersion and validate response id', () async {
    final calls = <RequestOptions>[];
    final repo = PromotionRepositoryImpl(
      PromotionRemoteDataSource(
        _dioFor((options) {
          calls.add(options);
          if (options.method == 'PUT') {
            return Response<Object?>(
              requestOptions: options,
              statusCode: 200,
              data: _promotionDetailJson(id: 'p1', version: 1),
            );
          }
          return Response<Object?>(
            requestOptions: options,
            statusCode: 200,
            data: _promotionDetailJson(
              id: 'p1',
              status: 'PAUSED',
              effectiveStatus: 'PAUSED',
              version: 2,
            ),
          );
        }),
      ),
    );

    final updated = await repo.update(
      'p1',
      UpdatePromotionInput(
        expectedVersion: 0,
        name: 'Updated',
        discountType: DiscountType.percentage,
        discountValue: MenuPrice.parse('20'),
        maxDiscountAmount: MenuPrice.parse('60000'),
        minOrderAmount: MenuPrice.parse('150000'),
        startDate: const ReportDate(2026, 12, 23),
        endDate: const ReportDate(2026, 12, 31),
        usageLimit: 150,
      ),
    );
    expect(updated, isA<Success>());
    expect(calls.first.method, 'PUT');
    expect(calls.first.path, '/api/v1/promotions/p1');
    expect((calls.first.data as Map)['expectedVersion'], 0);
    expect((calls.first.data as Map).containsKey('code'), isFalse);

    final paused = await repo.changeStatus(
      'p1',
      const ChangePromotionStatusInput(
        expectedVersion: 1,
        status: PromotionStatus.paused,
      ),
    );
    expect(paused, isA<Success>());
    expect(calls.last.method, 'PATCH');
    expect(calls.last.path, '/api/v1/promotions/p1/status');
    expect(calls.last.data, {'expectedVersion': 1, 'status': 'PAUSED'});
  });

  test('maps malformed payload to INVALID_PROMOTION_RESPONSE failure', () async {
    final repo = PromotionRepositoryImpl(
      PromotionRemoteDataSource(
        _dioFor(
          (options) => Response<Object?>(
            requestOptions: options,
            statusCode: 200,
            data: {'id': 'p1', 'code': 'BROKEN'},
          ),
        ),
      ),
    );

    final result = await repo.detail('p1');
    expect(result, isA<Error>());
    final failure = (result as Error).failure;
    expect(failure.type, FailureType.internal);
    expect(failure.code, 'INVALID_PROMOTION_RESPONSE');
  });
}

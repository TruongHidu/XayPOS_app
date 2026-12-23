import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/core/auth/app_session.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/order/data/data_sources/order_remote_data_source.dart';
import 'package:pos_saas_app/features/order/data/data_sources/payment_group_remote_data_source.dart';
import 'package:pos_saas_app/features/order/data/repositories/order_repository_impl.dart';
import 'package:pos_saas_app/features/order/data/repositories/payment_group_repository_impl.dart';
import 'package:pos_saas_app/features/order/domain/entities/order_inputs.dart';
import 'package:pos_saas_app/features/order/domain/entities/order_payment.dart';
import 'package:pos_saas_app/features/order/domain/entities/payment_group.dart';
import 'package:pos_saas_app/features/order/domain/use_cases/order_use_cases.dart';
import 'package:pos_saas_app/features/order/domain/use_cases/payment_group_use_cases.dart';
import 'package:pos_saas_app/features/order/presentation/controllers/order_events.dart';
import 'package:pos_saas_app/features/order/presentation/controllers/payment_group_checkout_controller.dart';

import '../../helpers/auth_fakes.dart';
import '../../helpers/qr_fakes.dart';

class _SeqKeys implements OrderKeyGenerator {
  int _n = 0;
  @override
  String next() => 'pg-key-${++_n}';
}

Map<String, dynamic> _orderSummaryJson({
  required String id,
  required String code,
  String status = 'SERVED',
  String paymentStatus = 'UNPAID',
  String currencyCode = 'VND',
  num totalAmount = 100000,
  int version = 3,
  String? tableSessionId = 'ts-1',
}) => {
  'id': id,
  'orderCode': code,
  'serviceType': tableSessionId == null ? 'TAKEAWAY' : 'DINE_IN',
  'sourceChannel': 'WAITER',
  'tableSessionId': tableSessionId,
  'status': status,
  'paymentStatus': paymentStatus,
  'customerName': null,
  'guestCount': 2,
  'currencyCode': currencyCode,
  'totalAmount': totalAmount,
  'paidAmount': paymentStatus == 'PAID' ? totalAmount : 0,
  'createdAt': '2026-12-21T10:00:00Z',
  'updatedAt': '2026-12-21T10:10:00Z',
  'version': version,
};

Map<String, dynamic> _orderSnapshotJson({
  required String id,
  required String code,
  String status = 'SERVED',
  String paymentStatus = 'UNPAID',
  String? tableLabel = 'B01 + B02',
  int version = 3,
  num totalAmount = 100000,
}) => {
  'orderId': id,
  'orderCode': code,
  'serviceType': 'DINE_IN',
  'tableSessionId': 'ts-$id',
  'tableLabel': tableLabel,
  'status': status,
  'paymentStatus': paymentStatus,
  'version': version,
  'subtotalAmount': totalAmount,
  'discountAmount': 0,
  'taxAmount': 0,
  'serviceChargeAmount': 0,
  'totalAmount': totalAmount,
  'items': [
    {
      'orderItemId': 'item-$id',
      'itemName': 'Cơm tấm',
      'unit': 'đĩa',
      'quantity': 2,
      'unitPrice': totalAmount / 2,
      'discountAmount': 0,
      'lineTotal': totalAmount,
      'note': null,
    },
  ],
};

Map<String, dynamic> _previewJson() => {
  'orderCount': 2,
  'currencyCode': 'VND',
  'subtotalAmount': 250000,
  'discountAmount': 0,
  'taxAmount': 0,
  'serviceChargeAmount': 0,
  'totalAmount': 250000,
  'orders': [
    _orderSnapshotJson(
      id: 'o1',
      code: 'OD-261221-001',
      version: 3,
      totalAmount: 100000,
    ),
    _orderSnapshotJson(
      id: 'o2',
      code: 'OD-261221-002',
      tableLabel: 'B03',
      version: 2,
      totalAmount: 150000,
    ),
  ],
};

Map<String, dynamic> _detailJson({String method = 'TRANSFER'}) => {
  'id': 'pg-1',
  'groupCode': 'PG-261221-001',
  'status': 'SUCCESS',
  'paymentMethod': method,
  'orderCount': 2,
  'totalAmount': 250000,
  'currencyCode': 'VND',
  'referenceNo': method == 'TRANSFER' ? 'FT261221999' : null,
  'note': 'Gộp bàn',
  'paidAt': '2026-12-21T11:00:00Z',
  'createdBy': 'u1',
  'payments': [
    {
      'id': 'p1',
      'orderId': 'o1',
      'paymentCode': 'PM-1',
      'amount': 100000,
      'currencyCode': 'VND',
      'paymentMethod': method,
      'confirmationSource': 'STAFF_MANUAL',
      'provider': null,
      'status': 'SUCCESS',
      'referenceNo': method == 'TRANSFER' ? 'FT261221999' : null,
      'requestedAt': '2026-12-21T11:00:00Z',
      'paidAt': '2026-12-21T11:00:00Z',
      'createdBy': 'u1',
      'paymentGroupId': 'pg-1',
    },
  ],
  'orders': [
    _orderSnapshotJson(
      id: 'o1',
      code: 'OD-261221-001',
      paymentStatus: 'PAID',
      version: 4,
      totalAmount: 100000,
    ),
    _orderSnapshotJson(
      id: 'o2',
      code: 'OD-261221-002',
      tableLabel: 'B03',
      paymentStatus: 'PAID',
      version: 3,
      totalAmount: 150000,
    ),
  ],
};

AppSession _cashierSession() => makeAppSession(
  permissions: const {
    'ORDER_VIEW',
    'ORDER_COMPLETE',
    'TABLE_VIEW',
    'TABLE_CLOSE',
    'PAYMENT_VIEW',
    'PAYMENT_CREATE',
    'PAYMENT_CONFIRM',
  },
  features: const {
    'ORDER_MANAGEMENT',
    'TABLE_MANAGEMENT',
    'PAYMENT_MANAGEMENT',
  },
);

void main() {
  group('PaymentGroup data & controller contracts', () {
    test(
      'full flow: preview, transfer QR, create with Idempotency-Key, and complete-orders',
      () async {
        final requests = <RequestOptions>[];
        final dio = Dio(BaseOptions(baseUrl: 'https://pg.invalid'));
        addTearDown(() => dio.close(force: true));
        dio.interceptors.add(
          InterceptorsWrapper(
            onRequest: (r, h) {
              requests.add(r);
              if (r.method == 'GET' && r.path == '/api/v1/orders') {
                h.resolve(
                  Response(
                    requestOptions: r,
                    statusCode: 200,
                    data: {
                      'content': [
                        _orderSummaryJson(id: 'o1', code: 'OD-1'),
                        _orderSummaryJson(
                          id: 'o2',
                          code: 'OD-2',
                          totalAmount: 150000,
                        ),
                        // OPEN draft & PAID order should be filtered out.
                        _orderSummaryJson(
                          id: 'o-draft',
                          code: 'OD-DRAFT',
                          status: 'OPEN',
                        ),
                        _orderSummaryJson(
                          id: 'o-paid',
                          code: 'OD-PAID',
                          paymentStatus: 'PAID',
                        ),
                      ],
                      'page': 0,
                      'size': 100,
                      'totalElements': 4,
                      'totalPages': 1,
                    },
                  ),
                );
                return;
              }
              if (r.method == 'POST' &&
                  r.path == '/api/v1/payment-groups/preview') {
                h.resolve(
                  Response(
                    requestOptions: r,
                    statusCode: 200,
                    data: _previewJson(),
                  ),
                );
                return;
              }
              if (r.method == 'POST' &&
                  r.path == '/api/v1/payment-groups/transfer-qr') {
                h.resolve(
                  Response(
                    requestOptions: r,
                    statusCode: 200,
                    data: {
                      'orderCount': 2,
                      'totalAmount': 250000,
                      'currencyCode': 'VND',
                      'bankBin': '970415',
                      'accountNumber': '113366668888',
                      'accountName': 'XAYPOS TEST',
                      'transferContent': 'TT GOP 3A9F12C8E01B',
                      'qrPayload': '000201...',
                      'orders': [
                        {
                          'orderId': 'o1',
                          'orderCode': 'OD-261221-001',
                          'version': 3,
                          'amount': 100000,
                          'tableLabel': 'B01 + B02',
                        },
                      ],
                    },
                  ),
                );
                return;
              }
              if (r.method == 'POST' &&
                  r.path == '/api/v1/payment-groups/transfer-qr/image') {
                h.resolve(
                  Response(
                    requestOptions: r,
                    statusCode: 200,
                    data: tinyPng,
                    headers: Headers.fromMap({
                      Headers.contentTypeHeader: ['image/png'],
                    }),
                  ),
                );
                return;
              }
              if (r.method == 'POST' && r.path == '/api/v1/payment-groups') {
                h.resolve(
                  Response(
                    requestOptions: r,
                    statusCode: 201,
                    headers: Headers.fromMap({
                      'idempotency-replayed': ['false'],
                    }),
                    data: _detailJson(),
                  ),
                );
                return;
              }
              if (r.method == 'POST' &&
                  r.path == '/api/v1/payment-groups/pg-1/complete-orders') {
                h.resolve(
                  Response(
                    requestOptions: r,
                    statusCode: 200,
                    data: {
                      'paymentGroupId': 'pg-1',
                      'groupCode': 'PG-261221-001',
                      'completedOrderCount': 2,
                      'orders': [
                        {
                          'orderId': 'o1',
                          'orderCode': 'OD-261221-001',
                          'tableSessionId': 'ts-o1',
                          'version': 5,
                        },
                        {
                          'orderId': 'o2',
                          'orderCode': 'OD-261221-002',
                          'tableSessionId': 'ts-o2',
                          'version': 4,
                        },
                      ],
                    },
                  ),
                );
                return;
              }
              h.reject(DioException(requestOptions: r));
            },
          ),
        );

        final orderRepo = OrderRepositoryImpl(OrderRemoteDataSource(dio));
        final pgRepo = PaymentGroupRepositoryImpl(
          PaymentGroupRemoteDataSource(dio),
        );
        final events = OrderEvents();
        addTearDown(events.dispose);
        var cashbookNotified = 0;
        var tableNotified = 0;
        final c = PaymentGroupCheckoutController(
          session: _cashierSession,
          events: events,
          getOrders: GetOrders(orderRepo),
          previewGroup: PreviewPaymentGroup(pgRepo),
          getTransferQr: GetPaymentGroupTransferQr(pgRepo),
          createGroup: CreatePaymentGroup(pgRepo),
          completeGroupOrders: CompletePaymentGroupOrders(pgRepo),
          keys: _SeqKeys(),
          onTablesChanged: (_) => tableNotified++,
          onCashbookChanged: () => cashbookNotified++,
        );
        addTearDown(c.dispose);

        await c.loadCandidates();
        expect(c.candidates.map((e) => e.id), ['o1', 'o2']);

        c.toggleOrder(c.candidates[0]);
        expect(c.canRequestPreview, false);
        c.toggleOrder(c.candidates[1]);
        expect(c.canRequestPreview, true);

        final prevRes = await c.loadPreview();
        expect(prevRes, isA<Success<PaymentGroupPreview>>());
        expect(c.preview?.totalAmount.minorUnits, 25000000);

        c.setPaymentMethod(OrderPaymentMethod.transfer);
        await pumpEventQueue();
        expect(c.transferQr?.details.transferContent, 'TT GOP 3A9F12C8E01B');
        expect(c.referenceNo, 'TT GOP 3A9F12C8E01B');

        c.setReferenceNo('FT261221999');
        c.setNote('Gộp bàn');
        final payRes = await c.submitPay();
        expect(payRes, isA<Success<PaymentGroupSubmission>>());
        expect(c.paidDetail?.groupCode, 'PG-261221-001');
        expect(c.paidReplayed, false);
        expect(cashbookNotified, 1);
        expect(tableNotified, 1);

        final createReq = requests.firstWhere(
          (r) => r.method == 'POST' && r.path == '/api/v1/payment-groups',
        );
        expect(createReq.headers['Idempotency-Key'], 'pg-key-1');
        expect(createReq.data, {
          'orders': [
            {'orderId': 'o1', 'expectedOrderVersion': 3},
            {'orderId': 'o2', 'expectedOrderVersion': 2},
          ],
          'paymentMethod': 'TRANSFER',
          'totalAmount': 250000,
          'referenceNo': 'FT261221999',
          'note': 'Gộp bàn',
        });

        final compRes = await c.completeAllOrders();
        expect(compRes, isA<Success<CompletePaymentGroupResult>>());
        expect(c.completedResult?.completedOrderCount, 2);
        expect(tableNotified, 2);
      },
    );

    test(
      'timeout keeps same Idempotency-Key on retry; 409 CONCURRENT_PAYMENT_UPDATE triggers preview refresh and new key',
      () async {
        final keysSeen = <String?>[];
        var attempt = 0;
        final dio = Dio(BaseOptions(baseUrl: 'https://pg.invalid'));
        addTearDown(() => dio.close(force: true));
        dio.interceptors.add(
          InterceptorsWrapper(
            onRequest: (r, h) {
              if (r.path == '/api/v1/orders') {
                h.resolve(
                  Response(
                    requestOptions: r,
                    statusCode: 200,
                    data: {
                      'content': [
                        _orderSummaryJson(id: 'o1', code: 'OD-1'),
                        _orderSummaryJson(id: 'o2', code: 'OD-2'),
                      ],
                      'page': 0,
                      'size': 100,
                      'totalElements': 2,
                      'totalPages': 1,
                    },
                  ),
                );
                return;
              }
              if (r.path == '/api/v1/payment-groups/preview') {
                h.resolve(
                  Response(
                    requestOptions: r,
                    statusCode: 200,
                    data: _previewJson(),
                  ),
                );
                return;
              }
              if (r.path == '/api/v1/payment-groups') {
                attempt++;
                keysSeen.add(r.headers['Idempotency-Key'] as String?);
                if (attempt == 1) {
                  h.reject(
                    DioException(
                      requestOptions: r,
                      type: DioExceptionType.receiveTimeout,
                    ),
                  );
                  return;
                }
                if (attempt == 2) {
                  h.reject(
                    DioException(
                      requestOptions: r,
                      type: DioExceptionType.badResponse,
                      response: Response(
                        requestOptions: r,
                        statusCode: 409,
                        data: {
                          'code': 'CONCURRENT_PAYMENT_UPDATE',
                          'message': 'Changed',
                        },
                      ),
                    ),
                  );
                  return;
                }
                h.resolve(
                  Response(
                    requestOptions: r,
                    statusCode: 201,
                    data: _detailJson(method: 'CASH'),
                  ),
                );
                return;
              }
              h.reject(DioException(requestOptions: r));
            },
          ),
        );

        final orderRepo = OrderRepositoryImpl(OrderRemoteDataSource(dio));
        final pgRepo = PaymentGroupRepositoryImpl(
          PaymentGroupRemoteDataSource(dio),
        );
        final events = OrderEvents();
        addTearDown(events.dispose);
        final c = PaymentGroupCheckoutController(
          session: _cashierSession,
          events: events,
          getOrders: GetOrders(orderRepo),
          previewGroup: PreviewPaymentGroup(pgRepo),
          getTransferQr: GetPaymentGroupTransferQr(pgRepo),
          createGroup: CreatePaymentGroup(pgRepo),
          completeGroupOrders: CompletePaymentGroupOrders(pgRepo),
          keys: _SeqKeys(),
        );
        addTearDown(c.dispose);

        await c.loadCandidates();
        c.toggleOrder(c.candidates[0]);
        c.toggleOrder(c.candidates[1]);
        await c.loadPreview();

        // Attempt 1: timeout → uncertain, retains key 'pg-key-1'
        await c.submitPay();
        expect(c.paymentUncertain, true);
        expect(c.canRetryPay, true);

        // Attempt 2: retry reuses EXACT SAME key 'pg-key-1', receives 409 CONCURRENT_PAYMENT_UPDATE
        await c.retryPay();
        expect(c.paymentUncertain, false);
        expect(c.needsPreviewRefresh, true);
        expect(c.canSubmitPay, false);

        // Reload preview → generates new key 'pg-key-2' on next submit
        await c.loadPreview();
        expect(c.needsPreviewRefresh, false);
        final finalRes = await c.submitPay();
        expect(finalRes, isA<Success<PaymentGroupSubmission>>());
        expect(keysSeen, ['pg-key-1', 'pg-key-1', 'pg-key-2']);
      },
    );

    test(
      'TRANSFER without referenceNo fails client validation and TRANSFER_ACCOUNT_NOT_CONFIGURED returns null QR',
      () async {
        final dio = Dio(BaseOptions(baseUrl: 'https://pg.invalid'));
        addTearDown(() => dio.close(force: true));
        dio.interceptors.add(
          InterceptorsWrapper(
            onRequest: (r, h) {
              if (r.path == '/api/v1/payment-groups/transfer-qr') {
                h.reject(
                  DioException(
                    requestOptions: r,
                    type: DioExceptionType.badResponse,
                    response: Response(
                      requestOptions: r,
                      statusCode: 409,
                      data: {
                        'code': 'TRANSFER_ACCOUNT_NOT_CONFIGURED',
                        'message': 'Not configured',
                      },
                    ),
                  ),
                );
                return;
              }
              if (r.path == '/api/v1/payment-groups/preview') {
                h.resolve(
                  Response(
                    requestOptions: r,
                    statusCode: 200,
                    data: _previewJson(),
                  ),
                );
                return;
              }
              if (r.path == '/api/v1/orders') {
                h.resolve(
                  Response(
                    requestOptions: r,
                    statusCode: 200,
                    data: {
                      'content': [
                        _orderSummaryJson(id: 'o1', code: 'OD-1'),
                        _orderSummaryJson(id: 'o2', code: 'OD-2'),
                        _orderSummaryJson(
                          id: 'o3',
                          code: 'OD-3',
                          currencyCode: 'USD',
                        ),
                      ],
                      'page': 0,
                      'size': 100,
                      'totalElements': 3,
                      'totalPages': 1,
                    },
                  ),
                );
                return;
              }
              h.reject(DioException(requestOptions: r));
            },
          ),
        );

        final orderRepo = OrderRepositoryImpl(OrderRemoteDataSource(dio));
        final pgRepo = PaymentGroupRepositoryImpl(
          PaymentGroupRemoteDataSource(dio),
        );
        final events = OrderEvents();
        addTearDown(events.dispose);
        final c = PaymentGroupCheckoutController(
          session: _cashierSession,
          events: events,
          getOrders: GetOrders(orderRepo),
          previewGroup: PreviewPaymentGroup(pgRepo),
          getTransferQr: GetPaymentGroupTransferQr(pgRepo),
          createGroup: CreatePaymentGroup(pgRepo),
          completeGroupOrders: CompletePaymentGroupOrders(pgRepo),
          keys: _SeqKeys(),
        );
        addTearDown(c.dispose);

        await c.loadCandidates();
        c.toggleOrder(c.candidates[0]);
        // Different currency (USD) cannot be selected alongside VND.
        expect(c.canToggleOrder(c.candidates[2]), false);
        c.toggleOrder(c.candidates[1]);
        await c.loadPreview();

        c.setPaymentMethod(OrderPaymentMethod.transfer);
        await pumpEventQueue();
        expect(c.qrNotConfigured, true);
        expect(c.transferQr, isNull);

        // Missing referenceNo fails client validation without sending POST.
        final res = await c.submitPay();
        expect(res, isA<Error<PaymentGroupSubmission>>());
        expect(c.payFailure?.fieldErrors.containsKey('referenceNo'), true);
      },
    );

    test('list and detail endpoints parse PaymentGroupPage & PaymentGroupDetail', () async {
      final dio = Dio(BaseOptions(baseUrl: 'https://pg.invalid'));
      addTearDown(() => dio.close(force: true));
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (r, h) {
            if (r.method == 'GET' && r.path == '/api/v1/payment-groups') {
              h.resolve(
                Response(
                  requestOptions: r,
                  statusCode: 200,
                  data: {
                    'content': [_detailJson()],
                    'page': 0,
                    'size': 20,
                    'totalElements': 1,
                    'totalPages': 1,
                  },
                ),
              );
              return;
            }
            if (r.method == 'GET' && r.path == '/api/v1/payment-groups/pg-1') {
              h.resolve(
                Response(
                  requestOptions: r,
                  statusCode: 200,
                  data: _detailJson(),
                ),
              );
              return;
            }
            h.reject(DioException(requestOptions: r));
          },
        ),
      );
      final repo = PaymentGroupRepositoryImpl(
        PaymentGroupRemoteDataSource(dio),
      );
      final listRes = await repo.list(page: 0, size: 20);
      expect(listRes, isA<Success<PaymentGroupPage>>());
      expect((listRes as Success<PaymentGroupPage>).value.content.single.groupCode, 'PG-261221-001');

      final detailRes = await repo.detail('pg-1');
      expect(detailRes, isA<Success<PaymentGroupDetail>>());
      final detail = (detailRes as Success<PaymentGroupDetail>).value;
      expect(detail.payments.single.paymentGroupId, 'pg-1');
      expect(detail.orders, hasLength(2));
    });
  });
}

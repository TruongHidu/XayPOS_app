import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/app/theme/app_theme.dart';
import 'package:pos_saas_app/core/auth/access_policy.dart';
import 'package:pos_saas_app/core/l10n/app_l10n.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/auth/domain/entities/login_credentials.dart';
import 'package:pos_saas_app/features/cashbook/domain/entities/cashbook_enums.dart';
import 'package:pos_saas_app/features/cashbook/domain/entities/cashbook_records.dart';
import 'package:pos_saas_app/features/cashbook/presentation/screens/cashbook_screen.dart';
import 'package:pos_saas_app/features/order/data/data_sources/order_remote_data_source.dart';
import 'package:pos_saas_app/features/order/data/data_sources/payment_group_remote_data_source.dart';
import 'package:pos_saas_app/features/order/data/dto/order_dto.dart';
import 'package:pos_saas_app/features/order/data/repositories/order_repository_impl.dart';
import 'package:pos_saas_app/features/order/data/repositories/payment_group_repository_impl.dart';
import 'package:pos_saas_app/features/order/presentation/screens/order_detail_screen.dart';
import 'package:pos_saas_app/features/order/presentation/screens/payment_group_checkout_screen.dart';
import 'package:pos_saas_app/features/order/presentation/widgets/payment_group_detail_dialog.dart';
import 'package:pos_saas_app/features/order/presentation/widgets/payment_group_history_dialog.dart';

import '../../helpers/auth_fakes.dart';
import '../../helpers/qr_fakes.dart';
import '../cashbook/cashbook_fakes.dart';
import '../tables/table_fakes.dart';

const _allPgPermissions = {
  'ORDER_VIEW',
  'ORDER_COMPLETE',
  'TABLE_VIEW',
  'TABLE_CLOSE',
  'PAYMENT_VIEW',
  'PAYMENT_CREATE',
  'PAYMENT_CONFIRM',
};
const _allPgFeatures = {
  'ORDER_MANAGEMENT',
  'TABLE_MANAGEMENT',
  'PAYMENT_MANAGEMENT',
};

Map<String, dynamic> _summaryJson(
  String id,
  String code, {
  num total = 100000,
  String status = 'SERVED',
  String paymentStatus = 'UNPAID',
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
  'currencyCode': 'VND',
  'totalAmount': total,
  'paidAmount': paymentStatus == 'PAID' ? total : 0,
  'createdAt': '2026-12-21T10:00:00Z',
  'updatedAt': '2026-12-21T10:05:00Z',
  'version': 3,
};

Map<String, dynamic> _snapJson(
  String id,
  String code, {
  String tableLabel = 'B01 + B02',
  num total = 100000,
  String status = 'SERVED',
  String paymentStatus = 'UNPAID',
}) => {
  'orderId': id,
  'orderCode': code,
  'serviceType': 'DINE_IN',
  'tableSessionId': 'ts-$id',
  'tableLabel': tableLabel,
  'status': status,
  'paymentStatus': paymentStatus,
  'version': 3,
  'subtotalAmount': total,
  'discountAmount': 0,
  'taxAmount': 0,
  'serviceChargeAmount': 0,
  'totalAmount': total,
  'items': [
    {
      'orderItemId': 'i-$id',
      'itemName': 'Cơm tấm',
      'unit': 'đĩa',
      'quantity': 2,
      'unitPrice': total / 2,
      'discountAmount': 0,
      'lineTotal': total,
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
    _snapJson('o1', 'OD-261221-001', tableLabel: 'B01 + B02', total: 100000),
    _snapJson('o2', 'OD-261221-002', tableLabel: 'B03', total: 150000),
  ],
};

Map<String, dynamic> _detailJson({String status = 'SERVED'}) => {
  'id': 'pg-1',
  'groupCode': 'PG-261221-001',
  'status': 'SUCCESS',
  'paymentMethod': 'TRANSFER',
  'orderCount': 2,
  'totalAmount': 250000,
  'currencyCode': 'VND',
  'referenceNo': 'TT GOP 3A9F12C8E01B',
  'note': 'Gộp bàn khách đoàn',
  'paidAt': '2026-12-21T11:00:00Z',
  'createdBy': 'u1',
  'payments': [
    {
      'id': 'p1',
      'orderId': 'o1',
      'paymentCode': 'PM-1',
      'amount': 100000,
      'currencyCode': 'VND',
      'paymentMethod': 'TRANSFER',
      'confirmationSource': 'STAFF_MANUAL',
      'provider': null,
      'status': 'SUCCESS',
      'referenceNo': 'TT GOP 3A9F12C8E01B',
      'requestedAt': '2026-12-21T11:00:00Z',
      'paidAt': '2026-12-21T11:00:00Z',
      'createdBy': 'u1',
      'paymentGroupId': 'pg-1',
    },
  ],
  'orders': [
    _snapJson(
      'o1',
      'OD-261221-001',
      tableLabel: 'B01 + B02',
      total: 100000,
      status: status,
      paymentStatus: 'PAID',
    ),
    _snapJson(
      'o2',
      'OD-261221-002',
      tableLabel: 'B03',
      total: 150000,
      status: status,
      paymentStatus: 'PAID',
    ),
  ],
};

Dio _makeDio({bool failFirstCreateWithConflict = false}) {
  var createCalls = 0;
  final dio = Dio(BaseOptions(baseUrl: 'https://pg-widget.invalid'));
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (r, h) {
        if (r.method == 'GET' && r.path == '/api/v1/orders') {
          h.resolve(
            Response(
              requestOptions: r,
              statusCode: 200,
              data: {
                'content': [
                  _summaryJson('o1', 'OD-261221-001', total: 100000),
                  _summaryJson(
                    'o2',
                    'OD-261221-002',
                    total: 150000,
                    tableSessionId: 'ts-2',
                  ),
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
        if (r.method == 'GET' && r.path == '/api/v1/orders/o1/payments') {
          h.resolve(
            Response(
              requestOptions: r,
              statusCode: 200,
              data: [
                {
                  'id': 'p1',
                  'orderId': 'o1',
                  'paymentCode': 'PM-1',
                  'amount': 100000,
                  'currencyCode': 'VND',
                  'paymentMethod': 'TRANSFER',
                  'confirmationSource': 'STAFF_MANUAL',
                  'provider': null,
                  'status': 'SUCCESS',
                  'referenceNo': 'TT GOP 3A9F12C8E01B',
                  'requestedAt': '2026-12-21T11:00:00Z',
                  'paidAt': '2026-12-21T11:00:00Z',
                  'createdBy': 'u1',
                  'paymentGroupId': 'pg-1',
                },
              ],
            ),
          );
          return;
        }
        if (r.method == 'POST' && r.path == '/api/v1/payment-groups/preview') {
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
          createCalls++;
          if (failFirstCreateWithConflict && createCalls == 1) {
            h.reject(
              DioException(
                requestOptions: r,
                type: DioExceptionType.badResponse,
                response: Response(
                  requestOptions: r,
                  statusCode: 409,
                  data: {
                    'code': 'CONCURRENT_PAYMENT_UPDATE',
                    'message': 'Order changed',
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
              headers: Headers.fromMap({
                'idempotency-replayed': ['false'],
              }),
              data: _detailJson(),
            ),
          );
          return;
        }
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
  return dio;
}

Future<void> _pumpPg(
  WidgetTester tester, {
  required Dio dio,
  required Widget child,
  Set<String> permissions = _allPgPermissions,
  Set<String> features = _allPgFeatures,
  double textScale = 1.0,
}) async {
  final tables = TableServer()..empty = true;
  final auth = makeController(
    authRepository: FakeAuthRepository()
      ..loginResult = Success(makeAuthSession(permissions: permissions)),
    entitlementRepository: FakeEntitlementRepository()
      ..result = Success(makeEntitlement(features: features)),
  );
  await auth.login(
    const LoginCredentials(email: 'a@b.com', password: 'password'),
  );
  final container = ProviderContainer(
    overrides: [
      authControllerProvider.overrideWith((ref) => auth),
      orderRepositoryProvider.overrideWithValue(
        OrderRepositoryImpl(OrderRemoteDataSource(dio)),
      ),
      paymentGroupRepositoryProvider.overrideWithValue(
        PaymentGroupRepositoryImpl(PaymentGroupRemoteDataSource(dio)),
      ),
      restaurantTableRepositoryProvider.overrideWithValue(tables.tables),
      tableSessionRepositoryProvider.overrideWithValue(tables.sessions),
    ],
  );
  addTearDown(container.dispose);
  addTearDown(tables.close);
  addTearDown(() => dio.close(force: true));

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('vi'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, w) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: w!,
        ),
        home: Scaffold(body: child),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('Đợt 4 — PaymentGroupCheckoutScreen E2E & responsive', () {
    test('route guard for /app/payment-groups/new checks exact permissions', () {
      final full = makeAppSession(
        permissions: _allPgPermissions,
        features: _allPgFeatures,
      );
      final noConfirm = makeAppSession(
        permissions: {'ORDER_VIEW', 'PAYMENT_CREATE'},
        features: _allPgFeatures,
      );
      expect(AccessPolicy.canOpenRoute(full, '/app/payment-groups/new'), true);
      expect(
        AccessPolicy.canOpenRoute(noConfirm, '/app/payment-groups/new'),
        false,
      );
    });

    testWidgets(
      'select 2 orders → preview → VietQR → 409 refresh → confirm → complete orders',
      (tester) async {
        final dio = _makeDio(failFirstCreateWithConflict: true);
        await _pumpPg(
          tester,
          dio: dio,
          child: const PaymentGroupCheckoutScreen(),
        );

        expect(find.byKey(const ValueKey('pg-candidate-o1')), findsOneWidget);
        expect(find.byKey(const ValueKey('pg-candidate-o2')), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('pg-candidate-o1')));
        await tester.tap(find.byKey(const ValueKey('pg-candidate-o2')));
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const ValueKey('pg-preview-btn')));
        await tester.pumpAndSettle();

        expect(find.textContaining('B01 + B02'), findsOneWidget);
        expect(find.textContaining('250.000'), findsWidgets);

        // Switch to TRANSFER and verify VietQR renders + pre-fills reference.
        await tester.tap(find.text('Chuyển khoản'));
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey('pg-qr-panel')), findsOneWidget);
        expect(find.text('TT GOP 3A9F12C8E01B'), findsWidgets);

        // First confirm hits 409 CONCURRENT_PAYMENT_UPDATE → shows refresh preview button.
        await tester.tap(find.byKey(const ValueKey('pg-confirm-btn')));
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('pg-refresh-preview-btn')),
          findsOneWidget,
        );

        // Refresh preview, then confirm succeeds.
        await tester.tap(find.byKey(const ValueKey('pg-refresh-preview-btn')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('pg-confirm-btn')));
        await tester.pumpAndSettle();

        expect(find.text('PG-261221-001'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('pg-complete-orders-btn')),
          findsOneWidget,
        );

        // Complete all orders & close tables.
        await tester.tap(find.byKey(const ValueKey('pg-complete-orders-btn')));
        await tester.pumpAndSettle();
        expect(
          find.text('Đã hoàn tất 2 đơn và đóng toàn bộ bàn liên quan.'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'responsive at 320px width and 200% text scale with zero overflow',
      (tester) async {
        tester.view.physicalSize = const Size(320, 760);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final dio = _makeDio();
        await _pumpPg(
          tester,
          dio: dio,
          textScale: 2.0,
          child: const PaymentGroupCheckoutScreen(),
        );
        expect(tester.takeException(), isNull);

        final o1 = find.byKey(const ValueKey('pg-candidate-o1'));
        final o2 = find.byKey(const ValueKey('pg-candidate-o2'));
        await tester.scrollUntilVisible(
          o1,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(o1);
        await tester.scrollUntilVisible(
          o2,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(o2);
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('pg-preview-btn')));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('Đợt 5 — History, Detail Dialog & Order Detail cross-link', () {
    testWidgets(
      'PaymentGroupHistoryDialog opens PaymentGroupDetailDialog on tap',
      (tester) async {
        final dio = _makeDio();
        await _pumpPg(
          tester,
          dio: dio,
          child: const PaymentGroupHistoryDialog(),
        );

        expect(find.byKey(const ValueKey('pg-history-row-pg-1')), findsOneWidget);
        expect(find.text('PG-261221-001'), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('pg-history-row-pg-1')));
        await tester.pumpAndSettle();

        expect(find.text('Hóa đơn thanh toán gộp'), findsOneWidget);
        expect(find.byKey(const ValueKey('pg-copy-receipt-btn')), findsOneWidget);
        expect(find.byKey(const ValueKey('pg-detail-complete-btn')), findsOneWidget);
      },
    );

    testWidgets(
      'OrderDetailScreen shows View group bill link for paid grouped order',
      (tester) async {
        final dio = _makeDio();
        final paidOrder = OrderDto.detail({
          ..._summaryJson(
            'o1',
            'OD-261221-001',
            paymentStatus: 'PAID',
            tableSessionId: null,
          ),
          'customerPhone': null,
          'note': null,
          'subtotalAmount': 100000,
          'discountAmount': 0,
          'taxAmount': 0,
          'serviceChargeAmount': 0,
          'createdBy': 'u1',
          'confirmedAt': '2026-12-21T10:01:00Z',
          'completedAt': null,
          'cancelledAt': null,
          'cancelReason': null,
          'items': [
            {
              'id': 'l1',
              'itemId': 'm1',
              'itemName': 'Cơm tấm',
              'unit': 'đĩa',
              'quantity': 2,
              'unitPrice': 50000,
              'discountAmount': 0,
              'lineTotal': 100000,
              'status': 'SERVED',
              'note': null,
              'cancelReason': null,
              'sentToKitchenAt': '2026-12-21T10:01:00Z',
            },
          ],
        });

        await _pumpPg(
          tester,
          dio: dio,
          child: OrderDetailScreen(id: 'o1', initialOrder: paidOrder),
        );

        final link = find.byKey(const ValueKey('order-detail-payment-group-link'));
        expect(link, findsOneWidget);

        await tester.ensureVisible(link);
        await tester.tap(link);
        await tester.pumpAndSettle();

        expect(find.text('Hóa đơn thanh toán gộp'), findsOneWidget);
        expect(find.text('PG-261221-001'), findsOneWidget);
      },
    );

    testWidgets(
      'PaymentGroupDetailDialog fits 320px at 200% text scale',
      (tester) async {
        tester.view.physicalSize = const Size(320, 760);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final dio = _makeDio();
        await _pumpPg(
          tester,
          dio: dio,
          textScale: 2.0,
          child: const PaymentGroupDetailDialog(groupId: 'pg-1'),
        );
        expect(find.text('PG-261221-001'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CashbookFlowTab links PG-... entry to PaymentGroupDetailDialog',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final dio = _makeDio();
        final cashbookRepo = FakeCashbookRepository()
          ..entries = [
            CashbookEntry(
              sourceType: CashbookSourceType.orderPayment,
              sourceId: 'p1',
              type: CashbookEntryType.income,
              code: 'PM-1',
              occurredAt: DateTime.utc(2026, 12, 21, 11, 0),
              recordedAt: DateTime.utc(2026, 12, 21, 11, 0),
              amount: money(100000),
              currencyCode: 'VND',
              paymentMethod: CashbookPaymentMethod.transfer,
              categoryCode: 'ORDER_PAYMENT',
              categoryName: 'Thu bán hàng',
              orderId: 'o1',
              orderCode: 'OD-261221-001',
              paymentGroupId: 'pg-1',
              paymentGroupCode: 'PG-261221-001',
            ),
          ];

        final auth = makeController(
          authRepository: FakeAuthRepository()
            ..loginResult = Success(
              makeAuthSession(
                permissions: {..._allPgPermissions, 'CASHBOOK_VIEW'},
              ),
            ),
          entitlementRepository: FakeEntitlementRepository()
            ..result = Success(
              makeEntitlement(
                features: {..._allPgFeatures, 'DETAIL_REPORT'},
              ),
            ),
        );
        await auth.login(
          const LoginCredentials(email: 'a@b.com', password: 'password'),
        );
        final container = ProviderContainer(
          overrides: [
            authControllerProvider.overrideWith((ref) => auth),
            cashbookRepositoryProvider.overrideWithValue(cashbookRepo),
            paymentGroupRepositoryProvider.overrideWithValue(
              PaymentGroupRepositoryImpl(PaymentGroupRemoteDataSource(dio)),
            ),
          ],
        );
        addTearDown(container.dispose);
        addTearDown(() => dio.close(force: true));

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp(
              theme: AppTheme.light,
              locale: const Locale('vi'),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const Scaffold(body: CashbookScreen()),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final pgLink = find.text('PG-261221-001');
        expect(pgLink, findsOneWidget);
        await tester.ensureVisible(pgLink);
        await tester.tap(pgLink);
        await tester.pumpAndSettle();

        expect(find.text('Hóa đơn thanh toán gộp'), findsOneWidget);
      },
    );
  });
}

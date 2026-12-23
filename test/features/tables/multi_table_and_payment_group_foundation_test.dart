import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/core/auth/access_policy.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/network/api_error_mapper.dart';
import 'package:pos_saas_app/features/cashbook/data/dto/cashbook_dto.dart';
import 'package:pos_saas_app/features/kitchen/data/dto/kitchen_dto.dart';
import 'package:pos_saas_app/features/order/data/dto/order_payment_dto.dart';
import 'package:pos_saas_app/features/tables/data/dto/table_dto.dart';

import '../../helpers/auth_fakes.dart';
import '../tables/table_fakes.dart';

DioException _apiError(int status, String code) {
  final options = RequestOptions(path: '/api/v1/test');
  return DioException(
    requestOptions: options,
    response: Response(
      requestOptions: options,
      statusCode: status,
      data: {
        'success': false,
        'code': code,
        'message': 'Raw server message',
        'fieldErrors': <String, String>{},
      },
    ),
  );
}

void main() {
  group('AccessPolicy for TABLE_MERGE and Payment Group', () {
    test('canMergeTables requires TABLE_MANAGEMENT + TABLE_MERGE', () {
      final allowed = makeAppSession(
        permissions: const {'TABLE_MERGE'},
        features: const {'TABLE_MANAGEMENT'},
      );
      final missingPerm = makeAppSession(
        permissions: const {'TABLE_TRANSFER'},
        features: const {'TABLE_MANAGEMENT'},
      );
      final missingFeature = makeAppSession(
        permissions: const {'TABLE_MERGE'},
        features: const {'ORDER_MANAGEMENT'},
      );
      expect(AccessPolicy.canMergeTables(allowed), isTrue);
      expect(AccessPolicy.canMergeTables(missingPerm), isFalse);
      expect(AccessPolicy.canMergeTables(missingFeature), isFalse);
    });

    test('Payment group access helpers check exact features and permissions', () {
      final cashierLike = makeAppSession(
        permissions: const {
          'PAYMENT_VIEW',
          'PAYMENT_CREATE',
          'PAYMENT_CONFIRM',
          'ORDER_COMPLETE',
          'TABLE_CLOSE',
        },
        features: const {
          'PAYMENT_MANAGEMENT',
          'ORDER_MANAGEMENT',
          'TABLE_MANAGEMENT',
        },
      );
      final previewOnly = makeAppSession(
        permissions: const {'PAYMENT_CREATE'},
        features: const {'PAYMENT_MANAGEMENT'},
      );
      final viewOnly = makeAppSession(
        permissions: const {'PAYMENT_VIEW'},
        features: const {'PAYMENT_MANAGEMENT'},
      );
      final noTableClose = makeAppSession(
        permissions: const {'ORDER_COMPLETE'},
        features: const {
          'PAYMENT_MANAGEMENT',
          'ORDER_MANAGEMENT',
          'TABLE_MANAGEMENT',
        },
      );

      expect(AccessPolicy.canPreviewPaymentGroup(cashierLike), isTrue);
      expect(AccessPolicy.canCreatePaymentGroup(cashierLike), isTrue);
      expect(AccessPolicy.canViewPaymentGroups(cashierLike), isTrue);
      expect(AccessPolicy.canCompletePaymentGroupOrders(cashierLike), isTrue);

      expect(AccessPolicy.canPreviewPaymentGroup(previewOnly), isTrue);
      expect(AccessPolicy.canCreatePaymentGroup(previewOnly), isFalse);
      expect(AccessPolicy.canViewPaymentGroups(viewOnly), isTrue);
      expect(AccessPolicy.canPreviewPaymentGroup(viewOnly), isFalse);
      expect(AccessPolicy.canCompletePaymentGroupOrders(noTableClose), isFalse);
    });
  });

  group('ApiErrorMapper new multi-table & payment-group codes', () {
    const cases = <(int, String, FailureType)>[
      (400, 'INVALID_PAYMENT_GROUP_ORDERS', FailureType.validation),
      (400, 'DUPLICATE_ORDER_IN_GROUP', FailureType.validation),
      (400, 'TRANSFER_REFERENCE_REQUIRED', FailureType.validation),
      (409, 'MIXED_CURRENCY_PAYMENT_GROUP', FailureType.conflict),
      (409, 'TABLE_SESSION_MAX_TABLES_EXCEEDED', FailureType.conflict),
      (409, 'TABLE_SESSION_LAST_TABLE_CANNOT_DETACH', FailureType.conflict),
    ];

    for (final (status, code, type) in cases) {
      test('maps $code to $type with localized message', () {
        final failure = ApiErrorMapper.fromException(_apiError(status, code));
        expect(failure.code, code);
        expect(failure.type, type);
        expect(failure.message, isNot('Raw server message'));
        expect(failure.message.trim(), isNotEmpty);
      });
    }
  });

  group('Backwards-compatible DTO extensions', () {
    test('TableDto parses multi-table session & currentSession fields and defaults safely', () {
      final legacyTable = TableDto.restaurantTable(tableJson(occupied: true));
      expect(legacyTable.currentSession!.primaryTable, isTrue);
      expect(legacyTable.currentSession!.tableCount, 1);
      expect(legacyTable.currentSession!.displayTableLabel, isNull);
      expect(legacyTable.currentSession!.isMerged, isFalse);

      final mergedTableJson = tableJson(occupied: true);
      (mergedTableJson['currentSession'] as Map<String, dynamic>)
        ..['primaryTable'] = false
        ..['tableCount'] = 2
        ..['displayTableLabel'] = 'B01 + B02';
      final mergedTable = TableDto.restaurantTable(mergedTableJson);
      expect(mergedTable.currentSession!.primaryTable, isFalse);
      expect(mergedTable.currentSession!.tableCount, 2);
      expect(mergedTable.currentSession!.displayTableLabel, 'B01 + B02');
      expect(mergedTable.currentSession!.isMerged, isTrue);

      final legacySession = TableDto.tableSession(sessionJson());
      expect(legacySession.tables, isEmpty);
      expect(legacySession.isMerged, isFalse);
      expect(legacySession.effectiveTableLabel, 'B01');

      final mergedSession = TableDto.tableSession({
        ...sessionJson(),
        'displayTableLabel': 'B01 + B02',
        'tables': [
          {
            'tableId': 't1',
            'code': 'B01',
            'name': 'Bàn 01',
            'primary': true,
            'attachedAt': '2026-12-21T10:00:00Z',
          },
          {
            'tableId': 't2',
            'code': 'B02',
            'name': 'Bàn 02',
            'primary': false,
            'attachedAt': '2026-12-21T10:05:00Z',
          },
        ],
      });
      expect(mergedSession.tables, hasLength(2));
      expect(mergedSession.tables.first.primary, isTrue);
      expect(mergedSession.tables.last.code, 'B02');
      expect(mergedSession.isMerged, isTrue);
      expect(mergedSession.effectiveTableLabel, 'B01 + B02');
    });

    test('KitchenDto parses tableCodes & tableLabel and seating prioritizes merged label', () {
      Map<String, dynamic> baseKitchen() => {
        'orderId': 'o1',
        'orderCode': 'OD-001',
        'orderVersion': 2,
        'orderItemId': 'oi1',
        'itemName': 'Phở bò',
        'quantity': 2,
        'unit': 'tô',
        'note': null,
        'itemStatus': 'PENDING',
        'serviceType': 'DINE_IN',
        'createdAt': '2026-12-21T10:00:00Z',
        'sentToKitchenAt': '2026-12-21T10:01:00Z',
        'sessionId': 's1',
        'tableId': 't1',
        'tableCode': 'B01',
        'tableName': 'Bàn 01',
      };

      final single = KitchenDto.item(baseKitchen());
      expect(single.tableCodes, isEmpty);
      expect(single.seating, 'Bàn 01 · B01');

      final merged = KitchenDto.item({
        ...baseKitchen(),
        'tableCodes': ['B01', 'B02'],
        'tableLabel': 'B01 + B02',
      });
      expect(merged.tableCodes, ['B01', 'B02']);
      expect(merged.tableLabel, 'B01 + B02');
      expect(merged.seating, 'B01 + B02');
    });

    test('OrderPaymentDto parses optional paymentGroupId', () {
      Map<String, dynamic> basePayment({String? groupId}) => {
        'id': 'p1',
        'orderId': 'o1',
        'paymentCode': 'PM-001',
        'amount': 100000,
        'currencyCode': 'VND',
        'paymentMethod': 'TRANSFER',
        'confirmationSource': 'STAFF_MANUAL',
        'provider': null,
        'status': 'SUCCESS',
        'referenceNo': 'FT001',
        'requestedAt': '2026-12-21T10:00:00Z',
        'paidAt': '2026-12-21T10:00:05Z',
        'createdBy': 'u1',
        if (groupId != null) 'paymentGroupId': groupId,
      };

      expect(OrderPaymentDto.parse(basePayment()).paymentGroupId, isNull);
      expect(
        OrderPaymentDto.parse(basePayment(groupId: 'pg-1')).paymentGroupId,
        'pg-1',
      );
    });

    test('CashbookDto parses optional paymentGroupId and paymentGroupCode', () {
      Map<String, dynamic> baseEntry({String? groupId, String? groupCode}) => {
        'sourceType': 'ORDER_PAYMENT',
        'sourceId': 'p1',
        'code': 'PM-001',
        'type': 'INCOME',
        'categoryCode': 'ORDER_SALE',
        'categoryName': 'Thu bán hàng',
        'amount': 100000,
        'currencyCode': 'VND',
        'paymentMethod': 'TRANSFER',
        'occurredAt': '2026-12-21T10:00:05Z',
        'recordedAt': '2026-12-21T10:00:05Z',
        'orderId': 'o1',
        'orderCode': 'OD-001',
        if (groupId != null) 'paymentGroupId': groupId,
        if (groupCode != null) 'paymentGroupCode': groupCode,
      };

      final plain = CashbookDto.entry(baseEntry());
      expect(plain.paymentGroupId, isNull);
      expect(plain.paymentGroupCode, isNull);

      final grouped = CashbookDto.entry(
        baseEntry(groupId: 'pg-1', groupCode: 'PG-261221-001'),
      );
      expect(grouped.paymentGroupId, 'pg-1');
      expect(grouped.paymentGroupCode, 'PG-261221-001');
    });
  });
}

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/network/exact_json.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/cashbook/data/dto/cashbook_dto.dart';
import 'package:pos_saas_app/features/cashbook/data/dto/cashbook_requests.dart';
import 'package:pos_saas_app/features/cashbook/data/repositories/cashbook_result.dart';
import 'package:pos_saas_app/features/cashbook/domain/entities/cashbook_enums.dart';
import 'package:pos_saas_app/features/cashbook/domain/entities/cashbook_filters.dart';
import 'package:pos_saas_app/features/cashbook/domain/entities/cashbook_inputs.dart';
import 'package:pos_saas_app/features/cashbook/domain/entities/cashbook_records.dart';
import 'package:pos_saas_app/features/cashbook/domain/policies/expense_validation.dart';
import 'package:pos_saas_app/features/reports/domain/entities/report_date.dart';
import 'package:pos_saas_app/features/reports/domain/entities/report_money.dart';

const _meta = '''
"meta":{"fromDate":"2026-10-01","toDate":"2026-10-29","timezone":"Asia/Ho_Chi_Minh",
"currencyCode":"VND","dateBasis":"CASH_OCCURRED_AT","granularity":null,
"generatedAt":"2026-10-29T03:00:00Z"}''';

void main() {
  group('CashbookDto', () {
    test('parses entries with exact decimals and a two-source row key', () {
      final raw = decodeExactJson(
        '''
{$_meta,"data":{"content":[{"sourceType":"EXPENSE_VOUCHER","sourceId":"a1",
"code":"EXP-1","type":"EXPENSE","categoryCode":"UTILITIES","categoryName":"Điện nước",
"amount":12345678901234.55,"currencyCode":"VND","paymentMethod":"TRANSFER",
"occurredAt":"2026-10-28T05:00:00Z","recordedAt":"2026-10-29T01:00:00Z",
"createdBy":"u1","orderId":null,"orderCode":null,"stockDocumentId":null,
"sourceDocumentCode":null}],"page":0,"size":20,"totalElements":1,"totalPages":1}}''',
      );
      final page = CashbookDto.entries(raw);
      final entry = page.data.content.single;
      expect(entry.amount.minorUnits, BigInt.parse('1234567890123455'));
      expect(entry.rowKey, 'EXPENSE_VOUCHER:a1');
      expect(page.meta.timezone, 'Asia/Ho_Chi_Minh');
    });

    test('summary rejects a missing amount instead of reading zero', () {
      final raw = decodeExactJson('''
{$_meta,"data":{"totalIncomeAmount":1000000,"totalExpenseAmount":500000,
"incomeEntryCount":1,"expenseEntryCount":2,"saleIncomeAmount":1000000,
"receiptLinkedExpenseAmount":400000,"otherExpenseAmount":100000}}''');
      expect(() => CashbookDto.summary(raw), throwsFormatException);
    });

    test('unknown-currency receipts carry no recorded amount', () {
      final raw = decodeExactJson(
        '''
{"stockDocumentId":"d1","documentCode":"PN-1","warehouseId":"w1","warehouseName":"Kho",
"confirmedAt":"2026-10-10T02:00:00Z","totalCost":1500000,"currencyCode":null,
"currencyStatus":"UNKNOWN","linkedPostedExpenseCount":0,"recordedExpenseAmountAllTime":null}''',
      );
      final receipt = CashbookDto.receipt(raw);
      expect(receipt.currencyUnknown, isTrue);
      expect(receipt.recordedExpenseAmountAllTime, isNull);
    });

    test('expense keeps void metadata and version', () {
      final raw = decodeExactJson('''
{"id":"e1","expenseCode":"EXP-1","categoryCode":"RENT","categoryName":"Thuê mặt bằng",
"amount":400000.00,"currencyCode":"VND","paymentMethod":"CASH","expenseAt":"2026-10-29T03:30:00Z",
"stockDocumentId":null,"sourceDocumentCode":null,"sourceCurrencyStatus":null,"referenceNo":null,
"payeeName":"Chủ nhà","note":null,"status":"VOIDED","createdBy":"u1",
"createdAt":"2026-10-29T04:00:00Z","updatedAt":"2026-10-29T05:00:00Z","version":1,
"voidedBy":"u1","voidedAt":"2026-10-29T05:00:00Z","voidReason":"Ghi nhầm"}''');
      final expense = CashbookDto.expense(raw);
      expect(expense.isVoided, isTrue);
      expect(expense.version, 1);
      expect(expense.voidReason, 'Ghi nhầm');
    });
  });

  group('CashbookRequests', () {
    const range = CashbookRangeFilter(
      range: ReportDateRange(
        fromDate: ReportDate(2026, 10, 1),
        toDate: ReportDate(2026, 10, 29),
      ),
    );

    test('summary uses the entry criteria without paging or sorting', () {
      const filter = CashbookEntryFilter(
        type: CashbookEntryType.expense,
        q: '  điện ',
        page: 3,
      );
      final query = CashbookRequests.flow(range, filter);
      expect(query, {
        'fromDate': '2026-10-01',
        'toDate': '2026-10-29',
        'type': 'EXPENSE',
        'q': 'điện',
      });
      expect(CashbookRequests.entries(range, filter)['page'], 3);
    });

    test('create body keeps cents exact and sends UTC', () {
      final body = CashbookRequests.create(
        CreateExpenseInput(
          categoryCode: 'INGREDIENT_PURCHASE',
          amount: ReportMoney(BigInt.from(40000050)),
          paymentMethod: CashbookPaymentMethod.transfer,
          expenseAt: DateTime.utc(2026, 10, 29, 3, 30),
          stockDocumentId: 'd1',
          referenceNo: ' ',
        ),
      );
      expect(body['amount'], '400000.50');
      expect(body['expenseAt'], '2026-10-29T03:30:00.000Z');
      expect(body.containsKey('referenceNo'), isFalse);
    });
  });

  group('expense validation', () {
    test('parses Vietnamese amount notation', () {
      expect(
        parseExpenseAmount('1.250.000').value,
        ReportMoney(BigInt.from(125000000)),
      );
      expect(parseExpenseAmount('12,5').value, ReportMoney(BigInt.from(1250)));
      expect(parseExpenseAmount('12.50').value, ReportMoney(BigInt.from(1250)));
      expect(parseExpenseAmount('0').error, isNotNull);
      expect(parseExpenseAmount('1,234').error, isNotNull);
      expect(parseExpenseAmount('-5').error, isNotNull);
      expect(parseExpenseAmount('1' * 17).error, isNotNull);
    });

    test('rejects future time and receipt links on other categories', () {
      final now = DateTime.utc(2026, 10, 29, 4);
      final errors = validateExpenseDraft(
        categoryCode: 'RENT',
        amountText: '100000',
        expenseAt: now.add(const Duration(hours: 1)),
        now: now,
        stockDocumentId: 'd1',
      );
      expect(errors.keys, containsAll(['expenseAt', 'stockDocumentId']));
      expect(
        validateExpenseDraft(
          categoryCode: 'RENT',
          amountText: '100000',
          expenseAt: now.subtract(const Duration(days: 1)),
          now: now,
        ),
        isEmpty,
      );
      expect(validateVoidReason('  '), isNotNull);
    });
  });

  test(
    'cashbook business codes map to Vietnamese messages by status',
    () async {
      final result = await cashbookResult<void>(
        () => throw DioException(
          requestOptions: RequestOptions(path: '/x'),
          response: Response(
            requestOptions: RequestOptions(path: '/x'),
            statusCode: 409,
            data: {'code': 'CONCURRENT_CASHBOOK_UPDATE', 'message': 'conflict'},
          ),
          type: DioExceptionType.badResponse,
        ),
      );
      final failure = (result as Error<void>).failure;
      expect(failure.type, FailureType.conflict);
      expect(failure.message, contains('vừa được thay đổi'));
    },
  );

  group('stock receipt expense cap and 409 codes', () {
    CashbookStockReceipt makeReceipt({
      required int total,
      int? recorded,
      CashbookCurrencyStatus status = CashbookCurrencyStatus.known,
    }) => CashbookStockReceipt(
      stockDocumentId: 'doc-1',
      documentCode: 'PN-01',
      warehouseId: 'w1',
      warehouseName: 'Kho chính',
      confirmedAt: DateTime.utc(2026, 10, 10),
      totalCost: ReportMoney.fromMajor(total),
      currencyCode: status == CashbookCurrencyStatus.known ? 'VND' : null,
      currencyStatus: status,
      linkedPostedExpenseCount: recorded == null || recorded == 0 ? 0 : 1,
      recordedExpenseAmountAllTime:
          recorded == null ? null : ReportMoney.fromMajor(recorded),
    );

    test('computes zero-total, remaining limit and validates cap', () {
      final zero = makeReceipt(total: 0, recorded: 0);
      expect(zero.isZeroTotal, isTrue);
      final now = DateTime.utc(2026, 10, 29, 4);
      final zeroErr = validateExpenseDraft(
        categoryCode: CashbookCategoryCodes.ingredientPurchase,
        amountText: '100000',
        expenseAt: now,
        now: now,
        linkedReceipt: zero,
      );
      expect(zeroErr.containsKey('stockDocumentId'), isTrue);

      final partial = makeReceipt(total: 1000000, recorded: 400000);
      expect(partial.remainingExpenseLimit, ReportMoney.fromMajor(600000));
      expect(partial.isFullyExpensed, isFalse);

      final exceeds = validateExpenseDraft(
        categoryCode: CashbookCategoryCodes.ingredientPurchase,
        amountText: '650000',
        expenseAt: now,
        now: now,
        linkedReceipt: partial,
      );
      expect(exceeds['amount'], contains('VOID'));

      final exact = validateExpenseDraft(
        categoryCode: CashbookCategoryCodes.ingredientPurchase,
        amountText: '600000',
        expenseAt: now,
        now: now,
        linkedReceipt: partial,
      );
      expect(exact, isEmpty);
    });

    test('maps STOCK_RECEIPT_ZERO_TOTAL and CASHBOOK_EXPENSE_EXCEEDS_RECEIPT_TOTAL as conflict', () async {
      for (final entry in const {
        'STOCK_RECEIPT_ZERO_TOTAL': 'bằng 0',
        'CASHBOOK_EXPENSE_EXCEEDS_RECEIPT_TOTAL': 'VOID',
      }.entries) {
        final result = await cashbookResult<void>(
          () => throw DioException(
            requestOptions: RequestOptions(path: '/api/v1/cashbook/expenses'),
            response: Response(
              requestOptions: RequestOptions(path: '/api/v1/cashbook/expenses'),
              statusCode: 409,
              data: {'code': entry.key, 'message': 'raw'},
            ),
            type: DioExceptionType.badResponse,
          ),
        );
        final failure = (result as Error<void>).failure;
        expect(failure.type, FailureType.conflict, reason: entry.key);
        expect(failure.message, contains(entry.value), reason: entry.key);
      }
    });

    test('computes ReceiptPaymentStatus for unpaid, partial, paid and unknown', () {
      expect(
        makeReceipt(total: 1000000, recorded: 0).paymentStatus,
        ReceiptPaymentStatus.unpaid,
      );
      expect(
        makeReceipt(total: 1000000, recorded: 400000).paymentStatus,
        ReceiptPaymentStatus.partial,
      );
      expect(
        makeReceipt(total: 1000000, recorded: 1000000).paymentStatus,
        ReceiptPaymentStatus.paid,
      );
      expect(
        makeReceipt(total: 0, recorded: 0).paymentStatus,
        ReceiptPaymentStatus.paid,
      );
      expect(
        makeReceipt(
          total: 1000000,
          recorded: null,
          status: CashbookCurrencyStatus.unknown,
        ).paymentStatus,
        isNull,
      );
    });

    test('parses receiptPayments (POSTED + VOIDED) and receiptSummaries DTOs', () {
      final paymentsRaw = decodeExactJson('''
{
  "timezone": "Asia/Ho_Chi_Minh",
  "currencyCode": "VND",
  "receipt": {
    "stockDocumentId": "doc-1",
    "documentCode": "RCV-001",
    "warehouseId": "w1",
    "warehouseName": "Kho1",
    "confirmedAt": "2026-12-02T09:24:00Z",
    "totalCost": 1880000.00,
    "currencyCode": "VND",
    "currencyStatus": "KNOWN",
    "linkedPostedExpenseCount": 1,
    "recordedExpenseAmountAllTime": 1000000.00
  },
  "expenses": [
    {
      "id": "e1",
      "expenseCode": "EXP-1",
      "categoryCode": "INGREDIENT_PURCHASE",
      "categoryName": "Chi mua nguyên liệu",
      "amount": 1000000.00,
      "currencyCode": "VND",
      "paymentMethod": "TRANSFER",
      "expenseAt": "2026-12-03T03:00:00Z",
      "stockDocumentId": "doc-1",
      "sourceDocumentCode": "RCV-001",
      "sourceCurrencyStatus": "KNOWN",
      "referenceNo": "FT01",
      "payeeName": "NCC A",
      "note": "Trả đợt 1",
      "status": "POSTED",
      "createdBy": "u1",
      "createdAt": "2026-12-03T03:01:00Z",
      "updatedAt": "2026-12-03T03:01:00Z",
      "version": 0,
      "voidedBy": null,
      "voidedAt": null,
      "voidReason": null
    },
    {
      "id": "e2",
      "expenseCode": "EXP-2",
      "categoryCode": "INGREDIENT_PURCHASE",
      "categoryName": "Chi mua nguyên liệu",
      "amount": 500000.00,
      "currencyCode": "VND",
      "paymentMethod": "CASH",
      "expenseAt": "2026-12-02T10:00:00Z",
      "stockDocumentId": "doc-1",
      "sourceDocumentCode": "RCV-001",
      "sourceCurrencyStatus": "KNOWN",
      "referenceNo": null,
      "payeeName": null,
      "note": null,
      "status": "VOIDED",
      "createdBy": "u1",
      "createdAt": "2026-12-02T10:01:00Z",
      "updatedAt": "2026-12-02T10:05:00Z",
      "version": 1,
      "voidedBy": "u1",
      "voidedAt": "2026-12-02T10:05:00Z",
      "voidReason": "Nhập nhầm"
    }
  ]
}''');
      final payments = CashbookDto.receiptPayments(paymentsRaw);
      expect(payments.timezone, 'Asia/Ho_Chi_Minh');
      expect(payments.receipt.paymentStatus, ReceiptPaymentStatus.partial);
      expect(payments.expenses, hasLength(2));
      expect(payments.expenses.first.isVoided, isFalse);
      expect(payments.expenses.last.isVoided, isTrue);
      expect(payments.expenses.last.voidReason, 'Nhập nhầm');

      final summariesRaw = decodeExactJson('''
{
  "timezone": "Asia/Ho_Chi_Minh",
  "currencyCode": "VND",
  "items": [
    {
      "stockDocumentId": "doc-1",
      "documentCode": "RCV-001",
      "warehouseId": "w1",
      "warehouseName": "Kho1",
      "confirmedAt": "2026-12-02T09:24:00Z",
      "totalCost": 1880000.00,
      "currencyCode": "VND",
      "currencyStatus": "KNOWN",
      "linkedPostedExpenseCount": 1,
      "recordedExpenseAmountAllTime": 1000000.00
    }
  ]
}''');
      final summaries = CashbookDto.receiptSummaries(summariesRaw);
      expect(summaries.items.keys, ['doc-1']);
      expect(
        summaries.items['doc-1']!.remainingExpenseLimit,
        ReportMoney.fromMajor(880000),
      );
    });
  });
}

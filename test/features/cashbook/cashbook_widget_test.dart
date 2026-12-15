import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/auth/domain/entities/login_credentials.dart';
import 'package:pos_saas_app/features/auth/presentation/controllers/auth_controller.dart';
import 'package:pos_saas_app/features/cashbook/presentation/widgets/cashbook_common.dart';
import 'package:pos_saas_app/features/cashbook/presentation/screens/cashbook_screen.dart';
import 'package:pos_saas_app/features/cashbook/domain/entities/cashbook_enums.dart';
import 'package:pos_saas_app/features/cashbook/presentation/widgets/cashbook_filter_panel.dart';
import 'package:pos_saas_app/features/cashbook/presentation/widgets/cashbook_format.dart';
import 'package:pos_saas_app/features/cashbook/domain/entities/cashbook_records.dart';
import 'package:pos_saas_app/features/cashbook/presentation/widgets/stock_receipts_table.dart';
import 'package:pos_saas_app/features/reports/domain/entities/report_money.dart';
import 'package:pos_saas_app/features/reports/domain/entities/report_page.dart';

import '../../helpers/auth_fakes.dart';
import 'cashbook_fakes.dart';

Future<AuthController> _auth({
  Set<String> permissions = cashbookPermissions,
  Set<String> features = cashbookFeatures,
}) async {
  final repo = FakeAuthRepository()
    ..loginResult = Success(makeAuthSession(permissions: permissions));
  final entitlement = FakeEntitlementRepository()
    ..result = Success(makeEntitlement(features: features));
  final auth = makeController(
    authRepository: repo,
    entitlementRepository: entitlement,
  );
  await auth.login(
    const LoginCredentials(email: 'user@example.com', password: 'password'),
  );
  return auth;
}

void main() {
  late FakeCashbookRepository repo;

  setUp(() => repo = FakeCashbookRepository());

  Future<void> pump(
    WidgetTester tester,
    AuthController auth, {
    Size size = const Size(1400, 1000),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith((_) => auth),
          cashbookRepositoryProvider.overrideWithValue(repo),
        ],
        child: MaterialApp(
          home: Scaffold(
            appBar: AppBar(actions: const [CashbookFilterAction()]),
            body: const CashbookScreen(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('flow tab shows totals labelled as cash difference, not profit', (
    tester,
  ) async {
    await pump(tester, await _auth());
    expect(find.text('Tổng thu'), findsOneWidget);
    expect(find.text('Tổng chi'), findsOneWidget);
    expect(find.text('Chênh lệch thu chi'), findsOneWidget);
    expect(find.textContaining('Lợi nhuận'), findsNothing);
    expect(find.text('+500.000 VND'), findsOneWidget);
    expect(find.text('+1.000.000 VND'), findsOneWidget);
    expect(find.text('−100.000 VND'), findsOneWidget);
    expect(find.text('Đối chiếu phiếu nhập'), findsNothing);
    expect(find.byType(TabBar), findsNothing);
    expect(
      find.byKey(const ValueKey('cashbook-create-action')),
      findsOneWidget,
    );
  });

  testWidgets('viewer without create or inventory grants sees a reduced UI', (
    tester,
  ) async {
    await pump(
      tester,
      await _auth(permissions: {'CASHBOOK_VIEW'}, features: {'DETAIL_REPORT'}),
    );
    expect(find.byKey(const ValueKey('cashbook-create-action')), findsNothing);
    expect(find.text('Tổng chi'), findsOneWidget);
  });

  testWidgets('create button floats at the bottom right of the screen', (
    tester,
  ) async {
    await pump(tester, await _auth());
    final fab = find.byKey(const ValueKey('cashbook-create-action'));
    expect(
      find.descendant(of: find.byType(AppBar), matching: fab),
      findsNothing,
    );
    final center = tester.getCenter(fab);
    expect(center.dx, greaterThan(1400 / 2));
    expect(center.dy, greaterThan(1000 / 2));
  });

  testWidgets('expense form validates before sending anything', (tester) async {
    await pump(tester, await _auth());
    await tester.tap(find.byKey(const ValueKey('cashbook-create-action')));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Chỉ ghi nhận sau khi đã trả tiền'),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const ValueKey('expense-form-submit')));
    await tester.pumpAndSettle();
    expect(find.text('Chọn danh mục chi.'), findsOneWidget);
    expect(find.text('Nhập số tiền đã chi.'), findsOneWidget);
    expect(repo.createKeys, isEmpty);
  });

  testWidgets('phone width stacks the layout without overflow', (tester) async {
    await pump(tester, await _auth(), size: const Size(375, 812));
    expect(tester.takeException(), isNull);
    expect(find.text('Tổng thu'), findsOneWidget);
    expect(find.text('Thu bán hàng'), findsWidgets);
  });

  testWidgets('phones read totals in one card and filter from sheets', (
    tester,
  ) async {
    await pump(tester, await _auth(), size: const Size(375, 812));
    // Income, expense and difference share one ledger card.
    final income = find.byKey(const ValueKey('cashbook-kpi-income'));
    final net = find.byKey(const ValueKey('cashbook-kpi-net'));
    expect(income, findsOneWidget);
    expect(
      find.ancestor(of: income, matching: find.byType(CashbookCard)),
      findsOneWidget,
    );
    expect(
      tester.widget(
        find.ancestor(of: income, matching: find.byType(CashbookCard)),
      ),
      same(
        tester.widget(
          find.ancestor(of: net, matching: find.byType(CashbookCard)),
        ),
      ),
    );

    // The period summary opens the period filters from the bottom.
    await tester.tap(find.byKey(const ValueKey('cashbook-filter-summary')));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.text('Bộ lọc sổ thu chi'), findsWidgets);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    // Category and method sit in their own sheet.
    await tester.tap(find.byKey(const ValueKey('cashbook-criteria-sheet')));
    await tester.pumpAndSettle();
    expect(find.text('Lọc giao dịch'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('short codes keep prefix and tail; short ones stay whole', () {
    expect(
      cashbookShortCode('EXP-DCA6AD4F2B094A9395FEE9FCD1079655'),
      'EXP-DCA6…079655',
    );
    expect(
      cashbookShortCode('OD-4814F1688A8C46D6B4221BD939D3B552'),
      'OD-4814…D3B552',
    );
    expect(cashbookShortCode('RCV-20261030-E74DBDAD'), 'RCV-20261030-E74DBDAD');
  });

  testWidgets('phone cards shorten 36-character server codes', (tester) async {
    repo.entries = [
      testEntry(
        sourceType: CashbookSourceType.expenseVoucher,
        sourceId: 'expense-1',
        type: CashbookEntryType.expense,
        code: 'EXP-DCA6AD4F2B094A9395FEE9FCD1079655',
      ),
    ];
    await pump(tester, await _auth(), size: const Size(375, 812));
    expect(tester.takeException(), isNull);
    expect(find.textContaining('EXP-DCA6…079655'), findsOneWidget);
    expect(find.textContaining('EXP-DCA6AD4F'), findsNothing);
  });

  testWidgets(
    'receipt picker disables zero-total and fully-paid receipts and shows remaining limit',
    (tester) async {
      CashbookStockReceipt? picked;
      final zeroReceipt = CashbookStockReceipt(
        stockDocumentId: 'r-zero',
        documentCode: 'PN-ZERO',
        warehouseId: 'w1',
        warehouseName: 'Kho chính',
        confirmedAt: DateTime.utc(2026, 10, 10),
        totalCost: ReportMoney.zero,
        currencyCode: 'VND',
        currencyStatus: CashbookCurrencyStatus.known,
        linkedPostedExpenseCount: 0,
        recordedExpenseAmountAllTime: ReportMoney.zero,
      );
      final unpaidReceipt = CashbookStockReceipt(
        stockDocumentId: 'r-unpaid',
        documentCode: 'PN-UNPAID',
        warehouseId: 'w1',
        warehouseName: 'Kho chính',
        confirmedAt: DateTime.utc(2026, 10, 10),
        totalCost: ReportMoney.fromMajor(2000000),
        currencyCode: 'VND',
        currencyStatus: CashbookCurrencyStatus.known,
        linkedPostedExpenseCount: 0,
        recordedExpenseAmountAllTime: ReportMoney.zero,
      );
      final partialReceipt = CashbookStockReceipt(
        stockDocumentId: 'r-part',
        documentCode: 'PN-PART',
        warehouseId: 'w1',
        warehouseName: 'Kho chính',
        confirmedAt: DateTime.utc(2026, 10, 11),
        totalCost: ReportMoney.fromMajor(2000000),
        currencyCode: 'VND',
        currencyStatus: CashbookCurrencyStatus.known,
        linkedPostedExpenseCount: 1,
        recordedExpenseAmountAllTime: ReportMoney.fromMajor(1000000),
      );
      final fullReceipt = CashbookStockReceipt(
        stockDocumentId: 'r-full',
        documentCode: 'PN-FULL',
        warehouseId: 'w1',
        warehouseName: 'Kho chính',
        confirmedAt: DateTime.utc(2026, 10, 12),
        totalCost: ReportMoney.fromMajor(2000000),
        currencyCode: 'VND',
        currencyStatus: CashbookCurrencyStatus.known,
        linkedPostedExpenseCount: 2,
        recordedExpenseAmountAllTime: ReportMoney.fromMajor(2000000),
      );
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: StockReceiptPickList(
                page: ReportPage(
                  content: [
                    zeroReceipt,
                    unpaidReceipt,
                    partialReceipt,
                    fullReceipt,
                  ],
                  page: 0,
                  size: 10,
                  totalElements: 4,
                  totalPages: 1,
                ),
                timezone: 'Asia/Ho_Chi_Minh',
                onPick: (r) => picked = r,
              ),
            ),
          ),
        ),
      );
      expect(find.text('Phiếu nhập 0đ không thể tạo phiếu chi'), findsOneWidget);
      expect(find.textContaining('Còn được chi: 2.000.000 VND'), findsOneWidget);
      expect(find.textContaining('Còn được chi: 1.000.000 VND'), findsOneWidget);
      expect(find.text('Đã chi đủ'), findsOneWidget);
      expect(find.textContaining('Còn được chi: 0 VND'), findsOneWidget);
      expect(find.textContaining('VOID'), findsOneWidget);

      await tester.tap(find.text('PN-ZERO'));
      await tester.pumpAndSettle();
      expect(picked, isNull);

      await tester.tap(find.text('PN-FULL'));
      await tester.pumpAndSettle();
      expect(picked, isNull);

      await tester.tap(find.text('PN-PART'));
      await tester.pumpAndSettle();
      expect(picked?.stockDocumentId, 'r-part');
    },
  );

  testWidgets(
    'expense form auto-fills remaining amount on pick, blocks exceeding cap, and shows 409 error',
    (tester) async {
      repo.receipts = [
        CashbookStockReceipt(
          stockDocumentId: 'r-part',
          documentCode: 'PN-PART',
          warehouseId: 'w1',
          warehouseName: 'Kho chính',
          confirmedAt: DateTime.utc(2026, 10, 11),
          totalCost: ReportMoney.fromMajor(2000000),
          currencyCode: 'VND',
          currencyStatus: CashbookCurrencyStatus.known,
          linkedPostedExpenseCount: 1,
          recordedExpenseAmountAllTime: ReportMoney.fromMajor(1000000),
        ),
      ];
      await pump(tester, await _auth());
      await tester.tap(find.byKey(const ValueKey('cashbook-create-action')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('expense-form-category')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Chi mua nguyên liệu').last);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('expense-form-pick-receipt')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('PN-PART'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Còn được chi: 1.000.000 VND'), findsOneWidget);
      final amountField = tester.widget<TextField>(
        find.byKey(const ValueKey('expense-form-amount')),
      );
      // Empty amount field is auto-filled with remaining limit.
      expect(amountField.controller!.text, '1.000.000');

      // Exceeding cap is blocked client-side before sending.
      await tester.enterText(
        find.byKey(const ValueKey('expense-form-amount')),
        '1500000',
      );
      await tester.tap(find.byKey(const ValueKey('expense-form-submit')));
      await tester.pumpAndSettle();
      expect(find.textContaining('VOID'), findsWidgets);
      expect(repo.createKeys, isEmpty);

      // Using quick-fill resets back to remaining 1.000.000 and displays server 409 if concurrent race occurs.
      await tester.tap(
        find.byKey(const ValueKey('expense-form-use-receipt-value')),
      );
      await tester.pumpAndSettle();
      expect(amountField.controller!.text, '1.000.000');
      repo.createResult = const Error(
        Failure(
          type: FailureType.conflict,
          code: 'CASHBOOK_EXPENSE_EXCEEDS_RECEIPT_TOTAL',
          message:
              'Tổng số tiền chi vượt quá giá trị phiếu nhập. Hãy giảm số tiền hoặc hủy (VOID) phiếu chi cũ trước để giải phóng hạn mức.',
        ),
      );
      await tester.tap(find.byKey(const ValueKey('expense-form-submit')));
      await tester.pumpAndSettle();
      expect(
        find.textContaining('Tổng số tiền chi vượt quá giá trị phiếu nhập'),
        findsOneWidget,
      );
    },
  );
}

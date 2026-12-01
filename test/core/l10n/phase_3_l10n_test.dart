import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/app/theme/app_theme.dart';
import 'package:pos_saas_app/core/l10n/app_l10n.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/auth/domain/entities/login_credentials.dart';
import 'package:pos_saas_app/features/cashbook/domain/entities/cashbook_enums.dart';
import 'package:pos_saas_app/features/cashbook/domain/entities/cashbook_records.dart';
import 'package:pos_saas_app/features/cashbook/presentation/screens/cashbook_screen.dart';
import 'package:pos_saas_app/features/cashbook/presentation/widgets/cashbook_format.dart';
import 'package:pos_saas_app/features/cashbook/presentation/widgets/cashbook_summary_cards.dart';
import 'package:pos_saas_app/features/inventory/domain/entities/inventory_alert.dart';
import 'package:pos_saas_app/features/inventory/domain/entities/stock_audit.dart';
import 'package:pos_saas_app/features/inventory/domain/entities/stock_document.dart';
import 'package:pos_saas_app/features/inventory/presentation/widgets/inventory_alert_widgets.dart';
import 'package:pos_saas_app/features/inventory/presentation/widgets/stock_audit_widgets.dart';
import 'package:pos_saas_app/features/inventory/presentation/widgets/stock_widgets.dart';
import 'package:pos_saas_app/features/menu/presentation/screens/menu_management_screen.dart';
import 'package:pos_saas_app/features/qr_order/domain/entities/qr_request.dart';
import 'package:pos_saas_app/features/qr_order/presentation/widgets/qr_request_format.dart';
import 'package:pos_saas_app/features/qr_order/presentation/widgets/qr_request_review_dialog.dart';
import 'package:pos_saas_app/features/reference_margin_reports/domain/entities/reference_margin_enums.dart';
import 'package:pos_saas_app/features/reference_margin_reports/presentation/screens/reference_margin_reports_screen.dart';
import 'package:pos_saas_app/features/reference_margin_reports/presentation/widgets/reference_margin_format.dart';
import 'package:pos_saas_app/features/reports/domain/entities/report_money.dart';
import 'package:pos_saas_app/features/reports/domain/entities/report_overview.dart';
import 'package:pos_saas_app/features/reports/presentation/widgets/completed_orders_breakdown_card.dart';
import 'package:pos_saas_app/features/reports/presentation/widgets/payment_methods_card.dart';
import 'package:pos_saas_app/features/staff/domain/entities/permission_catalog_item.dart';
import 'package:pos_saas_app/features/staff/presentation/widgets/staff_member_card.dart';
import 'package:pos_saas_app/features/staff/presentation/widgets/staff_permission_labels.dart';

import '../../helpers/auth_fakes.dart';

Widget _enHost(Widget child, {double textScale = 2.0}) {
  return MaterialApp(
    theme: AppTheme.light,
    locale: const Locale('en'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    builder: (context, inner) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(textScale)),
      child: inner!,
    ),
    home: Scaffold(body: child),
  );
}

void main() {
  tearDown(AppLocaleState.reset);

  test('Phase 3 helper and enum labels support vi and en', () {
    final vi = l10nFor(const Locale('vi'));
    final en = l10nFor(const Locale('en'));

    // qr_order
    expect(qrRequestStatusLabel(vi, QrRequestStatus.pending), 'Chờ duyệt');
    expect(qrRequestStatusLabel(en, QrRequestStatus.pending), 'Pending');
    expect(qrReviewReason('QR_REQUEST_EXPIRED', en), en.qrMsgExpired);

    // staff
    expect(staffDate(null, vi), 'Chưa đăng nhập');
    expect(staffDate(null, en), 'Never logged in');
    const perm = PermissionCatalogItem(
      code: 'STAFF_DELETE',
      name: 'STAFF_DELETE',
      module: 'STAFF',
    );
    expect(staffPermissionName(perm, vi), 'Xóa vĩnh viễn nhân viên');
    expect(staffPermissionName(perm, en), 'Permanently delete staff');
    expect(groupStaffPermissions([perm], en).first.label, 'Staff');

    // reference_margin_reports
    expect(
      marginCoverageStatusLabel(CostCoverageStatus.complete, vi),
      'Đủ giá vốn',
    );
    expect(
      marginCoverageStatusLabel(CostCoverageStatus.complete, en),
      'Fully costed',
    );
    expect(marginPercent(null, en), 'N/A');

    // cashbook
    expect(cashbookEntryTypeLabel(CashbookEntryType.income, vi), 'Thu');
    expect(cashbookEntryTypeLabel(CashbookEntryType.income, en), 'Income');
    expect(
      cashbookPaymentMethodLabel(CashbookPaymentMethod.transfer, en),
      'Bank transfer',
    );

    // inventory
    expect(
      stockDocumentTypeLabel(StockDocumentType.receipt, en),
      en.invDocTypeReceipt,
    );
    expect(
      stockAuditStatusLabel(StockAuditStatus.confirmed, en),
      en.invAuditStatusConfirmed,
    );
    expect(
      inventoryAlertStatusLabel(InventoryAlertStatus.open, en),
      en.invAlertStatusOpen,
    );
  });

  testWidgets(
    'Phase 3 screens and cards render English cleanly at 320px and 200% text scale',
    (tester) async {
      tester.view.physicalSize = const Size(320, 760);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      AppLocaleState.setCurrent(const Locale('en'));

      final auth = makeController(
        authRepository: FakeAuthRepository()
          ..loginResult = Success(makeAuthSession(permissions: const {})),
        entitlementRepository: FakeEntitlementRepository()
          ..result = Success(makeEntitlement(features: const {})),
      );
      await auth.login(
        const LoginCredentials(email: 'a@b.com', password: 'password'),
      );

      final container = ProviderContainer(
        overrides: [authControllerProvider.overrideWith((_) => auth)],
      );
      addTearDown(container.dispose);

      // 1. ReferenceMarginReportsScreen (no-access English state)
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: _enHost(const ReferenceMarginReportsScreen()),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.text('No permission to view reference cost and margin.'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);

      // 2. CashbookScreen (no-access English state)
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: _enHost(const CashbookScreen()),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.textContaining('No permission to view cashbook.'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);

      // 3. MenuManagementScreen (no-access English state)
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: _enHost(const MenuManagementScreen()),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.text(l10nFor(const Locale('en')).menuNoAccessMessage),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);

      // 5. Reports breakdown + payment methods + CashbookSummaryCards
      await tester.pumpWidget(
        _enHost(
          SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CompletedOrdersBreakdownCard(
                  ordersSummary: ReportOrdersSummary(
                    createdOrderCount: 10,
                    completedOrderCount: 8,
                    cancelledOrderCount: 2,
                    completedSubtotalAmount: ReportMoney(BigInt.from(80000000)),
                    completedDiscountAmount: ReportMoney(BigInt.from(5000000)),
                    completedTaxAmount: ReportMoney.zero,
                    completedServiceChargeAmount: ReportMoney.zero,
                    completedOrderSalesAmount: ReportMoney(
                      BigInt.from(75000000),
                    ),
                    averageCompletedOrderValue: ReportMoney(
                      BigInt.from(9375000),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const PaymentMethodsCard(rows: [], currencyCode: 'VND'),
                const SizedBox(height: 12),
                CashbookSummaryCards(
                  summary: CashbookSummary(
                    totalIncomeAmount: ReportMoney(BigInt.from(50000000)),
                    saleIncomeAmount: ReportMoney(BigInt.from(50000000)),
                    totalExpenseAmount: ReportMoney(BigInt.from(20000000)),
                    receiptLinkedExpenseAmount: ReportMoney(
                      BigInt.from(15000000),
                    ),
                    otherExpenseAmount: ReportMoney(BigInt.from(5000000)),
                    netCashFlowAmount: ReportMoney(BigInt.from(30000000)),
                    incomeEntryCount: 5,
                    expenseEntryCount: 2,
                  ),
                  currency: 'VND',
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Completed order sales breakdown'), findsOneWidget);
      expect(find.text('Collections by payment method'), findsOneWidget);
      expect(find.text('Total income'), findsOneWidget);
      expect(find.text('Net cash flow'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}

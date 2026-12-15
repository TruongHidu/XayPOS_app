import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/app/theme/app_theme.dart';
import 'package:pos_saas_app/core/auth/session_events.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/auth/domain/entities/login_credentials.dart';
import 'package:pos_saas_app/features/auth/presentation/controllers/auth_controller.dart';
import 'package:pos_saas_app/features/inventory/data/dto/stock_document_dto.dart';
import 'package:pos_saas_app/features/inventory/domain/entities/stock_document.dart';
import 'package:pos_saas_app/features/inventory/domain/entities/stock_inputs.dart';
import 'package:pos_saas_app/features/inventory/presentation/screens/inventory_management_screen.dart';
import 'package:pos_saas_app/features/inventory/presentation/screens/inventory_documents_screen.dart';
import 'package:pos_saas_app/features/inventory/presentation/screens/inventory_transactions_screen.dart';
import 'package:pos_saas_app/features/inventory/presentation/screens/stock_document_create_screen.dart';
import 'package:pos_saas_app/features/inventory/presentation/screens/stock_document_detail_screen.dart';
import 'package:pos_saas_app/features/inventory/presentation/screens/inventory_transaction_screen.dart';
import 'package:pos_saas_app/features/inventory/presentation/widgets/stock_document_forms.dart';
import 'package:pos_saas_app/features/inventory/presentation/widgets/stock_widgets.dart';
import 'package:pos_saas_app/features/inventory/presentation/widgets/inventory_widgets.dart';
import 'package:pos_saas_app/features/inventory/presentation/widgets/inventory_threshold_dialog.dart';
import 'package:pos_saas_app/features/cashbook/domain/entities/cashbook_enums.dart';
import 'package:pos_saas_app/features/cashbook/domain/entities/cashbook_inputs.dart';
import 'package:pos_saas_app/features/cashbook/domain/entities/cashbook_records.dart';
import 'package:pos_saas_app/features/cashbook/presentation/widgets/expense_detail_dialog.dart';
import 'package:pos_saas_app/features/cashbook/presentation/widgets/expense_form_dialog.dart';
import 'package:pos_saas_app/features/reports/domain/entities/report_money.dart';
import '../../helpers/auth_fakes.dart';
import '../cashbook/cashbook_fakes.dart';
import 'inventory_fakes.dart';
import 'stock_fakes.dart';

Future<AuthController> _auth({
  Set<String> permissions = stockPermissions,
  Set<String> features = const {'INVENTORY_MANAGEMENT'},
  SessionEvents? events,
}) async {
  final auth = makeController(
    sessionEvents: events,
    authRepository: FakeAuthRepository()
      ..loginResult = Success(makeAuthSession(permissions: permissions)),
    entitlementRepository: FakeEntitlementRepository()
      ..result = Success(makeEntitlement(features: features)),
  );
  await auth.login(
    const LoginCredentials(email: 'stock@example.com', password: 'password'),
  );
  return auth;
}

Future<GoRouter> _pump(
  WidgetTester tester, {
  FakeStockDocuments? docs,
  FakeStockTransactions? ledger,
  FakeWarehouses? wh,
  FakeBalances? balances,
  FakeCashbookRepository? cashbook,
  AuthController? auth,
  String location = '/app/inventory?tab=documents',
  Widget? dialog,
  double width = 1200,
  double scale = 1,
  bool keyboard = false,
  PageStorageBucket? storageBucket,
}) async {
  tester.view.physicalSize = Size(width, 1000);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  if (keyboard) tester.view.viewInsets = const FakeViewPadding(bottom: 300);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  addTearDown(tester.view.resetViewInsets);
  auth ??= await _auth();
  Widget page(Widget child) => storageBucket == null
      ? Scaffold(body: child)
      : PageStorage(
          bucket: storageBucket,
          child: Scaffold(body: child),
        );
  final router = GoRouter(
    initialLocation: dialog == null ? location : '/dialog',
    routes: [
      GoRoute(
        path: '/app/inventory',
        builder: (context, state) => page(
          InventoryManagementScreen(
            initialTab: state.uri.queryParameters['tab'],
          ),
        ),
      ),
      GoRoute(
        path: '/app/inventory/stock-documents',
        builder: (context, state) => page(const InventoryDocumentsScreen()),
      ),
      GoRoute(
        path: '/app/inventory/stock-documents/new',
        builder: (context, state) => page(const StockDocumentCreateScreen()),
      ),
      GoRoute(
        path: '/app/inventory/stock-documents/:id',
        builder: (context, state) =>
            page(StockDocumentDetailScreen(id: state.pathParameters['id']!)),
      ),
      GoRoute(
        path: '/app/inventory/transactions',
        builder: (context, state) => page(
          state.uri.queryParameters.isEmpty
              ? const InventoryTransactionsScreen()
              : InventoryTransactionRoute(query: state.uri.queryParameters),
        ),
      ),
      GoRoute(
        path: '/dialog',
        builder: (context, state) => page(
          Consumer(
            builder: (context, ref, _) => Center(
              child: TextButton(
                onPressed: () =>
                    showInventoryDialog<void>(context, ref, child: dialog!),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authControllerProvider.overrideWith((ref) => auth!),
        warehouseRepositoryProvider.overrideWithValue(wh ?? FakeWarehouses()),
        inventoryBalanceRepositoryProvider.overrideWithValue(
          balances ?? FakeBalances(),
        ),
        stockDocumentRepositoryProvider.overrideWithValue(
          docs ?? FakeStockDocuments(),
        ),
        inventoryTransactionRepositoryProvider.overrideWithValue(
          ledger ?? FakeStockTransactions(),
        ),
        stockKeyGeneratorProvider.overrideWithValue(FakeStockKeys()),
        if (cashbook != null)
          cashbookRepositoryProvider.overrideWithValue(cashbook),
      ],
      child: MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
  if (dialog != null) {
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
  }
  return router;
}

Future<void> _tap(WidgetTester tester, Finder target) async {
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pumpAndSettle();
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}

ProviderContainer _container(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(Scaffold).first));
TextField _field(WidgetTester tester, String key) =>
    tester.widget<TextField>(find.byKey(ValueKey(key)));
Future<void> _see(WidgetTester tester, Finder target) async {
  if (target.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      target,
      300,
      scrollable: find.byType(Scrollable).first,
      maxScrolls: 40,
    );
  } else {
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
  }
}

void main() {
  for (final state in ['DRAFT', 'CONFIRMED']) {
    testWidgets(
      'audit generated $state document stays readable without audit feature and has no write controls',
      (tester) async {
        final docs = FakeStockDocuments()
          ..value = (stockDetailJson(status: state)
            ..['stockAuditId'] = 'audit-1');
        await _pump(
          tester,
          docs: docs,
          location: '/app/inventory/stock-documents/d1',
        );
        expect(find.text('Sinh từ kiểm kê — chỉ đọc'), findsOneWidget);
        expect(find.text('Sửa ghi chú'), findsNothing);
        expect(find.text('Thêm hàng hóa'), findsNothing);
        expect(find.text('Sửa dòng'), findsNothing);
        expect(find.text('Xóa dòng'), findsNothing);
        expect(find.text('Xác nhận chứng từ'), findsNothing);
        expect(find.text('Hủy phiếu nháp'), findsNothing);
        expect(find.text('Xem phiên kiểm kê'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );
  }
  testWidgets('inventory-only reader sees mixed sources without order reads', (
    tester,
  ) async {
    final ledger = FakeStockTransactions()
      ..rows = [
        StockDocumentDto.transaction(
          recipeUseJson()..['transactionId'] = 'recipe-use-1',
        ),
        StockDocumentDto.transaction(transactionJson()),
      ];
    await _pump(
      tester,
      ledger: ledger,
      auth: await _auth(permissions: {'INVENTORY_VIEW'}),
      location: '/app/inventory/transactions',
    );
    // Rows are one line; the type shows there, the rest opens on tap.
    expect(find.textContaining('Tiêu thụ theo món'), findsOneWidget);
    final rows = find.byWidgetPredicate(
      (w) => '${w.key}'.contains('stock-transaction-'),
    );
    for (var i = 0; i < rows.evaluate().length; i++) {
      await _tap(
        tester,
        find.descendant(of: rows.at(i), matching: find.byType(InkWell)).first,
      );
    }
    expect(find.textContaining('Chưa định giá'), findsOneWidget);
    expect(find.text('Xem đơn'), findsNothing);
    expect(find.text('ISS-d1'), findsOneWidget);
    expect(ledger.queries, hasLength(1));
    expect(tester.takeException(), isNull);
  });
  testWidgets('create form keeps save and total at the bottom on a phone', (
    tester,
  ) async {
    await _pump(
      tester,
      width: 360,
      scale: 2,
      location: '/app/inventory/stock-documents/new',
    );
    expect(tester.takeException(), isNull);
    final save = find.text('Lưu nháp');
    expect(save, findsOneWidget);
    // Below the form, at the bottom of the screen.
    expect(tester.getBottomLeft(save).dy, greaterThan(1000 - 160));
    expect(find.text('0 dòng · tạm tính'), findsOneWidget);
    expect(find.byKey(const ValueKey('stock-create-type')), findsOneWidget);
  });
  testWidgets('phone ledger rows are one line and open for details', (
    tester,
  ) async {
    final ledger = FakeStockTransactions()
      ..rows = [StockDocumentDto.transaction(transactionJson())];
    await _pump(
      tester,
      ledger: ledger,
      width: 360,
      scale: 2,
      location: '/app/inventory/transactions',
    );
    final row = find.byWidgetPredicate(
      (w) => '${w.key}'.contains('stock-transaction-'),
    );
    expect(row, findsOneWidget);
    expect(find.textContaining('Người ghi nhận'), findsNothing);
    await _tap(
      tester,
      find.descendant(of: row, matching: find.byType(InkWell)).first,
    );
    expect(find.textContaining('Người ghi nhận'), findsOneWidget);
    expect(find.text('ISS-d1'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  testWidgets('ledger filters show names instead of raw IDs', (tester) async {
    final ledger = FakeStockTransactions()
      ..rows = [StockDocumentDto.transaction(transactionJson())];
    await _pump(
      tester,
      ledger: ledger,
      location:
          '/app/inventory/transactions?warehouseId=w1&ingredientId=i1&documentId=d1',
    );
    expect(find.text('Kho: KHO-W1'), findsOneWidget);
    expect(find.text('Hàng hóa: Nguyên liệu i1'), findsOneWidget);
    expect(find.text('Phiếu: ISS-d1'), findsOneWidget);
    expect(find.textContaining('Kho: w1'), findsNothing);
    await _tap(tester, find.text('Xóa bộ lọc'));
    expect(ledger.queries.last.warehouseId, isNull);
    expect(ledger.queries.last.documentId, isNull);
    expect(find.text('Kho: KHO-W1'), findsNothing);
    expect(tester.takeException(), isNull);
  });
  testWidgets('invalid ledger source link makes no unfiltered request', (
    tester,
  ) async {
    final ledger = FakeStockTransactions();
    await _pump(
      tester,
      ledger: ledger,
      location: '/app/inventory/transactions?sourceType=INVALID',
    );
    expect(
      find.textContaining('Bộ lọc giao dịch không hợp lệ'),
      findsOneWidget,
    );
    expect(ledger.queries, isEmpty);
    expect(tester.takeException(), isNull);
  });
  testWidgets(
    'order stock change keeps threshold draft until explicit baseline reload',
    (tester) async {
      await _pump(
        tester,
        dialog: const InventoryThresholdDialog(
          warehouseId: 'w1',
          ingredientId: 'i1',
          edit: true,
        ),
      );
      final field = find.byType(TextField);
      await tester.enterText(field, '123.456');
      _container(tester).read(orderEventsProvider).emit('o1', null);
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(field).controller!.text, '123.456');
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Lưu ngưỡng'),
            )
            .onPressed,
        isNull,
      );
      expect(find.text('Tải lại để đối chiếu'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'compact stock filters do not read the saved workspace scroll offset as a bool',
    (tester) async {
      final docs = FakeStockDocuments()
        ..onList = (q) async => Success(
          inventoryPage([
            for (var i = 0; i < 20; i++) stockDocument(id: 'd$i'),
          ]),
        );
      await _pump(tester, docs: docs);
      final workspace = find.byKey(const PageStorageKey('inventory-documents'));
      await tester.drag(workspace, const Offset(0, -400));
      await tester.pumpAndSettle();
      final context = tester.element(workspace);
      final bucket = PageStorage.of(context);
      expect(bucket.readState(context), isA<double>());
      expect(bucket.readState(context) as double, greaterThan(0));

      tester.view.physicalSize = const Size(600, 1000);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await _tap(tester, find.byTooltip('Bộ lọc'));
      expect(find.byType(StockSelect), findsNWidgets(4));
      expect(bucket.readState(context), isA<double>());
      await _tap(tester, find.byTooltip('Đóng').last);

      tester.view.physicalSize = const Size(1200, 1000);
      await tester.pumpAndSettle();
      tester.view.physicalSize = const Size(600, 1000);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(bucket.readState(context), isA<double>());
    },
  );

  testWidgets(
    'document and transaction screens keep filter expansion separate from scrolling',
    (tester) async {
      final router = await _pump(
        tester,
        width: 600,
        location: '/app/inventory/stock-documents',
        storageBucket: PageStorageBucket(),
      );
      final documents = find.byKey(const PageStorageKey('inventory-documents'));
      final documentsContext = tester.element(documents);
      final bucket = PageStorage.of(documentsContext);
      bucket.writeState(documentsContext, 180.0);
      await _tap(tester, find.byTooltip('Bộ lọc'));
      expect(find.byType(StockSelect), findsNWidgets(4));
      expect(bucket.readState(documentsContext), isA<double>());
      await _tap(tester, find.byTooltip('Đóng').last);

      router.go('/app/inventory/transactions');
      await tester.pumpAndSettle();
      expect(
        find.byKey(const PageStorageKey('inventory-transactions')),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
      expect(find.byType(StockSelect), findsNothing);
      await _tap(tester, find.byTooltip('Bộ lọc'));
      expect(find.byType(StockSelect), findsNWidgets(3));
      await _tap(tester, find.byTooltip('Đóng').last);

      router.go('/app/inventory/stock-documents');
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(StockSelect), findsNothing);
    },
  );

  testWidgets(
    'logical balance opens history using warehouse and ingredient without a physical balance ID',
    (tester) async {
      final ledger = FakeStockTransactions();
      await _pump(
        tester,
        ledger: ledger,
        auth: await _auth(permissions: {'INVENTORY_VIEW'}),
        dialog: const InventoryThresholdDialog(
          warehouseId: 'w1',
          ingredientId: 'i2',
        ),
      );
      expect(find.text('Chưa cấu hình'), findsOneWidget);
      await _tap(tester, find.text('Xem biến động'));
      expect(ledger.queries.last.warehouseId, 'w1');
      expect(ledger.queries.last.ingredientId, 'i2');
      expect(find.byType(InventoryThresholdDialog), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
  for (final width in [320.0, 600.0, 800.0, 1200.0, 1440.0]) {
    for (final scale in [1.0, 2.0]) {
      testWidgets(
        'documents, detail and ledger fit $width px at system text $scale',
        (tester) async {
          final docs = FakeStockDocuments()
            ..value = stockDetailJson(
              warehouseName:
                  'Kho nguyên liệu có tên dài để kiểm tra khả năng xuống dòng trên thiết bị nhỏ',
              items: [
                stockItemJson(
                  name:
                      'Nguyên liệu có tên dài để kiểm tra bố cục khi phóng chữ hệ thống',
                  quantity: 99999999999.999,
                  cost: 0,
                  note:
                      'Ghi chú chi tiết dòng nguyên liệu được giữ nguyên để đối chiếu.',
                ),
              ],
            );
          final tx = FakeStockTransactions()
            ..rows = [
              StockDocumentDto.transaction(
                transactionJson(
                  name: 'Nguyên liệu có tên dài trong lịch sử biến động kho',
                ),
              ),
            ];
          final router = await _pump(
            tester,
            docs: docs,
            ledger: tx,
            width: width,
            scale: scale,
          );
          await _see(tester, find.text('RCV-20261018-d1'));
          expect(tester.takeException(), isNull);
          await _tap(tester, find.byTooltip('Bộ lọc'));
          expect(find.byType(StockSelect), findsNWidgets(4));
          expect(tester.takeException(), isNull);
          await _tap(tester, find.byTooltip('Đóng').last);
          router.go('/app/inventory/stock-documents/d1');
          await tester.pumpAndSettle();
          await _see(
            tester,
            find.textContaining('Nguyên liệu có tên dài để kiểm tra bố cục'),
          );
          expect(tester.takeException(), isNull);
          router.go('/app/inventory/transactions?documentId=d1');
          await tester.pumpAndSettle();
          await _see(
            tester,
            find.textContaining('Nguyên liệu có tên dài trong lịch sử'),
          );
          expect(tester.takeException(), isNull);
          expect(tx.queries.last.documentId, 'd1');
        },
      );
    }
  }
  testWidgets(
    'inventory-only user creates logical ingredient draft, confirms and sees linked ledger',
    (tester) async {
      final docs = FakeStockDocuments(),
          tx = FakeStockTransactions(),
          balances = FakeBalances();
      await _pump(tester, docs: docs, ledger: tx, balances: balances);
      await _tap(tester, find.byTooltip('Tạo chứng từ'));
      await _tap(tester, find.text('Tạo phiếu nhập kho'));
      // The default warehouse w1 is preselected; the picker is not needed.
      final create = _container(tester).read(stockDocumentCreateProvider);
      expect(create.warehouse?.id, 'w1');
      expect(create.dirty, false);
      expect(find.text('Chọn kho'), findsNothing);
      await _tap(tester, find.text('Thêm hàng hóa'));
      expect(balances.queries.last.q.ingredientActive, true);
      expect(balances.lowCalls, 0);
      await _tap(tester, find.byKey(const ValueKey('stock-pick-i2')));
      await tester.enterText(
        find.byKey(const ValueKey('stock-line-quantity')),
        '1.5',
      );
      await tester.enterText(
        find.byKey(const ValueKey('stock-line-cost')),
        '100',
      );
      await _tap(tester, find.text('Lưu dòng'));
      await _tap(tester, find.text('Lưu nháp'));
      expect(docs.sentInputs.single.items.single.stockItemId, 'i2');
      expect(docs.confirms, 0);
      expect(find.text('Nháp'), findsWidgets);
      await _tap(tester, find.text('Xác nhận chứng từ'));
      expect(docs.confirms, 0);
      await _tap(tester, find.text('Xác nhận ghi nhận tồn'));
      expect(docs.confirms, 1);
      expect(find.text('Đã xác nhận'), findsOneWidget);
      expect(find.text('Sửa ghi chú'), findsNothing);
      tx.rows = [
        StockDocumentDto.transaction(
          transactionJson(
            document: 'created-1',
            ingredient: 'i2',
            type: 'RECEIPT',
            change: 1.5,
            before: 0,
            after: 1.5,
          ),
        ),
      ];
      await _tap(tester, find.text('Xem biến động'));
      expect(tx.queries.last.documentId, 'created-1');
      expect(tx.queries.last.warehouseId, 'w1');
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'view-only history and documents never require menu or mutation permissions',
    (tester) async {
      final auth = await _auth(permissions: {'INVENTORY_VIEW'}),
          balances = FakeBalances();
      final router = await _pump(tester, auth: auth, balances: balances);
      expect(find.textContaining('Tạo phiếu'), findsNothing);
      expect(find.byTooltip('Tạo chứng từ'), findsNothing);
      expect(find.text('Tồn thấp hiện tại'), findsNothing);
      router.go('/app/inventory/stock-documents/d1');
      await tester.pumpAndSettle();
      expect(find.text('Sửa ghi chú'), findsNothing);
      expect(find.text('Thêm hàng hóa'), findsNothing);
      expect(find.text('Xác nhận chứng từ'), findsNothing);
      // Summary shows the total and warehouse, never the raw creator id.
      expect(find.text('Tổng giá trị'), findsOneWidget);
      expect(find.textContaining('KHO-W1'), findsWidgets);
      expect(find.textContaining('user-1'), findsNothing);
      expect(find.byTooltip('Sửa dòng'), findsNothing);
      router.go('/app/inventory/transactions?warehouseId=w1');
      await tester.pumpAndSettle();
      await _tap(tester, find.byTooltip('Bộ lọc'));
      await _tap(tester, find.text('Tất cả hàng hóa'));
      expect(find.byKey(const ValueKey('stock-pick-i3')), findsOneWidget);
      expect(balances.queries.last.q.ingredientActive, isNull);
      expect(balances.lowCalls, 0);
    },
  );
  testWidgets(
    'issue-only create initializes to authorized type and permits inactive picker',
    (tester) async {
      final balances = FakeBalances();
      await _pump(
        tester,
        auth: await _auth(permissions: {'INVENTORY_VIEW', 'INVENTORY_ISSUE'}),
        balances: balances,
        location: '/app/inventory/stock-documents/new',
      );
      // The type is three buttons; only the allowed one is offered.
      final type = tester.widget<SegmentedButton<StockDocumentType>>(
        find.byKey(const ValueKey('stock-create-type')),
      );
      expect(type.selected, {StockDocumentType.issue});
      expect(type.segments.map((s) => s.value), [StockDocumentType.issue]);
      expect(
        _container(tester).read(stockDocumentCreateProvider).warehouse?.id,
        'w1',
      );
      await _tap(tester, find.text('Thêm hàng hóa'));
      expect(balances.queries.last.q.ingredientActive, isNull);
      await _tap(tester, find.byKey(const ValueKey('stock-pick-i3')));
      expect(find.byType(StockLineEditor), findsOneWidget);
    },
  );
  testWidgets(
    'note conflict preserves draft until explicit reload confirmation',
    (tester) async {
      final docs = FakeStockDocuments()
        ..onUpdate = (id, input) async => const Error(
          Failure(
            type: FailureType.conflict,
            code: 'CONCURRENT_STOCK_DOCUMENT_UPDATE',
            message: 'Phiếu đã đổi',
          ),
        );
      await _pump(
        tester,
        docs: docs,
        location: '/app/inventory/stock-documents/d1',
      );
      await _tap(tester, find.text('Sửa ghi chú'));
      await tester.enterText(
        find.byKey(const ValueKey('stock-document-note')),
        'Bản nháp đang nhập',
      );
      await _tap(tester, find.text('Lưu ghi chú'));
      expect(
        _field(tester, 'stock-document-note').controller!.text,
        'Bản nháp đang nhập',
      );
      await _tap(tester, find.text('Tải lại để đối chiếu').last);
      await _tap(tester, find.text('Giữ bản nháp'));
      expect(
        _field(tester, 'stock-document-note').controller!.text,
        'Bản nháp đang nhập',
      );
      docs.value = stockDetailJson(version: 9, note: 'Server mới');
      await _tap(tester, find.text('Tải lại để đối chiếu').last);
      await _tap(tester, find.text('Tải dữ liệu mới'));
      expect(
        _field(tester, 'stock-document-note').controller!.text,
        'Server mới',
      );
      docs.onUpdate = null;
      await tester.enterText(
        find.byKey(const ValueKey('stock-document-note')),
        'Đã đối chiếu',
      );
      await _tap(tester, find.text('Lưu ghi chú'));
      expect(docs.lastVersion, 9);
      expect(find.byType(StockNoteEditor), findsNothing);
    },
  );
  testWidgets(
    'line validation preserves values and allows correction without dropping unitCost/note',
    (tester) async {
      final docs = FakeStockDocuments()
        ..onAdd = (id, input) async => const Error(
          Failure(
            type: FailureType.validation,
            code: 'VALIDATION_ERROR',
            message: 'Lỗi số lượng',
            fieldErrors: {'quantity': 'Kiểm tra số lượng'},
          ),
        );
      await _pump(
        tester,
        docs: docs,
        location: '/app/inventory/stock-documents/d1',
      );
      await _tap(tester, find.text('Thêm hàng hóa'));
      await _tap(tester, find.byKey(const ValueKey('stock-pick-i2')));
      await tester.enterText(
        find.byKey(const ValueKey('stock-line-quantity')),
        '4.5',
      );
      await tester.enterText(
        find.byKey(const ValueKey('stock-line-cost')),
        '100',
      );
      await tester.enterText(
        find.byKey(const ValueKey('stock-line-note')),
        'Giữ ghi chú',
      );
      await _tap(tester, find.text('Lưu dòng'));
      expect(
        _field(tester, 'stock-line-quantity').decoration!.errorText,
        'Kiểm tra số lượng',
      );
      expect(_field(tester, 'stock-line-cost').controller!.text, '100');
      docs.onAdd = null;
      await tester.enterText(
        find.byKey(const ValueKey('stock-line-quantity')),
        '5',
      );
      await _tap(tester, find.text('Lưu dòng'));
      expect(docs.lastLine!.line.unitCost.toString(), '100');
      expect(docs.lastLine!.line.note, 'Giữ ghi chú');
      expect(docs.lastVersion, 3);
    },
  );
  testWidgets(
    'uncertain create survives navigation and token refresh and replays frozen key',
    (tester) async {
      final events = SessionEvents(),
          auth = await _auth(events: events),
          docs = FakeStockDocuments()
            ..onCreate = (key, input) async => const Error(networkFailure);
      final router = await _pump(
        tester,
        docs: docs,
        auth: auth,
        location: '/app/inventory/stock-documents/new',
      );
      final c = _container(tester).read(stockDocumentCreateProvider);
      c.selectWarehouse(warehouse());
      await tester.pumpAndSettle();
      await _tap(tester, find.text('Lưu nháp'));
      expect(c.uncertain, true);
      final key = c.intent!.key;
      events.refreshed(
        makeAuthSession(
          permissions: stockPermissions,
          tokens: makeTokens(accessToken: 'rotated'),
        ),
      );
      await tester.pumpAndSettle();
      expect(_container(tester).read(stockDocumentCreateProvider), same(c));
      router.go('/app/inventory?tab=documents');
      await tester.pumpAndSettle();
      await _tap(tester, find.byTooltip('Tạo chứng từ'));
      expect(find.text('Tạo phiếu nhập kho'), findsNothing);
      await _tap(tester, find.text('Khôi phục yêu cầu chưa xác minh'));
      docs.onCreate = (key, input) async => Success(
        stockDocument(id: 'already', status: 'CONFIRMED', version: 8),
      );
      await _tap(tester, find.text('Thử lại yêu cầu ban đầu'));
      expect(docs.sentKeys, [key, key]);
      expect(c.result!.status, StockDocumentStatus.confirmed);
      await tester.pumpWidget(const SizedBox.shrink());
      events.dispose();
    },
  );
  testWidgets(
    'logout during creation discards delayed response and old tenant form',
    (tester) async {
      final auth = await _auth(),
          docs = FakeStockDocuments(),
          pending = Completer<Result<StockDocumentDetail>>();
      docs.onCreate = (key, input) => pending.future;
      await _pump(
        tester,
        auth: auth,
        docs: docs,
        location: '/app/inventory/stock-documents/new',
      );
      final c = _container(tester).read(stockDocumentCreateProvider);
      c.selectWarehouse(warehouse());
      await tester.pumpAndSettle();
      await tester.tap(find.text('Lưu nháp'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 10));
      await auth.logout();
      await tester.pumpAndSettle();
      pending.complete(Success(stockDocument()));
      await tester.pumpAndSettle();
      expect(c.result, isNull);
      expect(find.text('Lưu nháp'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
  for (final kind in ['line', 'note']) {
    testWidgets('$kind dialog scrolls with 320px, 200% font and keyboard', (
      tester,
    ) async {
      final d = stockDocument();
      final Widget dialog = kind == 'line'
          ? StockLineEditor(
              type: d.type,
              stockItemId: 'i1',
              name: 'Nguyên liệu với tên rất dài khi phóng chữ',
              unit: 'g',
              baseline: d,
              itemId: 'si1',
              initial: stockLine(),
            )
          : StockNoteEditor(baseline: d);
      await _pump(tester, dialog: dialog, width: 320, scale: 2, keyboard: true);
      expect(tester.takeException(), isNull);
      final action = find.text(kind == 'line' ? 'Lưu dòng' : 'Lưu ghi chú');
      await tester.ensureVisible(action);
      await tester.pumpAndSettle();
      expect(tester.getRect(action).bottom, lessThan(700));
      expect(tester.takeException(), isNull);
    });
  }
  testWidgets(
    'creation at 320px/200% displays long selected warehouse and draft lines without overflow',
    (tester) async {
      await _pump(
        tester,
        location: '/app/inventory/stock-documents/new',
        width: 320,
        scale: 2,
      );
      final c = _container(tester).read(stockDocumentCreateProvider);
      c.selectWarehouse(
        warehouse(
          name: 'Kho nguyên liệu có tên dài ở khu vực phía sau nhà hàng',
        ),
      );
      c.put(
        balance(name: 'Tên nguyên liệu dài trong phiếu chưa lưu'),
        stockLine(),
      );
      await tester.pumpAndSettle();
      await _see(tester, find.text('Tên nguyên liệu dài trong phiếu chưa lưu'));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'receipt line editor requires unitCost and zero-cost confirmation checkbox',
    (tester) async {
      StockLineInput? saved;
      await _pump(
        tester,
        dialog: StockLineEditor(
          type: StockDocumentType.receipt,
          stockItemId: 'i1',
          name: 'Cà phê hạt',
          unit: 'kg',
          onSave: (input) async {
            saved = input;
            return const Success(null);
          },
        ),
      );
      expect(_field(tester, 'stock-line-cost').controller!.text, isEmpty);
      await tester.enterText(
        find.byKey(const ValueKey('stock-line-quantity')),
        '2',
      );
      await _tap(tester, find.text('Lưu dòng'));
      expect(saved, isNull);
      expect(
        _field(tester, 'stock-line-cost').decoration!.errorText,
        contains('đơn giá'),
      );

      // Enter 0 -> warning checkbox appears; must be checked to save.
      await tester.enterText(
        find.byKey(const ValueKey('stock-line-cost')),
        '0',
      );
      await tester.pumpAndSettle();
      final checkbox = find.byKey(const ValueKey('stock-line-allow-zero-cost'));
      expect(checkbox, findsOneWidget);
      await _tap(tester, find.text('Lưu dòng'));
      expect(saved, isNull);

      await _tap(tester, checkbox);
      await _tap(tester, find.text('Lưu dòng'));
      expect(saved, isNotNull);
      expect(saved!.unitCost!.isZero, true);
      expect(saved!.allowZeroCost, true);
    },
  );

  testWidgets(
    'issue line editor allows empty unitCost with auto-cost hint',
    (tester) async {
      StockLineInput? saved;
      await _pump(
        tester,
        dialog: StockLineEditor(
          type: StockDocumentType.issue,
          stockItemId: 'i1',
          name: 'Đường trắng',
          unit: 'kg',
          onSave: (input) async {
            saved = input;
            return const Success(null);
          },
        ),
      );
      expect(
        _field(tester, 'stock-line-cost').decoration!.hintText,
        contains('Tự lấy theo giá vốn hiện tại'),
      );
      await tester.enterText(
        find.byKey(const ValueKey('stock-line-quantity')),
        '3',
      );
      await _tap(tester, find.text('Lưu dòng'));
      expect(saved, isNotNull);
      expect(saved!.unitCost, isNull);
      expect(saved!.allowZeroCost, false);
    },
  );

  testWidgets(
    'detail screen disables add-item button with tooltip at 100 lines',
    (tester) async {
      final hundred = [
        for (var i = 0; i < 100; i++)
          stockItemJson(id: 'si$i', ingredient: 'i$i'),
      ];
      final docs = FakeStockDocuments()
        ..value = stockDetailJson(items: hundred);
      await _pump(
        tester,
        docs: docs,
        location: '/app/inventory/stock-documents/d1',
      );
      expect(
        find.byTooltip('Phiếu kho thủ công tối đa 100 dòng'),
        findsOneWidget,
      );
      final addBtn = tester.widget<ButtonStyleButton>(
        find.ancestor(
          of: find.text('Thêm hàng hóa'),
          matching: find.bySubtype<ButtonStyleButton>(),
        ),
      );
      expect(addBtn.onPressed, isNull);
    },
  );

  group('post-confirm cashbook expense prompt (Scenario 1)', () {
    Future<AuthController> ownerWithCashbook() => _auth(
      permissions: {...stockPermissions, 'CASHBOOK_CREATE'},
      features: const {'INVENTORY_MANAGEMENT', 'DETAIL_REPORT'},
    );

    testWidgets(
      'confirming receipt prompts to record expense; Later skips; Record now prefills and submits transfer',
      (tester) async {
        final cashbook = FakeCashbookRepository();
        final docs = FakeStockDocuments()
          ..value = stockDetailJson(
            id: 'rcv-1',
            type: 'RECEIPT',
            items: [stockItemJson(quantity: 2, cost: 1000000)],
          );
        await _pump(
          tester,
          docs: docs,
          cashbook: cashbook,
          auth: await ownerWithCashbook(),
          location: '/app/inventory/stock-documents/rcv-1',
        );

        await _tap(tester, find.text('Xác nhận chứng từ'));
        await _tap(tester, find.text('Xác nhận ghi nhận tồn'));
        expect(find.text('Ghi nhận khoản chi vào Sổ quỹ?'), findsOneWidget);
        expect(find.textContaining('RCV-20261018-rcv-1'), findsWidgets);
        expect(find.text('Để sau'), findsOneWidget);
        expect(find.text('Ghi chi ngay'), findsOneWidget);

        // Tap "Ghi chi ngay" -> opens prefilled ExpenseFormDialog.
        await _tap(tester, find.text('Ghi chi ngay'));
        expect(find.byType(ExpenseFormDialog), findsOneWidget);
        expect(find.text('Chi mua nguyên liệu'), findsOneWidget);
        expect(
          tester
              .widget<TextField>(find.byKey(const ValueKey('expense-form-amount')))
              .controller!
              .text,
          '2.000.000',
        );

        // Switch payment method to Transfer and submit.
        await _tap(tester, find.text('Chuyển khoản'));
        await _tap(tester, find.byKey(const ValueKey('expense-form-submit')));
        expect(find.byType(ExpenseFormDialog), findsNothing);
        expect(cashbook.createInputs, hasLength(1));
        final sent = cashbook.createInputs.single;
        expect(sent.categoryCode, CashbookCategoryCodes.ingredientPurchase);
        expect(sent.stockDocumentId, 'rcv-1');
        expect(sent.amount, ReportMoney.fromMajor(2000000));
        expect(sent.paymentMethod, CashbookPaymentMethod.transfer);
      },
    );

    testWidgets(
      'tapping Later dismisses prompt without creating expense; partial upfront edit saves edited amount',
      (tester) async {
        final cashbook = FakeCashbookRepository();
        final docs = FakeStockDocuments()
          ..value = stockDetailJson(
            id: 'rcv-2',
            type: 'RECEIPT',
            items: [stockItemJson(quantity: 2, cost: 1000000)],
          );
        await _pump(
          tester,
          docs: docs,
          cashbook: cashbook,
          auth: await ownerWithCashbook(),
          location: '/app/inventory/stock-documents/rcv-2',
        );
        await _tap(tester, find.text('Xác nhận chứng từ'));
        await _tap(tester, find.text('Xác nhận ghi nhận tồn'));
        await _tap(tester, find.text('Để sau'));
        expect(find.byType(ExpenseFormDialog), findsNothing);
        expect(cashbook.createInputs, isEmpty);

        // Now confirm another receipt and pay half upfront.
        final docs2 = FakeStockDocuments()
          ..value = stockDetailJson(
            id: 'rcv-3',
            type: 'RECEIPT',
            items: [stockItemJson(quantity: 2, cost: 1000000)],
          );
        await _pump(
          tester,
          docs: docs2,
          cashbook: cashbook,
          auth: await ownerWithCashbook(),
          location: '/app/inventory/stock-documents/rcv-3',
        );
        await _tap(tester, find.text('Xác nhận chứng từ'));
        await _tap(tester, find.text('Xác nhận ghi nhận tồn'));
        await _tap(tester, find.text('Ghi chi ngay'));
        await tester.enterText(
          find.byKey(const ValueKey('expense-form-amount')),
          '1000000',
        );
        await _tap(tester, find.byKey(const ValueKey('expense-form-submit')));
        expect(cashbook.createInputs, hasLength(1));
        expect(cashbook.createInputs.single.stockDocumentId, 'rcv-3');
        expect(cashbook.createInputs.single.amount, ReportMoney.fromMajor(1000000));
      },
    );

    testWidgets(
      'does not prompt without CASHBOOK_CREATE, without DETAIL_REPORT, on 0-total receipt, on ISSUE, or on cancel',
      (tester) async {
        final cashbook = FakeCashbookRepository();

        // 1. Missing CASHBOOK_CREATE permission (warehouse staff)
        await _pump(
          tester,
          docs: FakeStockDocuments()
            ..value = stockDetailJson(
              id: 'rcv-noperm',
              type: 'RECEIPT',
              items: [stockItemJson(quantity: 1, cost: 500000)],
            ),
          cashbook: cashbook,
          auth: await _auth(
            permissions: stockPermissions,
            features: const {'INVENTORY_MANAGEMENT', 'DETAIL_REPORT'},
          ),
          location: '/app/inventory/stock-documents/rcv-noperm',
        );
        await _tap(tester, find.text('Xác nhận chứng từ'));
        await _tap(tester, find.text('Xác nhận ghi nhận tồn'));
        expect(find.text('Ghi nhận khoản chi vào Sổ quỹ?'), findsNothing);

        // 2. Missing DETAIL_REPORT feature
        await _pump(
          tester,
          docs: FakeStockDocuments()
            ..value = stockDetailJson(
              id: 'rcv-nofeat',
              type: 'RECEIPT',
              items: [stockItemJson(quantity: 1, cost: 500000)],
            ),
          cashbook: cashbook,
          auth: await _auth(
            permissions: {...stockPermissions, 'CASHBOOK_CREATE'},
            features: const {'INVENTORY_MANAGEMENT'},
          ),
          location: '/app/inventory/stock-documents/rcv-nofeat',
        );
        await _tap(tester, find.text('Xác nhận chứng từ'));
        await _tap(tester, find.text('Xác nhận ghi nhận tồn'));
        expect(find.text('Ghi nhận khoản chi vào Sổ quỹ?'), findsNothing);

        // 3. Zero-total receipt (free/promotional goods)
        await _pump(
          tester,
          docs: FakeStockDocuments()
            ..value = stockDetailJson(
              id: 'rcv-zero',
              type: 'RECEIPT',
              items: [stockItemJson(quantity: 2, cost: 0)],
            ),
          cashbook: cashbook,
          auth: await ownerWithCashbook(),
          location: '/app/inventory/stock-documents/rcv-zero',
        );
        await _tap(tester, find.text('Xác nhận chứng từ'));
        await _tap(tester, find.text('Xác nhận ghi nhận tồn'));
        expect(find.text('Ghi nhận khoản chi vào Sổ quỹ?'), findsNothing);

        // 4. ISSUE document
        await _pump(
          tester,
          docs: FakeStockDocuments()
            ..value = stockDetailJson(
              id: 'iss-1',
              type: 'ISSUE',
              items: [stockItemJson(quantity: 1, cost: 500000)],
            ),
          cashbook: cashbook,
          auth: await ownerWithCashbook(),
          location: '/app/inventory/stock-documents/iss-1',
        );
        await _tap(tester, find.text('Xác nhận chứng từ'));
        await _tap(tester, find.text('Xác nhận ghi nhận tồn'));
        expect(find.text('Ghi nhận khoản chi vào Sổ quỹ?'), findsNothing);

        // 5. Cancelling a draft receipt
        await _pump(
          tester,
          docs: FakeStockDocuments()
            ..value = stockDetailJson(
              id: 'rcv-cancel',
              type: 'RECEIPT',
              items: [stockItemJson(quantity: 1, cost: 500000)],
            ),
          cashbook: cashbook,
          auth: await ownerWithCashbook(),
          location: '/app/inventory/stock-documents/rcv-cancel',
        );
        await _tap(tester, find.text('Hủy phiếu nháp'));
        await _tap(tester, find.text('Hủy phiếu'));
        expect(find.text('Ghi nhận khoản chi vào Sổ quỹ?'), findsNothing);
      },
    );

    testWidgets(
      'prompt dialog and prefilled ExpenseFormDialog fit 320px at 200% text without overflow',
      (tester) async {
        final cashbook = FakeCashbookRepository();
        await _pump(
          tester,
          docs: FakeStockDocuments()
            ..value = stockDetailJson(
              id: 'rcv-small',
              type: 'RECEIPT',
              items: [stockItemJson(quantity: 2, cost: 1000000)],
            ),
          cashbook: cashbook,
          auth: await ownerWithCashbook(),
          location: '/app/inventory/stock-documents/rcv-small',
          width: 320,
          scale: 2,
        );
        await _tap(tester, find.text('Xác nhận chứng từ'));
        await _tap(tester, find.text('Xác nhận ghi nhận tồn'));
        expect(find.text('Ghi nhận khoản chi vào Sổ quỹ?'), findsOneWidget);
        expect(tester.takeException(), isNull);
        await _tap(tester, find.text('Ghi chi ngay'));
        expect(find.byType(ExpenseFormDialog), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('receipt payment status on list and history on detail (Option B)', () {
    Future<AuthController> cashbookUser({bool canCreate = true, bool canVoid = true}) =>
        _auth(
          permissions: {
            ...stockPermissions,
            'CASHBOOK_VIEW',
            if (canCreate) 'CASHBOOK_CREATE',
            if (canVoid) 'CASHBOOK_VOID',
          },
          features: const {'INVENTORY_MANAGEMENT', 'DETAIL_REPORT'},
        );

    CashbookStockReceipt makeSummary({
      required String id,
      required String code,
      required int total,
      required int recorded,
      int count = 0,
    }) => CashbookStockReceipt(
      stockDocumentId: id,
      documentCode: code,
      warehouseId: 'w1',
      warehouseName: 'Kho chính',
      confirmedAt: DateTime.utc(2026, 12, 2, 9, 24),
      totalCost: ReportMoney.fromMajor(total),
      currencyCode: 'VND',
      currencyStatus: CashbookCurrencyStatus.known,
      linkedPostedExpenseCount: count,
      recordedExpenseAmountAllTime: ReportMoney.fromMajor(recorded),
    );

    testWidgets(
      'document list batches confirmed receipts into 1 summary call and displays Unpaid, Partial, Paid badges',
      (tester) async {
        final cashbook = FakeCashbookRepository()
          ..receiptSummariesById = {
            'r-unpaid': makeSummary(
              id: 'r-unpaid',
              code: 'RCV-UNPAID',
              total: 500000,
              recorded: 0,
            ),
            'r-partial': makeSummary(
              id: 'r-partial',
              code: 'RCV-PARTIAL',
              total: 1880000,
              recorded: 1000000,
              count: 1,
            ),
            'r-paid': makeSummary(
              id: 'r-paid',
              code: 'RCV-PAID',
              total: 260000,
              recorded: 260000,
              count: 1,
            ),
          };
        final docs = FakeStockDocuments()
          ..onList = (q) async => Success(
            inventoryPage([
              StockDocumentDto.summary(
                stockDetailJson(
                  id: 'r-unpaid',
                  status: 'CONFIRMED',
                  items: [stockItemJson(quantity: 1, cost: 500000)],
                ),
              ),
              StockDocumentDto.summary(
                stockDetailJson(
                  id: 'r-partial',
                  status: 'CONFIRMED',
                  items: [stockItemJson(quantity: 1, cost: 1880000)],
                ),
              ),
              StockDocumentDto.summary(
                stockDetailJson(
                  id: 'r-paid',
                  status: 'CONFIRMED',
                  items: [stockItemJson(quantity: 1, cost: 260000)],
                ),
              ),
              StockDocumentDto.summary(
                stockDetailJson(
                  id: 'r-draft',
                  status: 'DRAFT',
                  items: [stockItemJson(quantity: 1, cost: 100000)],
                ),
              ),
            ]),
          );

        await _pump(
          tester,
          docs: docs,
          cashbook: cashbook,
          auth: await cashbookUser(),
          location: '/app/inventory/stock-documents',
          width: 400,
        );

        // Exactly 1 batch call containing only the 3 confirmed receipts (excluding draft).
        expect(cashbook.receiptSummaryBatches, hasLength(1));
        expect(
          cashbook.receiptSummaryBatches.single,
          unorderedEquals(['r-unpaid', 'r-partial', 'r-paid']),
        );
        expect(find.text('Chưa chi'), findsOneWidget);
        expect(find.text('Chi một phần'), findsOneWidget);
        expect(find.text('Đã chi 1.000.000 VND / 1.880.000 VND'), findsOneWidget);
        expect(find.text('Đã chi đủ'), findsOneWidget);
      },
    );

    testWidgets(
      'document list without CASHBOOK_VIEW makes zero cashbook requests and shows no payment badges',
      (tester) async {
        final cashbook = FakeCashbookRepository();
        final docs = FakeStockDocuments()
          ..onList = (q) async => Success(
            inventoryPage([
              StockDocumentDto.summary(
                stockDetailJson(
                  id: 'r-1',
                  status: 'CONFIRMED',
                  items: [stockItemJson(quantity: 1, cost: 500000)],
                ),
              ),
            ]),
          );
        await _pump(
          tester,
          docs: docs,
          cashbook: cashbook,
          auth: await _auth(permissions: stockPermissions),
          location: '/app/inventory/stock-documents',
          width: 400,
        );
        expect(cashbook.receiptSummaryBatches, isEmpty);
        expect(find.text('Chưa chi'), findsNothing);
        expect(find.text('Đã chi đủ'), findsNothing);
      },
    );

    testWidgets(
      'detail shows payment history, prefills remaining amount, updates on create and VOID, and hides on 0-total/no-perm',
      (tester) async {
        final postedExp = CashbookExpense(
          id: 'exp-1',
          expenseCode: 'EXP-001',
          categoryCode: CashbookCategoryCodes.ingredientPurchase,
          categoryName: 'Chi mua nguyên liệu',
          amount: ReportMoney.fromMajor(1000000),
          currencyCode: 'VND',
          paymentMethod: CashbookPaymentMethod.transfer,
          expenseAt: DateTime.utc(2026, 12, 3, 3, 0),
          status: CashbookExpenseStatus.posted,
          createdAt: DateTime.utc(2026, 12, 3, 3, 1),
          updatedAt: DateTime.utc(2026, 12, 3, 3, 1),
          version: 0,
          stockDocumentId: 'rcv-pay',
          sourceDocumentCode: 'RCV-20261018-rcv-pay',
          payeeName: 'NCC Thịt Bò',
        );
        final voidedExp = CashbookExpense(
          id: 'exp-2',
          expenseCode: 'EXP-002',
          categoryCode: CashbookCategoryCodes.ingredientPurchase,
          categoryName: 'Chi mua nguyên liệu',
          amount: ReportMoney.fromMajor(200000),
          currencyCode: 'VND',
          paymentMethod: CashbookPaymentMethod.cash,
          expenseAt: DateTime.utc(2026, 12, 2, 10, 0),
          status: CashbookExpenseStatus.voided,
          createdAt: DateTime.utc(2026, 12, 2, 10, 1),
          updatedAt: DateTime.utc(2026, 12, 2, 10, 5),
          version: 1,
          stockDocumentId: 'rcv-pay',
          sourceDocumentCode: 'RCV-20261018-rcv-pay',
          voidReason: 'Nhập nhầm',
        );

        final cashbook = FakeCashbookRepository()
          ..expenses = [postedExp, voidedExp];
        cashbook.receiptPaymentsById['rcv-pay'] = CashbookStockReceiptPayments(
          timezone: 'Asia/Ho_Chi_Minh',
          currencyCode: 'VND',
          receipt: makeSummary(
            id: 'rcv-pay',
            code: 'RCV-20261018-rcv-pay',
            total: 1880000,
            recorded: 1000000,
            count: 1,
          ),
          expenses: [postedExp, voidedExp],
        );

        cashbook.onCreateExpense = (input) async {
          final created = CashbookExpense(
            id: 'exp-3',
            expenseCode: 'EXP-003',
            categoryCode: input.categoryCode,
            categoryName: 'Chi mua nguyên liệu',
            amount: input.amount,
            currencyCode: 'VND',
            paymentMethod: input.paymentMethod,
            expenseAt: input.expenseAt,
            status: CashbookExpenseStatus.posted,
            createdAt: DateTime.utc(2026, 12, 4, 3, 0),
            updatedAt: DateTime.utc(2026, 12, 4, 3, 0),
            version: 0,
            stockDocumentId: input.stockDocumentId,
          );
          cashbook.expenses = [created, postedExp, voidedExp];
          cashbook.receiptPaymentsById['rcv-pay'] =
              CashbookStockReceiptPayments(
                timezone: 'Asia/Ho_Chi_Minh',
                currencyCode: 'VND',
                receipt: makeSummary(
                  id: 'rcv-pay',
                  code: 'RCV-20261018-rcv-pay',
                  total: 1880000,
                  recorded: 1880000,
                  count: 2,
                ),
                expenses: [created, postedExp, voidedExp],
              );
          return Success(ExpenseCreateResult(expense: created, replayed: false));
        };

        cashbook.onVoidExpense = (id, input) async {
          final voided = CashbookExpense(
            id: id,
            expenseCode: 'EXP-003',
            categoryCode: CashbookCategoryCodes.ingredientPurchase,
            categoryName: 'Chi mua nguyên liệu',
            amount: ReportMoney.fromMajor(880000),
            currencyCode: 'VND',
            paymentMethod: CashbookPaymentMethod.cash,
            expenseAt: DateTime.utc(2026, 12, 4, 3, 0),
            status: CashbookExpenseStatus.voided,
            createdAt: DateTime.utc(2026, 12, 4, 3, 0),
            updatedAt: DateTime.utc(2026, 12, 4, 3, 5),
            version: 1,
            stockDocumentId: 'rcv-pay',
            voidReason: input.reason,
          );
          cashbook.expenses = [voided, postedExp, voidedExp];
          cashbook.receiptPaymentsById['rcv-pay'] =
              CashbookStockReceiptPayments(
                timezone: 'Asia/Ho_Chi_Minh',
                currencyCode: 'VND',
                receipt: makeSummary(
                  id: 'rcv-pay',
                  code: 'RCV-20261018-rcv-pay',
                  total: 1880000,
                  recorded: 1000000,
                  count: 1,
                ),
                expenses: [voided, postedExp, voidedExp],
              );
          return Success(voided);
        };

        final docs = FakeStockDocuments()
          ..value = stockDetailJson(
            id: 'rcv-pay',
            status: 'CONFIRMED',
            items: [stockItemJson(quantity: 1, cost: 1880000)],
          );

        await _pump(
          tester,
          docs: docs,
          cashbook: cashbook,
          auth: await cashbookUser(),
          location: '/app/inventory/stock-documents/rcv-pay',
          width: 420,
        );

        expect(find.text('Thanh toán (Sổ quỹ)'), findsOneWidget);
        expect(find.text('Chi một phần'), findsOneWidget);
        expect(find.text('880.000 VND'), findsOneWidget);
        expect(find.text('Đã hủy'), findsOneWidget);
        expect(find.text('Nhập nhầm'), findsOneWidget);

        // Tap "Ghi khoản chi" -> prefills remaining 880.000 (not full 1.880.000).
        await _tap(tester, find.byKey(const ValueKey('receipt-record-expense-btn')));
        expect(find.byType(ExpenseFormDialog), findsOneWidget);
        expect(
          tester
              .widget<TextField>(find.byKey(const ValueKey('expense-form-amount')))
              .controller!
              .text,
          '880.000',
        );
        await _tap(tester, find.byKey(const ValueKey('expense-form-submit')));
        expect(find.byType(ExpenseFormDialog), findsNothing);

        // Payment section auto-refreshes to Paid and hides Record Expense button.
        expect(find.text('Đã chi đủ'), findsOneWidget);
        expect(find.byKey(const ValueKey('receipt-record-expense-btn')), findsNothing);

        // Tap the new expense row -> opens ExpenseDetailDialog and VOIDs it.
        await _tap(tester, find.byKey(const ValueKey('receipt-expense-exp-3')));
        expect(find.byType(ExpenseDetailDialog), findsOneWidget);
        await _tap(tester, find.text('Hủy phiếu ghi nhầm'));
        await tester.enterText(
          find.byType(TextField).last,
          'Trả nhầm tài khoản',
        );
        await _tap(tester, find.text('Xác nhận hủy'));
        await _tap(tester, find.text('Đóng'));

        // Payment section refreshes back to Partial with Record Expense button restored.
        expect(find.text('Chi một phần'), findsOneWidget);
        expect(
          find.byKey(const ValueKey('receipt-record-expense-btn')),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'zero-total receipt skips payment API and user without CASHBOOK_VIEW hides section',
      (tester) async {
        final cashbookZero = FakeCashbookRepository();
        await _pump(
          tester,
          docs: FakeStockDocuments()
            ..value = stockDetailJson(
              id: 'rcv-zero-detail',
              status: 'CONFIRMED',
              items: [stockItemJson(quantity: 1, cost: 0)],
            ),
          cashbook: cashbookZero,
          auth: await cashbookUser(),
          location: '/app/inventory/stock-documents/rcv-zero-detail',
        );
        expect(cashbookZero.receiptPaymentCalls, isEmpty);
        expect(
          find.text('Phiếu nhập 0đ không thể tạo phiếu chi'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'detail without CASHBOOK_VIEW skips payment API and hides payment section',
      (tester) async {
        final cashbookNoPerm = FakeCashbookRepository();
        await _pump(
          tester,
          docs: FakeStockDocuments()
            ..value = stockDetailJson(
              id: 'rcv-noperm-detail',
              status: 'CONFIRMED',
              items: [stockItemJson(quantity: 1, cost: 1880000)],
            ),
          cashbook: cashbookNoPerm,
          auth: await _auth(permissions: stockPermissions),
          location: '/app/inventory/stock-documents/rcv-noperm-detail',
        );
        expect(cashbookNoPerm.receiptPaymentCalls, isEmpty);
        expect(
          find.byKey(const ValueKey('receipt-payments-section')),
          findsNothing,
        );
      },
    );

    testWidgets(
      'list badges and detail payment history fit 320px at 200% text without overflow',
      (tester) async {
        final exp = CashbookExpense(
          id: 'exp-small',
          expenseCode: 'EXP-DCA6AD4F2B094A9395FEE9FCD1079655',
          categoryCode: CashbookCategoryCodes.ingredientPurchase,
          categoryName: 'Chi mua nguyên liệu',
          amount: ReportMoney.fromMajor(1000000),
          currencyCode: 'VND',
          paymentMethod: CashbookPaymentMethod.transfer,
          expenseAt: DateTime.utc(2026, 12, 3, 3, 0),
          status: CashbookExpenseStatus.posted,
          createdAt: DateTime.utc(2026, 12, 3, 3, 1),
          updatedAt: DateTime.utc(2026, 12, 3, 3, 1),
          version: 0,
          stockDocumentId: 'rcv-small-pay',
          payeeName: 'Nhà cung cấp nguyên liệu dài cho kiểm thử giao diện',
        );
        final summary = makeSummary(
          id: 'rcv-small-pay',
          code: 'RCV-20261202-AB04C92F',
          total: 1880000,
          recorded: 1000000,
          count: 1,
        );
        final cashbook = FakeCashbookRepository()
          ..receiptSummariesById = {'rcv-small-pay': summary}
          ..receiptPaymentsById = {
            'rcv-small-pay': CashbookStockReceiptPayments(
              timezone: 'Asia/Ho_Chi_Minh',
              currencyCode: 'VND',
              receipt: summary,
              expenses: [exp],
            ),
          };
        final docs = FakeStockDocuments()
          ..value = stockDetailJson(
            id: 'rcv-small-pay',
            status: 'CONFIRMED',
            items: [stockItemJson(quantity: 1, cost: 1880000)],
          );

        await _pump(
          tester,
          docs: docs,
          cashbook: cashbook,
          auth: await cashbookUser(),
          location: '/app/inventory/stock-documents',
          width: 320,
          scale: 2,
        );
        expect(find.text('Chi một phần'), findsOneWidget);
        expect(tester.takeException(), isNull);

        await _pump(
          tester,
          docs: docs,
          cashbook: cashbook,
          auth: await cashbookUser(),
          location: '/app/inventory/stock-documents/rcv-small-pay',
          width: 320,
          scale: 2,
        );
        expect(find.text('Thanh toán (Sổ quỹ)'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}

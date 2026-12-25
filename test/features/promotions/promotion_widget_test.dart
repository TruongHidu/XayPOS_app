import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/app/theme/app_theme.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/l10n/app_l10n.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/auth/domain/entities/login_credentials.dart';
import 'package:pos_saas_app/features/menu/domain/entities/menu_price.dart';
import 'package:pos_saas_app/features/promotions/domain/entities/promotion_entities.dart';
import 'package:pos_saas_app/features/promotions/domain/entities/promotion_enums.dart';
import 'package:pos_saas_app/features/promotions/domain/entities/promotion_inputs.dart';
import 'package:pos_saas_app/features/promotions/domain/repositories/promotion_repository.dart';
import 'package:pos_saas_app/features/promotions/presentation/screens/promotion_management_screen.dart';
import 'package:pos_saas_app/features/reports/domain/entities/report_date.dart';

import '../../helpers/auth_fakes.dart';

class FakePromotionRepository implements PromotionRepository {
  final List<PromotionDetail> items = [
    PromotionDetail(
      id: 'p1',
      code: 'SALE15',
      name: 'Giảm 15% tối đa 50k',
      description: 'Áp dụng cho hóa đơn từ 150k',
      discountType: DiscountType.percentage,
      discountValue: MenuPrice.parse('15'),
      maxDiscountAmount: MenuPrice.parse('50000'),
      minOrderAmount: MenuPrice.parse('150000'),
      currencyCode: 'VND',
      startDate: const ReportDate(2026, 12, 23),
      endDate: const ReportDate(2026, 12, 31),
      usageLimit: 100,
      usedCount: 10,
      remainingUsage: 90,
      status: PromotionStatus.active,
      effectiveStatus: PromotionEffectiveStatus.running,
      createdBy: 'u1',
      updatedBy: 'u1',
      createdAt: DateTime.utc(2026, 12, 23, 7),
      updatedAt: DateTime.utc(2026, 12, 23, 7),
      version: 2,
    ),
    PromotionDetail(
      id: 'p2',
      code: 'OLD20',
      name: 'Khuyến mãi cũ',
      description: null,
      discountType: DiscountType.fixedAmount,
      discountValue: MenuPrice.parse('20000'),
      maxDiscountAmount: null,
      minOrderAmount: MenuPrice.zero,
      currencyCode: 'VND',
      startDate: const ReportDate(2026, 11, 1),
      endDate: const ReportDate(2026, 11, 30),
      usageLimit: null,
      usedCount: 5,
      remainingUsage: null,
      status: PromotionStatus.archived,
      effectiveStatus: PromotionEffectiveStatus.archived,
      createdBy: 'u1',
      updatedBy: 'u1',
      createdAt: DateTime.utc(2026, 11, 1, 7),
      updatedAt: DateTime.utc(2026, 11, 30, 7),
      version: 4,
    ),
  ];

  CreatePromotionInput? lastCreate;
  UpdatePromotionInput? lastUpdate;
  ChangePromotionStatusInput? lastStatusChange;

  @override
  Future<Result<PromotionPage>> list(PromotionQuery query) async {
    final filtered = items.where((item) {
      if (query.status != null && item.status != query.status) return false;
      if (query.discountType != null &&
          item.discountType != query.discountType) {
        return false;
      }
      if (query.q.trim().isNotEmpty) {
        final q = query.q.trim().toLowerCase();
        if (!item.code.toLowerCase().contains(q) &&
            !item.name.toLowerCase().contains(q)) {
          return false;
        }
      }
      return true;
    }).toList();
    return Success(
      PromotionPage(
        content: filtered,
        page: 0,
        size: query.size,
        totalElements: filtered.length,
        totalPages: 1,
      ),
    );
  }

  @override
  Future<Result<PromotionDetail>> detail(String promotionId) async {
    final found = items.where((p) => p.id == promotionId).firstOrNull;
    if (found == null) {
      return const Error(
        Failure(type: FailureType.notFound, message: 'Không tìm thấy'),
      );
    }
    return Success(found);
  }

  @override
  Future<Result<PromotionDetail>> create(CreatePromotionInput input) async {
    lastCreate = input;
    final created = PromotionDetail(
      id: 'p-${items.length + 1}',
      code: input.normalizedCode,
      name: input.normalizedName,
      description: input.normalizedDescription,
      discountType: input.discountType,
      discountValue: input.discountValue,
      maxDiscountAmount: input.discountType == DiscountType.fixedAmount
          ? null
          : input.maxDiscountAmount,
      minOrderAmount: input.minOrderAmount ?? MenuPrice.zero,
      currencyCode: 'VND',
      startDate: input.startDate,
      endDate: input.endDate,
      usageLimit: input.usageLimit,
      usedCount: 0,
      remainingUsage: input.usageLimit,
      status: PromotionStatus.active,
      effectiveStatus: PromotionEffectiveStatus.running,
      createdBy: 'u1',
      updatedBy: 'u1',
      createdAt: DateTime.utc(2026, 12, 23, 8),
      updatedAt: DateTime.utc(2026, 12, 23, 8),
      version: 0,
    );
    items.insert(0, created);
    return Success(created);
  }

  @override
  Future<Result<PromotionDetail>> update(
    String promotionId,
    UpdatePromotionInput input,
  ) async {
    lastUpdate = input;
    final index = items.indexWhere((p) => p.id == promotionId);
    final old = items[index];
    final updated = PromotionDetail(
      id: old.id,
      code: old.code,
      name: input.normalizedName,
      description: input.normalizedDescription,
      discountType: input.discountType,
      discountValue: input.discountValue,
      maxDiscountAmount: input.discountType == DiscountType.fixedAmount
          ? null
          : input.maxDiscountAmount,
      minOrderAmount: input.minOrderAmount ?? MenuPrice.zero,
      currencyCode: old.currencyCode,
      startDate: input.startDate,
      endDate: input.endDate,
      usageLimit: input.usageLimit,
      usedCount: old.usedCount,
      remainingUsage: input.usageLimit == null
          ? null
          : input.usageLimit! - old.usedCount,
      status: old.status,
      effectiveStatus: old.effectiveStatus,
      createdBy: old.createdBy,
      updatedBy: 'u1',
      createdAt: old.createdAt,
      updatedAt: DateTime.utc(2026, 12, 23, 9),
      version: old.version + 1,
    );
    items[index] = updated;
    return Success(updated);
  }

  @override
  Future<Result<PromotionDetail>> changeStatus(
    String promotionId,
    ChangePromotionStatusInput input,
  ) async {
    lastStatusChange = input;
    final index = items.indexWhere((p) => p.id == promotionId);
    final old = items[index];
    final effective = switch (input.status) {
      PromotionStatus.active => PromotionEffectiveStatus.running,
      PromotionStatus.paused => PromotionEffectiveStatus.paused,
      PromotionStatus.archived => PromotionEffectiveStatus.archived,
    };
    final updated = PromotionDetail(
      id: old.id,
      code: old.code,
      name: old.name,
      description: old.description,
      discountType: old.discountType,
      discountValue: old.discountValue,
      maxDiscountAmount: old.maxDiscountAmount,
      minOrderAmount: old.minOrderAmount,
      currencyCode: old.currencyCode,
      startDate: old.startDate,
      endDate: old.endDate,
      usageLimit: old.usageLimit,
      usedCount: old.usedCount,
      remainingUsage: old.remainingUsage,
      status: input.status,
      effectiveStatus: effective,
      createdBy: old.createdBy,
      updatedBy: 'u1',
      createdAt: old.createdAt,
      updatedAt: DateTime.utc(2026, 12, 23, 9),
      version: old.version + 1,
    );
    items[index] = updated;
    return Success(updated);
  }
}

Future<ProviderContainer> _pumpPromotions(
  WidgetTester tester, {
  required FakePromotionRepository repo,
  Set<String> permissions = const {'PROMOTION_VIEW', 'PROMOTION_MANAGE'},
  Set<String> features = const {'ORDER_MANAGEMENT'},
  double scale = 1,
}) async {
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
      promotionRepositoryProvider.overrideWithValue(repo),
    ],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('vi'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MediaQuery(
          data: MediaQueryData.fromView(
            tester.view,
          ).copyWith(textScaler: TextScaler.linear(scale)),
          child: const PromotionManagementScreen(),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return container;
}

void main() {
  testWidgets('view-only user sees cards and badges without create FAB', (
    tester,
  ) async {
    final repo = FakePromotionRepository();
    await _pumpPromotions(
      tester,
      repo: repo,
      permissions: const {'PROMOTION_VIEW'},
    );

    expect(find.text('SALE15'), findsOneWidget);
    expect(find.text('Đang chạy'), findsOneWidget);
    expect(find.text('OLD20'), findsOneWidget);
    expect(find.text('Đã lưu trữ'), findsOneWidget);
    expect(find.byKey(const ValueKey('promotion-create-fab')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'manager creates FIXED_AMOUNT promotion and maxDiscountAmount stays null',
    (tester) async {
      final repo = FakePromotionRepository();
      await _pumpPromotions(tester, repo: repo);

      await tester.tap(find.byKey(const ValueKey('promotion-create-fab')));
      await tester.pumpAndSettle();

      // Initially PERCENTAGE shows maxDiscountAmount field.
      expect(
        find.byKey(const ValueKey('promotion-field-max-discount')),
        findsOneWidget,
      );

      // Switch to FIXED_AMOUNT -> maxDiscountAmount hides.
      await tester.tap(find.text('Giảm thẳng tiền'));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('promotion-field-max-discount')),
        findsNothing,
      );

      await tester.enterText(
        find.byKey(const ValueKey('promotion-field-code')),
        'giam30k',
      );
      await tester.enterText(
        find.byKey(const ValueKey('promotion-field-name')),
        'Giảm ngay 30k',
      );
      await tester.enterText(
        find.byKey(const ValueKey('promotion-field-discount-value')),
        '30000',
      );

      await tester.ensureVisible(
        find.byKey(const ValueKey('promotion-submit-btn')),
      );
      await tester.tap(find.byKey(const ValueKey('promotion-submit-btn')));
      await tester.pumpAndSettle();

      expect(repo.lastCreate, isNotNull);
      expect(repo.lastCreate!.normalizedCode, 'GIAM30K');
      expect(repo.lastCreate!.discountType, DiscountType.fixedAmount);
      expect(repo.lastCreate!.maxDiscountAmount, isNull);
      expect(find.text('GIAM30K'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('manager can archive active promotion with confirmation', (
    tester,
  ) async {
    final repo = FakePromotionRepository();
    await _pumpPromotions(tester, repo: repo);

    await tester.tap(find.byKey(const ValueKey('promotion-menu-p1')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lưu trữ'));
    await tester.pumpAndSettle();

    expect(find.text('Lưu trữ khuyến mãi?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Lưu trữ'));
    await tester.pumpAndSettle();

    expect(repo.lastStatusChange?.status, PromotionStatus.archived);
    expect(repo.lastStatusChange?.expectedVersion, 2);
    expect(tester.takeException(), isNull);
  });

  testWidgets('renders cleanly at 320px width and 200% text scale', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final repo = FakePromotionRepository();
    await _pumpPromotions(tester, repo: repo, scale: 2);

    expect(find.text('SALE15'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

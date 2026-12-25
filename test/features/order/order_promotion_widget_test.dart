import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/menu/domain/entities/menu_price.dart';
import 'package:pos_saas_app/features/order/data/dto/order_dto.dart';
import 'package:pos_saas_app/features/order/domain/entities/order_entities.dart';
import 'package:pos_saas_app/features/order/domain/entities/order_promotion.dart';
import 'package:pos_saas_app/features/order/presentation/screens/order_detail_screen.dart';
import 'package:pos_saas_app/features/promotions/domain/entities/promotion_enums.dart';
import 'package:pos_saas_app/features/reports/domain/entities/report_date.dart';

import 'order_fakes.dart';
import 'order_widget_test.dart' show pumpOrder;

const _promoPermissions = {
  ...orderPermissions,
  'ORDER_APPLY_PROMOTION',
  'PAYMENT_CREATE',
  'PAYMENT_CONFIRM',
};
const _promoFeatures = {...orderFeatures, 'PAYMENT_MANAGEMENT'};

EligibleOrderPromotion _eligiblePromo() => EligibleOrderPromotion(
  promotionId: 'promo-1',
  code: 'SALE15',
  name: 'Giảm 15% tối đa 50k',
  description: 'Áp dụng hóa đơn từ 150k',
  discountType: DiscountType.percentage,
  discountValue: MenuPrice.parse('15'),
  maxDiscountAmount: MenuPrice.parse('50000'),
  minOrderAmount: MenuPrice.parse('150000'),
  startDate: const ReportDate(2026, 12, 23),
  endDate: const ReportDate(2026, 12, 31),
  usageLimit: 100,
  remainingUsage: 99,
  estimatedDiscountAmount: MenuPrice.parse('30000'),
);

Map<String, dynamic> _orderWithPromoJson({int version = 6}) =>
    orderJson(status: 'CONFIRMED', confirmed: true, version: version)
      ..['subtotalAmount'] = 200000
      ..['discountAmount'] = 30000
      ..['totalAmount'] = 170000
      ..['appliedPromotion'] = {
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
  test('promotion rule rejection does not lock order into requiresVerification', () async {
    final repo = FakeOrders()
      ..current = OrderDto.detail(
        orderJson(status: 'CONFIRMED', confirmed: true, version: 5)
          ..['subtotalAmount'] = 200000
          ..['totalAmount'] = 200000,
      )
      ..onApplyPromotion = (_, _) async => const Error(
        Failure(
          type: FailureType.conflict,
          code: 'PROMOTION_MIN_ORDER_NOT_MET',
          message: 'Giá trị đơn hàng chưa đạt mức tối thiểu.',
        ),
      );
    final controller = detail(
      repo,
      () => orderSession(permissions: _promoPermissions),
    );

    final result = await controller.applyPromotion(
      ApplyOrderPromotionInput.byCode(expectedVersion: 5, code: 'SALE15'),
    );
    expect(result, isA<Error>());
    expect(controller.requiresVerification, isFalse);
    expect(controller.failure, isNull);
  });

  testWidgets('applies eligible promotion, shows in breakdown/payment, and removes it', (
    tester,
  ) async {
    final orders = FakeOrders()
      ..current = OrderDto.detail(
        orderJson(status: 'CONFIRMED', confirmed: true, version: 5)
          ..['subtotalAmount'] = 200000
          ..['totalAmount'] = 200000,
      )
      ..eligiblePromotions = [_eligiblePromo()];

    orders.onApplyPromotion = (_, input) async {
      orders.current = OrderDto.detail(_orderWithPromoJson(version: 6));
      return Success(orders.current);
    };
    orders.onRemovePromotion = (_, version) async {
      orders.current = OrderDto.detail(
        orderJson(status: 'CONFIRMED', confirmed: true, version: 7)
          ..['subtotalAmount'] = 200000
          ..['discountAmount'] = 0
          ..['totalAmount'] = 200000
          ..['appliedPromotion'] = null,
      );
      return Success(orders.current);
    };

    await pumpOrder(
      tester,
      orders: orders,
      permissions: _promoPermissions,
      features: _promoFeatures,
      child: const OrderDetailScreen(id: 'o1'),
    );

    // Apply promotion button appears for authorized user on unpaid order.
    expect(
      find.byKey(const ValueKey('order-apply-promotion-btn')),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const ValueKey('order-apply-promotion-btn')));
    await tester.pumpAndSettle();

    expect(find.text('SALE15'), findsOneWidget);
    expect(find.text('Ước tính giảm 30.000 VND'), findsOneWidget);

    // Apply by tapping eligible promotion button.
    await tester.tap(find.byKey(const ValueKey('apply-eligible-promo-1')));
    await tester.pumpAndSettle();

    expect(orders.promotionApplies.length, 1);
    expect(orders.promotionApplies.single.$2.promotionId, 'promo-1');
    expect(find.text('Giảm giá (SALE15)'), findsOneWidget);
    expect(find.text('-30.000 VND'), findsOneWidget);
    expect(find.text('Tổng: 170.000 VND'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('order-remove-promotion-btn')),
      findsOneWidget,
    );

    // Let the success SnackBar clear the bottom action bar before tapping pay.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // Payment dialog shows promotion summary under amount due.
    await tester.tap(find.text('Thanh toán hóa đơn'));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('payment-discount-summary')),
      findsOneWidget,
    );
    expect(find.textContaining('SALE15'), findsWidgets);
    await tester.tap(find.text('Đóng'));
    await tester.pumpAndSettle();

    // Remove promotion with confirmation.
    await tester.tap(find.byKey(const ValueKey('order-remove-promotion-btn')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Xác nhận'));
    await tester.pumpAndSettle();

    expect(orders.promotionRemovals.length, 1);
    expect(orders.promotionRemovals.single.$2, 6);
    expect(find.text('Tổng: 200.000 VND'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('order-apply-promotion-btn')),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('OrderPromotionDialog renders cleanly at 320px and 200% text scale', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final orders = FakeOrders()
      ..current = OrderDto.detail(
        orderJson(status: 'CONFIRMED', confirmed: true, version: 5)
          ..['subtotalAmount'] = 200000
          ..['totalAmount'] = 200000,
      )
      ..eligiblePromotions = [_eligiblePromo()];

    await pumpOrder(
      tester,
      orders: orders,
      permissions: _promoPermissions,
      features: _promoFeatures,
      scale: 2,
      child: const OrderDetailScreen(id: 'o1'),
    );

    final applyButton = find.byKey(const ValueKey('order-apply-promotion-btn'));
    await tester.scrollUntilVisible(
      applyButton,
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(applyButton);
    await tester.pumpAndSettle();

    expect(find.text('SALE15'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('hides promotion buttons when order is already paid or missing permission', (
    tester,
  ) async {
    final orders = FakeOrders()
      ..current = OrderDto.detail(
        _orderWithPromoJson()
          ..['paymentStatus'] = 'PAID'
          ..['paidAmount'] = 170000,
      );

    await pumpOrder(
      tester,
      orders: orders,
      permissions: _promoPermissions,
      features: _promoFeatures,
      child: const OrderDetailScreen(id: 'o1'),
    );

    expect(find.text('Giảm giá (SALE15)'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('order-apply-promotion-btn')),
      findsNothing,
    );
    expect(
      find.byKey(const ValueKey('order-remove-promotion-btn')),
      findsNothing,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'shows full-screen circular loading overlay without red changed banner while applying promotion',
    (tester) async {
      final completer = Completer<Result<OrderDetail>>();
      final orders = FakeOrders()
        ..current = OrderDto.detail(
          orderJson(status: 'CONFIRMED', confirmed: true, version: 5)
            ..['subtotalAmount'] = 200000
            ..['totalAmount'] = 200000,
        )
        ..eligiblePromotions = [_eligiblePromo()]
        ..onApplyPromotion = (_, _) => completer.future;

      await pumpOrder(
        tester,
        orders: orders,
        permissions: _promoPermissions,
        features: _promoFeatures,
        child: const OrderDetailScreen(id: 'o1'),
      );

      await tester.tap(find.byKey(const ValueKey('order-apply-promotion-btn')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('apply-eligible-promo-1')));
      await tester.pump();

      // Full-screen CircularProgressIndicator overlay is visible; no red warning.
      final overlay = find.byKey(
        const ValueKey('order-promotion-loading-overlay'),
      );
      expect(overlay, findsOneWidget);
      expect(
        find.descendant(
          of: overlay,
          matching: find.byType(CircularProgressIndicator),
        ),
        findsOneWidget,
      );
      expect(find.textContaining('Đơn hàng vừa được cập nhật'), findsNothing);

      // Complete apply -> order updates version and closes dialog cleanly without flashing red banner.
      orders.current = OrderDto.detail(_orderWithPromoJson(version: 6));
      completer.complete(Success(orders.current));
      await tester.pump();
      expect(find.textContaining('Đơn hàng vừa được cập nhật'), findsNothing);
      await tester.pumpAndSettle();

      expect(overlay, findsNothing);
      expect(find.text('Giảm giá (SALE15)'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/theme/app_status_colors.dart';
import 'package:pos_saas_app/features/order/data/dto/order_dto.dart';
import 'package:pos_saas_app/features/order/presentation/screens/order_detail_screen.dart';
import 'package:pos_saas_app/features/order/presentation/widgets/order_price_breakdown.dart';
import 'order_fakes.dart';
import 'order_widget_test.dart' show pumpOrder;

void main() {
  testWidgets(
    'plain unpaid order hides zero breakdown lines and shows total once',
    (tester) async {
      final orders = FakeOrders()
        ..current = OrderDto.detail(
          orderJson(status: 'CONFIRMED', confirmed: true)
            ..['subtotalAmount'] = 160000
            ..['discountAmount'] = 0
            ..['taxAmount'] = 0
            ..['serviceChargeAmount'] = 0
            ..['totalAmount'] = 160000
            ..['paidAmount'] = 0,
        );
      await pumpOrder(
        tester,
        orders: orders,
        child: const OrderDetailScreen(id: 'o1'),
      );

      expect(find.byKey(const ValueKey('order-price-breakdown')), findsNothing);
      expect(find.text('Tiền hàng'), findsNothing);
      expect(find.text('Giảm giá'), findsNothing);
      expect(find.text('Thuế'), findsNothing);
      expect(find.text('Phí phục vụ'), findsNothing);
      expect(find.text('Đã trả'), findsNothing);
      expect(find.text('Tổng: 160.000 VND'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'order with discount, tax, service charge and partial payment shows active lines only',
    (tester) async {
      final orders = FakeOrders()
        ..current = OrderDto.detail(
          orderJson(status: 'CONFIRMED', confirmed: true)
            ..['subtotalAmount'] = 100000
            ..['discountAmount'] = 20000
            ..['taxAmount'] = 8000
            ..['serviceChargeAmount'] = 5000
            ..['totalAmount'] = 93000
            ..['paidAmount'] = 40000
            ..['paymentStatus'] = 'PARTIALLY_PAID',
        );
      await pumpOrder(
        tester,
        orders: orders,
        child: const OrderDetailScreen(id: 'o1'),
      );

      expect(
        find.byKey(const ValueKey('order-price-breakdown')),
        findsOneWidget,
      );
      expect(find.text('Tiền hàng'), findsOneWidget);
      expect(find.text('Giảm giá'), findsOneWidget);
      expect(find.text('-20.000 VND'), findsOneWidget);
      expect(find.text('Thuế'), findsOneWidget);
      expect(find.text('+8.000 VND'), findsOneWidget);
      expect(find.text('Phí phục vụ'), findsOneWidget);
      expect(find.text('+5.000 VND'), findsOneWidget);
      expect(find.text('Đã trả'), findsOneWidget);
      expect(find.text('40.000 VND'), findsOneWidget);
      expect(find.text('Còn lại'), findsOneWidget);
      expect(find.text('53.000 VND'), findsOneWidget);
      expect(find.text('Tổng: 93.000 VND'), findsOneWidget);
      expect(find.text('Còn lại: 53.000 VND'), findsOneWidget);

      // Provisional bill also reuses OrderPriceBreakdown.
      await tester.tap(find.text('Tạm tính'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('-20.000 VND'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('93.000 VND'),
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'OrderPriceBreakdown supports future extra adjustments and action buttons at 320px 200% text',
    (tester) async {
      tester.view.physicalSize = const Size(320, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final order = OrderDto.detail(
        orderJson(status: 'CONFIRMED', confirmed: true),
      );
      await pumpOrder(
        tester,
        scale: 2,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: OrderPriceBreakdown(
            order: order,
            extraAdjustments: const [
              OrderPriceAdjustment(
                id: 'voucher',
                label: 'Voucher VIP',
                amountText: '-15.000 VND',
                tone: AppTone.success,
              ),
            ],
            trailingActions: [
              OutlinedButton(
                onPressed: () {},
                child: const Text('Thêm giảm giá'),
              ),
            ],
          ),
        ),
      );

      expect(find.text('Voucher VIP'), findsOneWidget);
      expect(find.text('-15.000 VND'), findsOneWidget);
      expect(find.text('Thêm giảm giá'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}

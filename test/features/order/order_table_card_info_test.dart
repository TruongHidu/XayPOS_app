import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/core/ui/formatters/elapsed.dart';
import 'package:pos_saas_app/features/order/data/dto/order_dto.dart';
import 'package:pos_saas_app/features/order/domain/entities/order_entities.dart';
import 'package:pos_saas_app/features/order/presentation/screens/order_service_context_screen.dart';
import '../tables/table_fakes.dart';
import 'order_fakes.dart';
import 'order_widget_test.dart' show pumpOrder;

Finder _count(String filter, String value) => find.descendant(
  of: find.byKey(ValueKey('table-filter-$filter')),
  matching: find.text(value),
);

void main() {
  testWidgets('filters show how many tables each one holds', (tester) async {
    await pumpOrder(
      tester,
      tables: TableServer()..table = tableJson(occupied: true),
    );
    expect(find.byKey(const ValueKey('order-table-grid')), findsOneWidget);
    expect(_count('null', '1'), findsOneWidget);
    expect(_count('true', '1'), findsOneWidget);
    expect(_count('false', '0'), findsOneWidget);
    expect(find.byKey(const ValueKey('table-seated-info')), findsOneWidget);
    expect(find.textContaining('6 khách · '), findsOneWidget);

    await tester.tap(find.text('Sử dụng'));
    await tester.pumpAndSettle();
    expect(
      tester.getSemantics(find.byKey(const ValueKey('table-filter-true'))),
      containsSemantics(isSelected: true, isButton: true),
    );
    expect(tester.takeException(), isNull);
  });

  for (final (width, scale) in [
    (320.0, 2.0),
    (375.0, 1.0),
    (800.0, 1.0),
    (1200.0, 1.0),
  ]) {
    testWidgets(
      'numbered table cards and takeaway card fit $width px at ${scale}x without person icons',
      (tester) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final server = TableServer();
        final t9 = tableJson(id: 't9', code: 'B09', name: 'Bàn 9', occupied: true);
        (t9['currentSession'] as Map<String, dynamic>)
          ..['id'] = sessionId
          ..['guestCount'] = 2
          ..['openedAt'] = DateTime.now()
              .subtract(const Duration(hours: 2))
              .toUtc()
              .toIso8601String();
        final tVip = tableJson(
          id: 't-vip',
          code: 'VIP1',
          name: 'Phòng VIP Hoàng Gia',
          occupied: false,
        );
        server.respond = (r) async => r.path == '/api/v1/tables'
            ? Response(
                requestOptions: r,
                statusCode: 200,
                data: pageJson([t9, tVip]),
              )
            : server.response(r);

        final dineIn = OrderDto.detail(
          orderJson(status: 'CONFIRMED', confirmed: true)
            ..['serviceType'] = 'DINE_IN'
            ..['tableSessionId'] = sessionId
            ..['totalAmount'] = 150000,
        );
        final takeaway1 = OrderDto.detail(
          orderJson(status: 'OPEN', confirmed: false)
            ..['id'] = 'tk-1'
            ..['serviceType'] = 'TAKEAWAY',
        );
        final orders = FakeOrders()..current = dineIn;
        orders.onList = (q) async => Success(
          OrderPage(
            content: [
              if (q.serviceType == ServiceType.dineIn &&
                  q.status == OrderStatus.confirmed)
                dineIn.summary,
              if (q.serviceType == ServiceType.takeaway &&
                  q.status == OrderStatus.open)
                takeaway1.summary,
            ],
            page: q.page,
            size: q.size,
            totalElements: 1,
            totalPages: 1,
          ),
        );

        await pumpOrder(
          tester,
          tables: server,
          orders: orders,
          scale: scale,
          child: const OrderServiceContextScreen(),
        );
        // Takeaway card shows SL: 1 Đơn, waiting badge and + button.
        expect(find.text('Mang đi'), findsOneWidget);
        expect(find.text('SL:'), findsOneWidget);
        expect(find.text('Đơn'), findsOneWidget);
        expect(find.text('Đang chờ'), findsOneWidget);
        expect(find.byKey(const ValueKey('takeaway-create')), findsOneWidget);

        // Unified layout shows full table name + compact code for any naming style.
        final card9 = find.byKey(const ValueKey('order-table-t9'));
        expect(
          find.descendant(of: card9, matching: find.text('Bàn 9')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: card9, matching: find.text('B09')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: card9, matching: find.text('Tổng')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: card9, matching: find.text('150.000 VND')),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: card9,
            matching: find.textContaining('2 khách · '),
          ),
          findsOneWidget,
        );
        final cardVip = find.byKey(const ValueKey('order-table-t-vip'));
        expect(
          find.descendant(
            of: cardVip,
            matching: find.text('Phòng VIP Hoàng Gia'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(of: cardVip, matching: find.text('VIP1')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: cardVip, matching: find.text('Còn trống')),
          findsOneWidget,
        );

        // Person-silhouette seat icons are intentionally omitted.
        expect(find.byIcon(Icons.person), findsNothing);
        expect(find.byIcon(Icons.people), findsNothing);
        expect(find.byIcon(Icons.person_outline), findsNothing);
        expect(find.byIcon(Icons.group), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );
  }

  test('elapsed time reads the way staff say it', () {
    expect(formatElapsed(const Duration(seconds: 30)), 'Vừa vào');
    expect(formatElapsed(const Duration(minutes: 45)), '45 phút');
    expect(formatElapsed(const Duration(minutes: 65)), '1 giờ 5 phút');
    expect(formatElapsed(const Duration(hours: 2)), '2 giờ');
    expect(formatElapsed(const Duration(hours: 51)), '2 ngày 3 giờ');
  });
}

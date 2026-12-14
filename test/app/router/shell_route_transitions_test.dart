import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/router/app_router.dart';
import 'package:pos_saas_app/core/ui/shell/app_bottom_tabs.dart';
import 'package:pos_saas_app/features/order/presentation/screens/order_create_screen.dart';
import 'package:pos_saas_app/features/order/presentation/screens/order_detail_screen.dart';
import 'package:pos_saas_app/features/order/presentation/screens/order_list_screen.dart';
import 'package:pos_saas_app/features/order/presentation/screens/order_service_context_screen.dart';
import 'package:pos_saas_app/features/overview/presentation/screens/overview_screen.dart';

import '../../features/order/order_fakes.dart';
import '../../features/order/order_widget_test.dart' show pumpOrder;

void main() {
  Future<void> setPhoneViewport(WidgetTester tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets(
    'switching top-level bottom tabs happens immediately without sliding',
    (tester) async {
      await setPhoneViewport(tester);
      final container = await pumpOrder(
        tester,
        useRouter: true,
        permissions: {...orderPermissions, 'REPORT_DAILY_VIEW'},
        features: {...orderFeatures, 'DAILY_REVENUE'},
      );
      final router = container.read(appRouterProvider);
      router.go('/app/overview');
      await tester.pumpAndSettle();

      expect(find.byType(OverviewScreen), findsOneWidget);
      expect(find.byType(AppBottomTabs), findsOneWidget);
      expect(tester.getTopLeft(find.byType(AppBottomTabs)).dx, 0);

      await tester.tap(find.byKey(const ValueKey('bottom-tab-orders')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));

      expect(find.byType(OrderListScreen), findsOneWidget);
      expect(find.byType(OverviewScreen), findsNothing);
      expect(tester.getTopLeft(find.byType(OrderListScreen)).dx, 0);
      expect(find.byType(AppBottomTabs), findsOneWidget);
      expect(tester.getTopLeft(find.byType(AppBottomTabs)).dx, 0);

      await tester.tap(find.byKey(const ValueKey('bottom-tab-order-create')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));

      expect(find.byType(OrderServiceContextScreen), findsOneWidget);
      expect(find.byType(OrderListScreen), findsNothing);
      expect(tester.getTopLeft(find.byType(OrderServiceContextScreen)).dx, 0);
      expect(tester.getTopLeft(find.byType(AppBottomTabs)).dx, 0);

      await tester.pumpAndSettle();
    },
  );

  testWidgets('inner order detail route keeps the horizontal slide transition', (
    tester,
  ) async {
    await setPhoneViewport(tester);
    final container = await pumpOrder(
      tester,
      useRouter: true,
      permissions: {...orderPermissions, 'REPORT_DAILY_VIEW'},
      features: {...orderFeatures, 'DAILY_REVENUE'},
    );
    final router = container.read(appRouterProvider);
    router.go('/app/orders');
    await tester.pumpAndSettle();

    router.push('/app/orders/order-1');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));

    expect(find.byType(OrderDetailScreen), findsOneWidget);
    expect(find.byType(OrderListScreen), findsOneWidget);
    expect(tester.getTopLeft(find.byType(OrderDetailScreen)).dx, greaterThan(0));

    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byType(OrderDetailScreen)).dx, 0);
    expect(find.byType(OrderListScreen), findsNothing);
  });

  testWidgets(
    'order-create composing route keeps slide transition while context tab stays instant',
    (tester) async {
      await setPhoneViewport(tester);
      final container = await pumpOrder(
        tester,
        useRouter: true,
        permissions: {...orderPermissions, 'REPORT_DAILY_VIEW'},
        features: {...orderFeatures, 'DAILY_REVENUE'},
      );
      final router = container.read(appRouterProvider);
      router.go('/app/order-create');
      await tester.pumpAndSettle();

      expect(find.byType(OrderServiceContextScreen), findsOneWidget);

      router.push('/app/order-create?serviceType=TAKEAWAY');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));

      expect(find.byType(OrderCreateScreen), findsOneWidget);
      expect(find.byType(OrderServiceContextScreen), findsOneWidget);
      expect(
        tester.getTopLeft(find.byType(OrderCreateScreen)).dx,
        greaterThan(0),
      );

      await tester.pumpAndSettle();
      expect(tester.getTopLeft(find.byType(OrderCreateScreen)).dx, 0);
      expect(find.byType(OrderServiceContextScreen), findsNothing);
    },
  );
}

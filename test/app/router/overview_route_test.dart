import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/app.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/app/router/app_router.dart';
import 'package:pos_saas_app/core/realtime/realtime_config.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/auth/domain/entities/login_credentials.dart';
import 'package:pos_saas_app/features/auth/presentation/screens/login_screen.dart';
import 'package:pos_saas_app/features/overview/presentation/screens/overview_screen.dart';
import '../../features/inventory/inventory_alert_fakes.dart';
import '../../features/inventory/inventory_fakes.dart' show FakeBalances;
import '../../features/menu/menu_fakes.dart';
import '../../features/order/order_fakes.dart';
import '../../features/order/order_widget_test.dart' show pumpOrder;
import '../../features/qr_order/qr_fakes.dart';
import '../../features/reports/report_fakes.dart';
import '../../features/tables/table_fakes.dart';
import '../../helpers/auth_fakes.dart';
import '../../helpers/realtime_fakes.dart';

void main() {
  testWidgets('the real router opens Tổng quan', (tester) async {
    final container = await pumpOrder(
      tester,
      useRouter: true,
      permissions: {...orderPermissions, 'REPORT_DAILY_VIEW'},
      features: {...orderFeatures, 'DAILY_REVENUE'},
    );
    container.read(appRouterProvider).go('/app/overview');
    await tester.pumpAndSettle();
    expect(find.byType(OverviewScreen), findsOneWidget);
    expect(find.textContaining('no routes for location'), findsNothing);
  });

  testWidgets(
    'logging out and logging back in opens Tổng quan cleanly without Riverpod build errors',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final permissions = {
        ...orderPermissions,
        ...alertPermissions,
        'REPORT_DAILY_VIEW',
      };
      final features = {
        ...orderFeatures,
        ...alertFeatures,
        'DAILY_REVENUE',
      };
      final factory = FakeRealtimeFactory();
      final tables = TableServer();
      addTearDown(tables.close);
      final auth = makeController(
        authRepository: FakeAuthRepository()
          ..loginResult = Success(makeAuthSession(permissions: permissions))
          ..restoreResult = Success(makeAuthSession(permissions: permissions)),
        entitlementRepository: FakeEntitlementRepository()
          ..result = Success(makeEntitlement(features: features)),
      );
      const credentials = LoginCredentials(
        email: 'owner@example.com',
        password: 'password',
      );
      await auth.login(credentials);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authControllerProvider.overrideWith((_) => auth),
            realtimeConfigProvider.overrideWithValue(
              const RealtimeConfig(
                enabled: true,
                mode: RealtimeTransportMode.websocket,
              ),
            ),
            realtimePreferenceStorageProvider.overrideWithValue(
              MemoryRealtimePreferenceStorage(true),
            ),
            realtimeTransportFactoryProvider.overrideWithValue(factory.call),
            inventoryAlertRepositoryProvider.overrideWithValue(
              FakeInventoryAlerts(),
            ),
            inventoryBalanceRepositoryProvider.overrideWithValue(
              FakeBalances(),
            ),
            reportRepositoryProvider.overrideWithValue(FakeReportRepository()),
            orderRepositoryProvider.overrideWithValue(FakeOrders()),
            qrRequestRepositoryProvider.overrideWithValue(FakeQrRequests()),
            restaurantTableRepositoryProvider.overrideWithValue(tables.tables),
            tableAreaRepositoryProvider.overrideWithValue(tables.areas),
            tableSessionRepositoryProvider.overrideWithValue(tables.sessions),
            menuItemRepositoryProvider.overrideWithValue(FakeMenuItems()),
            menuGroupRepositoryProvider.overrideWithValue(FakeMenuGroups()),
          ],
          child: const App(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(OverviewScreen), findsOneWidget);
      expect(factory.transports, hasLength(1));
      factory.last.connected();
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      // Logout -> LoginScreen
      await auth.logout();
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.byType(OverviewScreen), findsNothing);
      expect(tester.takeException(), isNull);

      // Login again -> AppShell / OverviewScreen
      await auth.login(credentials);
      await tester.pumpAndSettle();
      expect(find.byType(OverviewScreen), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Unmount to clean up pending timers cleanly.
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
    },
  );
}

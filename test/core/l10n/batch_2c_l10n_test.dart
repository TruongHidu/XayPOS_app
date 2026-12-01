import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/app/theme/app_theme.dart';
import 'package:pos_saas_app/core/l10n/app_l10n.dart';
import 'package:pos_saas_app/core/platform/alert_sound.dart';
import 'package:pos_saas_app/core/platform/file_exporter.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/auth/domain/entities/login_credentials.dart';
import 'package:pos_saas_app/features/kitchen/presentation/providers/kitchen_providers.dart';
import 'package:pos_saas_app/features/kitchen/presentation/screens/kitchen_display_screen.dart';
import 'package:pos_saas_app/features/kitchen/presentation/widgets/kitchen_cards.dart';
import 'package:pos_saas_app/features/menu/data/dto/menu_dto.dart';
import 'package:pos_saas_app/features/order/data/dto/order_dto.dart';
import 'package:pos_saas_app/features/order/domain/entities/order_entities.dart';
import 'package:pos_saas_app/features/order/domain/entities/order_item_action.dart';
import 'package:pos_saas_app/features/order/domain/entities/order_payment.dart';
import 'package:pos_saas_app/features/order/presentation/controllers/takeaway_orders_controller.dart';
import 'package:pos_saas_app/features/order/presentation/screens/order_append_screen.dart';
import 'package:pos_saas_app/features/order/presentation/screens/order_create_screen.dart';
import 'package:pos_saas_app/features/order/presentation/widgets/order_labels.dart';
import 'package:pos_saas_app/features/order/presentation/widgets/takeaway_order_card.dart';
import 'package:pos_saas_app/features/tables/presentation/screens/tables_management_screen.dart';

import '../../features/kitchen/kitchen_fakes.dart';
import '../../features/menu/menu_fakes.dart';
import '../../features/order/order_fakes.dart';
import '../../features/qr_order/qr_fakes.dart';
import '../../features/tables/table_fakes.dart';
import '../../helpers/auth_fakes.dart';
import '../../helpers/qr_fakes.dart';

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

  test('Batch 2C enum and helper labels support vi and en', () {
    final vi = l10nFor(const Locale('vi'));
    final en = l10nFor(const Locale('en'));

    expect(serviceTypeLabel(vi, ServiceType.dineIn), 'Tại bàn');
    expect(serviceTypeLabel(en, ServiceType.dineIn), 'Dine-in');
    expect(serviceTypeLabel(en, ServiceType.takeaway), 'Takeaway');

    expect(orderStatusLabel(en, OrderStatus.confirmed), 'Confirmed');
    expect(orderItemStatusLabel(en, OrderItemStatus.cooking), 'Cooking');
    expect(orderPaymentStatusLabel(en, OrderPaymentStatus.paid), 'Paid');
    expect(orderPaymentMethodLabel(en, OrderPaymentMethod.cash), 'Cash');
    expect(
      orderItemActionLabel(en, OrderItemAction.startCooking),
      'Start cooking',
    );
    expect(takeawayStageLabel(en, TakeawayStage.handover), 'Handover / Pay');

    expect(KitchenStyle.label(OrderItemStatus.ready, en), 'Ready');
    expect(
      takeawayWaited(
        DateTime.utc(2026, 12, 1, 10, 0),
        DateTime.utc(2026, 12, 1, 10, 15),
        en,
      ),
      '15 min',
    );
  });

  testWidgets(
    'TablesManagementScreen renders English at 320px and 200% text scale',
    (tester) async {
      tester.view.physicalSize = const Size(320, 760);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      AppLocaleState.setCurrent(const Locale('en'));
      final server = TableServer();
      addTearDown(server.close);

      final auth = makeController(
        authRepository: FakeAuthRepository()
          ..loginResult = Success(makeAuthSession(permissions: tablePermissions)),
        entitlementRepository: FakeEntitlementRepository()
          ..result = Success(makeEntitlement(features: {'TABLE_MANAGEMENT'})),
      );
      await auth.login(
        const LoginCredentials(email: 'a@b.com', password: 'password'),
      );

      final container = ProviderContainer(
        overrides: [
          authControllerProvider.overrideWith((_) => auth),
          restaurantTableRepositoryProvider.overrideWithValue(server.tables),
          tableAreaRepositoryProvider.overrideWithValue(server.areas),
          tableSessionRepositoryProvider.overrideWithValue(server.sessions),
          fileExporterProvider.overrideWithValue(FakeFileExporter()),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: _enHost(const TablesManagementScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Tables'), findsOneWidget);
      expect(find.text('Areas'), findsOneWidget);
      expect(find.text('Search table code or name'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'KitchenDisplayScreen renders English at 320px and 200% text scale',
    (tester) async {
      tester.view.physicalSize = const Size(320, 760);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      AppLocaleState.setCurrent(const Locale('en'));
      final repo = FakeKitchen();

      final auth = makeController(
        authRepository: FakeAuthRepository()
          ..loginResult = Success(
            makeAuthSession(permissions: kitchenPermissions),
          ),
        entitlementRepository: FakeEntitlementRepository()
          ..result = Success(makeEntitlement(features: {'KITCHEN_DISPLAY'})),
      );
      await auth.login(
        const LoginCredentials(email: 'a@b.com', password: 'password'),
      );

      final container = ProviderContainer(
        overrides: [
          authControllerProvider.overrideWith((_) => auth),
          kitchenRepositoryProvider.overrideWithValue(repo),
          alertSoundProvider.overrideWithValue(const AlertSound()),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: _enHost(const KitchenDisplayScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('To cook'), findsOneWidget);
      expect(find.text('By item'), findsOneWidget);
      expect(find.text('By order'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'OrderCreateScreen renders English at 320px and 200% text scale',
    (tester) async {
      tester.view.physicalSize = const Size(320, 760);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      AppLocaleState.setCurrent(const Locale('en'));
      final server = TableServer();
      addTearDown(server.close);

      final auth = makeController(
        authRepository: FakeAuthRepository()
          ..loginResult = Success(makeAuthSession(permissions: orderPermissions)),
        entitlementRepository: FakeEntitlementRepository()
          ..result = Success(makeEntitlement(features: orderFeatures)),
      );
      await auth.login(
        const LoginCredentials(email: 'a@b.com', password: 'password'),
      );

      final container = ProviderContainer(
        overrides: [
          authControllerProvider.overrideWith((_) => auth),
          orderRepositoryProvider.overrideWithValue(FakeOrders()),
          qrRequestRepositoryProvider.overrideWithValue(FakeQrRequests()),
          restaurantTableRepositoryProvider.overrideWithValue(server.tables),
          tableAreaRepositoryProvider.overrideWithValue(server.areas),
          tableSessionRepositoryProvider.overrideWithValue(server.sessions),
          menuItemRepositoryProvider.overrideWithValue(
            FakeMenuItems()
              ..rows = [
                MenuItemDto.fromJson(itemJson()..['id'] = itemId).toEntity(),
              ],
          ),
          menuGroupRepositoryProvider.overrideWithValue(FakeMenuGroups()),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: _enHost(const OrderCreateScreen(takeaway: true)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Takeaway'), findsOneWidget);
      expect(find.text('Menu'), findsOneWidget);
      expect(find.text('Cart'), findsOneWidget);
      expect(find.text('Send order'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'OrderAppendScreen renders English at 320px and 200% text scale',
    (tester) async {
      tester.view.physicalSize = const Size(320, 760);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      AppLocaleState.setCurrent(const Locale('en'));
      final server = TableServer();
      addTearDown(server.close);

      final orders = FakeOrders()
        ..current = OrderDto.detail(
          orderJson(status: 'CONFIRMED', confirmed: true),
        );

      final auth = makeController(
        authRepository: FakeAuthRepository()
          ..loginResult = Success(makeAuthSession(permissions: orderPermissions)),
        entitlementRepository: FakeEntitlementRepository()
          ..result = Success(makeEntitlement(features: orderFeatures)),
      );
      await auth.login(
        const LoginCredentials(email: 'a@b.com', password: 'password'),
      );

      final container = ProviderContainer(
        overrides: [
          authControllerProvider.overrideWith((_) => auth),
          orderRepositoryProvider.overrideWithValue(orders),
          qrRequestRepositoryProvider.overrideWithValue(FakeQrRequests()),
          restaurantTableRepositoryProvider.overrideWithValue(server.tables),
          tableAreaRepositoryProvider.overrideWithValue(server.areas),
          tableSessionRepositoryProvider.overrideWithValue(server.sessions),
          menuItemRepositoryProvider.overrideWithValue(
            FakeMenuItems()
              ..rows = [
                MenuItemDto.fromJson(itemJson()..['id'] = itemId).toEntity(),
              ],
          ),
          menuGroupRepositoryProvider.overrideWithValue(FakeMenuGroups()),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: _enHost(const OrderAppendScreen(orderId: 'o1', tableName: 'Table 1')),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Add items'), findsOneWidget);
      expect(find.text('Menu'), findsOneWidget);
      expect(find.text('Add-items (0)'), findsWidgets);
      expect(find.text('Send added items'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/app/realtime_notice.dart';
import 'package:pos_saas_app/core/auth/access_policy.dart';
import 'package:pos_saas_app/core/realtime/realtime_envelope.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/core/ui/widgets/staff_realtime_notice_overlay.dart';
import 'package:pos_saas_app/features/auth/domain/entities/login_credentials.dart';
import 'package:pos_saas_app/features/auth/domain/entities/user_role.dart';
import 'package:pos_saas_app/features/menu/domain/entities/menu_item.dart';
import 'package:pos_saas_app/features/menu/domain/use_cases/menu_item_use_cases.dart';
import 'package:pos_saas_app/features/menu/presentation/controllers/menu_catalog_events.dart';
import 'package:pos_saas_app/features/menu/presentation/controllers/menu_item_controller.dart';
import 'package:pos_saas_app/features/order/data/dto/order_dto.dart';
import 'package:pos_saas_app/features/order/data/dto/order_realtime_payload.dart';
import 'package:pos_saas_app/features/order/domain/entities/order_change_kind.dart';
import 'package:pos_saas_app/features/order/domain/entities/order_entities.dart';
import 'package:pos_saas_app/features/order/domain/policies/order_access_policy.dart';
import 'package:pos_saas_app/features/order/presentation/controllers/order_realtime_coordinator.dart';
import 'package:pos_saas_app/features/order/presentation/widgets/order_mutation_forms.dart';
import 'package:pos_saas_app/features/staff/domain/entities/permission_catalog_item.dart';
import 'package:pos_saas_app/features/staff/presentation/widgets/staff_permission_labels.dart';
import 'package:pos_saas_app/l10n/generated/app_localizations.dart';
import 'package:pos_saas_app/l10n/generated/app_localizations_en.dart';
import 'package:pos_saas_app/l10n/generated/app_localizations_vi.dart';
import '../../helpers/auth_fakes.dart';
import '../menu/menu_fakes.dart';
import 'order_fakes.dart';

void main() {
  test(
    'OrderAccessPolicy.canCancelLine allows PENDING and COOKING on unpaid orders, blocks READY/SERVED/CANCELLED and PAID',
    () {
      OrderDetail makeOrder({
        required String lineStatus,
        String paymentStatus = 'UNPAID',
      }) {
        final j =
            orderJson(
                status: 'PREPARING',
                lineStatus: lineStatus,
                confirmed: true,
              )
              ..['paymentStatus'] = paymentStatus
              ..['paidAmount'] = paymentStatus == 'PAID' ? 100000 : 0;
        return OrderDto.detail(j);
      }

      final pending = makeOrder(lineStatus: 'PENDING');
      final cooking = makeOrder(lineStatus: 'COOKING');
      final ready = makeOrder(lineStatus: 'READY');
      final served = makeOrder(lineStatus: 'SERVED');
      final cancelled = makeOrder(lineStatus: 'CANCELLED');
      final paidCooking = makeOrder(
        lineStatus: 'COOKING',
        paymentStatus: 'PAID',
      );

      expect(
        OrderAccessPolicy.canCancelLine(pending, pending.items.first, true),
        true,
      );
      expect(
        OrderAccessPolicy.canCancelLine(cooking, cooking.items.first, true),
        true,
      );
      expect(
        OrderAccessPolicy.canCancelLine(cooking, cooking.items.first, false),
        false,
      );
      expect(
        OrderAccessPolicy.canCancelLine(ready, ready.items.first, true),
        false,
      );
      expect(
        OrderAccessPolicy.canCancelLine(served, served.items.first, true),
        false,
      );
      expect(
        OrderAccessPolicy.canCancelLine(cancelled, cancelled.items.first, true),
        false,
      );
      expect(
        OrderAccessPolicy.canCancelLine(
          paidCooking,
          paidCooking.items.first,
          true,
        ),
        false,
      );
    },
  );

  testWidgets(
    'OrderMutationForm displays cooking shrinkage warning when cancelling a COOKING line',
    (tester) async {
      final order = OrderDto.detail(
        orderJson(status: 'PREPARING', lineStatus: 'COOKING', confirmed: true),
      );
      final repo = FakeOrders()..current = order;
      final auth = makeController(
        authRepository: FakeAuthRepository()
          ..loginResult = Success(
            makeAuthSession(permissions: orderPermissions),
          ),
        entitlementRepository: FakeEntitlementRepository()
          ..result = Success(makeEntitlement(features: orderFeatures)),
      );
      await auth.login(
        const LoginCredentials(email: 'a@b.com', password: 'password'),
      );
      final container = ProviderContainer(
        overrides: [
          authControllerProvider.overrideWith((ref) => auth),
          orderRepositoryProvider.overrideWithValue(repo),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('vi'),
            home: Scaffold(
              body: OrderMutationForm(
                order: order,
                action: OrderFormAction.cancelLine,
                line: order.items.first,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.textContaining('nguyên liệu đã xuất sẽ được tính là hao hụt'),
        findsOneWidget,
      );
    },
  );

  test(
    'OrderRealtimePayload parses ITEM_REJECTED and OrderRealtimeCoordinator emits onItemsRejected',
    () async {
      const eventId = '11111111-1111-4111-8111-111111111111';
      const orderId = '22222222-2222-4222-8222-222222222222';
      const rejectedItemId = '33333333-3333-4333-8333-333333333333';
      final raw = jsonEncode({
        'eventId': eventId,
        'type': 'ORDER_CHANGED',
        'schemaVersion': 1,
        'resourceType': 'ORDER',
        'resourceId': orderId,
        'resourceVersion': 8,
        'occurredAt': '2026-10-20T08:00:00Z',
        'payload': {
          'orderStatus': 'PREPARING',
          'tableSessionId': null,
          'changes': ['ITEM_REJECTED', 'ITEM_CANCELLED'],
          'changedOrderItemIds': [rejectedItemId],
          'newKitchenItemIds': <String>[],
        },
      });
      final envelope = RealtimeEnvelope.parse(raw);
      expect(envelope, isNotNull);
      final payload = OrderRealtimePayload.parse(envelope!);
      expect(payload, isNotNull);
      expect(payload!.kinds, contains(OrderChangeKind.itemRejected));

      final rejected = <List<RejectedOrderItems>>[];
      final coordinator = OrderRealtimeCoordinator(
        invalidate: (_) {},
        debounce: const Duration(milliseconds: 10),
        onItemsRejected: rejected.add,
      );
      addTearDown(coordinator.dispose);
      coordinator.receive(raw);
      await Future<void>.delayed(const Duration(milliseconds: 30));

      expect(rejected, hasLength(1));
      expect(rejected.first, hasLength(1));
      expect(rejected.first.first.orderId, orderId);
      expect(rejected.first.first.itemIds, {rejectedItemId});
    },
  );

  testWidgets(
    'StaffRealtimeNoticeOverlay displays urgent alert with action button',
    (tester) async {
      var tapped = false;
      final container = ProviderContainer();
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: Locale('vi'),
            home: Scaffold(body: StaffRealtimeNoticeOverlay()),
          ),
        ),
      );
      container
          .read(staffRealtimeNoticeProvider)
          .show(
            'Bếp từ chối món Phở bò — #ORD-1 (Lý do: Hết nguyên liệu)',
            urgent: true,
            actionLabel: 'Xem đơn',
            onAction: () => tapped = true,
          );
      await tester.pump();
      expect(find.textContaining('Bếp từ chối món Phở bò'), findsOneWidget);
      await tester.tap(
        find.byKey(const ValueKey('staff-realtime-notice-action')),
      );
      await tester.pump();
      expect(tapped, true);
      expect(container.read(staffRealtimeNoticeProvider).message, isNull);
    },
  );

  test(
    'MenuItemController.setAvailability works with MENU_VIEW + MENU_AVAILABILITY_UPDATE without MENU_UPDATE',
    () async {
      final baseline = item(active: true);
      final updated = MenuItem(
        id: baseline.id,
        name: baseline.name,
        baseUnit: baseline.baseUnit,
        salePrice: baseline.salePrice,
        costConfigured: baseline.costConfigured,
        recipeEnabled: baseline.recipeEnabled,
        trackInventory: baseline.trackInventory,
        active: baseline.active,
        availabilityStatus: AvailabilityStatus.outOfStock,
        sellable: false,
        version: baseline.version + 1,
        sku: baseline.sku,
        description: baseline.description,
        imageUrl: baseline.imageUrl,
        group: baseline.group,
        createdAt: baseline.createdAt,
        updatedAt: baseline.updatedAt,
      );
      final repo = FakeMenuItems()
        ..rows = [baseline]
        ..current = updated;
      final session = makeAppSession(
        role: UserRole.kitchen,
        permissions: const {'MENU_VIEW', 'MENU_AVAILABILITY_UPDATE'},
        features: const {'MENU_MANAGEMENT'},
      );
      expect(AccessPolicy.canMenu(session, 'MENU_AVAILABILITY_UPDATE'), true);
      expect(AccessPolicy.canMenu(session, 'MENU_UPDATE'), false);

      final controller = MenuItemController(
        session: () => session,
        list: GetMenuItems(repo),
        detail: GetMenuItemDetail(repo),
        create: CreateMenuItem(repo),
        update: UpdateMenuItem(repo),
        status: SetMenuItemStatus(repo),
        availability: SetMenuItemAvailability(repo),
        group: SetMenuItemGroup(repo),
        delete: DeleteMenuItem(repo),
        uploadImage: UploadMenuImage(repo),
        events: MenuCatalogEvents(),
      );
      addTearDown(controller.dispose);
      final result = await controller.setAvailability(
        baseline,
        AvailabilityStatus.outOfStock,
      );
      expect(result, isA<Success<MenuItem>>());
      expect(
        (result as Success<MenuItem>).value.availabilityStatus,
        AvailabilityStatus.outOfStock,
      );
      expect(repo.writes, [('availability', baseline.version)]);
    },
  );

  test(
    'staff permission labels include KITCHEN_REJECT_ITEM and MENU_AVAILABILITY_UPDATE',
    () {
      const rejectPerm = PermissionCatalogItem(
        code: 'KITCHEN_REJECT_ITEM',
        name: 'KITCHEN_REJECT_ITEM',
        module: 'KITCHEN',
      );
      const availPerm = PermissionCatalogItem(
        code: 'MENU_AVAILABILITY_UPDATE',
        name: 'MENU_AVAILABILITY_UPDATE',
        module: 'MENU',
      );
      final vi = AppLocalizationsVi();
      final en = AppLocalizationsEn();
      expect(staffPermissionName(rejectPerm, vi), 'Từ chối / báo hết món');
      expect(
        staffPermissionName(rejectPerm, en),
        'Reject / mark item unavailable',
      );
      expect(
        staffPermissionName(availPerm, vi),
        'Cập nhật tình trạng còn/hết món',
      );
      expect(staffPermissionName(availPerm, en), 'Update item availability');
    },
  );
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/shell/app_shell.dart';
import '../../core/l10n/app_l10n.dart';
import '../../features/kitchen/presentation/providers/kitchen_providers.dart';
import '../../features/kitchen/presentation/screens/kitchen_display_screen.dart';
import '../../features/menu/presentation/screens/recipe_management_screen.dart';
import '../../features/order/presentation/screens/order_append_screen.dart';
import '../../features/order/presentation/screens/order_create_screen.dart';
import '../../features/order/presentation/screens/order_detail_screen.dart';
import '../../features/order/presentation/screens/order_list_screen.dart';
import '../../features/order/presentation/screens/order_service_context_screen.dart';
import '../../features/order/presentation/screens/payment_group_checkout_screen.dart';
import '../../features/order/presentation/screens/takeaway_orders_screen.dart';
import '../../features/order/domain/entities/order_entities.dart';
import '../../features/access/presentation/access_message_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/session_bootstrap_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/reports/presentation/screens/daily_revenue_screen.dart';
import '../../features/reports/presentation/screens/reports_screen.dart';
import '../../features/reports/presentation/widgets/report_filter_panel.dart';
import '../../features/reference_margin_reports/presentation/screens/reference_margin_reports_screen.dart';
import '../../features/cashbook/presentation/screens/cashbook_screen.dart';
import '../../features/cashbook/presentation/widgets/cashbook_filter_panel.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/inventory/presentation/screens/inventory_balances_screen.dart';
import '../../features/inventory/presentation/screens/inventory_warehouses_screen.dart';
import '../../features/inventory/presentation/screens/inventory_documents_screen.dart';
import '../../features/inventory/presentation/screens/inventory_transactions_screen.dart';
import '../../features/inventory/presentation/screens/inventory_low_stock_screen.dart';
import '../../features/inventory/presentation/screens/inventory_alerts_screen.dart';
import '../../features/inventory/presentation/screens/inventory_audits_screen.dart';
import '../../features/inventory/presentation/screens/stock_document_create_screen.dart';
import '../../features/inventory/presentation/screens/stock_document_detail_screen.dart';
import '../../features/inventory/presentation/screens/inventory_transaction_screen.dart';
import '../../features/inventory/presentation/screens/inventory_alert_detail_screen.dart';
import '../../features/inventory/presentation/screens/stock_audit_create_screen.dart';
import '../../features/inventory/presentation/screens/stock_audit_detail_screen.dart';
import '../../features/inventory/presentation/widgets/stock_audit_exit_guard.dart';
import '../providers.dart';
import 'app_routes.dart';
import 'route_guard.dart';

Page<void> _shellPage(GoRouterState state, Widget child) =>
    NoTransitionPage<void>(key: state.pageKey, child: child);

final appRouterProvider = Provider<GoRouter>((ref) {
  final authController = ref.read(authControllerProvider);
  final guard = RouteGuard(authController);
  final router = GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: authController,
    observers: [
      ref.read(kitchenRouteObserverProvider),
      ref.read(qrRequestsRouteObserverProvider),
      ref.read(referenceMarginRouteObserverProvider),
    ],
    redirect: (context, state) => guard.redirect(state),
    routes: [
      GoRoute(
        path: AppRoutes.kitchen,
        pageBuilder: (context, state) => _shellPage(
          state,
          const AppShell(
            initialSection: 'kitchen-display',
            child: KitchenDisplayScreen(),
          ),
        ),
      ),
      GoRoute(
        path: '/app/dish-status',
        redirect: (context, state) => AppRoutes.kitchen,
      ),
      GoRoute(
        path: AppRoutes.orders,
        pageBuilder: (context, state) => _shellPage(
          state,
          AppShell(
            initialSection: 'orders',
            child: OrderListScreen(
              sessionId: state.uri.queryParameters['tableSessionId'],
              initialServiceType: ServiceType.values
                  .where(
                    (t) => t.code == state.uri.queryParameters['serviceType'],
                  )
                  .firstOrNull,
            ),
          ),
        ),
        routes: [
          GoRoute(
            path: ':orderId',
            onExit: (context, state) =>
                ref.read(orderExitGuardProvider).allow(context),
            builder: (context, state) => AppShell.inner(
              title: context.l10n.routeOrderDetail,
              backFallback: AppRoutes.orders,
              child: OrderDetailScreen(
                id: state.pathParameters['orderId']!,
                showBackButton: false,
              ),
            ),
            routes: [
              // The same full-screen "Gọi thêm món" as in Gọi món.
              GoRoute(
                path: 'add-items',
                onExit: (context, state) =>
                    ref.read(orderExitGuardProvider).allow(context),
                builder: (context, state) {
                  final orderId = state.pathParameters['orderId']!;
                  return AppShell(
                    initialSection: 'orders',
                    showAppBar: false,
                    child: OrderAppendScreen(
                      orderId: orderId,
                      tableName: state.uri.queryParameters['tableName'],
                      backLocation:
                          '/app/orders/${Uri.encodeComponent(orderId)}',
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.paymentGroupNew,
        builder: (context, state) => AppShell.inner(
          title: context.l10n.routePaymentGroupNew,
          backFallback: AppRoutes.orders,
          child: const PaymentGroupCheckoutScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.takeaway,
        pageBuilder: (context, state) => _shellPage(
          state,
          const AppShell(
            initialSection: 'takeaway-orders',
            child: TakeawayOrdersScreen(),
          ),
        ),
        routes: [
          GoRoute(
            path: ':orderId',
            onExit: (context, state) =>
                ref.read(orderExitGuardProvider).allow(context),
            builder: (context, state) => AppShell.inner(
              title: context.l10n.routeOrderDetail,
              backFallback: AppRoutes.takeaway,
              child: OrderDetailScreen(
                id: state.pathParameters['orderId']!,
                showBackButton: false,
              ),
            ),
            routes: [
              // The same full-screen "Gọi thêm món" as in Gọi món.
              GoRoute(
                path: 'add-items',
                onExit: (context, state) =>
                    ref.read(orderExitGuardProvider).allow(context),
                builder: (context, state) {
                  final orderId = state.pathParameters['orderId']!;
                  return AppShell(
                    initialSection: 'takeaway-orders',
                    showAppBar: false,
                    child: OrderAppendScreen(
                      orderId: orderId,
                      tableName: state.uri.queryParameters['tableName'],
                      backLocation:
                          '/app/takeaway/${Uri.encodeComponent(orderId)}',
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.orderCreate,
        onExit: (context, state) =>
            ref.read(orderExitGuardProvider).allow(context),
        pageBuilder: (context, state) {
          final params = state.uri.queryParameters;
          final isComposing =
              params.containsKey('serviceType') ||
              params.containsKey('tableId') ||
              params.containsKey('tableSessionId');
          final child = AppShell(
            initialSection: 'order-create',
            showAppBar: !isComposing,
            child: isComposing
                ? OrderCreateScreen(
                    tableId: params['tableId'],
                    sessionId: params['tableSessionId'],
                    takeaway: params['serviceType'] == 'TAKEAWAY',
                  )
                : const OrderServiceContextScreen(),
          );
          return isComposing
              ? MaterialPage<void>(key: state.pageKey, child: child)
              : _shellPage(state, child);
        },
        routes: [
          GoRoute(
            path: 'bill/:orderId',
            onExit: (context, state) =>
                ref.read(orderExitGuardProvider).allow(context),
            builder: (context, state) {
              final orderId = state.pathParameters['orderId']!;
              final tableName = state.uri.queryParameters['tableName'];
              return AppShell(
                initialSection: 'order-create',
                showAppBar: false,
                child: OrderDetailScreen(
                  id: orderId,
                  tableName: tableName,
                  isOrderCreateFlow: true,
                ),
              );
            },
            routes: [
              GoRoute(
                path: 'add-items',
                onExit: (context, state) =>
                    ref.read(orderExitGuardProvider).allow(context),
                builder: (context, state) {
                  final orderId = state.pathParameters['orderId']!;
                  final tableName = state.uri.queryParameters['tableName'];
                  return AppShell(
                    initialSection: 'order-create',
                    showAppBar: false,
                    child: OrderAppendScreen(
                      orderId: orderId,
                      tableName: tableName,
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.tables,
        pageBuilder: (context, state) =>
            _shellPage(state, const AppShell(initialSection: 'tables')),
      ),
      GoRoute(
        path: AppRoutes.promotions,
        pageBuilder: (context, state) =>
            _shellPage(state, const AppShell(initialSection: 'promotions')),
      ),
      GoRoute(
        path: AppRoutes.menu,
        pageBuilder: (context, state) =>
            _shellPage(state, const AppShell(initialSection: 'menu')),
      ),
      GoRoute(
        path: AppRoutes.recipe,
        builder: (context, state) => AppShell.inner(
          title: context.l10n.routeRecipe,
          backFallback: AppRoutes.menu,
          child: RecipeManagementScreen(
            menuItemId: state.pathParameters['menuItemId']!,
            startSetup: state.uri.queryParameters['setup'] == '1',
          ),
        ),
      ),
      GoRoute(
        path: '/app/staff',
        pageBuilder: (context, state) =>
            _shellPage(state, const AppShell(initialSection: 'staff')),
      ),
      GoRoute(
        path: AppRoutes.overview,
        pageBuilder: (context, state) =>
            _shellPage(state, const AppShell(initialSection: 'overview')),
      ),
      GoRoute(
        path: AppRoutes.dailyRevenue,
        pageBuilder: (context, state) => _shellPage(
          state,
          const AppShell(
            initialSection: 'daily-revenue',
            child: DailyRevenueScreen(),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.reports,
        pageBuilder: (context, state) => _shellPage(
          state,
          const AppShell(
            initialSection: 'reports',
            actions: [ReportFilterAction()],
            child: ReportsScreen(),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.referenceMargin,
        pageBuilder: (context, state) => _shellPage(
          state,
          const AppShell(
            initialSection: 'reference-margin-reports',
            child: ReferenceMarginReportsScreen(),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.cashbook,
        pageBuilder: (context, state) => _shellPage(
          state,
          const AppShell(
            initialSection: 'cashbook',
            actions: [CashbookFilterAction()],
            child: CashbookScreen(),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.inventory,
        redirect: (context, state) {
          final target = switch (state.uri.queryParameters['tab']) {
            'warehouses' => AppRoutes.inventoryWarehouses,
            'documents' => AppRoutes.inventoryDocuments,
            'transactions' => AppRoutes.inventoryTransactions,
            'lowStock' || 'low-stock' => AppRoutes.inventoryLowStock,
            'alerts' => AppRoutes.inventoryAlerts,
            'audits' => AppRoutes.inventoryAudits,
            _ => AppRoutes.inventoryBalances,
          };
          final query = Map<String, String>.of(state.uri.queryParameters)
            ..remove('tab');
          return Uri(
            path: target,
            queryParameters: query.isEmpty ? null : query,
            fragment: state.uri.hasFragment ? state.uri.fragment : null,
          ).toString();
        },
      ),
      GoRoute(
        path: AppRoutes.inventoryBalances,
        pageBuilder: (context, state) => _shellPage(
          state,
          const AppShell(
            initialSection: 'inventory',
            child: InventoryBalancesScreen(),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.inventoryWarehouses,
        builder: (context, state) => AppShell.inner(
          title: context.l10n.routeWarehouses,
          backFallback: AppRoutes.inventoryBalances,
          child: const InventoryWarehousesScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.inventoryDocuments,
        pageBuilder: (context, state) => _shellPage(
          state,
          const AppShell(
            initialSection: 'inventory-documents',
            child: InventoryDocumentsScreen(),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.inventoryLowStock,
        pageBuilder: (context, state) => _shellPage(
          state,
          const AppShell(
            initialSection: 'inventory',
            child: InventoryLowStockScreen(),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.inventoryAlerts,
        pageBuilder: (context, state) => _shellPage(
          state,
          const AppShell(
            initialSection: 'inventory-alerts',
            child: InventoryAlertsScreen(),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.inventoryAudits,
        pageBuilder: (context, state) => _shellPage(
          state,
          const AppShell(
            initialSection: 'inventory-audits',
            child: InventoryAuditsScreen(),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.inventoryAlert,
        builder: (context, state) => AppShell.inner(
          title: context.l10n.routeAlertDetail,
          backFallback: AppRoutes.inventoryAlerts,
          child: InventoryAlertDetailScreen(
            id: state.pathParameters['alertId']!,
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.stockAuditCreate,
        onExit: (context, state) => confirmStockAuditExit(context, ref, null),
        builder: (context, state) => AppShell.inner(
          title: context.l10n.routeStockAuditCreate,
          backFallback: AppRoutes.inventoryAudits,
          child: const StockAuditCreateScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.stockAudit,
        onExit: (context, state) => confirmStockAuditExit(
          context,
          ref,
          state.pathParameters['auditId']!,
        ),
        builder: (context, state) => AppShell.inner(
          title: context.l10n.routeStockAuditDetail,
          backFallback: AppRoutes.inventoryAudits,
          child: StockAuditDetailScreen(id: state.pathParameters['auditId']!),
        ),
      ),
      GoRoute(
        path: AppRoutes.stockCreate,
        builder: (context, state) => AppShell.inner(
          title: context.l10n.routeStockDocumentCreate,
          backFallback: AppRoutes.inventoryDocuments,
          child: const StockDocumentCreateScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.stockDocument,
        builder: (context, state) => AppShell.inner(
          title: context.l10n.routeStockDocumentDetail,
          backFallback: AppRoutes.inventoryDocuments,
          child: StockDocumentDetailScreen(
            id: state.pathParameters['documentId']!,
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.inventoryTransactions,
        builder: (context, state) => state.uri.queryParameters.isEmpty
            ? AppShell.inner(
                title: context.l10n.routeInventoryTransactions,
                backFallback: AppRoutes.inventoryBalances,
                child: const InventoryTransactionsScreen(),
              )
            : AppShell.inner(
                title: context.l10n.routeInventoryTransactionHistory,
                backFallback: AppRoutes.inventoryTransactions,
                child: InventoryTransactionRoute(
                  query: state.uri.queryParameters,
                ),
              ),
      ),
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.sessionError,
        builder: (context, state) => const SessionBootstrapScreen(),
      ),

      GoRoute(
        path: AppRoutes.settings,
        pageBuilder: (context, state) => _shellPage(
          state,
          const AppShell(initialSection: 'settings', child: SettingsScreen()),
        ),
      ),
      // ── Unified application shell ─────────────────────────
      GoRoute(
        path: AppRoutes.appHome,
        pageBuilder: (context, state) => _shellPage(state, const AppShell()),
      ),

      // ── Access message screens ─────────────────────────────
      GoRoute(
        path: AppRoutes.subscriptionRequired,
        builder: (context, state) {
          final l10n = context.l10n;
          return AccessMessageScreen(
            title: l10n.accessSubRequiredTitle,
            ownerMessage: l10n.accessSubRequiredOwnerMessage,
            staffMessage: l10n.accessSubRequiredStaffMessage,
            offerSubscription: true,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.subscriptionUnavailable,
        builder: (context, state) {
          final l10n = context.l10n;
          return AccessMessageScreen(
            title: l10n.accessSubUnavailableTitle,
            ownerMessage: l10n.accessSubUnavailableMessage,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.featureUnavailable,
        builder: (context, state) {
          final l10n = context.l10n;
          return AccessMessageScreen(
            title: l10n.accessFeatureUnavailableTitle,
            ownerMessage: l10n.accessFeatureUnavailableMessage,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.noAccessibleFeature,
        builder: (context, state) {
          final l10n = context.l10n;
          return AccessMessageScreen(
            title: l10n.accessNoFeatureTitle,
            ownerMessage: l10n.accessNoFeatureMessage,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.cashierWebOnly,
        builder: (context, state) {
          final l10n = context.l10n;
          return AccessMessageScreen(
            title: l10n.accessCashierWebOnlyTitle,
            ownerMessage: l10n.accessCashierWebOnlyMessage,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.adminWebOnly,
        builder: (context, state) {
          final l10n = context.l10n;
          return AccessMessageScreen(
            title: l10n.accessAdminWebOnlyTitle,
            ownerMessage: l10n.accessAdminWebOnlyMessage,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.unsupportedRole,
        builder: (context, state) {
          final l10n = context.l10n;
          return AccessMessageScreen(
            title: l10n.accessUnsupportedRoleTitle,
            ownerMessage: l10n.accessUnsupportedRoleMessage,
          );
        },
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

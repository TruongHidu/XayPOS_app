import 'package:flutter/material.dart';

import '../../l10n/app_l10n.dart';
import 'sidebar_category.dart';
import 'sidebar_menu_item.dart';

/// Single source of truth for every sidebar menu item in the app.
///
/// Items are organised into functional categories rather than by role.
/// At runtime the sidebar filters this list based on the user's
/// effective permissions and subscription features, so each user
/// sees exactly the items they are allowed to access.
abstract final class AppSidebarRegistry {
  static const List<SidebarCategory> categories = [
    // ── Bán hàng & Vận hành ──────────────────────────────────
    SidebarCategory(
      title: 'BÁN HÀNG & VẬN HÀNH',
      items: [
        SidebarMenuItem(
          id: 'overview',
          label: 'Tổng quan',
          icon: Icons.dashboard_outlined,
          routePath: '/app/overview',
          requiredPermissions: ['REPORT_DAILY_VIEW'],
          requiredFeatures: ['DAILY_REVENUE'],
        ),
        SidebarMenuItem(
          id: 'orders',
          label: 'Đơn hàng',
          icon: Icons.receipt_long_outlined,
          routePath: '/app/orders',
          requiredPermissions: ['ORDER_VIEW'],
          requiredFeatures: ['ORDER_MANAGEMENT'],
        ),
        SidebarMenuItem(
          id: 'order-create',
          label: 'Gọi món',
          icon: Icons.add_shopping_cart_outlined,
          routePath: '/app/order-create',
          requiredAnyPermissions: ['ORDER_VIEW', 'ORDER_CREATE'],
          requiredFeatures: ['ORDER_MANAGEMENT'],
        ),
        SidebarMenuItem(
          id: 'takeaway-orders',
          label: 'Đơn mang đi',
          shortLabel: 'Mang đi',
          icon: Icons.shopping_bag_outlined,
          routePath: '/app/takeaway',
          requiredPermissions: ['ORDER_VIEW'],
          requiredFeatures: ['ORDER_MANAGEMENT'],
        ),
      ],
    ),

    // ── Bếp ──────────────────────────────────────────────────
    SidebarCategory(
      title: 'BẾP',
      items: [
        // Dish status updates happen on this screen; the old
        // /app/dish-status link redirects here.
        SidebarMenuItem(
          id: 'kitchen-display',
          label: 'Màn hình bếp',
          shortLabel: 'Bếp',
          icon: Icons.monitor_outlined,
          routePath: '/app/kitchen',
          requiredPermissions: ['KITCHEN_VIEW'],
          requiredFeatures: ['KITCHEN_DISPLAY'],
        ),
      ],
    ),

    // ── Quản lý ──────────────────────────────────────────────
    SidebarCategory(
      title: 'QUẢN LÝ',
      items: [
        SidebarMenuItem(
          id: 'staff',
          label: 'Nhân viên',
          icon: Icons.people_outlined,
          routePath: '/app/staff',
          requiredPermissions: ['STAFF_VIEW'],
          requiredFeatures: ['STAFF_MANAGEMENT'],
        ),
        SidebarMenuItem(
          id: 'menu',
          label: 'Thực đơn',
          icon: Icons.restaurant_menu_outlined,
          routePath: '/app/menu',
          requiredPermissions: ['MENU_VIEW'],
          requiredFeatures: ['MENU_MANAGEMENT'],
        ),
        SidebarMenuItem(
          id: 'tables',
          label: 'Sơ đồ bàn',
          shortLabel: 'Bàn',
          icon: Icons.table_restaurant_outlined,
          routePath: '/app/tables',
          requiredPermissions: ['TABLE_VIEW'],
          requiredFeatures: ['TABLE_MANAGEMENT'],
        ),
        SidebarMenuItem(
          id: 'promotions',
          label: 'Khuyến mãi',
          icon: Icons.local_offer_outlined,
          routePath: '/app/promotions',
          requiredPermissions: ['PROMOTION_VIEW'],
          requiredFeatures: ['ORDER_MANAGEMENT'],
        ),
      ],
    ),

    // ── Báo cáo ─────────────────────────────────────────────
    SidebarCategory(
      title: 'BÁO CÁO',
      items: [
        SidebarMenuItem(
          id: 'daily-revenue',
          label: 'Doanh thu ngày',
          icon: Icons.bar_chart_outlined,
          routePath: '/app/daily-revenue',
          requiredPermissions: ['REPORT_DAILY_VIEW'],
          requiredFeatures: ['DAILY_REVENUE'],
        ),
        SidebarMenuItem(
          id: 'reports',
          label: 'Báo cáo',
          icon: Icons.assessment_outlined,
          routePath: '/app/reports',
          requiredPermissions: ['REPORT_DETAIL_VIEW'],
          requiredFeatures: ['DETAIL_REPORT'],
        ),
        SidebarMenuItem(
          id: 'reference-margin-reports',
          label: 'Giá vốn & lãi tham chiếu',
          icon: Icons.account_balance_wallet_outlined,
          routePath: '/app/reference-margin',
          requiredPermissions: ['ORDER_VIEW', 'REPORT_DETAIL_VIEW'],
          requiredFeatures: ['ORDER_MANAGEMENT', 'DETAIL_REPORT'],
        ),
        SidebarMenuItem(
          id: 'cashbook',
          label: 'Sổ thu chi',
          icon: Icons.receipt_long_outlined,
          routePath: '/app/cashbook',
          requiredPermissions: ['CASHBOOK_VIEW'],
          requiredFeatures: ['DETAIL_REPORT'],
        ),
      ],
    ),
    SidebarCategory(
      title: 'KHO',
      icon: Icons.warehouse_outlined,
      // Warehouses, stock history and the low-stock filter live in Tồn kho.
      items: [
        SidebarMenuItem(
          id: 'inventory',
          label: 'Tồn kho',
          icon: Icons.inventory_2_outlined,
          routePath: '/app/inventory/balances',
          requiredPermissions: ['INVENTORY_VIEW'],
          requiredFeatures: ['INVENTORY_MANAGEMENT'],
        ),
        SidebarMenuItem(
          id: 'inventory-documents',
          label: 'Chứng từ kho',
          icon: Icons.receipt_long_outlined,
          routePath: '/app/inventory/stock-documents',
          requiredPermissions: ['INVENTORY_VIEW'],
          requiredFeatures: ['INVENTORY_MANAGEMENT'],
        ),
        SidebarMenuItem(
          id: 'inventory-alerts',
          label: 'Cảnh báo tồn kho',
          icon: Icons.notifications_none_outlined,
          routePath: '/app/inventory/alerts',
          requiredPermissions: ['INVENTORY_VIEW'],
          requiredFeatures: ['INVENTORY_MANAGEMENT', 'LOW_STOCK_ALERT'],
        ),
        SidebarMenuItem(
          id: 'inventory-audits',
          label: 'Kiểm kê',
          icon: Icons.fact_check_outlined,
          routePath: '/app/inventory/audits',
          requiredPermissions: ['INVENTORY_VIEW'],
          requiredFeatures: ['INVENTORY_MANAGEMENT', 'STOCK_AUDIT'],
        ),
      ],
    ),

    // ── Tài khoản ────────────────────────────────────────────
    SidebarCategory(
      title: 'TÀI KHOẢN',
      items: [
        // Every signed-in account; each section inside checks its own access.
        SidebarMenuItem(
          id: 'settings',
          label: 'Cài đặt',
          icon: Icons.settings_outlined,
          routePath: '/app/settings',
        ),
      ],
    ),
  ];

  static String categoryTitle(
    AppLocalizations l10n,
    SidebarCategory category,
  ) => switch (category.title) {
    'BÁN HÀNG & VẬN HÀNH' => l10n.navCategorySalesOps,
    'BẾP' => l10n.navCategoryKitchen,
    'QUẢN LÝ' => l10n.navCategoryManagement,
    'BÁO CÁO' => l10n.navCategoryReports,
    'KHO' => l10n.navCategoryInventory,
    'TÀI KHOẢN' => l10n.navCategoryAccount,
    _ => category.title,
  };

  static final Map<String, SidebarMenuItem> _registeredById = {
    for (final category in categories)
      for (final item in category.items) item.id: item,
  };

  static String itemLabel(AppLocalizations l10n, SidebarMenuItem item) {
    final registered = _registeredById[item.id];
    if (registered == null || registered.label != item.label) {
      return item.label;
    }
    return switch (item.id) {
      'overview' => l10n.navOverview,
      'orders' => l10n.navOrders,
      'order-create' => l10n.navOrderCreate,
      'takeaway-orders' => l10n.navTakeawayOrders,
      'kitchen-display' => l10n.navKitchenDisplay,
      'staff' => l10n.navStaff,
      'menu' => l10n.navMenu,
      'tables' => l10n.navTables,
      'promotions' => l10n.navPromotions,
      'daily-revenue' => l10n.navDailyRevenue,
      'reports' => l10n.navReports,
      'reference-margin-reports' => l10n.navReferenceMargin,
      'cashbook' => l10n.navCashbook,
      'inventory' => l10n.navInventory,
      'inventory-documents' => l10n.navInventoryDocuments,
      'inventory-alerts' => l10n.navInventoryAlerts,
      'inventory-audits' => l10n.navInventoryAudits,
      'settings' => l10n.navSettings,
      _ => item.label,
    };
  }

  static String itemCompactLabel(AppLocalizations l10n, SidebarMenuItem item) {
    final registered = _registeredById[item.id];
    if (registered == null ||
        registered.label != item.label ||
        registered.shortLabel != item.shortLabel) {
      return item.compactLabel;
    }
    return switch (item.id) {
      'takeaway-orders' => l10n.navTakeawayShort,
      'kitchen-display' => l10n.navKitchenShort,
      'tables' => l10n.navTablesShort,
      _ => itemLabel(l10n, item),
    };
  }
}

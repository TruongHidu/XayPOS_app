import 'package:flutter/material.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../domain/entities/permission_catalog_item.dart';

/// Plain Vietnamese wording for owners; unknown codes keep the server's name.
const _permissionNamesVi = {
  'DASHBOARD_VIEW': 'Xem trang tổng quan',
  'MENU_VIEW': 'Xem thực đơn',
  'MENU_CREATE': 'Thêm món và nhóm món',
  'MENU_UPDATE': 'Sửa món và nhóm món',
  'MENU_AVAILABILITY_UPDATE': 'Cập nhật tình trạng còn/hết món',
  'MENU_DELETE': 'Xóa món và nhóm món',
  'INGREDIENT_VIEW': 'Xem nguyên liệu',
  'INGREDIENT_CREATE': 'Thêm nguyên liệu',
  'INGREDIENT_UPDATE': 'Sửa nguyên liệu',
  'INGREDIENT_DELETE': 'Xóa nguyên liệu',
  'RECIPE_VIEW': 'Xem công thức',
  'RECIPE_CREATE': 'Thêm công thức',
  'RECIPE_UPDATE': 'Sửa công thức',
  'RECIPE_DELETE': 'Xóa công thức',
  'ORDER_VIEW': 'Xem đơn hàng',
  'ORDER_CREATE': 'Tạo đơn và gọi món',
  'ORDER_UPDATE': 'Sửa đơn hàng',
  'ORDER_CANCEL': 'Hủy đơn hàng',
  'ORDER_COMPLETE': 'Hoàn tất đơn hàng',
  'ORDER_APPLY_PROMOTION': 'Áp dụng và gỡ khuyến mãi trên đơn',
  'PROMOTION_VIEW': 'Xem khuyến mãi',
  'PROMOTION_MANAGE': 'Tạo và quản lý khuyến mãi',
  'PAYMENT_VIEW': 'Xem thanh toán',
  'PAYMENT_CREATE': 'Thu tiền',
  'PAYMENT_CONFIRM': 'Xác nhận thanh toán',
  'TABLE_VIEW': 'Xem bàn và khu vực',
  'TABLE_CREATE': 'Thêm bàn và khu vực',
  'TABLE_UPDATE': 'Sửa bàn và khu vực',
  'TABLE_OPEN': 'Mở bàn',
  'TABLE_CLOSE': 'Đóng bàn',
  'TABLE_TRANSFER': 'Chuyển bàn',
  'TABLE_MERGE': 'Ghép / tách bàn',
  'KITCHEN_VIEW': 'Xem màn hình bếp',
  'KITCHEN_START_COOKING': 'Bắt đầu chế biến món',
  'KITCHEN_MARK_READY': 'Báo món đã xong',
  'KITCHEN_REJECT_ITEM': 'Từ chối / báo hết món',
  'QR_MENU_VIEW': 'Xem thực đơn QR',
  'INVENTORY_VIEW': 'Xem tồn kho',
  'INVENTORY_RECEIVE': 'Nhập kho',
  'INVENTORY_ISSUE': 'Xuất kho',
  'INVENTORY_ADJUST': 'Điều chỉnh tồn kho',
  'INVENTORY_THRESHOLD_UPDATE': 'Đặt ngưỡng tồn thấp',
  'INVENTORY_ALERT_ACKNOWLEDGE': 'Xác nhận cảnh báo tồn thấp',
  'STOCK_AUDIT_MANAGE': 'Tạo và đếm phiếu kiểm kê',
  'STOCK_AUDIT_CONFIRM': 'Chốt phiếu kiểm kê',
  'WAREHOUSE_CREATE': 'Thêm kho',
  'WAREHOUSE_UPDATE': 'Sửa kho',
  'WAREHOUSE_DELETE': 'Xóa kho',
  'CASHBOOK_VIEW': 'Xem sổ quỹ',
  'CASHBOOK_CREATE': 'Ghi nhận phiếu chi',
  'CASHBOOK_VOID': 'Hủy phiếu chi',
  'REPORT_DAILY_VIEW': 'Xem báo cáo theo ngày',
  'REPORT_DETAIL_VIEW': 'Xem báo cáo chi tiết',
  'STAFF_VIEW': 'Xem nhân viên',
  'STAFF_CREATE': 'Thêm nhân viên',
  'STAFF_UPDATE': 'Sửa thông tin nhân viên',
  'STAFF_DISABLE': 'Khóa và mở khóa nhân viên',
  'STAFF_DELETE': 'Xóa vĩnh viễn nhân viên',
  'STAFF_PERMISSION_MANAGE': 'Phân quyền nhân viên',
  'RESTAURANT_SETTINGS_VIEW': 'Xem cài đặt nhà hàng',
};

const _permissionNamesEn = {
  'DASHBOARD_VIEW': 'View overview',
  'MENU_VIEW': 'View menu',
  'MENU_CREATE': 'Add items and categories',
  'MENU_UPDATE': 'Edit items and categories',
  'MENU_AVAILABILITY_UPDATE': 'Update item availability',
  'MENU_DELETE': 'Delete items and categories',
  'INGREDIENT_VIEW': 'View ingredients',
  'INGREDIENT_CREATE': 'Add ingredients',
  'INGREDIENT_UPDATE': 'Edit ingredients',
  'INGREDIENT_DELETE': 'Delete ingredients',
  'RECIPE_VIEW': 'View recipes',
  'RECIPE_CREATE': 'Add recipes',
  'RECIPE_UPDATE': 'Edit recipes',
  'RECIPE_DELETE': 'Delete recipes',
  'ORDER_VIEW': 'View orders',
  'ORDER_CREATE': 'Create and take orders',
  'ORDER_UPDATE': 'Edit orders',
  'ORDER_CANCEL': 'Cancel orders',
  'ORDER_COMPLETE': 'Complete orders',
  'ORDER_APPLY_PROMOTION': 'Apply and remove order promotions',
  'PROMOTION_VIEW': 'View promotions',
  'PROMOTION_MANAGE': 'Create and manage promotions',
  'PAYMENT_VIEW': 'View payments',
  'PAYMENT_CREATE': 'Collect payments',
  'PAYMENT_CONFIRM': 'Confirm payments',
  'TABLE_VIEW': 'View tables and areas',
  'TABLE_CREATE': 'Add tables and areas',
  'TABLE_UPDATE': 'Edit tables and areas',
  'TABLE_OPEN': 'Open tables',
  'TABLE_CLOSE': 'Close tables',
  'TABLE_TRANSFER': 'Transfer tables',
  'TABLE_MERGE': 'Merge and split tables',
  'KITCHEN_VIEW': 'View kitchen display',
  'KITCHEN_START_COOKING': 'Start cooking items',
  'KITCHEN_MARK_READY': 'Mark items ready',
  'KITCHEN_REJECT_ITEM': 'Reject / mark item unavailable',
  'QR_MENU_VIEW': 'View QR menu',
  'INVENTORY_VIEW': 'View inventory',
  'INVENTORY_RECEIVE': 'Receive stock',
  'INVENTORY_ISSUE': 'Issue stock',
  'INVENTORY_ADJUST': 'Adjust inventory',
  'INVENTORY_THRESHOLD_UPDATE': 'Set low-stock thresholds',
  'INVENTORY_ALERT_ACKNOWLEDGE': 'Acknowledge low-stock alerts',
  'STOCK_AUDIT_MANAGE': 'Create and count stock audits',
  'STOCK_AUDIT_CONFIRM': 'Finalize stock audits',
  'WAREHOUSE_CREATE': 'Add warehouses',
  'WAREHOUSE_UPDATE': 'Edit warehouses',
  'WAREHOUSE_DELETE': 'Delete warehouses',
  'CASHBOOK_VIEW': 'View cashbook',
  'CASHBOOK_CREATE': 'Record expense vouchers',
  'CASHBOOK_VOID': 'Void expense vouchers',
  'REPORT_DAILY_VIEW': 'View daily reports',
  'REPORT_DETAIL_VIEW': 'View detailed reports',
  'STAFF_VIEW': 'View staff',
  'STAFF_CREATE': 'Add staff',
  'STAFF_UPDATE': 'Edit staff details',
  'STAFF_DISABLE': 'Disable and enable staff',
  'STAFF_DELETE': 'Permanently delete staff',
  'STAFF_PERMISSION_MANAGE': 'Manage staff permissions',
  'RESTAURANT_SETTINGS_VIEW': 'View restaurant settings',
};

/// Display group per catalog module, in the order owners think about the shop.
const _groupsVi = <String, (String, IconData)>{
  'DASHBOARD': ('Tổng quan', Icons.dashboard_outlined),
  'ORDER': ('Đơn hàng', Icons.receipt_long_outlined),
  'PROMOTION': ('Khuyến mãi', Icons.local_offer_outlined),
  'PAYMENT': ('Thanh toán', Icons.payments_outlined),
  'TABLE': ('Bàn', Icons.table_restaurant_outlined),
  'KITCHEN': ('Bếp', Icons.soup_kitchen_outlined),
  'QR': ('Gọi món QR', Icons.qr_code_2),
  'MENU': ('Thực đơn', Icons.restaurant_menu),
  'INGREDIENT': ('Nguyên liệu', Icons.kitchen_outlined),
  'RECIPE': ('Công thức', Icons.menu_book_outlined),
  'INVENTORY': ('Kho', Icons.inventory_2_outlined),
  'STOCK': ('Kho', Icons.inventory_2_outlined),
  'WAREHOUSE': ('Kho', Icons.inventory_2_outlined),
  'CASHBOOK': ('Sổ quỹ', Icons.account_balance_wallet_outlined),
  'REPORT': ('Báo cáo', Icons.bar_chart),
  'STAFF': ('Nhân viên', Icons.badge_outlined),
  'RESTAURANT': ('Nhà hàng', Icons.storefront_outlined),
};

const _groupsEn = <String, (String, IconData)>{
  'DASHBOARD': ('Overview', Icons.dashboard_outlined),
  'ORDER': ('Orders', Icons.receipt_long_outlined),
  'PROMOTION': ('Promotions', Icons.local_offer_outlined),
  'PAYMENT': ('Payments', Icons.payments_outlined),
  'TABLE': ('Tables', Icons.table_restaurant_outlined),
  'KITCHEN': ('Kitchen', Icons.soup_kitchen_outlined),
  'QR': ('QR Ordering', Icons.qr_code_2),
  'MENU': ('Menu', Icons.restaurant_menu),
  'INGREDIENT': ('Ingredients', Icons.kitchen_outlined),
  'RECIPE': ('Recipes', Icons.menu_book_outlined),
  'INVENTORY': ('Inventory', Icons.inventory_2_outlined),
  'STOCK': ('Inventory', Icons.inventory_2_outlined),
  'WAREHOUSE': ('Inventory', Icons.inventory_2_outlined),
  'CASHBOOK': ('Cashbook', Icons.account_balance_wallet_outlined),
  'REPORT': ('Reports', Icons.bar_chart),
  'STAFF': ('Staff', Icons.badge_outlined),
  'RESTAURANT': ('Restaurant', Icons.storefront_outlined),
};

String staffPermissionName(
  PermissionCatalogItem item, [
  AppLocalizations? l10n,
]) {
  final isEn = (l10n ?? currentL10n).localeName == 'en';
  final map = isEn ? _permissionNamesEn : _permissionNamesVi;
  return map[item.code] ?? item.name;
}

class StaffPermissionGroup {
  StaffPermissionGroup(this.label, this.icon);
  final String label;
  final IconData icon;
  final items = <PermissionCatalogItem>[];
}

/// The module is the server's; its code prefix covers unlisted spellings.
List<StaffPermissionGroup> groupStaffPermissions(
  Iterable<PermissionCatalogItem> items, [
  AppLocalizations? l10n,
]) {
  final isEn = (l10n ?? currentL10n).localeName == 'en';
  final groupDefs = isEn ? _groupsEn : _groupsVi;
  final groups = <String, StaffPermissionGroup>{};
  for (final item in items) {
    final known =
        groupDefs[item.module.toUpperCase()] ??
        groupDefs[item.code.split('_')[0]];
    final label = known?.$1 ?? item.module;
    groups
        .putIfAbsent(
          label,
          () => StaffPermissionGroup(label, known?.$2 ?? Icons.tune),
        )
        .items
        .add(item);
  }
  final order = groupDefs.values.map((group) => group.$1).toList();
  int rank(StaffPermissionGroup group) {
    final index = order.indexOf(group.label);
    return index < 0 ? order.length : index;
  }

  return groups.values.toList()..sort((a, b) => rank(a).compareTo(rank(b)));
}

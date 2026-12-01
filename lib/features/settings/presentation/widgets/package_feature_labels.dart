import '../../../../core/l10n/app_l10n.dart';

/// Vietnamese names for package feature codes (kept for backward compatibility);
/// prefer [packageFeatureLabel] with [AppLocalizations] in UI code.
const packageFeatureLabels = {
  'MENU_MANAGEMENT': 'Quản lý thực đơn',
  'POS_QUICK_ORDER': 'Gọi món nhanh',
  'ORDER_MANAGEMENT': 'Quản lý đơn hàng',
  'PAYMENT_MANAGEMENT': 'Thanh toán',
  'DAILY_REVENUE': 'Doanh thu ngày',
  'DETAIL_REPORT': 'Báo cáo chi tiết',
  'QR_MENU_VIEW': 'Thực đơn QR',
  'QR_STATIC_ORDER': 'Gọi món qua QR chung',
  'QR_TABLE_ORDER': 'Gọi món qua QR tại bàn',
  'RECEIPT_PRINT': 'In hóa đơn',
  'RECEIPT_REPRINT': 'In lại hóa đơn',
  'TABLE_MANAGEMENT': 'Quản lý bàn',
  'STAFF_MANAGEMENT': 'Quản lý nhân viên',
  'STAFF_PERMISSION': 'Phân quyền nhân viên',
  'KITCHEN_DISPLAY': 'Màn hình bếp',
  'KITCHEN_TICKET_PRINT': 'In phiếu bếp',
  'KITCHEN_TICKET_REPRINT': 'In lại phiếu bếp',
  'INVENTORY_MANAGEMENT': 'Quản lý kho',
  'RECIPE_MANAGEMENT': 'Công thức món',
  'LOW_STOCK_ALERT': 'Cảnh báo tồn thấp',
  'STOCK_AUDIT': 'Kiểm kê',
  'ADVANCED_ANALYTICS': 'Phân tích nâng cao',
  'AI_DEMAND_FORECAST': 'Dự báo nhu cầu (AI)',
  'AI_MENU_RECOMMENDATION': 'Gợi ý thực đơn (AI)',
};

/// Localized name for a package feature code; unknown codes show as sent.
String packageFeatureLabel(String code, [AppLocalizations? l10n]) {
  final t = l10n ?? currentL10n;
  return switch (code) {
    'MENU_MANAGEMENT' => t.pkgFeatureMenuManagement,
    'POS_QUICK_ORDER' => t.pkgFeaturePosQuickOrder,
    'ORDER_MANAGEMENT' => t.pkgFeatureOrderManagement,
    'PAYMENT_MANAGEMENT' => t.pkgFeaturePaymentManagement,
    'DAILY_REVENUE' => t.pkgFeatureDailyRevenue,
    'DETAIL_REPORT' => t.pkgFeatureDetailReport,
    'QR_MENU_VIEW' => t.pkgFeatureQrMenuView,
    'QR_STATIC_ORDER' => t.pkgFeatureQrStaticOrder,
    'QR_TABLE_ORDER' => t.pkgFeatureQrTableOrder,
    'RECEIPT_PRINT' => t.pkgFeatureReceiptPrint,
    'RECEIPT_REPRINT' => t.pkgFeatureReceiptReprint,
    'TABLE_MANAGEMENT' => t.pkgFeatureTableManagement,
    'STAFF_MANAGEMENT' => t.pkgFeatureStaffManagement,
    'STAFF_PERMISSION' => t.pkgFeatureStaffPermission,
    'KITCHEN_DISPLAY' => t.pkgFeatureKitchenDisplay,
    'KITCHEN_TICKET_PRINT' => t.pkgFeatureKitchenTicketPrint,
    'KITCHEN_TICKET_REPRINT' => t.pkgFeatureKitchenTicketReprint,
    'INVENTORY_MANAGEMENT' => t.pkgFeatureInventoryManagement,
    'RECIPE_MANAGEMENT' => t.pkgFeatureRecipeManagement,
    'LOW_STOCK_ALERT' => t.pkgFeatureLowStockAlert,
    'STOCK_AUDIT' => t.pkgFeatureStockAudit,
    'ADVANCED_ANALYTICS' => t.pkgFeatureAdvancedAnalytics,
    'AI_DEMAND_FORECAST' => t.pkgFeatureAiDemandForecast,
    'AI_MENU_RECOMMENDATION' => t.pkgFeatureAiMenuRecommendation,
    _ => code,
  };
}

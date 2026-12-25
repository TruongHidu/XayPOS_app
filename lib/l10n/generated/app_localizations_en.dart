// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Xây POS';

  @override
  String get settingsAppSection => 'App';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageDialogTitle => 'Choose language';

  @override
  String get settingsLanguageVietnamese => 'Tiếng Việt';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageSaveError =>
      'Language applied, but could not be saved for the next launch.';

  @override
  String get settingsLanguageReadError =>
      'Could not read the saved language preference.';

  @override
  String get settingsAutoUpdateReadError =>
      'Could not read the saved auto-update preference. You can turn it back on if needed.';

  @override
  String get settingsAutoUpdateSaveError =>
      'Choice applied, but could not be saved for the next launch.';

  @override
  String get settingsAutoUpdateTitle => 'Auto updates';

  @override
  String get settingsAutoUpdateSubtitle =>
      'Receive new orders, dishes, and alerts automatically without refreshing.';

  @override
  String get settingsPrivacyPolicy => 'Privacy policy';

  @override
  String get settingsTermsOfUse => 'Terms of use';

  @override
  String get settingsVersion => 'Version';

  @override
  String get commonClose => 'Close';

  @override
  String get commonBack => 'Back';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonCancelAlt => 'Cancel';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonSave => 'Save';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonRefresh => 'Refresh';

  @override
  String get commonLoadMore => 'Load more';

  @override
  String get commonSearch => 'Search';

  @override
  String get commonClearSearch => 'Clear search';

  @override
  String get commonFilter => 'Filter';

  @override
  String get commonClearFilter => 'Clear filters';

  @override
  String get commonCloseFilter => 'Close filters';

  @override
  String get commonMenu => 'Menu';

  @override
  String get commonMore => 'More';

  @override
  String get commonLogout => 'Log out';

  @override
  String get commonCopy => 'Copy';

  @override
  String get commonOpen => 'Open';

  @override
  String get commonCloseMenu => 'Close menu';

  @override
  String get commonCloseNotice => 'Dismiss notification';

  @override
  String get commonExitAppTitle => 'Exit app?';

  @override
  String get commonExitAppMessage => 'Are you sure you want to exit?';

  @override
  String get commonStay => 'Stay';

  @override
  String get commonExit => 'Exit';

  @override
  String get navCategorySalesOps => 'SALES & OPERATIONS';

  @override
  String get navCategoryKitchen => 'KITCHEN';

  @override
  String get navCategoryManagement => 'MANAGEMENT';

  @override
  String get navCategoryReports => 'REPORTS';

  @override
  String get navCategoryInventory => 'INVENTORY';

  @override
  String get navCategoryAccount => 'ACCOUNT';

  @override
  String get navOverview => 'Overview';

  @override
  String get navOrders => 'Orders';

  @override
  String get navOrderCreate => 'Take order';

  @override
  String get navTakeawayOrders => 'Takeaway orders';

  @override
  String get navTakeawayShort => 'Takeaway';

  @override
  String get navKitchenDisplay => 'Kitchen display';

  @override
  String get navKitchenShort => 'Kitchen';

  @override
  String get navStaff => 'Staff';

  @override
  String get navMenu => 'Menu';

  @override
  String get navTables => 'Tables';

  @override
  String get navTablesShort => 'Tables';

  @override
  String get navDailyRevenue => 'Daily revenue';

  @override
  String get navReports => 'Reports';

  @override
  String get navReferenceMargin => 'Reference cost & margin';

  @override
  String get navCashbook => 'Cashbook';

  @override
  String get navInventory => 'Inventory';

  @override
  String get navInventoryDocuments => 'Stock documents';

  @override
  String get navInventoryAlerts => 'Low-stock alerts';

  @override
  String get navInventoryAudits => 'Stock audits';

  @override
  String get navSettings => 'Settings';

  @override
  String get navSearchFeaturesHint => 'Search features…';

  @override
  String get navNoPermissionsTitle => 'No permissions assigned';

  @override
  String get navNoPermissionsHint =>
      'This account has no accessible features yet. Contact the restaurant owner for permissions.';

  @override
  String navNoMatchingFeature(String query) {
    return 'No feature matching “$query”';
  }

  @override
  String get navNoMatchingFeatureHint =>
      'Try another keyword, e.g. orders, inventory, reports.';

  @override
  String navSearchResultsCount(int count) {
    return '$count results';
  }

  @override
  String navCollapseGroup(String group) {
    return 'Collapse $group';
  }

  @override
  String navExpandGroup(String group) {
    return 'Expand $group';
  }

  @override
  String navPackageLabel(String code) {
    return '$code plan';
  }

  @override
  String navBadgeItems(int count) {
    return '$count items';
  }

  @override
  String get navNoAccessibleFeature =>
      'This account does not have permission to access any feature.';

  @override
  String get navSelectFeatureHint => 'Select a feature from the menu.';

  @override
  String navScreenComingSoon(String label) {
    return 'The $label screen is being finalized.';
  }

  @override
  String get routeOrderDetail => 'Order details';

  @override
  String get routeRecipe => 'Recipe';

  @override
  String get routeWarehouses => 'Warehouses';

  @override
  String get routeAlertDetail => 'Alert details';

  @override
  String get routeStockAuditCreate => 'New stock audit';

  @override
  String get routeStockAuditDetail => 'Stock audit details';

  @override
  String get routeStockDocumentCreate => 'New stock document';

  @override
  String get routeStockDocumentDetail => 'Stock document details';

  @override
  String get routeInventoryTransactions => 'Stock movements';

  @override
  String get routeInventoryTransactionHistory => 'Stock movement history';

  @override
  String realtimeQrNewWithTakeaway(int total, int takeaway) {
    return '$total new QR requests pending approval ($takeaway takeaway).';
  }

  @override
  String realtimeQrNewTableOnly(int tables) {
    return '$tables new table QR requests pending approval.';
  }

  @override
  String realtimeKitchenNewItems(int count) {
    return 'Kitchen has $count new dish batches to prepare.';
  }

  @override
  String get realtimeBannerHalted =>
      'Auto updates are paused. Data only refreshes when you reload the screen.';

  @override
  String get realtimeBannerReconnecting =>
      'Live updates disconnected. Reconnecting…';

  @override
  String get realtimeBannerRecovered => 'Reconnected.';

  @override
  String get startupConfigErrorTitle => 'Could not load configuration';

  @override
  String get startupConfigErrorMessage =>
      'Please update or reinstall the app, then try again.';

  @override
  String get qrPrintCard => 'Print card';

  @override
  String get qrCodeLabel => 'QR code';

  @override
  String qrSavedFile(String fileName) {
    return 'Saved $fileName.';
  }

  @override
  String get qrSaveFailed => 'Could not save file. Please try again.';

  @override
  String get qrLinkCopied => 'Link copied.';

  @override
  String get qrOpenLinkFailed => 'Could not open link.';

  @override
  String get qrCardSemantic => 'QR card';

  @override
  String get qrRenderFailed => 'Could not display QR image.';

  @override
  String get qrLoadFailed => 'Could not load QR image.';

  @override
  String get qrCustomerScanLink => 'Customer scan link';

  @override
  String get qrSharePrintCard => 'Share / save print card';

  @override
  String get qrShareQrCode => 'Share / save QR code';

  @override
  String get qrDownloadPrintCard => 'Download print card';

  @override
  String get qrDownloadQrCode => 'Download QR code';

  @override
  String get elapsedJustNow => 'Just now';

  @override
  String elapsedMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String elapsedHours(int hours) {
    return '$hours hr';
  }

  @override
  String elapsedHoursMinutes(int hours, int minutes) {
    return '$hours hr $minutes min';
  }

  @override
  String elapsedDays(int days) {
    return '$days d';
  }

  @override
  String elapsedDaysHours(int days, int hours) {
    return '$days d $hours hr';
  }

  @override
  String get errGeneric => 'Something went wrong. Please try again.';

  @override
  String get errGenericShort => 'Something went wrong.';

  @override
  String get errNetwork => 'Unable to connect to the server. Please try again.';

  @override
  String get errServerInternal =>
      'A server error occurred. Please try again later.';

  @override
  String errOperationFailed(String code) {
    return 'Unable to complete action ($code).';
  }

  @override
  String get errInsufficientAvailableStockShortage =>
      'Insufficient stock for some items. No changes were saved.';

  @override
  String get errCostPriceRequired =>
      'Enter a reference cost price to confirm this configuration.';

  @override
  String get errInvalidCostConfiguration =>
      'An unconfigured cost cannot have a positive price. Choose to set a price or clear the configuration.';

  @override
  String get errActiveRecipeRequired =>
      'A valid active recipe is required before enabling recipe tracking or submitting recipe-based dishes.';

  @override
  String get errRecipeApplicationEnabled =>
      'This dish is currently using this recipe. Disable recipe usage before archiving the active version.';

  @override
  String get errIngredientCostNotConfigured =>
      'Cannot estimate cost because some ingredients have no reference cost configured.';

  @override
  String get errInvalidImage => 'Only JPG, PNG, or WebP images are supported.';

  @override
  String get errImageTooLarge =>
      'Image exceeds 5 MB. Please choose a smaller image.';

  @override
  String get errImageUploadFailed =>
      'Failed to upload image. Please try again.';

  @override
  String get errImageStorageNotConfigured =>
      'Image storage is not configured on the server. Please contact your administrator.';

  @override
  String get errLowStockAlertNotFound =>
      'Alert not found or you do not have access.';

  @override
  String get errInvalidLowStockAlertTransition =>
      'This alert batch has ended or can no longer be acknowledged.';

  @override
  String get errConcurrentLowStockAlertUpdate =>
      'The alert was just updated. Reload details before acknowledging.';

  @override
  String get errStockAuditNotFound =>
      'Stock audit session not found or you do not have access.';

  @override
  String get errStockAuditItemNotFound =>
      'Audit item does not belong to this session or is no longer accessible. The batch was not saved.';

  @override
  String get errInvalidStockAuditTransition =>
      'The stock audit status does not allow this action. Reload to verify.';

  @override
  String get errConcurrentStockAuditUpdate =>
      'The stock audit was just updated. Your input is kept; reload and verify before saving.';

  @override
  String get errWarehouseStockAuditInProgress =>
      'This warehouse already has an audit in progress. Open the warehouse audit list to check.';

  @override
  String get errStockAuditEmpty => 'No eligible items to start a stock audit.';

  @override
  String get errStockAuditIncomplete =>
      'Some items have not been counted yet. Open the Uncounted filter and save all counts.';

  @override
  String get errStockAuditSnapshotStale =>
      'Physical stock changed after the audit started. Keep counts for reference; cancel and start a new audit.';

  @override
  String get errStockDocumentManagedByAudit =>
      'This document was generated by a stock audit and is read-only. It cannot be edited or confirmed here.';

  @override
  String get errStockAuditAdjustmentOutOfRange =>
      'Adjustment variance or total value exceeds the allowed limit. Please review audit data.';

  @override
  String get errInvalidInventoryCostData =>
      'Invalid audit reference cost. Please verify data before confirming.';

  @override
  String get errIdempotencyKeyRequired =>
      'Missing request identifier. Keep the current context and retry the same request.';

  @override
  String get errReservedIdempotencyNamespace =>
      'This request key belongs to a reserved system namespace and cannot be used manually.';

  @override
  String get errOrderNotFound =>
      'Order or line item no longer exists or you do not have access.';

  @override
  String get errConcurrentOrderUpdate =>
      'The order was updated elsewhere. Your changes are kept; reload to verify.';

  @override
  String get errPaymentNotFound =>
      'Payment transaction not found or you do not have access.';

  @override
  String get errOrderAlreadyPaid =>
      'This order has already been paid. Reload the order to verify.';

  @override
  String get errOrderNotPayable =>
      'This order is not eligible for payment. Check its status and amount.';

  @override
  String get errTransferAccountNotConfigured =>
      'No bank transfer account configured. The restaurant owner can add one in Settings.';

  @override
  String get errTransferQrCurrencyUnsupported =>
      'Bank transfer QR only supports VND orders.';

  @override
  String get errInvalidTransferAccount =>
      'Invalid bank transfer account details. Check the bank, account number, and holder name.';

  @override
  String get errPaymentAmountMismatch =>
      'Payment amount must match the latest order total. Reload and verify.';

  @override
  String get errConcurrentPaymentUpdate =>
      'The payment was updated elsewhere. Please verify before continuing.';

  @override
  String get errPaymentIdempotencyKeyReused =>
      'Payment request key conflict. Keep the current request and verify the transaction before continuing.';

  @override
  String get errInvalidPaymentGroupOrders =>
      'Select between 2 and 20 eligible orders for a group payment.';

  @override
  String get errDuplicateOrderInGroup =>
      'Duplicate orders are not allowed in a group payment.';

  @override
  String get errTransferReferenceRequired =>
      'Please enter the bank transfer reference number.';

  @override
  String get errMixedCurrencyPaymentGroup =>
      'Group payment requires all selected orders to share the same currency.';

  @override
  String get errOrderNotPaid =>
      'The order has not been paid in full and cannot be completed yet.';

  @override
  String get errOrderNotReadyForCompletion =>
      'The order cannot be completed yet. All non-cancelled items must be served.';

  @override
  String get errTableSessionNotReadyToClose =>
      'The table session still has open orders or unpaid balances and cannot be closed.';

  @override
  String get errIdempotencyKeyReused =>
      'Request key conflict. Do not create a new key; verify before retrying.';

  @override
  String get errOrderCodeConflict =>
      'Order code conflict. Request was not saved.';

  @override
  String get errOrderNotEditable =>
      'This order or item can no longer be edited.';

  @override
  String get errInvalidOrderTransition =>
      'Order status does not allow this action.';

  @override
  String get errInvalidOrderItemTransition =>
      'Item status changed. Reload to verify before continuing.';

  @override
  String get errEmptyOrder => 'An order must contain at least one active item.';

  @override
  String get errTableSessionNotOpen =>
      'Table session is no longer open. Please check the table.';

  @override
  String get errTableSessionHasServingOrder =>
      'This table already has an active order. Keep the cart and check the current order to add items.';

  @override
  String get errInconsistentOrderOrSessionState =>
      'Order/session state is inconsistent. Do not guess; reload or contact a manager.';

  @override
  String get errTableSessionInUse =>
      'This session has orders or payment obligations and cannot be cancelled.';

  @override
  String get errItemNotSellable =>
      'An item just went out of stock or is no longer sellable. Please review your cart.';

  @override
  String get errOrderCurrencyMismatch =>
      'Current currency differs from the original order. Cannot append items to this order.';

  @override
  String get errOrderHasFinancialObligations =>
      'This order has payment obligations and cannot be modified or cancelled in this flow.';

  @override
  String get errInvalidIdempotencyKey =>
      'Idempotency-Key must be non-empty and at most 100 characters.';

  @override
  String get errDineInSessionRequired =>
      'Dine-in orders require a table ID or an open table session.';

  @override
  String get errAmbiguousOrderSeating =>
      'Provide either a table ID or a session ID, not both.';

  @override
  String get errTableOrderRequiresSubmit =>
      'Table orders must be submitted directly and cannot be saved as drafts.';

  @override
  String get errTakeawayTableNotAllowed =>
      'Takeaway orders cannot be linked to a table.';

  @override
  String get errTakeawaySessionNotAllowed =>
      'Takeaway orders cannot be linked to a table session.';

  @override
  String get errUnsupportedOrderSource =>
      'This order source is not supported on the staff API.';

  @override
  String get errOrderAmountLimitExceeded =>
      'Total amount exceeds the allowed limit.';

  @override
  String get errTableAreaNameExists => 'Area name is already in use.';

  @override
  String get errTableCodeExists =>
      'Table code is already in use or reserved by a deleted table.';

  @override
  String get errTableAreaInactive => 'This area is inactive.';

  @override
  String get errTableAreaNotEmpty =>
      'This area still contains tables. Move or delete the tables first.';

  @override
  String get errTableAreaHasOpenSessions =>
      'This area has occupied tables and cannot be disabled yet.';

  @override
  String get errTableInactive => 'This table is inactive.';

  @override
  String get errTableAlreadyOccupied =>
      'This table already has an active session. Please reload.';

  @override
  String get errSameTableTransferNotAllowed =>
      'Destination table is already the current table for this session.';

  @override
  String get errTableSessionMaxTablesExceeded =>
      'A table session can combine at most 10 tables.';

  @override
  String get errTableSessionLastTableCannotDetach =>
      'Cannot detach the last table in a session. Close or cancel the session instead.';

  @override
  String get errInconsistentTableSessionState =>
      'Table and session data are inconsistent. Reload or contact a manager.';

  @override
  String get errTableHasOpenSession =>
      'This table currently has guests and cannot perform this action.';

  @override
  String get errInvalidTableSessionTransition =>
      'Session status does not allow this action.';

  @override
  String get errConcurrentUpdate =>
      'Data was updated by someone else. Reload to review.';

  @override
  String get errResourceNotFound =>
      'Resource no longer exists or you no longer have access.';

  @override
  String get errQrTokenConflict =>
      'Could not generate a new QR code. Please try again.';

  @override
  String get errPublicMenuLinkNotInitialized =>
      'This restaurant has not created a public menu link yet.';

  @override
  String get errRestaurantNotFound => 'Restaurant information not found.';

  @override
  String get errEmptyUpdateRequest => 'There are no changes to save.';

  @override
  String get errInvalidRequestBody =>
      'Invalid request payload. Please check your input.';

  @override
  String get errMenuGroupNameExists => 'Group name is already in use.';

  @override
  String get errSkuExists =>
      'SKU is already in use or reserved by another item, ingredient, or deleted record.';

  @override
  String get errMenuGroupInactive =>
      'This group is inactive. Please reload group options.';

  @override
  String get errMenuGroupNotEmpty =>
      'This group still contains items, including inactive ones. Move, ungroup, or delete them first.';

  @override
  String get errMenuItemNotFound =>
      'Menu item no longer exists or you no longer have access.';

  @override
  String get errIngredientNotFound =>
      'Ingredient no longer exists or you no longer have access.';

  @override
  String get errMenuGroupNotFound =>
      'Menu group no longer exists or you no longer have access.';

  @override
  String get errInvalidMenuItemTransition =>
      'Menu item status does not allow this action. Reload details to verify.';

  @override
  String get errInvalidIngredientTransition =>
      'Ingredient status does not allow this action. Reload details to verify.';

  @override
  String get errRecipeNotFound =>
      'Recipe version no longer exists or you do not have access.';

  @override
  String get errOrderItemRecipeSnapshotConflict =>
      'Recipe snapshot data for this line item is inconsistent. Reload the order to check.';

  @override
  String get errInvalidRecipeSnapshotData =>
      'Recipe lacks valid data to submit this dish. Your cart is preserved.';

  @override
  String get errRecipeYieldUnitMismatch =>
      'Recipe yield unit differs from the dish unit. Review the recipe before submitting.';

  @override
  String get errRecipeIngredientUnitMismatch =>
      'Recipe ingredient unit no longer matches. Do not auto-convert; please review.';

  @override
  String get errRecipeIngredientUnavailable =>
      'An ingredient in the recipe is no longer available. Please contact a manager.';

  @override
  String get errQuantityOutOfRange =>
      'Required quantity exceeds the supported limit. Your cart is preserved.';

  @override
  String get errInventoryDefaultWarehouseRequired =>
      'No valid default warehouse configured for stock reservations. Contact a manager.';

  @override
  String get errInsufficientAvailableStock =>
      'Available stock is insufficient or count is below reserved quantity. Request was not recorded; verify before retrying.';

  @override
  String get errInventoryTrackingModeConflict =>
      'A dish cannot use both direct stock and recipe tracking. Choose one mode.';

  @override
  String get errStockTrackingChangeNotAllowed =>
      'Cannot change stock tracking mode while the dish has stock, reservations, draft documents, or is in an active stock audit.';

  @override
  String get errStockItemUnitChangeNotAllowed =>
      'Cannot change unit while the item has stock, reservations, draft documents, or is in an active stock audit.';

  @override
  String get errStockItemDeleteNotAllowed =>
      'Cannot delete while the item has stock, reservations, draft documents, or is in an active stock audit.';

  @override
  String get errReceiptUnitCostRequired =>
      'Please enter the receipt unit cost.';

  @override
  String get errReceiptZeroCostConfirmationRequired =>
      'Zero unit cost requires confirmation (free/promotional item) before saving.';

  @override
  String get errStockDocumentAmountOutOfRange =>
      'Quantity or line/document total exceeds the allowed limit.';

  @override
  String get errStockDocumentLineLimitExceeded =>
      'Each manual stock document can contain at most 100 line items.';

  @override
  String get errWarehouseHasDraftDocuments =>
      'Cannot disable or delete warehouse while it still has draft stock documents. Confirm or cancel draft documents first.';

  @override
  String get errWarehouseHasActiveStockAudit =>
      'Cannot disable or delete warehouse while it has an active stock audit (Draft or Counting). Complete or cancel the audit first.';

  @override
  String get errIngredientHasDraftDocuments =>
      'Ingredient is included in a draft stock document and cannot be modified or deleted yet.';

  @override
  String get errIngredientInActiveStockAudit =>
      'Ingredient is currently being counted in an active stock audit and cannot be modified or deleted yet.';

  @override
  String get errStockReceiptZeroTotal =>
      'Cannot create an expense voucher linked to a stock receipt with zero total value.';

  @override
  String get errCashbookExpenseExceedsReceiptTotal =>
      'Total linked expenses exceed the stock receipt value. Lower the amount or void an existing expense voucher first to free up the limit.';

  @override
  String get errInvalidStockItemReference =>
      'Invalid stock item in document. Please select the item again.';

  @override
  String get errInventoryAllocationNotFound =>
      'Submitted line item has no valid stock allocation. Reload or contact a manager.';

  @override
  String get errInventoryAllocationConflict =>
      'Stock reservation status changed. Reload to verify.';

  @override
  String get errInventoryReservationInvariantViolation =>
      'Stock reservation data is inconsistent. Please review before making adjustments.';

  @override
  String get errWarehouseHasReservations =>
      'Warehouse still has stock reserved for orders. Resolve reservations before modifying.';

  @override
  String get errIngredientHasReservations =>
      'This item is currently reserved for orders. Resolve reservations before modifying.';

  @override
  String get errConcurrentInventoryUpdate =>
      'Stock or reserved quantity changed. Reload to verify before retrying.';

  @override
  String get errIngredientCostUnitMismatch =>
      'Recipe unit differs from the ingredient\'s current unit. Cannot estimate cost.';

  @override
  String get errIngredientCostUnavailable =>
      'Missing reference cost source for this ingredient.';

  @override
  String get errInvalidIngredientReferenceCost =>
      'Invalid reference cost for this ingredient.';

  @override
  String get errInvalidRecipeCostData =>
      'Recipe data is incomplete for cost estimation.';

  @override
  String get errActiveRecipeNotFound =>
      'This dish does not have an active recipe.';

  @override
  String get errActiveRecipeAlreadyExists =>
      'This dish already has an active recipe. Your edits are kept; reload to verify.';

  @override
  String get errRecipeNotActive =>
      'This recipe is no longer active. Reload the current recipe before continuing.';

  @override
  String get errDuplicateRecipeIngredient =>
      'Ingredient is already in the recipe. Each ingredient can only appear once.';

  @override
  String get errIngredientInactive =>
      'Ingredient is inactive. Choose an active ingredient instead.';

  @override
  String get errSameRecipeVersionNotAllowed =>
      'No actual changes in the recipe.';

  @override
  String get errConcurrentRecipeUpdate =>
      'Recipe was updated by someone else. Your edits are kept; reload to verify.';

  @override
  String get errMenuItemUnitInUse =>
      'Dish unit is in use by an active recipe. Check the recipe before changing units.';

  @override
  String get errMenuItemHasActiveRecipe =>
      'This dish has an active recipe and cannot be deleted yet. Check the recipe first.';

  @override
  String get errIngredientUsedByActiveRecipe =>
      'This ingredient is used by an active recipe and cannot be deactivated or deleted.';

  @override
  String get errIngredientUnitInUse =>
      'Ingredient unit is in use by an active recipe. Check the recipe before changing units.';

  @override
  String get errInvalidReportDateRange => 'Invalid report date range.';

  @override
  String get errReportRangeTooLarge =>
      'Report date range exceeds the maximum allowed (366 days).';

  @override
  String get errInvalidReportCurrency => 'Invalid report currency code.';

  @override
  String get errInvalidReportSort => 'Invalid report sort option.';

  @override
  String get errInvalidReportTimezone =>
      'Invalid restaurant timezone configuration. Please contact a manager.';

  @override
  String get errInvalidCredentials => 'Invalid email or password';

  @override
  String get errLoginTemporarilyLockedReason => 'Too many failed attempts.';

  @override
  String get errTooManyRequestsReason => 'Too many requests sent.';

  @override
  String errRetryAfterFewMinutes(String reason) {
    return '$reason Please try again in a few minutes.';
  }

  @override
  String errRetryAfterMinutes(String reason, int minutes) {
    return '$reason Please try again in $minutes min.';
  }

  @override
  String get errRestaurantInactive =>
      'Restaurant is locked or inactive. Please contact your administrator.';

  @override
  String get errInvalidRefreshToken => 'Your session has expired';

  @override
  String get errSubscriptionExpired =>
      'The restaurant\'s subscription plan has expired.';

  @override
  String get errSubscriptionMissing =>
      'The restaurant does not have an active subscription plan.';

  @override
  String get errFeatureNotEntitled =>
      'Your current plan does not support this feature';

  @override
  String get errForbidden =>
      'You do not have permission to perform this action';

  @override
  String get errEmailExists =>
      'This email is already in use by another account.';

  @override
  String get errStaffAccountDeletionPending =>
      'This staff member has a pending self-deletion request and cannot be reactivated.';

  @override
  String get errAccountDeletionPending =>
      'Account is scheduled for permanent deletion.';

  @override
  String get errSuperAdminDeletionNotAllowed =>
      'Super admin accounts cannot self-delete.';

  @override
  String get errRestaurantDeletionConfirmationRequired =>
      'Please confirm deleting the entire restaurant and all staff accounts before continuing.';

  @override
  String get errAccountDeletionAlreadyPending =>
      'This account or restaurant already has a pending deletion request.';

  @override
  String get errAccountDeletionNotFound =>
      'No pending account deletion request found.';

  @override
  String get errAccountDeletionGraceExpired =>
      'The 30-day grace period has expired and this account can no longer be restored.';

  @override
  String get errRestaurantUnavailable =>
      'The restaurant is no longer active or has been deleted, so this account cannot be restored.';

  @override
  String get errStaffLimitExceededRestore =>
      'The restaurant has reached its plan\'s staff limit and cannot restore this account.';

  @override
  String get errStaffLimitReached =>
      'The restaurant has reached the staff limit for its current plan.';

  @override
  String get errOwnerAccountProtected =>
      'The restaurant owner (OWNER) account is protected and cannot be edited or disabled.';

  @override
  String get errStaffSelfManagementNotAllowed =>
      'You cannot edit, disable, or delete your own account here. To delete your own account, go to Settings → Account → Delete account.';

  @override
  String get errStaffTargetForbidden =>
      'You do not have permission to manage accounts with this role.';

  @override
  String get errPermissionEscalationNotAllowed =>
      'You cannot grant permissions that your own account does not have.';

  @override
  String get errStaffRoleNotAllowed =>
      'You do not have permission to assign this role.';

  @override
  String get errPermissionEffectConflict =>
      'Permission conflict: the same permission cannot be both granted and denied.';

  @override
  String get errUserNotFound => 'Staff member not found.';

  @override
  String get errValidationError => 'Invalid input.';

  @override
  String get roleOwner => 'Owner';

  @override
  String get roleManager => 'Manager';

  @override
  String get roleWaiter => 'Waiter';

  @override
  String get roleKitchen => 'Kitchen';

  @override
  String get roleCashier => 'Cashier';

  @override
  String get roleSuperAdmin => 'Super Admin';

  @override
  String get authLoginGreeting => 'Sign in to start your shift';

  @override
  String get authRegisterUnavailable => 'Registration page is not available.';

  @override
  String authRegisterOpenFailed(String host) {
    return 'Could not open registration page $host.';
  }

  @override
  String get authRestoreSuccess => 'Account restored successfully.';

  @override
  String get authRestoreUnavailable => 'Account restoration is not available.';

  @override
  String get authRestoreLoginFailed =>
      'Could not sign in after restoring account.';

  @override
  String get authEmailRequired => 'Please enter your email.';

  @override
  String get authEmailInvalid => 'Invalid email format.';

  @override
  String get authPasswordRequired => 'Please enter your password.';

  @override
  String get authSessionExpired => 'Your session has expired';

  @override
  String get authSessionChanged => 'Your session has changed.';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authEmailHint => 'name@gmail.com';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get authPasswordHint => 'Enter password';

  @override
  String get authShowPassword => 'Show password';

  @override
  String get authHidePassword => 'Hide password';

  @override
  String get authLoggingIn => 'Signing in…';

  @override
  String get authLoginButton => 'Sign in';

  @override
  String get authNoAccountPrompt => 'Don\'t have an account?';

  @override
  String get authRegisterRestaurant => 'Register restaurant';

  @override
  String get authLoginErrorTitle => 'Unable to sign in';

  @override
  String authSupportCallFailed(String phone) {
    return 'Could not open dialer. Hotline: $phone';
  }

  @override
  String authSupportWebFailed(String host) {
    return 'Could not open $host.';
  }

  @override
  String get authSupportCallPrefix => 'Call ';

  @override
  String authSupportCallSemantics(String phone) {
    return 'Call hotline $phone';
  }

  @override
  String authSupportWebSemantics(String host) {
    return 'Open website $host';
  }

  @override
  String get authSupportHintPhoneOnly => 'Need help? Call Xây POS hotline';

  @override
  String get authSupportHintPhoneAndWeb =>
      'Need help? Call or visit Xây POS website';

  @override
  String get authSplashLoadingAccess => 'Loading permissions...';

  @override
  String get authSplashRestoringSession => 'Restoring session...';

  @override
  String get authBootstrapErrorTitle => 'Unable to open app';

  @override
  String get authBootstrapErrorMessage => 'Could not load your session.';

  @override
  String get authDeletionTitle => 'Delete account';

  @override
  String get authDeletionLoadingPreview => 'Checking account deletion impact…';

  @override
  String get authDeletionScheduledTitle => 'Account deletion request received';

  @override
  String authDeletionScheduledRestaurantBody(String date) {
    return 'Your account, along with the entire restaurant and all staff accounts, has been locked and scheduled for permanent deletion on $date.';
  }

  @override
  String authDeletionScheduledUserBody(String date) {
    return 'Your account has been locked and scheduled for permanent deletion on $date.';
  }

  @override
  String authDeletionScheduledRestoreHint(String date) {
    return 'You can still cancel this request and restore your account by signing in again before $date.';
  }

  @override
  String get authDeletionGoLogin => 'Back to sign in';

  @override
  String get authDeletionInfoHeader => 'Grace period & data information';

  @override
  String authDeletionInfoGracePeriod(int days, String date) {
    return 'Your account will be locked immediately, all sessions revoked, and permanently deleted after $days days (scheduled: $date).';
  }

  @override
  String get authDeletionInfoPersonalData =>
      'Personal account information and sign-in access will be removed when the grace period ends.';

  @override
  String get authDeletionInfoAccountingData =>
      'Accounting documents, orders, and historical cashbook records (if any) will be retained in anonymized form as required.';

  @override
  String authDeletionInfoRestoreNote(int days) {
    return 'Within the $days-day grace period, you can sign in again with your email and password to cancel the request and restore your account.';
  }

  @override
  String get authDeletionVerifyHeader => 'Verify request';

  @override
  String get authDeletionCurrentPasswordLabel => 'Current password *';

  @override
  String get authDeletionCurrentPasswordHint => 'Enter password to confirm';

  @override
  String get authDeletionCurrentPasswordWrong =>
      'Current password is incorrect.';

  @override
  String get authDeletionCurrentPasswordRequired =>
      'Please enter your current password.';

  @override
  String get authDeletionPasswordMaxLength =>
      'Password must be at most 200 characters.';

  @override
  String get authDeletionReasonMaxLength =>
      'Reason must be at most 500 characters.';

  @override
  String get authDeletionReasonLabel =>
      'Reason for deleting account (optional)';

  @override
  String get authDeletionReasonHint =>
      'e.g., Closing business or changing jobs';

  @override
  String get authDeletionBack => 'Back';

  @override
  String get authDeletionSubmitting => 'Submitting request…';

  @override
  String get authDeletionConfirmSubmit => 'Confirm account deletion';

  @override
  String get authDeletionRestaurantWarningTitle =>
      'Warning: Delete entire restaurant and all staff';

  @override
  String get authDeletionRestaurantWarningBody =>
      'You are the sole restaurant owner. This action will delete the entire restaurant and all associated staff accounts.';

  @override
  String get authDeletionImpactActiveStaff => 'Active staff affected';

  @override
  String get authDeletionImpactActiveSubscription => 'Active subscription plan';

  @override
  String authDeletionImpactYesWithDate(String date) {
    return 'Yes (expires $date)';
  }

  @override
  String get authDeletionImpactYes => 'Yes';

  @override
  String get authDeletionImpactNo => 'No';

  @override
  String get authDeletionImpactPendingPurchases =>
      'Pending plan purchases to be cancelled';

  @override
  String get authDeletionImpactOpenSessions => 'Currently open table sessions';

  @override
  String get authDeletionConfirmRestaurantCheckbox =>
      'I understand and confirm deleting the entire restaurant and all associated staff accounts.';

  @override
  String get authRestoreDialogTitle =>
      'Account scheduled for permanent deletion';

  @override
  String authRestoreDialogBody(String date) {
    return 'Your account is scheduled for permanent deletion on $date. Would you like to cancel the request and restore your account now?';
  }

  @override
  String get authRestoreDialogRestaurantNote =>
      'Restoring will also reactivate the restaurant and all associated staff accounts.';

  @override
  String get authRestoreInProgress => 'Restoring…';

  @override
  String get authRestoreAndLogin => 'Restore & Sign in';

  @override
  String get accessOpenSubscribeFailed =>
      'Could not open the subscription page. Please try again.';

  @override
  String get accessPackageNotActiveYet =>
      'Plan is not active yet. If you just paid, please wait a few minutes.';

  @override
  String get accessPackageExpiredMessage =>
      'Your subscription plan has expired or been paused. Renew to continue selling.';

  @override
  String get accessStepOpenWebCaption =>
      'Open Xây POS in your browser to complete payment.';

  @override
  String get accessRenewPackage => 'Renew plan';

  @override
  String get accessSubscribePackage => 'Subscribe to a plan';

  @override
  String get accessStepRecheckCaption =>
      'After paying, return here and tap to check your plan.';

  @override
  String get accessCheckingPackage => 'Checking plan…';

  @override
  String get accessRecheckButton => 'I\'ve completed subscription';

  @override
  String get accessNoticeNotActiveTitle => 'No active plan found yet';

  @override
  String accessSignedInAs(String email) {
    return 'Signed in as: $email';
  }

  @override
  String get accessSubRequiredTitle => 'No active plan for this restaurant';

  @override
  String get accessSubRequiredOwnerMessage =>
      'Please select or purchase a plan to continue.';

  @override
  String get accessSubRequiredStoreOwnerMessage =>
      'This restaurant does not currently have an active plan. Please contact Xây POS support for assistance.';

  @override
  String get accessSubRequiredStaffMessage =>
      'This restaurant does not have an active plan. Please contact the owner.';

  @override
  String get accessSubUnavailableTitle => 'Subscription plan inactive';

  @override
  String get accessSubUnavailableMessage =>
      'Please contact the restaurant owner or manager.';

  @override
  String get accessFeatureUnavailableTitle => 'Feature unavailable';

  @override
  String get accessFeatureUnavailableMessage =>
      'Your current plan does not support this feature.';

  @override
  String get accessNoFeatureTitle => 'No available features';

  @override
  String get accessNoFeatureMessage =>
      'This account has not been granted access to any features.';

  @override
  String get accessCashierWebOnlyTitle => 'Use on web';

  @override
  String get accessCashierWebOnlyMessage =>
      'Cashier accounts are used on the web cashier portal.';

  @override
  String get accessAdminWebOnlyTitle => 'System administration';

  @override
  String get accessAdminWebOnlyMessage =>
      'System administrator accounts are used on the web admin portal.';

  @override
  String get accessUnsupportedRoleTitle => 'Unsupported role';

  @override
  String get accessUnsupportedRoleMessage =>
      'This app does not support this account\'s role.';

  @override
  String get settingsRestaurantSection => 'Restaurant';

  @override
  String get settingsQrOrderingSection => 'QR Ordering';

  @override
  String get settingsAccountSection => 'Account';

  @override
  String get settingsMyAccountTitle => 'My account';

  @override
  String get settingsLoading => 'Loading…';

  @override
  String get settingsRestaurantInfoTitle => 'Restaurant info';

  @override
  String get settingsRestaurantLoadFailed =>
      'Could not load restaurant info. Tap to retry.';

  @override
  String get settingsTransferAccountTitle => 'Bank transfer account';

  @override
  String get settingsTransferAccountLoadFailed =>
      'Could not load bank account. Tap to retry.';

  @override
  String get settingsTransferAccountNotConfigured => 'Not configured';

  @override
  String get settingsPackageTitle => 'Subscription plan';

  @override
  String get settingsPackageLoadFailed =>
      'Could not load subscription plan. Tap to retry.';

  @override
  String get settingsPackageExpiredLower => 'expired';

  @override
  String settingsPackageDaysLeftLower(int days) {
    return '$days days left';
  }

  @override
  String settingsPackageExpiresOn(String date) {
    return ' (expires $date)';
  }

  @override
  String get settingsMenuLinkTitle => 'Takeaway QR menu';

  @override
  String get settingsMenuLinkLoadFailed =>
      'Could not load menu link. Tap to retry.';

  @override
  String get settingsMenuLinkNotCreated => 'Menu link not created';

  @override
  String get settingsMenuLinkSummary => 'Print card, QR code, share';

  @override
  String get settingsRestaurantSaved => 'Restaurant information saved.';

  @override
  String get settingsRestaurantEditTooltip => 'Edit restaurant information';

  @override
  String get settingsRestaurantName => 'Restaurant name';

  @override
  String get settingsRestaurantCode => 'Restaurant code';

  @override
  String get settingsRestaurantLegalName => 'Legal name';

  @override
  String get settingsRestaurantLegalNameOptional => 'Legal name (optional)';

  @override
  String get settingsRestaurantPhone => 'Phone number';

  @override
  String get settingsRestaurantAddress => 'Address';

  @override
  String get settingsRestaurantTimezone => 'Timezone';

  @override
  String get settingsRestaurantCurrency => 'Currency';

  @override
  String get settingsRestaurantStatus => 'Status';

  @override
  String get settingsStatusActive => 'Active';

  @override
  String get settingsStatusSuspended => 'Suspended';

  @override
  String get settingsStatusInactive => 'Inactive';

  @override
  String get settingsStatusNotActive => 'Inactive';

  @override
  String get settingsRestaurantNameMinLength =>
      'Name must be at least 2 characters.';

  @override
  String get settingsQrTableChannelLower => 'table ordering';

  @override
  String get settingsQrTakeawayChannelLower => 'takeaway ordering';

  @override
  String get settingsQrTableTitle => 'Table ordering';

  @override
  String get settingsQrTakeawayTitle => 'Takeaway ordering';

  @override
  String settingsQrDisableTitle(String channel) {
    return 'Disable $channel?';
  }

  @override
  String get settingsQrDisableMessage =>
      'Pending QR requests for this channel will be cancelled.';

  @override
  String get settingsQrDisableAction => 'Disable';

  @override
  String settingsQrEnabledToast(String channel) {
    return 'Enabled QR $channel.';
  }

  @override
  String settingsQrDisabledToast(String channel) {
    return 'Disabled QR $channel.';
  }

  @override
  String settingsQrFeatureMissing(String feature) {
    return 'Your current plan does not include $feature.';
  }

  @override
  String get settingsQrEnabledSubtitle =>
      'Guests scan the QR code to submit orders.';

  @override
  String get settingsQrDisabledSubtitle =>
      'Off: guests can still view the menu but cannot place orders.';

  @override
  String get settingsViewOnlyHint =>
      'You only have permission to view these settings.';

  @override
  String get settingsMenuLinkCreated => 'Menu link created.';

  @override
  String get settingsMenuLinkRotateTitle => 'Rotate menu link?';

  @override
  String get settingsMenuLinkRotateMessage =>
      'The old link and QR code will stop working. Previously printed cards will no longer scan and must be reprinted.';

  @override
  String get settingsMenuLinkRotateAction => 'Rotate link';

  @override
  String get settingsMenuLinkRotated =>
      'Menu link rotated. Please reprint your QR cards.';

  @override
  String get settingsMenuLinkRotateTooltip => 'Rotate menu link';

  @override
  String get settingsMenuLinkEmptyBody =>
      'No takeaway menu link yet. Create one to print QR cards for the counter so guests can scan, view the menu, and order takeaway.';

  @override
  String get settingsMenuLinkCreateAction => 'Create menu link';

  @override
  String get settingsTransferSaved => 'Bank transfer account saved.';

  @override
  String get settingsTransferRemoveTitle => 'Remove bank transfer account?';

  @override
  String get settingsTransferRemoveMessage =>
      'Guests choosing bank transfer will no longer see a QR code until you add a new account. Completed payments are not affected.';

  @override
  String get settingsTransferRemoveAction => 'Remove account';

  @override
  String get settingsTransferRemoved => 'Bank transfer account removed.';

  @override
  String get settingsTransferEditTooltip => 'Edit bank transfer account';

  @override
  String get settingsTransferEmptyEditable =>
      'No bank transfer account configured. Add an account to display a pre-filled VietQR code when guests pay by transfer.';

  @override
  String get settingsTransferEmptyReadOnly =>
      'This restaurant has not configured a bank transfer account.';

  @override
  String get settingsTransferAddAction => 'Add account';

  @override
  String get settingsTransferAddTitle => 'Add bank transfer account';

  @override
  String get settingsTransferEditTitle => 'Edit bank transfer account';

  @override
  String get settingsTransferDialogSubtitle =>
      'Guests scanning the VietQR code will transfer money to this account.';

  @override
  String get settingsTransferBankLabel => 'Bank';

  @override
  String get settingsTransferAccountNumberLabel => 'Account number';

  @override
  String get settingsTransferAccountHolderLabel => 'Account holder';

  @override
  String get settingsTransferAccountHolderFieldLabel => 'Account holder name';

  @override
  String settingsTransferNormalizedHelper(String name) {
    return 'Will be saved as: $name';
  }

  @override
  String get settingsTransferAccountHolderHint =>
      'As printed on the bank card, e.g. NGUYEN VAN A.';

  @override
  String get settingsTransferUpdatedLabel => 'Updated';

  @override
  String get settingsTransferBankRequired => 'Please select a bank.';

  @override
  String get settingsTransferAccountNumberRequired => 'Enter account number.';

  @override
  String settingsTransferAccountNumberMaxLength(int max) {
    return 'Account number must be at most $max characters.';
  }

  @override
  String get settingsTransferAccountNumberInvalid =>
      'Account number may only contain letters and digits.';

  @override
  String get settingsTransferAccountNameRequired =>
      'Enter account holder name.';

  @override
  String settingsTransferAccountNameMaxLength(int max) {
    return 'Account holder name must be at most $max characters.';
  }

  @override
  String get settingsTransferAccountNameInvalid =>
      'Account holder name may only contain letters, digits, and spaces.';

  @override
  String get settingsBankPickerTitle => 'Select bank';

  @override
  String get settingsBankPickerSearchHint => 'Search by name or BIN';

  @override
  String get settingsBankPickerEmpty => 'No matching bank found.';

  @override
  String get settingsPackageStartLabel => 'Start date';

  @override
  String get settingsPackageEndLabel => 'Expiry date';

  @override
  String get settingsPackageMaxStaffLabel => 'Max staff';

  @override
  String get settingsPackageUnlimited => 'Unlimited';

  @override
  String settingsPackageFeaturesTitle(int count) {
    return 'Included features ($count)';
  }

  @override
  String get settingsPackageContactHint =>
      'Contact Xây POS support to change or renew your plan.';

  @override
  String get settingsPackageExpired => 'Expired';

  @override
  String settingsPackageDaysCount(int days) {
    return '$days days';
  }

  @override
  String get settingsPackageRemaining => 'remaining';

  @override
  String get settingsAccountFullName => 'Full name';

  @override
  String get settingsAccountEmail => 'Email';

  @override
  String get settingsAccountRole => 'Role';

  @override
  String get settingsAccountDeleteSubtitle =>
      'Request permanent deletion after a 30-day grace period';

  @override
  String get pkgFeatureMenuManagement => 'Menu management';

  @override
  String get pkgFeaturePosQuickOrder => 'Quick order';

  @override
  String get pkgFeatureOrderManagement => 'Order management';

  @override
  String get pkgFeaturePaymentManagement => 'Payments';

  @override
  String get pkgFeatureDailyRevenue => 'Daily revenue';

  @override
  String get pkgFeatureDetailReport => 'Detailed reports';

  @override
  String get pkgFeatureQrMenuView => 'QR menu';

  @override
  String get pkgFeatureQrStaticOrder => 'Static QR ordering';

  @override
  String get pkgFeatureQrTableOrder => 'Table QR ordering';

  @override
  String get pkgFeatureReceiptPrint => 'Receipt printing';

  @override
  String get pkgFeatureReceiptReprint => 'Receipt reprinting';

  @override
  String get pkgFeatureTableManagement => 'Table management';

  @override
  String get pkgFeatureStaffManagement => 'Staff management';

  @override
  String get pkgFeatureStaffPermission => 'Staff permissions';

  @override
  String get pkgFeatureKitchenDisplay => 'Kitchen display';

  @override
  String get pkgFeatureKitchenTicketPrint => 'Kitchen ticket printing';

  @override
  String get pkgFeatureKitchenTicketReprint => 'Kitchen ticket reprinting';

  @override
  String get pkgFeatureInventoryManagement => 'Inventory management';

  @override
  String get pkgFeatureRecipeManagement => 'Recipes';

  @override
  String get pkgFeatureLowStockAlert => 'Low stock alerts';

  @override
  String get pkgFeatureStockAudit => 'Stock audit';

  @override
  String get pkgFeatureAdvancedAnalytics => 'Advanced analytics';

  @override
  String get pkgFeatureAiDemandForecast => 'Demand forecast (AI)';

  @override
  String get pkgFeatureAiMenuRecommendation => 'Menu recommendation (AI)';

  @override
  String get orderLabelServiceDineIn => 'Dine-in';

  @override
  String get orderLabelServiceTakeaway => 'Takeaway';

  @override
  String get orderLabelStatusOpen => 'Unconfirmed';

  @override
  String get orderLabelStatusConfirmed => 'Confirmed';

  @override
  String get orderLabelStatusPreparing => 'Preparing';

  @override
  String get orderLabelStatusReady => 'Ready';

  @override
  String get orderLabelStatusServed => 'Served';

  @override
  String get orderLabelStatusCompleted => 'Completed';

  @override
  String get orderLabelStatusCancelled => 'Cancelled';

  @override
  String get orderLabelItemPending => 'Pending';

  @override
  String get orderLabelItemCooking => 'Cooking';

  @override
  String get orderLabelItemReady => 'Ready';

  @override
  String get orderLabelItemServed => 'Served';

  @override
  String get orderLabelItemCancelled => 'Cancelled';

  @override
  String get orderLabelPayUnpaid => 'Unpaid';

  @override
  String get orderLabelPayPartiallyPaid => 'Partially paid';

  @override
  String get orderLabelPayPaid => 'Paid';

  @override
  String get orderLabelPayPartiallyRefunded => 'Partially refunded';

  @override
  String get orderLabelPayRefunded => 'Refunded';

  @override
  String get orderLabelMethodCash => 'Cash';

  @override
  String get orderLabelMethodTransfer => 'Bank transfer';

  @override
  String get orderLabelActionStartCooking => 'Start cooking';

  @override
  String get orderLabelActionMarkReady => 'Mark ready';

  @override
  String get orderLabelActionMarkServed => 'Mark served';

  @override
  String get tableErrSelectActiveArea => 'Please select an active area.';

  @override
  String get tableErrScopeChanged =>
      'Your session or table permissions have changed.';

  @override
  String get tableErrOccupied =>
      'This table is occupied and cannot be modified.';

  @override
  String get tableErrTerminalSession => 'Only open sessions can be modified.';

  @override
  String get tableErrVersionMismatch =>
      'Version does not match the edited copy. Please reload.';

  @override
  String get tableErrCheckInput => 'Please check your input.';

  @override
  String get tableErrBusy => 'Operation in progress. Please wait.';

  @override
  String get tableErrNetworkUncertain =>
      'Could not confirm whether this action was saved. Please reload to verify before retrying.';

  @override
  String get tableErrInvalidFilter =>
      'Invalid filter; search keyword must be at most 100 characters.';

  @override
  String get tableErrUnexpectedSession =>
      'Server returned an unexpected table session.';

  @override
  String get tableErrInvalidIdempotencyKey =>
      'Key must be non-empty and at most 100 characters.';

  @override
  String get tableErrTransferBusy =>
      'Another transfer is already in progress for this session.';

  @override
  String get tableErrTransferResultMismatch =>
      'Transfer result does not match the requested session.';

  @override
  String get tableSaveChanges => 'Save changes';

  @override
  String get tableReloadData => 'Reload data';

  @override
  String get tableDraftReloadTitle => 'Replace your draft?';

  @override
  String get tableDraftReloadMessage =>
      'Reloading will replace your current edits with the latest data from the server.';

  @override
  String get tableKeepDraft => 'Keep draft';

  @override
  String get tableReplaceDraft => 'Replace draft';

  @override
  String tableAssignAreaTitle(String code) {
    return 'Assign area • $code';
  }

  @override
  String get tableNoArea => 'No area';

  @override
  String get tableInactiveSuffix => ' (inactive)';

  @override
  String get tableCannotChangeAreaOccupied =>
      'Cannot change area while the table is occupied.';

  @override
  String get tablePickOrClearArea => 'Select or clear area';

  @override
  String get tableAddArea => 'Add area';

  @override
  String get tableEditArea => 'Edit area';

  @override
  String get tableAreaName => 'Area name';

  @override
  String get tableDescription => 'Description';

  @override
  String get tableDisplayOrder => 'Display order';

  @override
  String get tablePickAreaTitle => 'Select area';

  @override
  String get tableSearchAreaHint => 'Search areas';

  @override
  String get tableAllAreas => 'All areas';

  @override
  String get tableNoMatchingArea => 'No matching areas found.';

  @override
  String get tablePrevPage => 'Previous page';

  @override
  String get tableNextPage => 'Next page';

  @override
  String tablePageSummary(int page, int pages, int total) {
    return 'Page $page/$pages • $total results';
  }

  @override
  String get tableCheckCreationTitle => 'Verify creation';

  @override
  String get tableCheckCreationSubmit => 'Verified, allow retry';

  @override
  String get tableCheckCreationBody =>
      'If the item you created is already listed below, close the form to avoid duplicates. Only retry after verifying.';

  @override
  String get tableCheckCreationEmpty =>
      'No matching records found on the server.';

  @override
  String get tableCancelWrongSessionTitle => 'Cancel mistaken session';

  @override
  String get tableOpenSessionTitle => 'Open table session';

  @override
  String get tableEditSessionTitle => 'Edit table session';

  @override
  String get tableConfirmCancelSession => 'Confirm cancellation';

  @override
  String tableTableWithCode(String code) {
    return 'Table $code';
  }

  @override
  String get tableActionNotAllowedState =>
      'The current state does not allow this action.';

  @override
  String get tableCancelWrongSessionNote =>
      'Only cancel sessions opened by mistake. This is not payment or post-payment closing.';

  @override
  String get tableCancelReasonLabel => 'Cancellation reason';

  @override
  String get tableGuestCountLabel => 'Guests';

  @override
  String get tableGuestCountHelper =>
      'May exceed the table\'s seating capacity.';

  @override
  String get tableNoteLabel => 'Note';

  @override
  String get tableAddTable => 'Add table';

  @override
  String get tableEditTableTitle => 'Edit table';

  @override
  String get tableOccupiedEditHint =>
      'Table is occupied: only name and display order can be edited.';

  @override
  String get tableCodeLabel => 'Table code';

  @override
  String get tableNameLabel => 'Table name';

  @override
  String get tableCapacityLabel => 'Capacity';

  @override
  String get tableAreaLabel => 'Area';

  @override
  String get tableAreaAndStatusSeparateHint =>
      'Assigning area and changing status are separate actions.';

  @override
  String get tableUnassignedArea => 'Unassigned';

  @override
  String get tableChoose => 'Select';

  @override
  String get tableConfigStatusLabel => 'Configured status';

  @override
  String get tableStatusActiveShort => 'Active';

  @override
  String get tableDetailTitle => 'Table details';

  @override
  String tableCodePrefix(String code) {
    return 'Code $code';
  }

  @override
  String tableCapacityPeople(int count) {
    return '$count guests';
  }

  @override
  String get tableCreatedLabel => 'Created';

  @override
  String get tableCurrentSessionHeading => 'Current session';

  @override
  String get tableNoOpenSession => 'This table has no open session.';

  @override
  String get tableViewSessionHistory => 'View session history';

  @override
  String get tableOccupied => 'Occupied';

  @override
  String tableOccupiedWithGuests(int count) {
    return 'Occupied · $count guests';
  }

  @override
  String get tableEmpty => 'Available';

  @override
  String get tableTransfer => 'Transfer table';

  @override
  String get tableTransferHistory => 'Transfer history';

  @override
  String get tableMergeTitle => 'Merge / detach tables';

  @override
  String get tableMergeAddButton => 'Merge tables';

  @override
  String get tableMergeDetachButton => 'Detach';

  @override
  String get tableMergePrimaryBadge => 'Primary';

  @override
  String get tableMergeSecondaryBadge => 'Merged';

  @override
  String tableMergeMergedWith(String label) {
    return 'Merged: $label';
  }

  @override
  String tableMergeCurrentTables(int count) {
    return 'Tables in session ($count/10)';
  }

  @override
  String get tableMergeSelectFreeTables => 'Select available tables to merge';

  @override
  String get tableMergeNoFreeTables => 'No available tables to merge.';

  @override
  String get tableMergeMaxReached =>
      'Session reached the maximum of 10 tables.';

  @override
  String tableMergeDetachConfirmTitle(String code) {
    return 'Detach table $code from session?';
  }

  @override
  String get tableMergeDetachPrimaryNote =>
      'This is the primary table. Detaching it will automatically promote the next attached table as the new primary.';

  @override
  String get tableMergeDetachReasonLabel => 'Detach reason (optional)';

  @override
  String tableMergeAttachSuccess(String label) {
    return 'Merged tables: $label';
  }

  @override
  String tableMergeDetachSuccess(String label) {
    return 'Table detached. Current session: $label';
  }

  @override
  String get tableOpenExtraTablesLabel =>
      'Merge additional available tables (optional)';

  @override
  String tableOpenPrimaryHint(String code) {
    return 'Table $code will be the primary table (up to 10 tables per session).';
  }

  @override
  String get tableSessionDetail => 'Session details';

  @override
  String get tableEditSession => 'Edit session';

  @override
  String get tableCancelMistakenOpen => 'Cancel mistaken open';

  @override
  String get tableSessionServing => 'Serving';

  @override
  String get tableSessionClosed => 'Closed';

  @override
  String tableGuestsCount(int count) {
    return '$count guests';
  }

  @override
  String tableOpenedAt(String date) {
    return 'Opened: $date';
  }

  @override
  String tableNotePrefix(String note) {
    return 'Note: $note';
  }

  @override
  String tableClosedAt(String date) {
    return 'Closed: $date';
  }

  @override
  String tableCancelReasonPrefix(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get tableSessionHistoryTitle => 'Session history';

  @override
  String get tableSessionStatusLabel => 'Session status';

  @override
  String get tableAll => 'All';

  @override
  String get tableFilterOpenDate => 'Filter open date';

  @override
  String get tableClearDateFilter => 'Clear date filter';

  @override
  String get tableNewestFirst => 'Newest first';

  @override
  String get tableOldestFirst => 'Oldest first';

  @override
  String get tableReloadHistory => 'Reload history';

  @override
  String get tableNoMatchingSession => 'No matching sessions found.';

  @override
  String get tableQrManageTitle => 'Manage table QR';

  @override
  String get tableQrInstruction =>
      'Print the card and place it on the table. Guests scan it to browse the menu and order at this table.';

  @override
  String get tableQrTechnicalDetails => 'Technical details';

  @override
  String get tableQrTokenLabel => 'Table QR token';

  @override
  String get tableQrPathLabel => 'QR path';

  @override
  String tableQrVersion(int version) {
    return 'QR version: $version';
  }

  @override
  String get tableQrRotateWarningShort =>
      'Rotating the code invalidates previously printed cards.';

  @override
  String get tableQrRotateTitle => 'Rotate QR code?';

  @override
  String get tableQrRotateConfirmBody =>
      'The old QR code will stop working. Previously printed cards will no longer scan and must be reprinted.';

  @override
  String get tableQrRotateButton => 'Rotate QR code';

  @override
  String get tableDeleteConfirmTitle => 'Delete table?';

  @override
  String tableDeleteConfirmBody(String code, String name) {
    return 'Delete $code • $name? The table code remains reserved after deletion. Session history remains viewable.';
  }

  @override
  String get tableDisableTitle => 'Disable table?';

  @override
  String get tableEnableTitle => 'Enable table?';

  @override
  String tableToggleStatusBody(String code, String status) {
    return 'Change $code to $status?';
  }

  @override
  String get tableStatusInactiveLower => 'inactive';

  @override
  String get tableStatusActiveLower => 'active';

  @override
  String get tableNoDescription => 'No description';

  @override
  String get tableDeleteAreaTitle => 'Delete area?';

  @override
  String tableDeleteAreaBody(String name) {
    return 'Delete $name? The area must have no tables, including inactive ones.';
  }

  @override
  String get tableDisableAreaTitle => 'Disable area?';

  @override
  String get tableEnableAreaTitle => 'Enable area?';

  @override
  String tableDisableAreaBody(String name) {
    return 'Disable $name? Cannot disable while the area has open sessions.';
  }

  @override
  String tableEnableAreaBody(String name) {
    return 'Enable $name? Cannot disable while the area has open sessions.';
  }

  @override
  String tableActionsFor(String name) {
    return 'Actions for $name';
  }

  @override
  String get tableOccupiedActionDisabled =>
      'Cannot change while table is occupied';

  @override
  String get tableSectionServing => 'Service';

  @override
  String get tableSessionHistoryShort => 'Session history';

  @override
  String get tableSectionConfig => 'Configuration';

  @override
  String get tableEditInfo => 'Edit info';

  @override
  String get tableAssignOrClearArea => 'Assign / clear area';

  @override
  String get tableManageQrShort => 'Manage QR';

  @override
  String get tableDisableAction => 'Disable table';

  @override
  String get tableEnableAction => 'Enable table';

  @override
  String get tableDeleteAction => 'Delete table';

  @override
  String tableTransferReplayed(String code, String name) {
    return 'Request verified. Session is now at $code • $name.';
  }

  @override
  String tableTransferSuccess(String code, String name) {
    return 'Transferred session to $code • $name.';
  }

  @override
  String get tableTransferRetryPrevious => 'Retry previous request';

  @override
  String get tableTransferConfirm => 'Confirm transfer';

  @override
  String get tableTransferUncertainNotice =>
      'Could not confirm whether the previous transfer succeeded. Target table, version, and reason are locked. Please retry the same request.';

  @override
  String get tableTransferConflictingMutationNotice =>
      'This session has an order creation, edit, or append in progress. Please finish it before transferring.';

  @override
  String tableTransferCurrentTable(String code, String name) {
    return 'Current table: $code • $name';
  }

  @override
  String get tableTransferOpenOnlyNotice =>
      'Only open sessions can be transferred.';

  @override
  String get tableTransferSearchEmpty => 'Search available tables';

  @override
  String get tableTransferSearchHelper => 'Search by table code or name.';

  @override
  String get tableTransferChangeArea => 'Change area';

  @override
  String get tableClearFilterShort => 'Clear filter';

  @override
  String get tableTransferNoAvailableTables =>
      'No suitable available tables right now.';

  @override
  String get tableTransferNoMatchingFilter =>
      'No results match the current filter.';

  @override
  String tableTransferSelected(String code, String name) {
    return 'Selected: $code • $name';
  }

  @override
  String get tableTransferReasonLabel => 'Transfer reason (optional)';

  @override
  String get tableTransferHistoryEmpty =>
      'This session has no transfer history.';

  @override
  String tableTransferActor(String actor) {
    return 'Transferred by: $actor';
  }

  @override
  String tableTransferReasonPrefix(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get tableNoViewPermission =>
      'You do not have permission to view tables.';

  @override
  String get tableTabTables => 'Tables';

  @override
  String get tableTabAreas => 'Areas';

  @override
  String get tableSearchHint => 'Search table code or name';

  @override
  String get tableFilterTitle => 'Table filters';

  @override
  String get tableServiceStatusLabel => 'Service status';

  @override
  String get tableStatusFilterLabel => 'Table status';

  @override
  String get tableSortByLabel => 'Sort by';

  @override
  String get tableSortDisplayOrder => 'Order';

  @override
  String get tableSortCreatedAt => 'Created date';

  @override
  String get tableSortDirectionAsc => 'Ascending';

  @override
  String get tableSortDirectionDesc => 'Descending';

  @override
  String get tableEmptyFilter => 'No tables match the filter.';

  @override
  String tableEmptySearch(String query) {
    return 'No tables match “$query”.';
  }

  @override
  String get tableEmptySearchHint =>
      'Try another code or name, or clear filters.';

  @override
  String get tableClearSearchAndFilter => 'Clear search and filters';

  @override
  String get tableEmptyList => 'No tables yet.';

  @override
  String get tableEmptyListHint =>
      'Add tables so staff can select them when ordering and guests can scan table QR codes.';

  @override
  String tableFooterAllShown(int count) {
    return 'Showing all $count tables';
  }

  @override
  String tableCardCapacity(int count) {
    return 'Seats $count';
  }

  @override
  String get tableAreaFilterTitle => 'Area filters';

  @override
  String get tableAreaEmptyFilter => 'No areas match the filter.';

  @override
  String tableAreaEmptySearch(String query) {
    return 'No areas match “$query”.';
  }

  @override
  String get tableAreaEmptySearchHint => 'Try another name, or clear filters.';

  @override
  String get tableAreaEmptyList => 'No areas yet.';

  @override
  String get tableAreaEmptyListHint =>
      'Group tables by floor or zone for easier lookup.';

  @override
  String tableAreaFooterAllShown(int count) {
    return 'Showing all $count areas';
  }

  @override
  String tableAreaDisplayOrderPrefix(int order) {
    return 'Display order: $order';
  }

  @override
  String get tableDetailShort => 'Details';

  @override
  String get tableDisableAreaAction => 'Disable area';

  @override
  String get tableEnableAreaAction => 'Enable area';

  @override
  String get tableDeleteShort => 'Delete';

  @override
  String get kitchenErrAccessChanged =>
      'Your session or kitchen permissions have changed.';

  @override
  String get kitchenErrBusy =>
      'This order has a pending action. Please complete or check it first.';

  @override
  String get kitchenErrInvalidPage =>
      'Kitchen queue returned an invalid page or status.';

  @override
  String get kitchenErrOrderNotReady =>
      'Order still has pending items; please review the order.';

  @override
  String get kitchenConfirmReadyOrderTitle => 'Mark whole order ready?';

  @override
  String get kitchenConfirmReadyItemTitle => 'Confirm dish is ready?';

  @override
  String get kitchenConfirmReadyOrderBody =>
      'All unfinished items in this order will be marked Ready at once.';

  @override
  String kitchenConfirmReadyItemBody(
    String quantity,
    String unit,
    String name,
  ) {
    return '$quantity $unit · $name\nConfirm completing the full quantity of this line.';
  }

  @override
  String get kitchenNotStartedSuffix => ' (not started)';

  @override
  String get kitchenConfirmChangedNotice =>
      'Data or permissions have changed. Please go back and check.';

  @override
  String get kitchenConfirmReadyOrderAction => 'Confirm order ready';

  @override
  String get kitchenConfirmReadyItemAction => 'Confirm ready';

  @override
  String get kitchenStatusPending => 'Pending';

  @override
  String get kitchenStatusCooking => 'Cooking';

  @override
  String kitchenOrderedAt(String time) {
    return '· ordered $time';
  }

  @override
  String get kitchenReadyToServe => 'Ready to serve';

  @override
  String get kitchenSending => 'Sending…';

  @override
  String get kitchenStartCooking => 'Start cooking';

  @override
  String get kitchenMarkDone => 'Mark ready';

  @override
  String kitchenProgressItems(int ready, int total) {
    return '$ready/$total ready';
  }

  @override
  String get kitchenIncompleteSuffix => ' · Incomplete data';

  @override
  String get kitchenOrderServed => 'Order served';

  @override
  String get kitchenWaitingToServe => 'Waiting to serve';

  @override
  String get kitchenReadyWholeOrder => 'Ready whole order';

  @override
  String get kitchenDelivered => 'Served';

  @override
  String kitchenServingHeader(int dishes, int orders) {
    return 'Waiting to serve · $dishes items, $orders orders';
  }

  @override
  String kitchenWaitedPrefix(String elapsed) {
    return 'Waited $elapsed';
  }

  @override
  String get kitchenSummaryTitle => 'Dishes to cook';

  @override
  String get kitchenSummaryEmpty => 'No pending or cooking dishes.';

  @override
  String kitchenToastOrderReady(String code) {
    return 'Order $code is ready.';
  }

  @override
  String kitchenToastItemServed(String name) {
    return 'Served $name.';
  }

  @override
  String get kitchenToastItemUpdated => 'Dish status updated.';

  @override
  String kitchenToastOrderServed(String where) {
    return 'Served dishes for $where.';
  }

  @override
  String get kitchenNoPermission =>
      'You do not have permission to view the kitchen display, or your current plan does not include it. Please contact a manager.';

  @override
  String kitchenNewItemsToast(int count) {
    return '$count new items arrived in kitchen.';
  }

  @override
  String get kitchenFilterTodo => 'To cook';

  @override
  String get kitchenSearchHint => 'Search dish, order code, table…';

  @override
  String get kitchenSearchTooltip => 'Search dish, order code, table';

  @override
  String get kitchenCloseSearch => 'Close search';

  @override
  String kitchenSoundStatus(String state) {
    return 'Alert sound: $state';
  }

  @override
  String get kitchenOn => 'On';

  @override
  String get kitchenOff => 'Off';

  @override
  String get kitchenReloadQueueTooltip => 'Reload queue';

  @override
  String get kitchenMuteTooltip => 'Mute new item alert';

  @override
  String get kitchenUnmuteTooltip => 'Unmute new item alert';

  @override
  String get kitchenLoadingQueue => 'Loading queue';

  @override
  String get kitchenSyncing => 'Syncing...';

  @override
  String kitchenUpdatedAt(String time) {
    return 'Updated $time';
  }

  @override
  String kitchenLoadingFullQueue(int pages) {
    return 'Loading full queue · $pages pages loaded';
  }

  @override
  String get kitchenIncompleteNotice =>
      'Data is incomplete or stale. Reload before acting on the whole order.';

  @override
  String get kitchenReload => 'Reload';

  @override
  String get kitchenInconsistentNotice =>
      'Some orders changed between pages. Please reload to reconcile.';

  @override
  String get kitchenRetryLoad => 'Retry loading';

  @override
  String kitchenOrderPrefix(String code) {
    return 'Order $code';
  }

  @override
  String get kitchenUpdatingStatus => 'Updating status…';

  @override
  String get kitchenUncertainNotice =>
      'Could not confirm result. Recheck the exact action; reloading current state does not verify this request.';

  @override
  String get kitchenReviewNewData => 'Please review the latest data.';

  @override
  String get kitchenRecheckExactAction => 'Recheck exact action';

  @override
  String get kitchenReviewedNewData => 'Reviewed latest data';

  @override
  String get kitchenEmptyBoard => 'Kitchen is clear. No items in the queue.';

  @override
  String get kitchenEmptyTodo => 'No dishes left to cook.';

  @override
  String kitchenEmptySearch(String query) {
    return 'No dishes match “$query”.';
  }

  @override
  String get kitchenEmptyFilter => 'No matching items in the loaded data.';

  @override
  String kitchenElsewhereShortcut(String status, int count) {
    return '$status has $count items · View';
  }

  @override
  String get kitchenModeItems => 'By item';

  @override
  String get kitchenModeOrders => 'By order';

  @override
  String get orderErrAccessChanged =>
      'Your session or ordering permissions have changed.';

  @override
  String get orderErrBusy => 'An action is already in progress.';

  @override
  String get orderErrValidation => 'Please check the entered information.';

  @override
  String get orderErrNoLongerServing =>
      'The order was closed on another device. Selected items were not sent; please review or discard the add-items cart.';

  @override
  String get orderErrMaxNote => 'Maximum 2000 characters.';

  @override
  String get orderErrMaxLines => 'Maximum 100 item lines.';

  @override
  String get orderErrConcurrentAppend =>
      'The order changed since opening the cart. Reload, reconcile, and confirm using the latest data.';

  @override
  String get orderErrTotalLimit => 'Estimated total exceeds the amount limit.';

  @override
  String get orderErrInvalidResponse =>
      'Order data does not match the request. Please reload.';

  @override
  String get orderErrConcurrentEdit =>
      'The order changed since you started editing. Please check the latest data and reopen the action.';

  @override
  String get orderErrUnverifiedState =>
      'Could not verify order state. Please reload to check.';

  @override
  String get orderErrNoChanges => 'No changes made.';

  @override
  String get orderErrTableSubmitRequired => 'Table orders must use SUBMIT.';

  @override
  String get orderErrInvalidFilter => 'Invalid filter.';

  @override
  String get orderErrMaxSearch => 'Search query max 100 characters.';

  @override
  String get orderErrInvalidTableResponse =>
      'Table data does not match the request.';

  @override
  String get orderErrInconsistentTableSession =>
      'Table and session are out of sync. Please reload.';

  @override
  String get orderErrViewRequiredForOccupiedTable =>
      'You don\'t have permission to view orders, so you can\'t check this occupied table\'s order.';

  @override
  String get orderErrTableOrderNotAllowed =>
      'Missing permission to send orders/open tables, pick menu items, or the table is unavailable.';

  @override
  String get orderErrTableSessionNotOpen =>
      'Table session is no longer available. Please select a table again.';

  @override
  String get orderErrViewRequiredVerify =>
      'Result recorded. Order view permission is required to verify the new status.';

  @override
  String get orderErrPaymentRecheck =>
      'Order reloaded. Please recheck the original payment request to confirm the result.';

  @override
  String get orderErrPaymentUnverified =>
      'Could not verify payment on the order. Please recheck; do not create a new payment.';

  @override
  String get orderErrConcurrentSettlement =>
      'The order has changed. Reload, reconcile, and reopen with the latest data.';

  @override
  String get orderErrSettlementUnverified =>
      'Could not verify the action result. Please check the order before continuing.';

  @override
  String get orderReloadToVerify => 'Reload to verify';

  @override
  String orderViewShortageDishes(int count) {
    return 'View $count dishes short on stock';
  }

  @override
  String get orderOpenWarehouseManagement => 'Open warehouse settings';

  @override
  String get orderQuantityAndNoteTitle => 'Quantity and note';

  @override
  String get orderQuantityLabel => 'Quantity';

  @override
  String get orderItemNoteLabel => 'Item note';

  @override
  String get orderDiscardChanges => 'Discard changes';

  @override
  String get orderApply => 'Apply';

  @override
  String orderCartSemanticsCount(int count) {
    return '$count items in cart';
  }

  @override
  String orderRemovedItem(String name) {
    return 'Removed $name';
  }

  @override
  String get orderUndo => 'Undo';

  @override
  String get orderExitSettlementTitle => 'Payment or completion check required';

  @override
  String get orderExitSettlementAwaitingRefresh =>
      'Payment was recorded. Reload the order to verify its status before leaving.';

  @override
  String get orderExitSettlementUnknown =>
      'Action is in progress or its result is unknown. Reopen payment to check the original request.';

  @override
  String get orderExitBackToCheck => 'Go back to check';

  @override
  String get orderExitTransferTitle => 'Table transfer result unknown';

  @override
  String get orderExitTransferBody =>
      'Reopen table transfer and retry the original request before leaving.';

  @override
  String get orderExitAppendTitle => 'Add-items result unknown';

  @override
  String get orderExitAppendBody =>
      'Recheck using the original add-items request before leaving. Reloading current state does not verify this submission.';

  @override
  String get orderExitCreateTitle => 'Order creation result unknown';

  @override
  String get orderExitCreateBody =>
      'Please wait or recheck using the original request before leaving.';

  @override
  String get orderExitDiscardCartTitle => 'Discard current cart?';

  @override
  String get orderExitDiscardCartBody =>
      'Unsaved items in the cart will be discarded.';

  @override
  String get orderExitKeepCart => 'Keep cart';

  @override
  String get orderExitDiscardCart => 'Discard cart';

  @override
  String get orderMenuNoPermission =>
      'You don\'t have permission to view the menu, so you can\'t select items. Contact your manager for access.';

  @override
  String get orderMenuGroupAll => 'All';

  @override
  String get orderMenuGroupSelected => 'selected';

  @override
  String get orderMenuSearchHint => 'Search dishes…';

  @override
  String orderMenuSearchCountHint(int count) {
    return 'Search $count dishes…';
  }

  @override
  String get orderMenuMoreGroups => 'More groups';

  @override
  String orderMenuSearchEmpty(String query) {
    return 'No dish matching “$query”';
  }

  @override
  String orderMenuSearchEmptyHint(String group) {
    return 'In group “$group”. Try another name or clear search.';
  }

  @override
  String get orderMenuClearSearch => 'Clear search';

  @override
  String get orderMenuEmpty => 'No matching dishes.';

  @override
  String orderMenuShowingAll(int count) {
    return 'Showing all $count dishes';
  }

  @override
  String get orderItemStatusOutOfStock => 'Out of stock';

  @override
  String get orderItemStatusInactive => 'Discontinued';

  @override
  String get orderItemStatusAvailable => 'Available';

  @override
  String get orderItemStatusUnavailable => 'Unavailable';

  @override
  String get orderItemStatusLowStock => 'Low stock';

  @override
  String get orderItemMultipleNotes => 'Multiple notes';

  @override
  String orderItemAddTooltip(String name) {
    return 'Add $name';
  }

  @override
  String orderItemRemoveTooltip(String name) {
    return 'Remove $name';
  }

  @override
  String get orderSheetInCart => 'Already in cart';

  @override
  String get orderSheetAddNewPortion => 'Add new portion';

  @override
  String get orderSheetNoteOptionalLabel => 'Item note (optional)';

  @override
  String get orderSheetNoteHint => 'e.g., less spicy, no onions';

  @override
  String get orderSheetCannotSell =>
      'This item is currently unavailable and cannot be added to the cart.';

  @override
  String orderSheetAddToCart(String amount) {
    return 'Add to cart · $amount';
  }

  @override
  String get orderNoNote => 'No note';

  @override
  String get orderStepMinus => 'Decrease';

  @override
  String get orderStepPlus => 'Increase';

  @override
  String get orderViewIngredients => 'View ingredients';

  @override
  String get orderViewItemStock => 'View item stock';

  @override
  String get orderTabRecipe => 'Recipe';

  @override
  String get orderTabStock => 'Stock';

  @override
  String get orderIngredientStale =>
      'Data from previous load. Order or stock changed; refresh to reconcile.';

  @override
  String get orderIngredientDirectOnly =>
      'Only direct-stock items can be viewed without recipe permission.';

  @override
  String orderRecipeVersion(int version) {
    return 'Version $version';
  }

  @override
  String orderCapturedAt(String time) {
    return 'At $time';
  }

  @override
  String get orderRecipeSnapshotImmutable =>
      'Later recipe edits do not change this snapshot.';

  @override
  String get orderRecipeCheckStockTab =>
      'If this item deducts stock directly, check the Stock tab.';

  @override
  String orderCostSource(String source) {
    return 'Cost source: $source';
  }

  @override
  String orderNeededFor(String quantity, String unit) {
    return 'Required for $quantity $unit';
  }

  @override
  String orderRecipeNorm(String quantity, String unit, String yieldText) {
    return 'Norm $quantity $unit / $yieldText';
  }

  @override
  String orderWastePercent(String percent) {
    return 'waste $percent%';
  }

  @override
  String get orderDirectStockDesc =>
      'Direct stock deduction item, no recipe used.';

  @override
  String get orderAllocReserved => 'Reserved, not yet deducted from stock.';

  @override
  String get orderAllocConsumed => 'Deducted from stock.';

  @override
  String get orderAllocReleased => 'Reservation released.';

  @override
  String get orderAllocNotSubmitted => 'Item not sent to kitchen yet.';

  @override
  String orderAllocReservedAt(String time) {
    return 'Reserved at $time';
  }

  @override
  String orderAllocConsumedAt(String time) {
    return 'Deducted at $time';
  }

  @override
  String orderAllocReleasedAt(String time) {
    return 'Released at $time';
  }

  @override
  String orderWarehousePrefix(String id) {
    return 'Warehouse: $id';
  }

  @override
  String get orderAllocCommittedQty => 'Committed quantities';

  @override
  String get orderViewConsumptionHistory => 'View consumption transactions';

  @override
  String get orderUntrackedInventory => 'Not tracked in inventory';

  @override
  String orderNotePrefix(String note) {
    return 'Note: $note';
  }

  @override
  String get orderLineConfirmOrderFirst =>
      'Confirm the order before changing item status.';

  @override
  String get orderLineCookingNoCancel =>
      'Items being cooked cannot be cancelled.';

  @override
  String get orderLinePaidNoCancel =>
      'Order already has payment so items cannot be cancelled.';

  @override
  String get orderLineOrderChanged =>
      'Order has changed. Close and reopen the item to see its latest status.';

  @override
  String get orderLineNoPermission =>
      'You don\'t have permission for the next step or the feature is unavailable.';

  @override
  String get orderCancelItem => 'Cancel item';

  @override
  String get orderFormDiscardTitle => 'Discard unsaved changes?';

  @override
  String get orderFormDiscardBody =>
      'Unsaved changes in this dialog will be lost.';

  @override
  String get orderFormMetadataTitle => 'Order info';

  @override
  String get orderFormLineTitle => 'Edit item line';

  @override
  String get orderFormCancelTitle => 'Cancel order';

  @override
  String get orderFormCancelLineTitle => 'Cancel item line';

  @override
  String get orderFormConfirmTitle => 'Confirm order';

  @override
  String get orderFormVerificationNotice =>
      'Result changed or unknown. Your draft is preserved. Close the dialog and reload the order to reconcile; do not resubmit automatically.';

  @override
  String get orderCustomerNameLabel => 'Customer name';

  @override
  String get orderPhoneLabel => 'Phone number';

  @override
  String get orderGuestCountLabel => 'Guests';

  @override
  String get orderGuestCountRangeError => 'Enter a number from 1 to 32767';

  @override
  String get orderOrderNoteLabel => 'Order note';

  @override
  String get orderCancelReasonLabel => 'Cancellation reason';

  @override
  String get orderFormConfirmNotice =>
      'Confirming locks order info and saved items. You can still add items; cancelling items after confirmation requires ORDER_CANCEL. Not sent to kitchen or paid yet.';

  @override
  String get orderProcessingEllipsis => 'Processing...';

  @override
  String get orderProcessingUnicode => 'Processing…';

  @override
  String get orderCheckCompletion => 'Check completion';

  @override
  String get orderPaymentRecordedReload => 'Paid · reload';

  @override
  String get orderCheckPayment => 'Check payment';

  @override
  String get orderCompletedBadge => 'Completed';

  @override
  String get orderCompleteOrder => 'Complete order';

  @override
  String get orderNoCompletePermission =>
      'You don\'t have permission to complete orders.';

  @override
  String get orderNeedServePermission =>
      'Permission to mark all items served is required before completing.';

  @override
  String get orderPaidMismatch =>
      'Paid amount does not match order total. Reload to reconcile.';

  @override
  String get orderPayBill => 'Pay bill';

  @override
  String get orderConfirmBeforePay => 'Confirm the order before paying.';

  @override
  String get orderInvalidTotalToPay =>
      'Order does not have a valid payable amount.';

  @override
  String get orderReloadToReconcile => 'Reload order to reconcile';

  @override
  String get orderRecheckPayment => 'Recheck payment';

  @override
  String get orderReconciledReopenPay => 'Reconciled · reopen payment';

  @override
  String orderReceivedAmount(String amount) {
    return 'Received $amount';
  }

  @override
  String get orderPaymentTitle => 'Payment';

  @override
  String get orderPaymentMethodSection => 'Payment method';

  @override
  String get orderCashGivenLabel => 'Cash received';

  @override
  String get orderCashGivenHelper =>
      'Leave blank if the customer paid the exact amount.';

  @override
  String get orderCashExact => 'Exact';

  @override
  String get orderTransferRefLabel => 'Transfer reference';

  @override
  String get orderTransferRefPrefilledHelper =>
      'Prefilled with transfer content. You may replace it with the bank transaction ID.';

  @override
  String get orderTransferRefHelper =>
      'Enter the reconciled bank transaction reference.';

  @override
  String get orderTransferRefRequired =>
      'Please enter the reconciled reference code.';

  @override
  String get orderPaymentUnknownNote =>
      'Payment result is unknown. Do not charge again. Recheck or retry the exact original request.';

  @override
  String get orderPaymentAwaitingRefreshNote =>
      'Payment recorded. Could not load the updated order status; please reload, do not pay again.';

  @override
  String orderReceiptPrefix(String code) {
    return 'Receipt: $code';
  }

  @override
  String get orderPaymentNeedsReviewNote =>
      'Order data or status has changed. Reload and reconcile before starting a new payment.';

  @override
  String get orderPaymentChangedNote =>
      'Order changed since opening payment. Close and reopen to check the latest amount, status, and version.';

  @override
  String get orderRecheckCompletion => 'Recheck completion';

  @override
  String get orderReconciledClose => 'Reconciled · close';

  @override
  String get orderConfirmCompletion => 'Confirm completion';

  @override
  String get orderCompleteUnservedNote =>
      'Confirm that all non-cancelled items have been served? Once confirmed, items will be marked Served before completing the order.';

  @override
  String get orderCompleteDineInPrompt =>
      'Confirm full payment and all items served. Completing the order will also free this session\'s table.';

  @override
  String get orderCompleteTakeawayPrompt =>
      'Confirm full payment and all items served to complete the order.';

  @override
  String get orderServingUnknownNote =>
      'Could not confirm marking items served. Reload the order to reconcile before continuing.';

  @override
  String get orderCompleteUnknownNote =>
      'Could not confirm order completion. Reload the order to check.';

  @override
  String get orderServedBeforeCompleteNote =>
      'Items have been marked served. If completion did not succeed, served status is kept; reconcile before completing again.';

  @override
  String get orderCompleteChangedNote =>
      'Order has changed. Close and reopen after reviewing the latest data.';

  @override
  String get orderCompleteNeedsReviewNote =>
      'Please reload and check the order status before retrying.';

  @override
  String orderCashShort(String amount) {
    return 'Short: $amount';
  }

  @override
  String orderCashChange(String amount) {
    return 'Change due: $amount';
  }

  @override
  String orderCodeChip(String code) {
    return 'Order $code';
  }

  @override
  String get orderAmountDueLabel => 'Amount due';

  @override
  String get orderAmountDueHint =>
      'Only confirm after receiving the full amount from the customer.';

  @override
  String get orderQrLoadError => 'Could not load transfer QR code.';

  @override
  String get orderQrNotConfigured =>
      'No bank transfer account is configured yet, so no QR code is available. You can still accept transfers and record the reference normally.';

  @override
  String get orderQrGenerating => 'Generating transfer QR code…';

  @override
  String get orderQrBankLabel => 'Bank';

  @override
  String get orderQrAccountNumberLabel => 'Account no.';

  @override
  String get orderQrAccountNameLabel => 'Account holder';

  @override
  String get orderQrAmountLabel => 'Amount';

  @override
  String get orderQrContentLabel => 'Reference';

  @override
  String get orderQrZoomSemantics => 'Enlarge QR code for customer to scan';

  @override
  String get orderQrZoomHint => 'Tap the code to enlarge for scanning.';

  @override
  String get orderQrAmountMismatch =>
      'The QR amount differs from the amount due. Reload the order before letting the customer scan.';

  @override
  String get orderQrSemanticLabel => 'VietQR transfer code';

  @override
  String orderQrCopied(String label) {
    return 'Copied $label.';
  }

  @override
  String orderQrCopyTooltip(String label) {
    return 'Copy $label';
  }

  @override
  String orderQrContentPrefix(String content) {
    return 'Reference: $content';
  }

  @override
  String get orderShortageTitle => 'Insufficient ingredients';

  @override
  String get orderShortageSingle => 'Not enough stock for the dish below.';

  @override
  String orderShortageMultiple(int count) {
    return 'Not enough stock for the $count dishes below.';
  }

  @override
  String get orderShortageNothingSent =>
      'Nothing was sent; your selected items remain unchanged.';

  @override
  String get orderShortageGotIt => 'Got it';

  @override
  String get orderShortageEditCart => 'Edit cart';

  @override
  String orderShortageReduceChip(String amount) {
    return 'Reduce $amount';
  }

  @override
  String get orderShortageSoldOutChip => 'Sold out';

  @override
  String get orderShortageInsufficientChip => 'Insufficient';

  @override
  String orderShortageOrdered(String amount) {
    return 'Ordered $amount';
  }

  @override
  String orderShortageCanMake(String ordered, String amount) {
    return '$ordered · max available $amount';
  }

  @override
  String orderShortageOutOfStockSummary(String ordered) {
    return '$ordered · out of stock';
  }

  @override
  String orderShortageInsufficientSummary(String ordered) {
    return '$ordered · insufficient stock';
  }

  @override
  String get orderShortageRemoveDishHint => 'Remove this dish from the order.';

  @override
  String get orderShortageReduceAnyHint => 'You may reduce any portion.';

  @override
  String orderShortageSharedWithHint(String dishes) {
    return 'Shares ingredients with $dishes; reducing those also helps.';
  }

  @override
  String get orderShortageMayShareHint =>
      'May share ingredients with other dishes in the order; reducing those also helps.';

  @override
  String orderShortagePortionIndex(int index) {
    return 'Portion $index';
  }

  @override
  String orderShortageMissingIngredient(String name) {
    return 'Short on $name';
  }

  @override
  String orderShortageIngredientDetail(String available, String required) {
    return ': $available left · order needs $required';
  }

  @override
  String get orderTakeawayStageWaiting => 'Pending';

  @override
  String get orderTakeawayStageCooking => 'Preparing';

  @override
  String get orderTakeawayStageHandover => 'Handover / Pay';

  @override
  String get orderTakeawayActionConfirm => 'Confirm';

  @override
  String get orderTakeawayActionAppend => 'Add items';

  @override
  String get orderTakeawayActionPay => 'Pay';

  @override
  String get orderTakeawayActionComplete => 'Hand over & complete';

  @override
  String get orderTakeawayJustOrdered => 'Just ordered';

  @override
  String orderTakeawayWaitedMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String orderTakeawayWaitedHours(int hours) {
    return '$hours hr';
  }

  @override
  String orderTakeawayWaitedHoursMinutes(int hours, int minutes) {
    return '$hours hr $minutes min';
  }

  @override
  String get orderTakeawayConfirmInvalid =>
      'Order has no items or its status changed. Open the order to check.';

  @override
  String get orderTakeawayPayInvalid => 'Order is no longer awaiting payment.';

  @override
  String get orderTakeawayCompleteInvalid =>
      'Order is not ready for completion. Open the order to check.';

  @override
  String get orderTakeawayAppendInvalid =>
      'Order is already paid or closed and cannot add items.';

  @override
  String get orderWalkInCustomer => 'Walk-in';

  @override
  String get orderTakeawayDraftCreated => 'Draft order created';

  @override
  String get orderTakeawayOrderCompleted => 'Order completed';

  @override
  String get orderTakeawaySentToKitchen => 'Order sent to kitchen';

  @override
  String orderCustomerPrefix(String name) {
    return 'Customer: $name';
  }

  @override
  String get orderTakeawayDraftNotice =>
      'Draft order has not been sent to the kitchen. Open the order to confirm when ready.';

  @override
  String get orderTakeawayPayNow => 'Pay now';

  @override
  String get orderTakeawayOpenToConfirm => 'Open to confirm';

  @override
  String get orderTakeawayCreateAnother => 'New order';

  @override
  String get orderTakeawayBackToBoard => 'Back to takeaway board';

  @override
  String get orderViewDetail => 'View order details';

  @override
  String get orderNoViewPermission =>
      'You don\'t have permission to view orders.';

  @override
  String get orderNoViewPermissionHint =>
      'Contact the owner or manager for access.';

  @override
  String get orderCreateTakeawayTooltip => 'Create takeaway order';

  @override
  String get orderNewOrder => 'New order';

  @override
  String get orderTakeawayEmptyBoard => 'No active takeaway orders.';

  @override
  String get orderTakeawayViewHistory => 'View takeaway history';

  @override
  String orderTakeawayActiveCount(int count) {
    return '$count active orders';
  }

  @override
  String get orderTakeawayLoading => 'Loading orders…';

  @override
  String orderTakeawayUpdatedAt(String time) {
    return 'Updated $time';
  }

  @override
  String get orderMoreActions => 'More actions';

  @override
  String get orderTakeawayHistoryTitle => 'Takeaway order history';

  @override
  String get orderHistoryShort => 'History';

  @override
  String get orderTakeawayReloadTooltip => 'Reload takeaway orders';

  @override
  String orderTakeawayStageEmpty(String stage) {
    return 'No $stage orders.';
  }

  @override
  String orderTakeawayStageElsewhere(String stage, int count) {
    return '$stage has $count orders · View';
  }

  @override
  String get orderOccupancyAll => 'All';

  @override
  String get orderOccupancyInUse => 'In use';

  @override
  String get orderOccupancyAvailable => 'Available';

  @override
  String orderQrRequestsCount(int count) {
    return 'QR Requests ($count)';
  }

  @override
  String get orderQrNotSynced => 'QR not synced';

  @override
  String orderQrNewArrivals(int count) {
    return '$count new QR requests';
  }

  @override
  String get orderAllAreas => 'All areas';

  @override
  String get orderReloadBills => 'Reload bills';

  @override
  String get orderTableInUseNoOrder => 'In use · No order';

  @override
  String get orderTableInconsistent => 'Sync session/order';

  @override
  String get orderTableUnconfirmed => 'Unconfirmed';

  @override
  String get orderTableInUse => 'In use';

  @override
  String get orderCardTotalLabel => 'Total';

  @override
  String orderTotalPrefix(String amount) {
    return 'Total: $amount';
  }

  @override
  String get orderLoadingBill => 'Loading bill…';

  @override
  String get orderBillUnavailable => 'Bill unavailable';

  @override
  String get orderNoPermissionViewOrder => 'No permission to view order';

  @override
  String orderAreaInactiveSuffix(String subtitle) {
    return '$subtitle\nArea inactive';
  }

  @override
  String get orderNoMatchingTables => 'No matching tables.';

  @override
  String get orderTakeawayNoneWaiting => 'No pending orders';

  @override
  String orderTakeawayWaitingCount(int count) {
    return '$count pending orders';
  }

  @override
  String get orderTakeawayQuantityPrefix => 'Qty:';

  @override
  String get orderTakeawayOrderUnit => 'Orders';

  @override
  String get orderTakeawayStatusWaiting => 'Waiting';

  @override
  String get orderTakeawayStatusInProgress => 'In progress';

  @override
  String get orderTakeawayStatusEmpty => 'No orders';

  @override
  String orderGuestsCount(int count) {
    return '$count guests';
  }

  @override
  String orderSeatedDuration(String duration) {
    return 'seated $duration';
  }

  @override
  String orderQrNewCountBadge(int count) {
    return 'QR · $count new';
  }

  @override
  String orderSeatedGuestsAndTime(int guests, String duration) {
    return '$guests guests · $duration';
  }

  @override
  String get orderInvalidTableSessionRef =>
      'Invalid table/session reference. Provide only one.';

  @override
  String get orderReselectTable => 'Reselect table';

  @override
  String get orderGuestCountIntegerError =>
      'Guest count must be a whole number.';

  @override
  String get orderTableHasServingTitle => 'Table already has an active order';

  @override
  String orderTableHasServingBody(String code, String total) {
    return '$code\nTotal: $total\nYour draft cart is kept and will not be converted to add-items.';
  }

  @override
  String get orderKeepCartBack => 'Keep cart, go back';

  @override
  String get orderUseNewTableStateTitle => 'Use updated table state?';

  @override
  String get orderUseNewTableStateBody =>
      'There is no active order now. Keep your cart and submit a new request?';

  @override
  String get orderTakeawayNameHint => 'Customer name (for pickup call)';

  @override
  String get orderHidePhoneAndNote => 'Hide phone & note';

  @override
  String get orderAddPhoneAndNote => 'Add phone & note';

  @override
  String get orderRemoveItem => 'Remove';

  @override
  String orderCartStepMinusTooltip(String name) {
    return 'Decrease $name in cart by 1';
  }

  @override
  String orderCartStepPlusTooltip(String name) {
    return 'Increase $name in cart by 1';
  }

  @override
  String get orderQuantitySlashNote => 'Qty / note';

  @override
  String get orderCustomerInfoTitle => 'Customer info';

  @override
  String get orderOptionalLabel => 'Optional';

  @override
  String get orderNotEntered => 'Not entered';

  @override
  String get orderCustomerNameOptional => 'Customer name (optional)';

  @override
  String get orderPhoneOptional => 'Phone number (optional)';

  @override
  String get orderGuestCountOptional => 'Guests (optional)';

  @override
  String orderItemsCount(int count) {
    return '$count items';
  }

  @override
  String get orderSubtotalSuffix => ' · Subtotal';

  @override
  String get orderSendingOrder => 'Sending…';

  @override
  String get orderSendOrder => 'Send order';

  @override
  String get orderNoSubmitTableDraftHint =>
      'You don\'t have permission to send orders or open tables, but you can still save a draft.';

  @override
  String get orderNoSubmitDraftHint =>
      'You don\'t have permission to send orders, but you can still save a draft.';

  @override
  String get orderCreateDraft => 'Save draft';

  @override
  String get orderViewCart => 'View order';

  @override
  String get orderStatusServing => 'Serving';

  @override
  String get orderStatusNotSent => 'Not sent';

  @override
  String get orderCartEmpty => 'No items selected.';

  @override
  String get orderCartEmptyWideHint => 'Tap + on a dish on the left to add.';

  @override
  String get orderPickItems => 'Menu';

  @override
  String get orderSelectedItemsHeader => 'SELECTED ITEMS';

  @override
  String get orderSaveDraftMenu => 'Save draft (not sent to kitchen)';

  @override
  String get orderCheckTableMenu => 'Check table';

  @override
  String get orderRefreshMenu => 'Refresh menu';

  @override
  String get orderCartTab => 'Cart';

  @override
  String get orderSessionHistoryTab => 'Session history';

  @override
  String get orderRecheckSubmission => 'Recheck this submission';

  @override
  String get orderCheckTableOrders => 'Check table orders';

  @override
  String get orderKeyConflictNotice =>
      'This submission conflicts with an earlier request with different contents. Do not resend; ask a manager to check the order.';

  @override
  String get orderCreateUncertainNotice =>
      'Could not confirm whether the order was created. Cart is locked; retrying keeps the same request and key.';

  @override
  String get orderAppendDiscardTitle => 'Discard add-items cart?';

  @override
  String get orderAppendDiscardBody =>
      'Selected items have not been sent and will be discarded.';

  @override
  String get orderAppendTitle => 'Add items';

  @override
  String get orderAppendEmpty => 'No additional items selected.';

  @override
  String orderAppendPreviewTotal(String amount) {
    return 'Estimated new items total: $amount';
  }

  @override
  String get orderAppendBackendPriceNote =>
      'Final prices and totals come from the server. Saved items remain unchanged.';

  @override
  String orderAppendCartCount(int count) {
    return 'Add-items ($count)';
  }

  @override
  String get orderRecheckAppend => 'Recheck add-items request';

  @override
  String get orderAppendUncertainNotice =>
      'Result unknown. Cart is locked; recheck the exact original request.';

  @override
  String get orderLoadCurrentState => 'Load current order';

  @override
  String get orderAppendReviewRequiredSnack =>
      'Latest data is required and the order must still allow adding items.';

  @override
  String get orderReconciledUseLatest => 'Reconciled, use latest data';

  @override
  String orderSubtotalPrefix(String amount) {
    return 'Subtotal: $amount';
  }

  @override
  String get orderViewAppendItems => 'View added items';

  @override
  String get orderSendAppendItems => 'Send added items';

  @override
  String get orderProvisionalBillTitle => 'Provisional bill';

  @override
  String orderCodeAndStatus(String code, String status) {
    return 'Order: $code · $status';
  }

  @override
  String orderTimePrefix(String time) {
    return 'Time: $time';
  }

  @override
  String get orderTotalPaymentLabel => 'Total due:';

  @override
  String get orderProvisionalBillDisclaimer =>
      'Provisional view does not change order status or issue an official invoice.';

  @override
  String get orderNoData => 'No order data.';

  @override
  String get orderEditInfo => 'Edit info';

  @override
  String get orderTransferPending => 'Resolve pending table transfer';

  @override
  String get orderTransferTable => 'Transfer table';

  @override
  String get orderAppendUncertainBanner =>
      'Add-items result is unknown. Do not send a new request.';

  @override
  String get orderTransferUncertainBanner =>
      'Table transfer result is unknown. Do not create a new request.';

  @override
  String get orderReopenTransfer => 'Reopen transfer request';

  @override
  String orderServiceTypePrefix(String type) {
    return 'Type: $type';
  }

  @override
  String orderGuestCountPrefix(int count) {
    return 'Guests: $count';
  }

  @override
  String orderCreatedPrefix(String time) {
    return 'Created: $time';
  }

  @override
  String orderPhonePrefix(String phone) {
    return 'Phone: $phone';
  }

  @override
  String orderSessionPrefix(String id) {
    return 'Session: $id';
  }

  @override
  String orderCancelReasonPrefix(String reason) {
    return 'Cancel reason: $reason';
  }

  @override
  String orderItemsListTitle(int count) {
    return 'Items ($count)';
  }

  @override
  String orderSubtotalLine(String amount) {
    return 'Subtotal: $amount';
  }

  @override
  String orderDiscountLine(String amount) {
    return 'Discount: $amount';
  }

  @override
  String orderTaxLine(String amount) {
    return 'Tax: $amount';
  }

  @override
  String orderServiceChargeLine(String amount) {
    return 'Service charge: $amount';
  }

  @override
  String orderPaidLine(String amount) {
    return 'Paid: $amount';
  }

  @override
  String orderRemainingLine(String amount) {
    return 'Remaining: $amount';
  }

  @override
  String get orderSubtotalLabel => 'Subtotal';

  @override
  String get orderDiscountLabel => 'Discount';

  @override
  String get orderTaxLabel => 'Tax';

  @override
  String get orderServiceChargeLabel => 'Service charge';

  @override
  String get orderPaidLabel => 'Paid';

  @override
  String get orderRemainingLabel => 'Remaining';

  @override
  String orderLineDiscountNote(String amount) {
    return 'Discount $amount';
  }

  @override
  String get orderOpenAppendCart => 'Open add-items cart';

  @override
  String get orderCreateNewOrder => 'New order';

  @override
  String get orderProvisionalBillBtn => 'Provisional';

  @override
  String get orderListSearchHint => 'Search by order code (e.g., OD-001)...';

  @override
  String get orderListFilterTitle => 'Order filters';

  @override
  String get orderListStatusFilter => 'Order status';

  @override
  String get orderListStatusAll => 'All statuses';

  @override
  String get orderListTypeFilter => 'Order type';

  @override
  String get orderListTypeAll => 'All types';

  @override
  String get orderListSortBy => 'Sort by';

  @override
  String get orderListSortCreated => 'Created time';

  @override
  String get orderListSortUpdated => 'Updated';

  @override
  String get orderListSortCode => 'Order code';

  @override
  String get orderListSortTotal => 'Total amount';

  @override
  String get orderListDirection => 'Sort order';

  @override
  String get orderListDirDesc => 'Newest / highest first';

  @override
  String get orderListDirAsc => 'Oldest / lowest first';

  @override
  String get orderListSessionBanner =>
      'Session order history. Place dine-in orders from the Order screen.';

  @override
  String get orderListEmpty => 'No matching orders.';

  @override
  String orderListShowingAll(int count) {
    return 'Showing all $count orders';
  }

  @override
  String get overviewTodayRevenue => 'Today\'s revenue';

  @override
  String get overviewViewDetail => 'View details';

  @override
  String get overviewLiveNow => 'Live now';

  @override
  String get overviewTodayPrefix => 'Today, ';

  @override
  String overviewUpdatedAt(String time) {
    return ' · Updated $time';
  }

  @override
  String get overviewCollectedAmount => 'Collected';

  @override
  String overviewSuccessfulPayments(int count) {
    return '$count successful payments';
  }

  @override
  String get overviewCompletedOrders => 'Completed orders';

  @override
  String get overviewOrderUnit => 'orders';

  @override
  String overviewCreatedOrders(int count) {
    return 'Created $count orders';
  }

  @override
  String get overviewAvgOrderValue => 'Avg / order';

  @override
  String get overviewCancelledOrders => 'Cancelled orders';

  @override
  String overviewRevenueLoadFailed(String message) {
    return 'Could not load revenue. $message';
  }

  @override
  String get overviewLoadingValue => 'loading';

  @override
  String get overviewServingTables => 'Serving tables';

  @override
  String get overviewNoPermission => 'No access';

  @override
  String get overviewOpenOrderMap => 'Open table map';

  @override
  String get overviewTakeawayWaiting => 'Pending takeaway orders';

  @override
  String get overviewOpenTakeawayBoard => 'Open takeaway board';

  @override
  String get overviewQrPending => 'Pending QR requests';

  @override
  String get overviewNotSynced => 'Not synced';

  @override
  String get overviewApproveInOrder => 'Approve in Order';

  @override
  String get overviewLowStockIngredients => 'Low-stock ingredients';

  @override
  String get overviewOpenLowStockList => 'Open low-stock list';

  @override
  String get qrErrRejectReasonLength =>
      'Enter a rejection reason (1 to 1000 characters).';

  @override
  String get qrErrInvalidResponse =>
      'Could not verify QR action result. Reload the request before continuing.';

  @override
  String qrSelectItemsTitle(int accepted, int total) {
    return 'Select items · $accepted/$total items';
  }

  @override
  String get qrSelectItemsHint =>
      'Uncheck items the kitchen cannot make. The guest will see your reason.';

  @override
  String get qrAcceptAllAvailable => 'Accept all available items';

  @override
  String get qrAcceptedSubtotal => 'Accepted subtotal';

  @override
  String get qrGuestSubmittedPrice => 'Guest submitted price';

  @override
  String qrExcludedSummary(int count) {
    return 'Excluding $count items · guest will see reasons';
  }

  @override
  String get qrAcceptDish => 'Accept item';

  @override
  String get qrRejectDish => 'Exclude item';

  @override
  String qrRejectDishReasonLabel(String name) {
    return 'Reason for excluding $name';
  }

  @override
  String get qrGuestWillSeeReason => 'The guest will see this reason';

  @override
  String qrGuestPrefix(String id) {
    return 'Guest · $id';
  }

  @override
  String qrTablePrefix(String id) {
    return 'Table $id';
  }

  @override
  String get qrInboxAllTitle => 'QR requests';

  @override
  String get qrInboxTakeawayTitle => 'Takeaway QR requests';

  @override
  String get qrInboxTableTitle => 'Table QR requests';

  @override
  String qrInboxFilterWithCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String qrInboxTableNamedTitle(String name) {
    return 'QR Requests · $name';
  }

  @override
  String get qrInboxCloseTooltip => 'Close QR requests';

  @override
  String get qrInboxTakeawayDesc =>
      'Guests are waiting for approval. Items have not been sent to the kitchen.';

  @override
  String get qrInboxTableDesc =>
      'Guests are waiting for approval. Items have not been added to the bill or sent to the kitchen.';

  @override
  String qrInboxPendingCount(int count) {
    return '$count pending requests';
  }

  @override
  String get qrInboxReload => 'Reload requests';

  @override
  String get qrInboxOpenTable => 'Open table';

  @override
  String get qrInboxStaleNotice =>
      'Showing data from the previous load. Reload before reconciling.';

  @override
  String get qrInboxEmpty => 'No pending QR requests.';

  @override
  String get qrStatusPending => 'Pending';

  @override
  String get qrStatusApproved => 'Approved';

  @override
  String get qrStatusRejected => 'Rejected';

  @override
  String get qrStatusCancelled => 'Cancelled';

  @override
  String qrSentAt(String time) {
    return 'Sent at $time';
  }

  @override
  String qrTakeawayPhone(String phone) {
    return 'Takeaway · Phone $phone';
  }

  @override
  String qrEstimatedSubtotal(String amount) {
    return 'Estimated subtotal: $amount';
  }

  @override
  String get qrViewAndApprove => 'View & approve';

  @override
  String qrTakeawayBannerCount(int count) {
    return '$count pending QR requests';
  }

  @override
  String get qrBadgeNew => 'New';

  @override
  String get qrTakeawayWaitingConfirm => 'Guests are waiting for confirmation';

  @override
  String get qrTakeawayLoadFailed => 'Could not load takeaway QR requests.';

  @override
  String get qrViewAction => 'View';

  @override
  String get qrTakeawayReloadTooltip => 'Reload takeaway QR requests';

  @override
  String get qrReviewTakeawayTitle => 'Takeaway QR';

  @override
  String qrReviewTakeawayNamedTitle(String name) {
    return 'Takeaway QR · $name';
  }

  @override
  String qrReviewTableTitle(String table) {
    return 'QR · $table';
  }

  @override
  String get qrReviewCloseTooltip => 'Close QR details';

  @override
  String get qrReviewInfoTitle => 'Request info';

  @override
  String get qrReviewCodeLabel => 'Code';

  @override
  String get qrReviewSentAtLabel => 'Sent at';

  @override
  String get qrReviewExpiresLabel => 'Expires';

  @override
  String get qrReviewPickupNameLabel => 'Pickup name';

  @override
  String get qrReviewGuestLabel => 'Guest';

  @override
  String get qrReviewPhoneLabel => 'Phone';

  @override
  String get qrReviewNoteLabel => 'Note';

  @override
  String get qrReviewPriceChanged =>
      'Prices have changed since the guest submitted. Please confirm with the guest before approving.';

  @override
  String qrReviewRequestedItemsTitle(int count) {
    return 'Requested items ($count)';
  }

  @override
  String get qrReviewSubmittedPriceLabel => 'Submitted price';

  @override
  String get qrReviewApprovedAmountLabel => 'Approved';

  @override
  String get qrReviewActionSectionTitle => 'Action on approval';

  @override
  String get qrReviewActionLabel => 'Action';

  @override
  String get qrReviewActionNewTakeaway =>
      'Create new takeaway order and send to kitchen';

  @override
  String get qrReviewActionOpenSession =>
      'Open new table session and create order';

  @override
  String get qrReviewActionNewOrder => 'Create order for current table session';

  @override
  String get qrReviewActionAppendOrder =>
      'Add items to current order (keep existing items)';

  @override
  String get qrReviewSessionLabel => 'Session';

  @override
  String get qrReviewCurrentOrderLabel => 'Current order';

  @override
  String get qrReviewNoPriorSessionWarn =>
      'No table session existed when submitted. Verify this request belongs to the current guests.';

  @override
  String get qrReviewExpiredWarn =>
      'Request has expired and cannot be approved.';

  @override
  String get qrReviewLocalBlockedWarn =>
      'Another action is in progress on this order or table session. Please check again later.';

  @override
  String get qrReviewNoPermissionWarn =>
      'You don\'t have the required permissions or feature to approve this request.';

  @override
  String get qrReviewConfirmPartialTakeaway =>
      'Verified accepted items, prices, and pickup name';

  @override
  String get qrReviewConfirmFullTakeaway =>
      'Verified items, prices, and pickup name';

  @override
  String get qrReviewConfirmPartialOpenSession =>
      'Verified accepted items, prices, and guest; agree to open session';

  @override
  String get qrReviewConfirmFullOpenSession =>
      'Verified items, prices, and guest; agree to open session';

  @override
  String get qrReviewConfirmPartialSession =>
      'Verified accepted items, prices, and table session';

  @override
  String get qrReviewConfirmFullSession =>
      'Verified items, prices, and table session';

  @override
  String get qrReviewRejectReasonLabel => 'Rejection reason';

  @override
  String get qrReviewRejectReasonHint =>
      'e.g., Item temporarily sold out, sorry';

  @override
  String qrReviewRejectReasonPrefix(String reason) {
    return 'Rejection reason: $reason';
  }

  @override
  String get qrReviewUncertainWarn =>
      'Result unknown. Reload this exact request to check; do not resend or create a duplicate order.';

  @override
  String get qrReviewNeedsReloadWarn =>
      'Reload the request, review changes, and confirm again before submitting.';

  @override
  String get qrReviewReloadBtn => 'Reload QR request';

  @override
  String get qrReviewConfirmRejectBtn => 'Confirm rejection';

  @override
  String get qrReviewRejectBtn => 'Reject request';

  @override
  String get qrReviewApprovedPartialSnack =>
      'Partially approved QR request; guest will see exclusion reasons.';

  @override
  String get qrReviewApprovedTakeawaySnack =>
      'Approved and created takeaway order.';

  @override
  String get qrReviewApprovedTableSnack =>
      'Approved QR request and updated order.';

  @override
  String qrReviewApprovePartialBtn(int accepted, int total) {
    return 'Approve $accepted/$total items';
  }

  @override
  String get qrReviewApproveBtn => 'Approve request';

  @override
  String qrReviewExcludedPrefix(String reason) {
    return 'Excluded: $reason';
  }

  @override
  String get qrMsgDraftNotSubmitted =>
      'Table order is not confirmed yet. Confirm it via staff flow then reload the QR request.';

  @override
  String get qrMsgExpired => 'QR request has expired.';

  @override
  String get qrMsgSessionChanged =>
      'Table session changed. Cannot attach an old request to new guests.';

  @override
  String get qrMsgCheckoutInProgress =>
      'Table is checking out; cannot accept more items.';

  @override
  String get qrMsgUnavailable =>
      'Table QR or ordering entitlement is no longer valid.';

  @override
  String get qrMsgContextChanged =>
      'Prices, availability, or table context changed. Reload and confirm again.';

  @override
  String get qrMsgLineUnavailable =>
      'An item just ran out. Reloaded; review excluded items and approve again.';

  @override
  String get qrMsgApprovalEmpty =>
      'All items were excluded. Reject the request instead of approving.';

  @override
  String get qrMsgExcludedInvalid =>
      'Excluded items list does not match the request. Reload and select again.';

  @override
  String get qrMsgConcurrentUpdate =>
      'QR request was updated. Reload to review.';

  @override
  String get qrMsgNotFound =>
      'QR request not found or you don\'t have permission to view it.';

  @override
  String get qrMsgInvalidTransition =>
      'QR request was already processed or is no longer pending. Reload to check.';

  @override
  String get qrMsgForbidden =>
      'You don\'t have permission to approve this request.';

  @override
  String get qrMsgOrderingDisabled =>
      'QR ordering has been disabled for this restaurant.';

  @override
  String get qrMsgFinancialObligations =>
      'Table is checking out or has payment obligations; cannot accept more items.';

  @override
  String get qrMsgAllUnavailable =>
      'All items are out of stock or discontinued; request can only be rejected.';

  @override
  String get qrMsgNotEligible =>
      'Request is not currently eligible for approval.';

  @override
  String qrMsgUnhandledCode(String code) {
    return 'Could not process request ($code).';
  }

  @override
  String get qrUnavailNotInMenu => 'Removed from menu';

  @override
  String get qrUnavailNotForSale => 'Unavailable';

  @override
  String get staffErrNoCreatePermission =>
      'No permission to create staff with this role.';

  @override
  String get staffErrInvalidInfo => 'Invalid staff information.';

  @override
  String get staffErrSessionChanged => 'Your session has changed.';

  @override
  String get staffErrUnknown => 'Unknown error';

  @override
  String get staffErrNoUpdatePermission =>
      'No permission to edit this staff member.';

  @override
  String get staffErrInvalidRole => 'Invalid role.';

  @override
  String get staffErrNoChanges => 'No changes to save.';

  @override
  String get staffErrNoStatusPermission =>
      'No permission to change this staff member\'s status.';

  @override
  String get staffErrReasonRequired =>
      'Reason is required (max 500 characters).';

  @override
  String get staffErrDeleteNotReady => 'Staff deletion is not available yet.';

  @override
  String get staffErrNoDeletePermission =>
      'No permission to delete this staff member.';

  @override
  String get staffErrReasonMax => 'Reason max 500 characters.';

  @override
  String get staffErrNoPermManage =>
      'No permission to manage staff permissions.';

  @override
  String get staffErrInvalidPermTarget => 'Invalid permission target or data.';

  @override
  String get staffErrPermNotReady =>
      'Staff permission config not loaded or no permission to save.';

  @override
  String get staffErrPermMismatch =>
      'Response data does not match this staff member.';

  @override
  String get staffPermSaveSuccess => 'Permissions updated successfully!';

  @override
  String get staffSaveSuccess => 'Staff changes saved.';

  @override
  String staffDeleteSuccess(String name) {
    return 'Permanently deleted staff \"$name\".';
  }

  @override
  String get staffProtectedSelf =>
      'Your own account: cannot change your own role, status, or permissions.';

  @override
  String get staffProtectedOwner => 'Owner: account is protected.';

  @override
  String get staffProtectedSuperAdmin => 'System admin: account is protected.';

  @override
  String get staffProtectedManager =>
      'Only the owner can manage manager accounts.';

  @override
  String get staffProtectedNoRight =>
      'You don\'t have permission to manage this account.';

  @override
  String get staffProtectedCustomRole => 'Custom role: cannot edit here.';

  @override
  String get staffErrLoadDetail => 'Could not load staff details.';

  @override
  String get staffNoAccess =>
      'You don\'t have permission to access staff management.';

  @override
  String get staffNoAccessHint =>
      'Only the owner or authorized staff can view this screen.';

  @override
  String get staffAdd => 'Add staff';

  @override
  String get staffSearchHint => 'Search name, email, or phone';

  @override
  String get staffLimitUnlimited => 'Unlimited';

  @override
  String staffActiveLimitNotice(String limit) {
    return 'Active staff limit: $limit (excluding owner).';
  }

  @override
  String get staffReloadRoles => 'Reload roles';

  @override
  String get staffListTitle => 'Staff list';

  @override
  String staffResultsCount(int count) {
    return '$count results';
  }

  @override
  String get staffEmptyFilter => 'No staff match the filter.';

  @override
  String staffEmptySearch(String query) {
    return 'No staff match “$query”.';
  }

  @override
  String get staffEmptyFilterHint => 'Try another keyword or clear filters.';

  @override
  String get staffClearSearchAndFilter => 'Clear search & filters';

  @override
  String get staffEmptyList => 'No staff yet.';

  @override
  String get staffEmptyListHint =>
      'Add staff so they can sign in and work by role.';

  @override
  String staffShowingAll(int count) {
    return 'Showing all $count staff';
  }

  @override
  String staffActionsTooltip(String name) {
    return 'Actions for $name';
  }

  @override
  String get staffActionDetail => 'Details';

  @override
  String get staffWaitingRoles => 'Waiting for roles to load';

  @override
  String get staffActionPermissions => 'Permissions';

  @override
  String get staffActionDisable => 'Disable';

  @override
  String get staffActionEnable => 'Re-enable';

  @override
  String get staffActionDeletePermanent => 'Delete permanently';

  @override
  String get staffActionDeleteSubtitle =>
      'Permanently erase personal data; cannot be undone';

  @override
  String get staffInfoSubtitle => 'Staff information';

  @override
  String get staffNoPhone => 'No phone number';

  @override
  String get staffLastLoginLabel => 'Last login';

  @override
  String get staffCreatedAtLabel => 'Created';

  @override
  String get staffUpdatedAtLabel => 'Updated';

  @override
  String get staffNeverLoggedIn => 'Never logged in';

  @override
  String get staffStatusActive => 'Active';

  @override
  String get staffStatusDisabled => 'Disabled';

  @override
  String staffLastLoginPrefix(String date) {
    return 'Last login $date';
  }

  @override
  String get staffFilterTitle => 'Filter & sort';

  @override
  String get staffRoleLabel => 'Role';

  @override
  String get staffAllRoles => 'All roles';

  @override
  String get staffStatusLabel => 'Status';

  @override
  String get staffAllStatuses => 'All statuses';

  @override
  String get staffSortName => 'Name';

  @override
  String get staffCreateTitle => 'Add new staff';

  @override
  String get staffSelectRoleError => 'Please select a role';

  @override
  String get staffFullNameRequiredLabel => 'Full name *';

  @override
  String get staffFullNameHint => 'Enter staff name';

  @override
  String get staffFullNameEmptyError => 'Full name cannot be empty';

  @override
  String get staffEmailRequiredLabel => 'Email *';

  @override
  String get staffEmailEmptyError => 'Email cannot be empty';

  @override
  String get staffEmailInvalidError => 'Invalid email address';

  @override
  String get staffPhoneHintOptional => '0900000000 (Optional)';

  @override
  String get staffRoleRequiredLabel => 'Role *';

  @override
  String get staffRoleHelper =>
      'Default permissions come from the role; you can customize them in Permissions.';

  @override
  String get staffInitPasswordRequiredLabel => 'Initial password *';

  @override
  String get staffInitPasswordHint => 'Enter password (8-100 characters)';

  @override
  String get staffPasswordEmptyError => 'Password cannot be empty';

  @override
  String get staffPasswordLengthError => 'Password must be 8 to 100 characters';

  @override
  String get staffCreateSubmitBtn => 'Create staff';

  @override
  String get staffEditTitle => 'Update staff';

  @override
  String get staffPhoneClearHint => 'Clear to remove phone number';

  @override
  String get staffRoleChangeWarning =>
      'Changing role clears custom permission overrides for this staff member.';

  @override
  String get staffSessionLogoutWarning =>
      'Changing email or role will sign this staff member out of all devices.';

  @override
  String get staffSaveChangesBtn => 'Save changes';

  @override
  String get staffToggleDisableTitle => 'Disable staff';

  @override
  String get staffToggleEnableTitle => 'Re-enable staff';

  @override
  String staffToggleDisableConfirm(String name) {
    return 'Are you sure you want to disable \"$name\"\'s account?';
  }

  @override
  String staffToggleEnableConfirm(String name) {
    return 'Re-enable \"$name\"\'s account to restore system access.';
  }

  @override
  String get staffDisableReasonLabel => 'Disable reason *';

  @override
  String get staffDisableReasonHint => 'Enter reason (e.g., Staff resigned)';

  @override
  String get staffDisableReasonEmptyError => 'Please enter a disable reason';

  @override
  String get staffDisableReasonMaxError =>
      'Reason must be at most 500 characters';

  @override
  String get staffDeleteTitle => 'Delete staff permanently';

  @override
  String get staffDeleteWarningMain =>
      'This permanently deletes the staff member\'s personal information and access and cannot be undone. Order and cashbook history are preserved.';

  @override
  String get staffDeleteWarningSub =>
      'The email and 1 staff seat will be freed immediately. If you only want to pause access temporarily, choose Disable.';

  @override
  String get staffDeleteReasonLabel => 'Deletion reason (optional)';

  @override
  String get staffDeleteReasonHint => 'e.g., Staff resigned';

  @override
  String get staffDeleting => 'Deleting…';

  @override
  String get staffPermDiscardTitle => 'Discard unsaved changes?';

  @override
  String get staffPermDiscardBody =>
      'Permissions you toggled will not be applied.';

  @override
  String get staffPermKeepEditing => 'Keep editing';

  @override
  String staffPermHeaderCount(String role, int enabled, int total) {
    return '$role · $enabled/$total permissions enabled';
  }

  @override
  String get staffPermLoadError => 'Could not load permission list.';

  @override
  String staffPermDefaultNotice(String role) {
    return 'Default permissions follow the $role role. Toggle below to customize for this staff member.';
  }

  @override
  String get staffPermSearchHint => 'Search permissions, e.g., cancel order';

  @override
  String get staffPermSearchEmpty => 'No matching permissions found.';

  @override
  String staffPermUnsavedCount(int count) {
    return '$count unsaved changes';
  }

  @override
  String get staffPermResetToRole => 'Reset to role defaults';

  @override
  String get staffPermSaving => 'Saving…';

  @override
  String staffPermSaveCount(int count) {
    return 'Save $count changes';
  }

  @override
  String staffPermGroupAll(int total) {
    return 'All $total permissions enabled';
  }

  @override
  String staffPermGroupNone(int total) {
    return '0 of $total permissions enabled';
  }

  @override
  String staffPermGroupSome(int enabled, int total) {
    return '$enabled/$total permissions enabled';
  }

  @override
  String get staffPermEnableGroup => 'Enable all';

  @override
  String get staffPermDisableGroup => 'Disable all';

  @override
  String get staffPermCustomGrant => 'Granted specifically for this staff';

  @override
  String get staffPermCustomDeny => 'Denied specifically for this staff';

  @override
  String get staffPermUnsavedBadge => 'Unsaved';

  @override
  String get staffPermCannotGrant =>
      'You don\'t have this permission so you cannot grant it to others.';

  @override
  String get commonDiscardChanges => 'Discard changes';

  @override
  String get authPhoneLabel => 'Phone number';

  @override
  String get commonSortBy => 'Sort by';

  @override
  String get commonOrder => 'Order';

  @override
  String get commonAscending => 'Ascending';

  @override
  String get commonDescending => 'Descending';

  @override
  String get commonAll => 'All';

  @override
  String get commonReset => 'Reset';

  @override
  String get commonApply => 'Apply';

  @override
  String get reportGranularityDay => 'Daily';

  @override
  String get reportGranularityMonth => 'Monthly';

  @override
  String get reportSourceCashier => 'Cashier';

  @override
  String get reportSourceWaiter => 'Staff';

  @override
  String get reportSourceQrStatic => 'Static QR';

  @override
  String get reportSourceQrTable => 'Table QR';

  @override
  String get reportPresetToday => 'Today';

  @override
  String get reportPresetYesterday => 'Yesterday';

  @override
  String get reportPresetLast7Days => 'Last 7 days';

  @override
  String get reportPresetLast30Days => 'Last 30 days';

  @override
  String get reportPresetThisMonth => 'This month';

  @override
  String get reportQuickSelect => 'Quick select';

  @override
  String get marginErrLoadReport =>
      'Could not load the report. Please try again.';

  @override
  String get marginNoAccessTitle =>
      'No permission to view reference cost and margin.';

  @override
  String get marginNoAccessHint =>
      'Your account needs order view and detailed report permissions, and the restaurant needs the matching features in an active plan.';

  @override
  String get marginAccessDeniedDefault =>
      'Cannot access the reference margin report.';

  @override
  String get marginRetryAccess => 'Recheck access';

  @override
  String get marginTabOverview => 'Overview';

  @override
  String get marginTabOrders => 'Reconciled orders';

  @override
  String get marginDisclaimer =>
      'Reference margin is based on cost snapshots taken when items were ordered and does not fully reflect waste, refunds, or operating costs. This is not actual COGS or net profit.';

  @override
  String marginHeaderTimezone(String tz) {
    return 'Timezone: $tz';
  }

  @override
  String marginHeaderCurrency(String currency) {
    return 'Currency: $currency';
  }

  @override
  String marginHeaderGeneratedAt(String time) {
    return 'Generated: $time';
  }

  @override
  String get marginStaleNotice =>
      'Showing previous data. Refresh to reconcile the latest results.';

  @override
  String get marginLoading => 'Loading report…';

  @override
  String get marginUnknownAmount => 'Unavailable';

  @override
  String get marginNotApplicable => 'N/A';

  @override
  String get marginCoverageComplete => 'Fully costed';

  @override
  String get marginCoveragePartial => 'Partially costed';

  @override
  String get marginCoverageUnavailable => 'Cost unavailable';

  @override
  String get marginCoverageNoData => 'No completed orders';

  @override
  String get marginFilterAllOrders => 'All orders';

  @override
  String get marginFilterMissingCost => 'Missing cost';

  @override
  String get marginSortCompletedAt => 'Completed time';

  @override
  String get marginSortNetSales => 'Net sales';

  @override
  String get marginSortRefCost => 'Reference cost';

  @override
  String get marginSortRefMargin => 'Reference margin';

  @override
  String get marginIssueIncomplete => 'Incomplete cost setup';

  @override
  String get marginIssueUnavailable => 'No cost source';

  @override
  String get marginIssueLegacy => 'Legacy order without cost snapshot';

  @override
  String get marginIssueNoEligible => 'No eligible item lines';

  @override
  String marginIssueOther(String code) {
    return 'Cost data needs review ($code)';
  }

  @override
  String get marginCoverageLevelTitle => 'Cost coverage';

  @override
  String get marginCoveragePercentSemantics => 'Fully costed order ratio';

  @override
  String marginCoveragePercentLabel(String percent) {
    return 'Fully costed orders: $percent';
  }

  @override
  String marginCoverageCounts(int costed, int excluded) {
    return 'Fully costed: $costed · Excluded: $excluded';
  }

  @override
  String get marginCoveragePartialNote =>
      'Orders missing cost are still included in total sales, but excluded from reference margin.';

  @override
  String get marginCoverageNoDataNote =>
      'No completed orders for this filter. Totals are 0 and ratios are not applicable.';

  @override
  String marginIssueChipText(String label, int orders, int items) {
    return '$label · $orders orders · $items lines';
  }

  @override
  String get marginMultipleIssuesNote =>
      'An order may have multiple causes; do not sum order counts across causes.';

  @override
  String get marginViewMissingCostBtn => 'View orders missing cost';

  @override
  String get marginDateRangeHelp =>
      'Select completion date range (up to 366 days)';

  @override
  String marginDateRangeDisplay(String from, String to, int days) {
    return '$from – $to ($days days)';
  }

  @override
  String get marginCurrencyLabel => 'Currency code';

  @override
  String get marginCurrencyHint => 'Restaurant default';

  @override
  String get marginServiceTypeLabel => 'Service type';

  @override
  String get marginSourceChannelLabel => 'Order channel';

  @override
  String get marginMoreFilters => 'More filters';

  @override
  String marginMoreFiltersCount(int count) {
    return 'More filters ($count active)';
  }

  @override
  String get marginDirtyFilters => 'Unapplied filter changes';

  @override
  String get marginDirectionDescTooltip => 'Descending · tap for ascending';

  @override
  String get marginDirectionAscTooltip => 'Ascending · tap for descending';

  @override
  String marginOrdersCardTitle(String currency) {
    return 'Reconciled orders ($currency)';
  }

  @override
  String marginOrdersCountRange(int count, String from, String to) {
    return '$count orders · $from – $to';
  }

  @override
  String get marginOrdersEmpty => 'No orders match this filter.';

  @override
  String marginOrdersShowingAll(int count) {
    return 'Showing all $count orders';
  }

  @override
  String get marginColOrderCompleted => 'Order / Completed';

  @override
  String get marginColServiceSource => 'Service / Channel';

  @override
  String get marginColCost => 'Cost';

  @override
  String get marginColMarginRate => 'Margin %';

  @override
  String get marginColCoverage => 'Cost coverage';

  @override
  String get marginReconcileDetailBtn => 'Reconciliation details';

  @override
  String marginDetailTitle(String code) {
    return 'Reconcile $code';
  }

  @override
  String marginDetailCompletedAt(String time) {
    return 'Completed: $time';
  }

  @override
  String marginDetailCostedLines(int costed, int eligible) {
    return 'Costed lines: $costed/$eligible eligible lines.';
  }

  @override
  String get marginDetailSalesStructure => 'Sales breakdown';

  @override
  String get marginDetailCostAndMargin => 'Reference cost & margin';

  @override
  String get marginDetailMinusRefCost => '− Reference cost';

  @override
  String get marginDetailEqRefMargin => '= Reference margin';

  @override
  String get marginDetailMissingCauses => 'Missing cost causes';

  @override
  String marginDetailIssueLines(String code, int items) {
    return '$code · $items lines';
  }

  @override
  String get marginDetailSnapshotNote =>
      'Reference cost is locked when items are ordered. Updating current prices does not retroactively change past orders.';

  @override
  String marginSeriesTitle(String currency) {
    return 'Fully costed trend ($currency)';
  }

  @override
  String get marginSeriesViewChart => 'View chart';

  @override
  String get marginSeriesViewTable => 'View table';

  @override
  String get marginSeriesEmpty => 'No trend data for this period.';

  @override
  String get marginSeriesFooterNote =>
      'Overall margin rate is in Overview; do not average period rates.';

  @override
  String get marginSeriesChartSemantics =>
      'Reference cost and margin chart. Choose View table to read each period.';

  @override
  String get marginSeriesTouchHint =>
      'Tap or hover on the chart to inspect each period.';

  @override
  String marginSeriesMonthLabel(String bucket) {
    return 'Month $bucket';
  }

  @override
  String marginSeriesDayLabel(String date) {
    return 'Date $date';
  }

  @override
  String marginSeriesDetailCounts(int completed, int costed) {
    return 'Completed: $completed orders · Fully costed: $costed orders';
  }

  @override
  String get marginSeriesPeriodRate => 'Period margin rate';

  @override
  String get marginSeriesColPeriod => 'Period';

  @override
  String get marginSeriesColCostedCompleted => 'Costed / completed';

  @override
  String get marginSummaryCoveredTitle => 'Fully costed orders';

  @override
  String get marginSummaryCoveredSubtitle =>
      'Includes only orders where every non-cancelled line has a reference cost.';

  @override
  String get marginSummaryCoveredNetSales => 'Covered net sales';

  @override
  String marginSummaryCoveredOrderCount(int count) {
    return '$count fully costed orders';
  }

  @override
  String get marginSummaryCoveredNetSalesTooltip =>
      'Subtotal minus discounts for fully costed orders, excluding tax and service charge.';

  @override
  String get marginSummaryRefCostTooltip =>
      'Total reference cost locked when items were ordered, not recalculated at current prices.';

  @override
  String get marginSummaryRefMarginTooltip =>
      'Covered net sales minus reference cost.';

  @override
  String get marginSummaryRefMarginRateTitle => 'Reference margin rate';

  @override
  String get marginSummaryRefMarginRateTooltip =>
      'Reference margin divided by covered net sales, calculated by the server.';

  @override
  String get marginSummaryAllCompletedTitle => 'All completed orders';

  @override
  String get marginSummaryAllCompletedSubtitle =>
      'Includes orders missing cost; used to reconcile total sales.';

  @override
  String get marginSummaryNetSalesTooltip =>
      'Subtotal minus discounts, excluding tax and service charge.';

  @override
  String get marginSummaryGrossSalesTitle => 'Sales incl. tax/fees';

  @override
  String get marginSummaryGrossSalesTooltip =>
      'Net sales plus tax and service charge.';

  @override
  String get marginSummarySalesBreakdownTile => 'Sales breakdown (all orders)';

  @override
  String get marginBreakdownSubtotal => 'Subtotal';

  @override
  String get marginBreakdownMinusDiscount => '− Discount';

  @override
  String get marginBreakdownEqNetSales => '= Net sales';

  @override
  String get marginBreakdownPlusTax => '+ Tax';

  @override
  String get marginBreakdownPlusServiceCharge => '+ Service charge';

  @override
  String get marginBreakdownEqGrossSales => '= Sales incl. tax/fees';

  @override
  String get reportDailySubtitle =>
      'Track daily collections and completed order sales by calendar date';

  @override
  String reportGeneratedAt(String time) {
    return 'Generated at $time';
  }

  @override
  String get reportCollectedTooltipDaily =>
      'Total amount of successful payments by payment time (paidAt) for the day.';

  @override
  String get reportCollectedTooltipRange =>
      'Total amount of successful payments by payment time (paidAt) in the period.';

  @override
  String get reportCompletedSalesTitle => 'Completed order sales';

  @override
  String get reportCompletedSalesTooltipDaily =>
      'Total value of completed orders by completion time (completedAt) for the day.';

  @override
  String get reportCompletedSalesTooltipRange =>
      'Total value of completed orders by completion time (completedAt) in the period.';

  @override
  String reportCompletedCountText(int count) {
    return '$count completed orders';
  }

  @override
  String get reportCompletedOrdersTooltip =>
      'Number of completed orders by completedAt.';

  @override
  String reportCreatedCancelledDaily(int created, int cancelled) {
    return 'Created: $created | Cancelled: $cancelled';
  }

  @override
  String reportCreatedCancelledRange(int created, int cancelled) {
    return 'Created: $created · Cancelled: $cancelled';
  }

  @override
  String get reportAvgCompletedOrderTitle => 'Avg. / completed order';

  @override
  String get reportAvgCompletedOrderTooltip =>
      'Average value per completed order calculated by the server.';

  @override
  String reportPaidOrdersCount(int count) {
    return '$count orders with payments';
  }

  @override
  String get reportDailyLoadFailed => 'Could not load daily revenue report';

  @override
  String get reportTabTopItems => 'Top items';

  @override
  String reportDaysCountDot(int days) {
    return ' · $days days';
  }

  @override
  String get reportAllServiceTypes => 'All service types';

  @override
  String get reportAllChannels => 'All channels';

  @override
  String get reportFilterBtn => 'Filter';

  @override
  String get reportErrLoadSummary => 'Failed to load revenue summary';

  @override
  String get reportErrLoadSeries => 'Failed to load revenue trend chart';

  @override
  String get reportErrLoadPayments => 'Failed to load payment methods';

  @override
  String get reportErrLoadTopItems => 'Failed to load top selling items';

  @override
  String get reportErrLoadOrders => 'Failed to load reconciled orders';

  @override
  String get reportBreakdownTitle => 'Completed order sales breakdown';

  @override
  String get reportBreakdownDiscount => 'Discount';

  @override
  String get reportBreakdownTax => 'Tax';

  @override
  String get reportBreakdownServiceCharge => 'Service charge';

  @override
  String get reportBreakdownAvgTitle => 'Average value / completed order';

  @override
  String reportBreakdownAvgFormula(int count) {
    return '= Completed order sales ÷ $count orders';
  }

  @override
  String get reportPaymentsTitle => 'Collections by payment method';

  @override
  String get reportPaymentsEmpty => 'No collections recorded yet';

  @override
  String get reportPaymentCash => 'Cash';

  @override
  String get reportPaymentTransfer => 'Bank transfer';

  @override
  String get reportDailyDefaultToday => 'Today (default)';

  @override
  String get reportServiceTypeAll => 'Service type: All';

  @override
  String get reportServiceDineInFull => 'Dine-in';

  @override
  String get reportSourceChannelAll => 'Channel: All';

  @override
  String get reportSourceWaiterAlt => 'Waiter';

  @override
  String get reportSourceQrTableAlt => 'Table QR';

  @override
  String get reportReloadTooltip => 'Reload';

  @override
  String get reportFilterTitle => 'Report filters';

  @override
  String get reportFilterCloseBarrier => 'Close filters';

  @override
  String get reportFilterDateRange => 'Date range';

  @override
  String reportFilterDateRangeValue(String from, String to, int days) {
    return '$from - $to ($days days)';
  }

  @override
  String get reportFilterChannelLabel => 'Channel';

  @override
  String get reportFilterMaxDaysError => 'Date range cannot exceed 366 days.';

  @override
  String get reportBasisCreated => 'Basis: Created date';

  @override
  String get reportBasisCompleted => 'Basis: Completed date';

  @override
  String get reportBasisCancelled => 'Basis: Cancelled date';

  @override
  String get reportBasisPaid => 'Basis: Payment date';

  @override
  String get reportOrderStatusAll => 'Order status: All';

  @override
  String get reportPaymentStatusAll => 'Payment: All';

  @override
  String get reportPaymentUnpaid => 'Unpaid';

  @override
  String get reportPaymentPartial => 'Partially paid';

  @override
  String get reportPaymentPaidFull => 'Fully paid';

  @override
  String get reportPaymentPartialRefund => 'Partially refunded';

  @override
  String get reportPaymentRefunded => 'Refunded';

  @override
  String get reportSortEventAt => 'Sort: Event time';

  @override
  String get reportSortTotalAmount => 'Sort: Total amount';

  @override
  String get reportSortDescTooltip => 'Newest / Highest first';

  @override
  String get reportSortAscTooltip => 'Oldest / Lowest first';

  @override
  String get reportOrdersEmpty =>
      'No reconciled orders match the current filters.';

  @override
  String get reportStatusOnlyCompleted => 'Status: Completed';

  @override
  String get reportStatusOnlyCancelled => 'Status: Cancelled';

  @override
  String get reportStatusOpenFull => 'New (Open)';

  @override
  String get reportStatusOpen => 'Open';

  @override
  String get reportStatusConfirmed => 'Confirmed';

  @override
  String get reportStatusPreparing => 'Preparing';

  @override
  String get reportStatusReady => 'Ready';

  @override
  String get reportStatusServed => 'Served';

  @override
  String get reportStatusCompleted => 'Completed';

  @override
  String get reportStatusCancelled => 'Cancelled';

  @override
  String get reportColOrderCode => 'Order code';

  @override
  String get reportColType => 'Type';

  @override
  String get reportColChannel => 'Channel';

  @override
  String get reportColPayment => 'Payment';

  @override
  String get reportColTotalAmount => 'Total amount';

  @override
  String get reportColCollectedInRange => 'Collected in range';

  @override
  String get reportColActions => 'Actions';

  @override
  String get reportViewOrderDetailTooltip => 'View order details';

  @override
  String reportMobileTotalOrder(String amount) {
    return 'Order total: $amount';
  }

  @override
  String reportMobileCollectedInRange(String amount) {
    return 'Collected: $amount';
  }

  @override
  String get reportPayBadgePartial => 'Partial';

  @override
  String get reportPayBadgePaid => 'Paid';

  @override
  String get reportPayBadgePartialRefund => 'Partial refund';

  @override
  String get reportEventCreated => 'Created at';

  @override
  String get reportEventCompleted => 'Completed at';

  @override
  String get reportEventCancelled => 'Cancelled at';

  @override
  String get reportEventPaid => 'Last payment';

  @override
  String reportSeriesTitle(String currency) {
    return 'Revenue trend ($currency)';
  }

  @override
  String get reportSeriesViewTableTooltip => 'View as table';

  @override
  String get reportSeriesCompletedSales => 'Completed sales';

  @override
  String get reportSeriesEmpty => 'No data in this date range.';

  @override
  String get reportSeriesCollectedColon => 'Collected: ';

  @override
  String get reportSeriesCompletedColon => 'Completed sales: ';

  @override
  String get reportSeriesColTime => 'Period';

  @override
  String get reportSeriesColPayments => 'Payments';

  @override
  String reportTopItemsTitle(String currency) {
    return 'Top items ($currency)';
  }

  @override
  String get reportTopItemsSortSales => 'Sort by: Item sales';

  @override
  String get reportTopItemsSortQty => 'Sort by: Quantity';

  @override
  String get reportTopItemsDescTooltip => 'Descending (High -> Low)';

  @override
  String get reportTopItemsAscTooltip => 'Ascending (Low -> High)';

  @override
  String get reportTopItemsEmpty => 'No items sold in this period.';

  @override
  String reportTopItemsShowingAll(int count) {
    return 'Showing all $count items';
  }

  @override
  String get reportTopItemsDisclaimer =>
      'Includes only items in completed orders. Item sales are not profit.';

  @override
  String get reportTopItemsColName => 'Item name';

  @override
  String get reportTopItemsColUnit => 'Unit';

  @override
  String get reportTopItemsColQty => 'Qty sold';

  @override
  String get reportTopItemsColSales => 'Item sales';

  @override
  String get reportTopItemsColOrderCount => 'Orders with item';

  @override
  String reportTopItemsOrderCountVal(int count) {
    return '$count orders';
  }

  @override
  String reportTopItemsMobileSold(String qty, String unit, int orders) {
    return 'Sold: $qty $unit ($orders orders)';
  }

  @override
  String get cashbookErrLoad => 'Could not load cashbook. Please try again.';

  @override
  String get cashbookNoAccess =>
      'No permission to view cashbook. Your account needs cashbook view permission and an active plan with detailed reports.';

  @override
  String get cashbookRecordExpenseTitle => 'Record expense';

  @override
  String cashbookTimezonePrefix(String tz) {
    return 'Timezone $tz';
  }

  @override
  String get cashbookEntryIncome => 'Income';

  @override
  String get cashbookEntryExpense => 'Expense';

  @override
  String get cashbookStatusPosted => 'Posted';

  @override
  String get cashbookStatusVoided => 'Voided';

  @override
  String get cashbookUnknownCurrencyBadge => 'Unknown currency';

  @override
  String get cashbookPagerRowsHint => 'Rows';

  @override
  String cashbookPagerRowsItem(int size) {
    return '$size rows';
  }

  @override
  String get cashbookPagerPrev => 'Previous page';

  @override
  String get cashbookPagerNext => 'Next page';

  @override
  String get cashbookClearSearch => 'Clear search';

  @override
  String get cashbookFilterTitle => 'Cashbook filters';

  @override
  String get cashbookPresetLastMonth => 'Last month';

  @override
  String cashbookRangeWithDays(String range, int days) {
    return '$range ($days days)';
  }

  @override
  String get cashbookDateRangeHelper =>
      'Based on restaurant calendar date, up to 366 days.';

  @override
  String get cashbookCurrencySection => 'Currency';

  @override
  String get cashbookCurrencyHelper =>
      'Leave empty to use the restaurant\'s current currency.';

  @override
  String get cashbookEntriesCardTitle => 'Cashbook transactions';

  @override
  String get cashbookEntriesCardSubtitle =>
      'Income from successful payments and posted expense vouchers';

  @override
  String cashbookEntriesShowingAll(int count) {
    return 'Showing all $count transactions';
  }

  @override
  String get cashbookSourceOrderFallback => 'Order';

  @override
  String get cashbookSourceReceiptFallback => 'Stock receipt';

  @override
  String get cashbookCategoryLabel => 'Category';

  @override
  String get cashbookAllCategories => 'All categories';

  @override
  String get cashbookMethodLabel => 'Method';

  @override
  String get cashbookSearchHint => 'Search code (OD, PG, EXP), payee, note…';

  @override
  String get cashbookClearFilterBtn => 'Clear filters';

  @override
  String get cashbookFilterEntriesTitle => 'Filter transactions';

  @override
  String get cashbookDoneBtn => 'Done';

  @override
  String get cashbookSearchEntriesTooltip => 'Search transactions';

  @override
  String get cashbookSummaryIncomeTitle => 'Total income';

  @override
  String cashbookSummaryIncomeCaption(int count) {
    return '$count income entries';
  }

  @override
  String get cashbookSummarySaleIncome => 'Sales collections';

  @override
  String get cashbookSummaryExpenseTitle => 'Total expense';

  @override
  String cashbookSummaryExpenseCaption(int count) {
    return '$count posted vouchers';
  }

  @override
  String get cashbookSummaryReceiptExpense =>
      'Stock purchases (linked receipts)';

  @override
  String get cashbookSummaryOtherExpense => 'Other expenses';

  @override
  String get cashbookSummaryNetTitle => 'Net cash flow';

  @override
  String get cashbookSummaryNetCaption =>
      'Total income minus total expense in period';

  @override
  String get cashbookSummaryNetTooltip =>
      'Recorded cash inflows minus outflows only. Not profit or cash balance.';

  @override
  String get cashbookGranularityDay => 'Day';

  @override
  String get cashbookGranularityMonth => 'Month';

  @override
  String get cashbookSeriesNetLabel => 'Net flow';

  @override
  String get cashbookSeriesTitleByDay => 'Daily cash flow';

  @override
  String get cashbookSeriesTitleByMonth => 'Monthly cash flow';

  @override
  String cashbookSeriesUnitPrefix(String currency) {
    return 'Currency: $currency';
  }

  @override
  String get cashbookSeriesViewTableTooltip => 'View data table';

  @override
  String get cashbookSeriesEmpty => 'No cashbook transactions in this period.';

  @override
  String get cashbookSeriesChartSemantics =>
      'Cash flow chart by period. Choose View data table to read values.';

  @override
  String get cashbookSeriesTouchHint =>
      'Tap or hover on a bar to inspect period details.';

  @override
  String cashbookSeriesIncomeCount(int count) {
    return 'Income ($count)';
  }

  @override
  String cashbookSeriesExpenseCount(int count) {
    return 'Expense ($count)';
  }

  @override
  String get cashbookSeriesColTxCount => 'Transactions';

  @override
  String get cashbookEntriesEmpty =>
      'No transactions match the current filters.';

  @override
  String get cashbookColTime => 'Time';

  @override
  String get cashbookColSource => 'Source';

  @override
  String get cashbookColAmount => 'Amount';

  @override
  String cashbookVoidSuccess(String code) {
    return 'Voided expense voucher $code.';
  }

  @override
  String get cashbookExpenseTitleFallback => 'Expense voucher';

  @override
  String get cashbookVoidAction => 'Void mistaken voucher';

  @override
  String get cashbookPersonYou => 'You';

  @override
  String cashbookPersonStaff(String id) {
    return 'Staff $id';
  }

  @override
  String get cashbookDetailPaidAt => 'Paid at';

  @override
  String get cashbookDetailPayee => 'Payee';

  @override
  String get cashbookDetailRefNo => 'Reference no.';

  @override
  String get cashbookDetailLinkedSource => 'Linked source';

  @override
  String get cashbookDetailReceiptCurrency => 'Receipt currency';

  @override
  String get cashbookDetailUnknownShort => 'Unknown';

  @override
  String get cashbookDetailOpenReceipt => 'Open receipt';

  @override
  String get cashbookDetailBookkeeping => 'Bookkeeping';

  @override
  String get cashbookDetailRecordedBy => 'Recorded by';

  @override
  String get cashbookDetailRecordedAt => 'Recorded at';

  @override
  String get cashbookDetailVoidedBy => 'Voided by';

  @override
  String get cashbookDetailVoidedAt => 'Voided at';

  @override
  String get cashbookDetailReason => 'Reason';

  @override
  String get cashbookVoidWarning =>
      'The voucher remains in history but is excluded from total expenses. No refund or stock change occurs. Past period reports may change. If entered incorrectly, create a replacement voucher after voiding.';

  @override
  String get cashbookVoidReasonLabel => 'Void reason *';

  @override
  String get cashbookVoidReasonHint =>
      'e.g., Wrong amount entered, will create a replacement';

  @override
  String get cashbookVoidDismissBtn => 'Cancel';

  @override
  String get cashbookVoidConfirmBtn => 'Confirm void';

  @override
  String cashbookCreateReplayed(String code) {
    return 'Expense voucher $code was already recorded; no duplicate created.';
  }

  @override
  String cashbookCreateSuccess(String code) {
    return 'Recorded expense voucher $code.';
  }

  @override
  String cashbookCreateReplayedVoided(String code) {
    return 'This expense was previously recorded ($code) and voided. No new voucher was created; change the details if you need to re-record it.';
  }

  @override
  String get cashbookPickDateHelp => 'Expense date';

  @override
  String get cashbookPickTimeHelp => 'Expense time';

  @override
  String get cashbookRecordExpenseSubtitle =>
      'Record payments already made for suppliers, payroll, utilities…';

  @override
  String get cashbookRecordSubmitBtn => 'Record';

  @override
  String get cashbookRecordNotice =>
      'Only record after payment is made. The system does not execute bank transfers.';

  @override
  String cashbookNetworkRetrySuffix(String message) {
    return '$message Tap Record to retry; no duplicate will be created.';
  }

  @override
  String get cashbookCategoryRequiredLabel => 'Expense category *';

  @override
  String get cashbookCategoryLoadError =>
      'Could not load categories. Close and reopen the form.';

  @override
  String get cashbookAmountRequiredLabel => 'Amount paid *';

  @override
  String get cashbookAmountHint => 'e.g., 1.250.000';

  @override
  String get cashbookRestaurantCurrencySuffix => 'restaurant currency';

  @override
  String get cashbookBankTxLabel => 'Bank transaction ID';

  @override
  String get cashbookBankTxHelper =>
      'Recommended for bank statement reconciliation.';

  @override
  String get cashbookRefNoHelper => 'Invoice or receipt number… (optional)';

  @override
  String get cashbookPayeeHint => 'Supplier, employee…';

  @override
  String get cashbookPaidAtRequiredLabel => 'Payment time *';

  @override
  String cashbookPaidAtHelper(String zone) {
    return 'Timezone $zone. You can pick an earlier date if recording late.';
  }

  @override
  String get cashbookDeviceTimezone => 'device';

  @override
  String get cashbookLinkedReceiptLabel => 'Linked stock receipt';

  @override
  String get cashbookLinkedReceiptHelper =>
      'Optional. Posted expenses cannot exceed receipt value; void an incorrect voucher first to free up the limit.';

  @override
  String get cashbookPickReceiptBtn => 'Select receipt';

  @override
  String get cashbookUnlinkReceiptTooltip => 'Unlink';

  @override
  String cashbookReceiptSummaryLine(String value, String recorded) {
    return 'Receipt value: $value · Recorded: $recorded';
  }

  @override
  String get cashbookLegacyReceiptCurrencyNote =>
      'Legacy receipt has unknown currency; expense uses the restaurant\'s current currency.';

  @override
  String get cashbookUseReceiptValueBtn => 'Use receipt value as amount';

  @override
  String get cashbookUseRemainingValueBtn => 'Use remaining allowed amount';

  @override
  String cashbookReceiptRemainingPrefix(String remaining) {
    return 'Remaining limit: $remaining';
  }

  @override
  String get cashbookReceiptZeroTotalNote =>
      'Zero-value receipt cannot be linked to an expense';

  @override
  String get cashbookReceiptLimitReachedNote =>
      'Limit reached — void an existing expense voucher first to record again';

  @override
  String get cashbookReceiptFullyPaidBadge => 'Fully paid';

  @override
  String get cashbookPaymentStatusUnpaid => 'Unpaid';

  @override
  String get cashbookPaymentStatusPartial => 'Partially paid';

  @override
  String cashbookPaidOfTotal(String paid, String total) {
    return 'Paid $paid / $total';
  }

  @override
  String get cashbookReceiptPaymentsTitle => 'Payments (Cashbook)';

  @override
  String get cashbookReceiptPaymentsEmpty =>
      'No expenses have been recorded for this receipt yet.';

  @override
  String get cashbookRecordExpenseAction => 'Record expense';

  @override
  String get cashbookReceiptTotalLabel => 'Receipt total';

  @override
  String get cashbookReceiptPaidLabel => 'Paid';

  @override
  String get cashbookReceiptRemainingLabel => 'Remaining';

  @override
  String cashbookReceiptHistoryLabel(int count) {
    return 'Payment history ($count)';
  }

  @override
  String get cashbookCategoryLoading => 'Loading expense categories…';

  @override
  String get cashbookReceiptsEmpty =>
      'No confirmed stock receipts in this period.';

  @override
  String cashbookReceiptConfirmedLine(String warehouse, String date) {
    return '$warehouse · Confirmed $date';
  }

  @override
  String cashbookReceiptValuePrefix(String value) {
    return 'Receipt value: $value';
  }

  @override
  String cashbookReceiptRecordedPrefix(String recorded, int count) {
    return 'Recorded: $recorded ($count vouchers)';
  }

  @override
  String get cashbookPickerSubtitle =>
      'Confirmed stock receipts, filtered by confirmation date';

  @override
  String get cashbookLookbackOneYear => '1 year';

  @override
  String cashbookLookbackDays(int days) {
    return '$days days';
  }

  @override
  String get cashbookPickerSearchHint => 'Search receipt code';

  @override
  String get menuIngredientScopeChanged =>
      'Your session or ingredient permissions have changed.';

  @override
  String get menuScopeChanged =>
      'Your session or menu permissions have changed.';

  @override
  String get menuEmptyUpdate => 'No changes to save.';

  @override
  String get menuValidationError => 'Please check the entered information.';

  @override
  String get menuInvalidFilterQuery =>
      'Invalid filter or search keyword (max 100 characters).';

  @override
  String get menuActionBusy => 'Action is already in progress. Please wait.';

  @override
  String get menuMutationOutcomeUnknown =>
      'Could not confirm whether the change was saved. Reload to verify before retrying.';

  @override
  String get menuSelectActiveGroupOnly => 'Only active groups can be selected.';

  @override
  String get menuEnableItemBeforeAvailability =>
      'Item is currently disabled. Enable it before changing availability.';

  @override
  String get menuCannotMoveToInactiveGroup =>
      'Cannot move item to an inactive group.';

  @override
  String get menuDeleteItemTitle => 'Delete item?';

  @override
  String get menuDeleteItemLabel => 'Delete item';

  @override
  String menuDeleteItemMessage(String name) {
    return 'Delete \"$name\" from the menu catalog? Its SKU remains reserved and cannot be reused. Restoring deleted items is not supported yet.';
  }

  @override
  String get menuEnableItemTitle => 'Enable menu item?';

  @override
  String get menuDisableItemTitle => 'Disable menu item?';

  @override
  String menuEnableItemMessage(String name) {
    return 'Enable \"$name\" for sale? Its in-stock / out-of-stock status will be kept.';
  }

  @override
  String menuDisableItemMessage(String name) {
    return 'Disable \"$name\" from sale? Its in-stock / out-of-stock status will be kept.';
  }

  @override
  String get menuChangeAvailabilityTitle => 'Change availability?';

  @override
  String menuMarkAvailableMessage(String name) {
    return 'Manually mark \"$name\" as available? This does not depend on inventory levels.';
  }

  @override
  String menuMarkOutOfStockMessage(String name) {
    return 'Manually mark \"$name\" as out of stock? This does not depend on inventory levels.';
  }

  @override
  String get menuDeleteGroupTitle => 'Delete menu group?';

  @override
  String get menuDeleteGroupLabel => 'Delete group';

  @override
  String menuDeleteGroupMessage(String name) {
    return 'Delete group \"$name\"? Only empty groups can be deleted, including inactive items. Move or delete all items in this group first.';
  }

  @override
  String get menuEnableGroupTitle => 'Enable menu group?';

  @override
  String get menuDisableGroupTitle => 'Disable menu group?';

  @override
  String menuEnableGroupMessage(String name) {
    return 'Enable group \"$name\"? Eligible items in this group will be sellable again.';
  }

  @override
  String menuDisableGroupMessage(String name) {
    return 'Disable group \"$name\"? All items in this group will become unsellable, even if active and available.';
  }

  @override
  String get menuDeleteIngredientTitle => 'Delete ingredient?';

  @override
  String get menuDeleteIngredientLabel => 'Delete ingredient';

  @override
  String menuDeleteIngredientMessage(String name) {
    return 'Delete ingredient \"$name\"? Its SKU remains reserved after soft deletion. Restoring deleted ingredients is not supported yet.';
  }

  @override
  String get menuEnableIngredientTitle => 'Enable ingredient?';

  @override
  String get menuDisableIngredientTitle => 'Disable ingredient?';

  @override
  String menuEnableIngredientMessage(String name) {
    return 'Enable \"$name\"?';
  }

  @override
  String menuDisableIngredientMessage(String name) {
    return 'Disable \"$name\"?';
  }

  @override
  String get menuNoAccessMessage =>
      'You do not have permission to access menu or ingredients.';

  @override
  String get menuTabItems => 'Menu items';

  @override
  String get menuTabGroups => 'Groups';

  @override
  String get menuTabIngredients => 'Ingredients';

  @override
  String get menuSearchIngredientHint => 'Search ingredient name or SKU';

  @override
  String get menuSearchGroupHint => 'Search group name';

  @override
  String get menuSearchItemHint => 'Search item name or SKU';

  @override
  String menuAllIngredientsShown(int count) {
    return 'Showing all $count ingredients';
  }

  @override
  String menuAllGroupsShown(int count) {
    return 'Showing all $count groups';
  }

  @override
  String menuAllItemsShown(int count) {
    return 'Showing all $count items';
  }

  @override
  String get menuNoFilterResults => 'No results match the current filters.';

  @override
  String get menuNoGroups => 'No menu groups yet.';

  @override
  String get menuNoItems => 'No menu items yet.';

  @override
  String get menuNoIngredients => 'No ingredients yet.';

  @override
  String get menuAddFabHint =>
      'Use the + button at the bottom right to get started.';

  @override
  String get menuActionRecipe => 'Recipe';

  @override
  String get menuActionEditInfo => 'Edit info';

  @override
  String get menuStatusActive => 'Active';

  @override
  String get menuStatusInactive => 'Inactive';

  @override
  String get menuActionEnableItem => 'Enable item';

  @override
  String get menuEnableToChangeAvailability =>
      'Enable item to change availability';

  @override
  String get menuActionMarkOutOfStock => 'Mark out of stock';

  @override
  String get menuActionMarkAvailable => 'Mark available';

  @override
  String get menuActionMoveGroup => 'Move group';

  @override
  String menuDisplayOrderLabel(int order) {
    return 'Display order: $order';
  }

  @override
  String get menuGroupActive => 'Active';

  @override
  String get menuGroupInactive => 'Inactive';

  @override
  String get menuActionEnableGroup => 'Enable group';

  @override
  String get menuActionTooltip => 'Actions';

  @override
  String menuIngredientCostConfigured(String price, String unit) {
    return 'Reference cost: $price / $unit · Configured';
  }

  @override
  String menuIngredientRefCost(String price, String unit) {
    return 'Reference cost: $price / $unit';
  }

  @override
  String get menuCostNotConfigured => 'Cost not configured';

  @override
  String get menuIngredientActive => 'Active';

  @override
  String get menuIngredientInactive => 'Inactive';

  @override
  String get menuTrackInventory => 'Track inventory';

  @override
  String get menuNoTrackInventory => 'Not tracked';

  @override
  String menuSkuLine(String sku) {
    return 'SKU: $sku';
  }

  @override
  String get menuNotSet => 'Not set';

  @override
  String menuBaseUnitLine(String unit) {
    return 'Base unit: $unit';
  }

  @override
  String get menuDescriptionLabel => 'Description';

  @override
  String menuIngredientMetadata(
    int version,
    String createdAt,
    String updatedAt,
  ) {
    return 'Version: $version · Created: $createdAt · Updated: $updatedAt';
  }

  @override
  String get menuReplaceDraftTitle => 'Replace current draft?';

  @override
  String get menuReplaceDraftMessage =>
      'Reloading will replace your unsaved edits with the latest server data.';

  @override
  String get menuKeepDraft => 'Keep draft';

  @override
  String get menuReplaceDraftConfirm => 'Replace draft';

  @override
  String get menuSkuExistsHint =>
      'This SKU may already be used by a menu item, ingredient, or deleted record.';

  @override
  String get menuAddIngredientTitle => 'Add ingredient';

  @override
  String get menuEditIngredientTitle => 'Edit ingredient';

  @override
  String get menuCreateIngredientSubmit => 'Create ingredient';

  @override
  String get menuSaveChanges => 'Save changes';

  @override
  String get menuStatusPrefix => 'Status: ';

  @override
  String get menuStatusSeparateActionHint =>
      'Status is changed via a separate action.';

  @override
  String get menuSectionBasicInfo => 'Basic information';

  @override
  String get menuIngredientNameField => 'Ingredient name *';

  @override
  String get menuSkuLabel => 'SKU';

  @override
  String get menuSkuHelper => 'Max 80 characters, automatically uppercased.';

  @override
  String get menuBaseUnitField => 'Base unit *';

  @override
  String get menuIngredientBaseUnitHelper => 'E.g. g, kg, ml, liter, pcs.';

  @override
  String get menuSectionCostAndTracking => 'Cost & tracking';

  @override
  String get menuIngredientTrackInventorySubtitle =>
      'Mark this ingredient for inventory tracking';

  @override
  String get menuDescriptionOptionalHelper =>
      'Optional, max 10,000 characters.';

  @override
  String get menuIngredientActionsTooltip => 'Ingredient actions';

  @override
  String get menuActionDetails => 'Details';

  @override
  String get menuActionEnableIngredient => 'Enable';

  @override
  String get menuColIngredientName => 'Ingredient name';

  @override
  String get menuColBaseUnit => 'Base unit';

  @override
  String get menuColCostPerUnit => 'Cost / unit';

  @override
  String get menuStatusLabel => 'Status';

  @override
  String get menuYes => 'Yes';

  @override
  String get menuNo => 'No';

  @override
  String get menuInventoryNoneFromRecipeHint =>
      'Disabling keeps the recipe and its saved versions.';

  @override
  String get menuInventoryNoneFromDirectHint =>
      'Only allowed when stock is zero with no reservations or draft stock documents.';

  @override
  String get menuInventoryNoneHint =>
      'Sell normally without reserving or deducting inventory.';

  @override
  String get menuInventoryDirectFeatureRequired =>
      'Requires the inventory management feature to enable.';

  @override
  String get menuInventoryDirectFromRecipeHint =>
      'The recipe is kept but not applied. Add stock via stock receipts.';

  @override
  String get menuInventoryDirectHint =>
      'Add stock via stock receipts; ordering reserves and deducts this item directly. Availability does not change automatically.';

  @override
  String get menuInventoryRecipeCreateHint =>
      'After saving, you will be taken to select recipe ingredients.';

  @override
  String get menuInventoryRecipeCreatePermissionRequired =>
      'Requires recipe creation permission and the recipe management feature.';

  @override
  String get menuInventoryRecipeFeatureRequired =>
      'Requires the recipe management feature to enable.';

  @override
  String get menuInventoryRecipeFromDirectHint =>
      'Requires a valid active recipe. Stock must be zero with no reservations or draft stock documents.';

  @override
  String get menuInventoryRecipeHint =>
      'The recipe will be used for subsequent orders.';

  @override
  String get menuInventoryModeNone => 'Not tracked';

  @override
  String get menuInventoryModeDirect => 'Direct stock deduction';

  @override
  String get menuInventoryModeRecipe => 'Use recipe';

  @override
  String get menuUpdatePermissionRequired =>
      'Menu update permission is required to change this option.';

  @override
  String get menuMoveGroupTitle => 'Move to group';

  @override
  String get menuMoveGroupHint =>
      'Choose an active group or “Ungrouped”. Changing groups may affect whether the item is sellable.';

  @override
  String get menuAddItemTitle => 'Add item';

  @override
  String get menuAddGroupTitle => 'Add group';

  @override
  String get menuAvailabilityAvailable => 'Available';

  @override
  String get menuAvailabilityOutOfStock => 'Out of stock';

  @override
  String get menuSellableYes => 'Sellable';

  @override
  String get menuSellableNo => 'Not sellable';

  @override
  String get menuItemDetailTitle => 'Item details';

  @override
  String get menuSalePriceLabel => 'Sale price';

  @override
  String get menuCostPriceLabel => 'Cost price';

  @override
  String get menuManualCostLabel => 'Manual cost';

  @override
  String get menuDirectStockNote =>
      'View item stock in Inventory. Confirming stock receipts recalculates the cost price.';

  @override
  String get menuSectionInfo => 'Information';

  @override
  String get menuGroupLabel => 'Group';

  @override
  String get menuUngrouped => 'Ungrouped';

  @override
  String menuGroupInactiveSuffix(String name) {
    return '$name (inactive)';
  }

  @override
  String get menuUnitLabel => 'Unit';

  @override
  String get menuSortCreatedAt => 'Created date';

  @override
  String get menuSortUpdatedAt => 'Updated date';

  @override
  String get menuUpdatedLabel => 'Updated';

  @override
  String get menuDisplayOrder => 'Display order';

  @override
  String menuGroupTimestamps(String createdAt, String updatedAt) {
    return 'Created: $createdAt\nUpdated: $updatedAt';
  }

  @override
  String get menuSaving => 'Saving…';

  @override
  String get menuReloadData => 'Reload data';

  @override
  String get menuFilterGroupsTitle => 'Filter groups';

  @override
  String get menuFilterItemsTitle => 'Filter menu items';

  @override
  String get menuFilterAllStatus => 'All statuses';

  @override
  String get menuFilterAvailability => 'Availability';

  @override
  String get menuFilterAllAvailability => 'All availability';

  @override
  String get menuFilterSellable => 'Sellable';

  @override
  String get menuSortSection => 'Sort';

  @override
  String get menuSortName => 'Name';

  @override
  String get menuSortDirection => 'Sort direction';

  @override
  String get menuFilterIngredientsTitle => 'Filter ingredients';

  @override
  String get menuFilterTrackYes => 'Tracked';

  @override
  String get menuFilterDone => 'Done';

  @override
  String get menuEditGroupTitle => 'Edit group';

  @override
  String get menuCreateGroupSubmit => 'Create group';

  @override
  String get menuGroupNameField => 'Group name *';

  @override
  String get menuDisplayOrderField => 'Display order *';

  @override
  String get menuDisplayOrderHelper => 'Non-negative integer (0 or greater).';

  @override
  String get menuGroupActiveSwitch => 'Group is active';

  @override
  String get menuAllGroups => 'All groups';

  @override
  String get menuGroupInactiveWarning => 'Group is inactive';

  @override
  String get menuSelectGroupTitle => 'Select menu group';

  @override
  String menuCurrentGroupLine(String name) {
    return 'Current group: $name';
  }

  @override
  String menuCurrentGroupInactiveLine(String name) {
    return 'Current group: $name (inactive)';
  }

  @override
  String get menuSearchGroupLabel => 'Search group';

  @override
  String get menuNoMatchingGroup => 'No matching groups found.';

  @override
  String menuPageSummary(int page, int total) {
    return 'Page $page/$total';
  }

  @override
  String get menuGroupPrevPage => 'Groups: previous page';

  @override
  String get menuGroupNextPage => 'Groups: next page';

  @override
  String get menuCloseGroupPicker => 'Close group picker';

  @override
  String get menuCameraPermissionDenied =>
      'Camera permission is required to take a photo.';

  @override
  String get menuCameraPermissionTitle => 'Camera permission required';

  @override
  String get menuCameraPermissionBlockedMessage =>
      'Camera access is blocked. Enable it in Settings to take item photos.';

  @override
  String get menuLater => 'Later';

  @override
  String get menuOpenSettings => 'Open Settings';

  @override
  String get menuCameraOpenError => 'Could not open camera. Please try again.';

  @override
  String get menuGalleryOpenError =>
      'Could not open photo library. Please grant permission in Settings.';

  @override
  String get menuItemImageLabel => 'Item photo';

  @override
  String get menuPickImage => 'Choose photo';

  @override
  String get menuTakePhoto => 'Take photo';

  @override
  String get menuRemoveImage => 'Remove photo';

  @override
  String get menuImagePendingUpload =>
      'Photo will be uploaded when saving the item.';

  @override
  String get menuImageFormatHelper => 'JPG, PNG, or WebP, max 5 MB.';

  @override
  String get menuGroupInactiveShort => 'Group off';

  @override
  String get menuTrackInventoryShort => 'Tracked';

  @override
  String get menuStoppedSelling => 'Disabled';

  @override
  String get menuCreatingItem => 'Adding item…';

  @override
  String get menuSavingChanges => 'Saving changes…';

  @override
  String get menuUploadingImage => 'Uploading photo…';

  @override
  String get menuReloading => 'Reloading…';

  @override
  String get menuEditItemTitle => 'Edit item';

  @override
  String get menuSaveAndAddRecipe => 'Save & add recipe';

  @override
  String get menuCreateItemSubmit => 'Create item';

  @override
  String menuEditItemGroupHint(String group) {
    return 'Current group: $group. Status and group are changed via separate actions.';
  }

  @override
  String get menuItemNameField => 'Item name *';

  @override
  String get menuItemUnitField => 'Unit *';

  @override
  String get menuItemUnitDirectHelper =>
      'Stock receipt and deduction unit, e.g. can, bottle. No case-to-unit conversion.';

  @override
  String get menuItemUnitHelper => 'E.g. cup, portion, plate.';

  @override
  String get menuSalePriceField => 'Sale price *';

  @override
  String get menuSalePriceHelper =>
      'Use a dot for decimals, e.g. 35000.50. Up to 2 decimal places.';

  @override
  String get menuNewItemAvailableHint => 'New items start as available.';

  @override
  String get menuRefCostWillClear => 'Configuration will be cleared on save.';

  @override
  String get menuRefCostWillConfirmZero =>
      'Zero cost will be confirmed on save.';

  @override
  String get menuRefCostWillConfirmInput =>
      'Entered cost will be confirmed on save.';

  @override
  String get menuRefCostConfigured => 'Cost configured';

  @override
  String get menuManualRefCostLabel => 'Manual / backup reference cost';

  @override
  String get menuRefCostPerUnitLabel => 'Reference cost / unit';

  @override
  String get menuRefCostHelperDefault =>
      'Cost per 1 base unit. Can be left empty on creation; enter 0 explicitly to confirm zero cost.';

  @override
  String menuRefCostHelperWithUnit(String unit) {
    return 'Cost per 1 $unit. Can be left empty on creation; enter 0 explicitly to confirm zero cost.';
  }

  @override
  String get menuRefCostEnterOrClearError =>
      'Enter a cost or choose “Clear cost configuration”.';

  @override
  String get menuRefCostManualNote =>
      'This manual cost is stored separately from the recipe cost estimate.';

  @override
  String get menuRefCostReceiptNote =>
      'Confirming stock receipts recalculates this cost using weighted average.';

  @override
  String get menuRefCostConfirmZeroAction => 'Confirm zero cost';

  @override
  String get menuRefCostClearAction => 'Clear cost configuration';

  @override
  String get menuRefCostClearTitle => 'Clear cost configuration?';

  @override
  String get menuRefCostClearMessage =>
      'On save, reference cost will reset to 0 and be marked unconfigured. Recipes and order history are preserved.';

  @override
  String get menuRefCostKeepAction => 'Keep cost';

  @override
  String get menuRefCostClearConfirm => 'Clear configuration';

  @override
  String get recipeMenuUpdateScopeChanged =>
      'Your session or menu update permissions have changed.';

  @override
  String get recipeMenuBusy =>
      'A menu item action is already in progress. Please wait.';

  @override
  String get recipeMenuConfigVerifyFailed =>
      'Could not verify item configuration. Reload to check.';

  @override
  String get recipeDirectStockConflict =>
      'Item uses direct stock deduction. Change inventory tracking in “Edit info” before enabling recipes.';

  @override
  String recipeSavedNotEnabled(String message) {
    return 'Recipe saved, but not enabled yet. $message';
  }

  @override
  String recipeDisabledArchiveFailed(String message) {
    return 'Recipe usage disabled, but archiving failed. $message';
  }

  @override
  String get recipeScopeChanged =>
      'Your session or recipe permissions have changed.';

  @override
  String get recipeUnchanged => 'No actual changes to the recipe.';

  @override
  String get recipeBaselineChanged =>
      'The active version has changed. Reload to check before saving; your draft is preserved.';

  @override
  String get recipeValidationError => 'Please check the recipe details.';

  @override
  String get recipeInvalidHistoryFilter => 'Invalid history filter.';

  @override
  String get recipeActiveAlreadyExists =>
      'An active recipe already exists for this item. Reload to check.';

  @override
  String get recipeActionBusy =>
      'A recipe action is already in progress. Please wait.';

  @override
  String get recipeMutationOutcomeUnknown =>
      'Could not confirm whether the recipe was saved. Check the active version and history before retrying.';

  @override
  String get recipeCostLoadFailed => 'Could not load data. Please try again.';

  @override
  String get recipeIngredientAccessRequired =>
      'Ingredient view permission is required to search, add, or verify recipe ingredients.';

  @override
  String get recipeIngredientSearchMaxLength =>
      'Ingredient search keyword must be at most 100 characters.';

  @override
  String get recipeSearchKeywordMaxLength =>
      'Keyword must be at most 100 characters.';

  @override
  String get recipeNoAccessMessage =>
      'You do not have permission to view recipes or the recipe feature is unavailable.';

  @override
  String get recipeLoadActiveFailed => 'Could not load the active version.';

  @override
  String get recipeNoCreatePermission =>
      'You do not have permission to set up a recipe in the current state.';

  @override
  String get recipeNoUpdatePermission =>
      'You do not have permission to create a new version in the current state.';

  @override
  String get recipeActiveChangedBeforeArchive =>
      'The active version has changed. Please review before archiving.';

  @override
  String get recipeMenuConfigUnverified =>
      'Could not verify item configuration.';

  @override
  String get recipeNeedDisableBeforeArchive =>
      'This item is using the recipe. Someone with menu update permission must disable it before archiving.';

  @override
  String get recipeDisableAndArchiveTitle => 'Disable and archive recipe?';

  @override
  String get recipeArchiveTitle => 'Archive recipe?';

  @override
  String recipeDisableAndArchiveMessage(int version) {
    return 'Disable recipe usage for upcoming orders, then archive version $version. Existing order lines and history remain intact.';
  }

  @override
  String recipeArchiveMessage(int version) {
    return 'Archive version $version? The recipe and history remain preserved. If the item is currently using it, disable it with menu update permission first.';
  }

  @override
  String get recipeDisableAndArchiveConfirm => 'Disable & archive';

  @override
  String get recipeArchiveConfirm => 'Archive';

  @override
  String recipeArchivedSuccess(int version) {
    return 'Archived version $version.';
  }

  @override
  String recipeArchivedVerifyFailed(int version, String error) {
    return 'Archived version $version. Could not verify active version: $error';
  }

  @override
  String get recipeSavedNoRecipeNotice =>
      'Item saved without a recipe yet; inventory will not be deducted.';

  @override
  String get recipeNoActiveTitle => 'No active recipe version';

  @override
  String get recipeNoActiveSubtitle =>
      'Set up yield and ingredients for the whole recipe. You can still view past versions in History.';

  @override
  String get recipeSetupAction => 'Set up recipe';

  @override
  String get recipeCreateVersionAction => 'Create new version';

  @override
  String get recipeActionsTooltip => 'Recipe actions';

  @override
  String get recipeArchiveAction => 'Archive recipe';

  @override
  String get recipeSortVersion => 'Version';

  @override
  String get recipeNoHistory => 'No recipe history yet.';

  @override
  String recipeVersionLabel(int version) {
    return 'Version $version';
  }

  @override
  String get recipeActiveStatus => 'Active version';

  @override
  String get recipeArchivedStatus => 'Archived';

  @override
  String recipeYieldLine(String quantity, String unit) {
    return 'Yield: $quantity $unit';
  }

  @override
  String recipeIngredientCount(int count) {
    return '$count ingredients';
  }

  @override
  String recipeUpdatedLine(String date) {
    return 'Updated: $date';
  }

  @override
  String get recipeViewDetails => 'View details';

  @override
  String get recipeHistoryPrevPage => 'Previous history page';

  @override
  String recipeHistoryPageSummary(int page, int total, int count) {
    return 'Page $page/$total • $count recipes';
  }

  @override
  String get recipeHistoryNextPage => 'Next history page';

  @override
  String get recipeRefreshTooltip => 'Refresh recipe';

  @override
  String recipeMenuItemUnitLine(String unit) {
    return 'Item unit: $unit';
  }

  @override
  String recipeMenuLoadFailed(String error) {
    return 'Could not load menu item info: $error';
  }

  @override
  String get recipeHistoryTab => 'History';

  @override
  String get recipeDetailTitle => 'Recipe details';

  @override
  String get recipeReuseForNewVersion => 'Use this content for new version';

  @override
  String get recipeApplicationOnLine => 'Use recipe: On';

  @override
  String get recipeApplicationOffLine => 'Use recipe: Off';

  @override
  String get recipeApplicationDirectNotice =>
      'Item uses direct stock deduction so recipes are not applied. Change inventory tracking in “Edit info”.';

  @override
  String get recipeMenuConfigNotLoaded => 'Could not load item configuration.';

  @override
  String get recipeApplicationEnabledSubtitle =>
      'Using recipe for upcoming orders.';

  @override
  String get recipeApplicationDisabledSubtitle =>
      'Off. Saved recipe versions are preserved.';

  @override
  String get recipeApplicationFeatureRequired =>
      'Requires the recipe management feature to enable. You can still disable it if currently active.';

  @override
  String get recipeReloadMenuConfig => 'Reload item configuration';

  @override
  String get recipeCostPanelTitle => 'Price & cost';

  @override
  String get recipeCostRefreshAction => 'Refresh estimate';

  @override
  String get recipeCostConfigureIngredient => 'Configure ingredient costs';

  @override
  String get recipeCostRetryCost => 'Retry cost';

  @override
  String recipeCostSaleLoadFailed(String error) {
    return 'Could not load sale price: $error';
  }

  @override
  String get recipeCostRetrySale => 'Retry sale price';

  @override
  String get recipeCostStaleNotice =>
      'Previous estimate shown. Refresh to compare with latest prices.';

  @override
  String get recipeCostSaleStaleNotice =>
      'Item info or reference cost has changed. Refresh before comparing.';

  @override
  String get recipeCostCurrentSaleLabel => 'Current sale price';

  @override
  String recipeCostCurrentSaleUnitLabel(String unit) {
    return 'Current sale price / $unit';
  }

  @override
  String get recipeCostLoading => 'Loading…';

  @override
  String get recipeCostNoData => 'No data';

  @override
  String get recipeCostNoMenuPermission =>
      'You do not have permission to view menu items.';

  @override
  String get recipeCostCurrencyPending =>
      'Currency unknown; waiting for cost estimate.';

  @override
  String get recipeCostManualNote =>
      'Saved separately on the item; does not replace the recipe estimate.';

  @override
  String get recipeCostEstimatedLabel => 'Estimated cost';

  @override
  String recipeCostEstimatedUnitLabel(String unit) {
    return 'Estimated cost / $unit';
  }

  @override
  String get recipeCostMarginLabel => 'Margin before other costs';

  @override
  String get recipeCostNotComparable => 'Cannot compare';

  @override
  String get recipeCostRatioLabel => 'Cost / sale ratio';

  @override
  String get recipeCostCannotCompute => 'Cannot calculate';

  @override
  String get recipeCostNotApplicable => 'N/A';

  @override
  String get recipeCostRatioFormula => 'Cost ÷ sale price × 100%';

  @override
  String get recipeCostCompareNoSalePrice =>
      'Current sale price is unavailable for comparison.';

  @override
  String get recipeCostCompareCurrencyMismatch =>
      'Could not confirm both prices share the same currency.';

  @override
  String get recipeCostCompareUnitMismatch =>
      'Sale unit differs from yield unit; no automatic conversion.';

  @override
  String get recipeCostHigherThanSaleWarning =>
      'Estimated cost is higher than sale price.';

  @override
  String get recipeCostExcludesOtherCosts =>
      'Excludes labor, operations, taxes, fees, and other overhead.';

  @override
  String recipeCostTotalBatch(String amount) {
    return 'Total batch cost: $amount';
  }

  @override
  String recipeCostVersionStatus(int version, String status) {
    return 'Version $version · $status';
  }

  @override
  String get recipeCostBasisNote =>
      'Estimated from current reference costs of ingredients.';

  @override
  String get recipeCostHistoricalNote =>
      'Quantities belong to the selected version; ingredient prices are current, not historical.';

  @override
  String recipeCostEstimatedAt(String date) {
    return 'Estimated at: $date';
  }

  @override
  String recipeCostWarningsHeader(String details) {
    return 'Reference cost warnings:\n$details';
  }

  @override
  String recipeCostBreakdownTitle(int count) {
    return 'Cost by ingredient ($count)';
  }

  @override
  String get recipeCostColIngredientSku => 'Ingredient / SKU';

  @override
  String get recipeCostColUnit => 'Unit';

  @override
  String get recipeCostColQuantity => 'Quantity';

  @override
  String get recipeCostColWaste => 'Waste';

  @override
  String get recipeCostColGrossQuantity => 'Gross qty';

  @override
  String get recipeCostColUnitCost => 'Ref cost / unit';

  @override
  String get recipeCostColLineCost => 'Line cost';

  @override
  String get recipeCostCheckRefPrice => '⚠ Check reference cost';

  @override
  String recipeQuantityLine(String quantity, String unit) {
    return 'Quantity: $quantity $unit';
  }

  @override
  String recipeWasteLine(String percent) {
    return 'Waste: $percent%';
  }

  @override
  String recipeCostGrossQuantityLine(String quantity, String unit) {
    return 'Gross qty: $quantity $unit';
  }

  @override
  String recipeCostUnitPriceLine(String price, String unit) {
    return 'Ref cost: $price/$unit';
  }

  @override
  String recipeCostLineTotal(String amount) {
    return 'Line cost: $amount';
  }

  @override
  String recipeYieldHeading(String quantity, String unit) {
    return 'Quantities below produce $quantity $unit';
  }

  @override
  String get recipeReconcilePermissionRequired =>
      'Menu and ingredient view permissions are required to verify current units and status before reusing history. History content remains readable.';

  @override
  String recipeVerifyMenuUnitFailed(String error) {
    return 'Could not verify item unit: $error';
  }

  @override
  String recipeMenuUnitChangedHistory(String unit) {
    return 'Item unit has changed. Re-enter yield in $unit; previous quantity was not converted.';
  }

  @override
  String get recipeIngredientInactiveBlocked =>
      'Ingredient is no longer active. Replace or remove this row.';

  @override
  String recipeIngredientUnitChanged(String oldUnit, String newUnit) {
    return 'Unit changed from $oldUnit to $newUnit. Re-enter quantity; no automatic conversion.';
  }

  @override
  String get recipeIngredientDeletedBlocked =>
      'Ingredient was deleted or is no longer accessible. Replace or remove this row.';

  @override
  String recipeIngredientVerifyFailed(String error) {
    return 'Could not verify ingredient: $error Replace or remove this row.';
  }

  @override
  String get recipeDiscardTitle => 'Discard recipe changes?';

  @override
  String get recipeDiscardMessage =>
      'Unsaved draft changes will be lost. The active version remains unchanged.';

  @override
  String get recipeDiscardConfirm => 'Discard draft';

  @override
  String get recipeEnterReplacementQuantity =>
      'Enter quantity for the replacement ingredient.';

  @override
  String get recipeIngredientCountRangeError =>
      'A recipe requires between 1 and 100 ingredients.';

  @override
  String get recipeDuplicateIngredientError =>
      'Ingredient is already in the recipe.';

  @override
  String get recipeVerifyUnitPermissionRequired =>
      'Menu view permission is required to verify yield unit before setting up a recipe.';

  @override
  String recipeMenuUnitChangedSave(String unit) {
    return 'Item unit has changed. Re-enter yield in $unit; no automatic conversion.';
  }

  @override
  String get recipeVerifyIngredientsPermissionRequired =>
      'Ingredient view permission is required to verify newly selected ingredients.';

  @override
  String get recipeCheckedNoActive =>
      'Latest data checked. No active version exists yet. Your draft is preserved. Review before saving or reloading.';

  @override
  String recipeCheckedWithActive(int version) {
    return 'Latest data checked. Active version is version $version. Your draft is preserved. Review before saving or reloading.';
  }

  @override
  String get recipeReloadDraftTitle => 'Reload draft from active version?';

  @override
  String get recipeReloadDraftMessage =>
      'Your current draft will be replaced with the latest data. Review before saving.';

  @override
  String get recipeReloadDraftConfirm => 'Replace draft';

  @override
  String get recipeNoSavePermissionLatest =>
      'You do not have permission to save a recipe in the latest state.';

  @override
  String get recipeVerifyUnitNeedMenuPermission =>
      'Could not verify current item unit. Menu view permission is required.';

  @override
  String recipeVerifyUnitWithError(String error) {
    return 'Could not verify current item unit. $error';
  }

  @override
  String get recipeIngredientQuantityField => 'Quantity for entire recipe';

  @override
  String recipeUnitHelper(String unit) {
    return 'Unit: $unit';
  }

  @override
  String get recipeWastePercentField => 'Waste (%)';

  @override
  String get recipeWastePercentHelper => 'From 0 to 100';

  @override
  String get recipeReplaceIngredient => 'Replace ingredient';

  @override
  String get recipeRemoveIngredient => 'Remove from recipe';

  @override
  String get recipeCheckActiveAndHistory => 'Check active & history';

  @override
  String get recipeReloadDraft => 'Reload draft';

  @override
  String get recipeSavedEnableOnlyNotice =>
      'Recipe saved. Just verify and enable usage; no need to save the recipe again.';

  @override
  String get recipeCheckAndEnable => 'Verify & enable usage';

  @override
  String get recipeNeedMenuUnitToSetup =>
      'Menu view permission and current item unit data are required to set up a recipe.';

  @override
  String get recipeVerifyingHistoryNotice =>
      'Verifying current item and ingredients. Historical versions are not activated directly.';

  @override
  String get recipeYieldSectionTitle => 'Recipe yield';

  @override
  String get recipeYieldField => 'Yield for entire recipe';

  @override
  String get recipeYieldUnitUnavailableHelper =>
      'Follows item unit; catalog data is not readable.';

  @override
  String recipeYieldUnitReadOnlyHelper(String unit) {
    return 'Unit: $unit (read-only)';
  }

  @override
  String get recipeYieldExample =>
      'Example: if the recipe yields 10 bowls, the ingredient quantities below are for all 10 bowls.';

  @override
  String recipeIngredientsSectionTitle(int count) {
    return 'Ingredients ($count/100)';
  }

  @override
  String get recipeNoIngredientViewNotice =>
      'Ingredient view permission is required to add or replace ingredients. You can still edit quantities on existing snapshot lines.';

  @override
  String get recipeMaxIngredientsReached => 'Reached the 100-ingredient limit.';

  @override
  String get recipeSaveDoesNotEnableNote =>
      'Saving a recipe does not automatically enable it. Active version and recipe usage are managed separately.';

  @override
  String get recipeProcessing => 'Processing…';

  @override
  String get recipeSaveAction => 'Save recipe';

  @override
  String get recipeSaveAndEnableAction => 'Save & use recipe';

  @override
  String get recipePickerTitle => 'Select ingredients';

  @override
  String get recipePickerPermissionRequired =>
      'Ingredient view permission is required to search or replace ingredients.';

  @override
  String get recipePickerSearchHint => 'Search name or SKU';

  @override
  String recipePickerSelectedCount(int selected, int max) {
    return 'Selected $selected/$max more ingredients';
  }

  @override
  String get recipePickerEmpty => 'No matching ingredients.';

  @override
  String get recipePickerAlreadyInRecipe => 'Already in recipe';

  @override
  String get recipePickerPrevPage => 'Previous page';

  @override
  String get recipePickerNextPage => 'Next page';

  @override
  String recipePickerAddCount(int count) {
    return 'Add $count ingredients';
  }

  @override
  String get invAlertStatusOpen => 'Unread';

  @override
  String get invAlertStatusAcknowledged => 'Acknowledged';

  @override
  String get invAlertStatusResolved => 'Resolved';

  @override
  String get invAlertResStockRecovered => 'Stock recovered';

  @override
  String get invAlertResThresholdDisabled => 'Alert threshold disabled';

  @override
  String get invAlertResWarehouseInactive => 'Warehouse inactive';

  @override
  String get invAlertResWarehouseDeleted => 'Warehouse deleted';

  @override
  String get invAlertResIngredientUntracked => 'Item stock tracking disabled';

  @override
  String get invAlertResIngredientDeleted => 'Item deleted';

  @override
  String get invAlertResUnitChanged => 'Item unit changed';

  @override
  String get invAuditStatusDraft => 'Draft';

  @override
  String get invAuditStatusCounting => 'Counting';

  @override
  String get invAuditStatusConfirmed => 'Confirmed';

  @override
  String get invAuditStatusCancelled => 'Cancelled';

  @override
  String get invDocTypeReceipt => 'Stock In';

  @override
  String get invDocTypeIssue => 'Stock Out';

  @override
  String get invDocTypeAdjustment => 'Adjustment';

  @override
  String get invDocStatusDraft => 'Draft';

  @override
  String get invDocStatusConfirmed => 'Confirmed';

  @override
  String get invDocStatusCancelled => 'Cancelled';

  @override
  String get invAdjIncrease => 'Increase';

  @override
  String get invAdjDecrease => 'Decrease';

  @override
  String get invTxTypeRecipeUse => 'Recipe consumption';

  @override
  String get invTxTypeDirectUse => 'Direct deduction';

  @override
  String get invTxTypeReceipt => 'Stock in';

  @override
  String get invTxTypeIssue => 'Stock out';

  @override
  String get invTxTypeAdjIncrease => 'Adjustment (+)';

  @override
  String get invTxTypeAdjDecrease => 'Adjustment (-)';

  @override
  String get invTxSourceDocument => 'Stock document';

  @override
  String get invTxSourceOrderItem => 'Order item';

  @override
  String get invItemTypeMenuItem => 'Menu item';

  @override
  String get invItemTypeIngredient => 'Ingredient';

  @override
  String get invErrScopeChanged =>
      'Session or inventory permissions have changed.';

  @override
  String get invErrBusy => 'An operation on this data is already in progress.';

  @override
  String get invErrInvalidResponse =>
      'Could not verify inventory data. Reload to check.';

  @override
  String get invErrValidation => 'Please check the entered information.';

  @override
  String get invErrAlertFilterInvalid =>
      'Invalid filter. Keyword max 100 characters; start time must be before end time.';

  @override
  String get invErrAlertPollInvalid =>
      'Could not load alert updates. The system will retry.';

  @override
  String get invAlertNoticeMany => 'Multiple new low-stock alerts.';

  @override
  String get invAlertNoticeSingle => 'New low-stock alert.';

  @override
  String invAlertNoticeCount(int count) {
    return '$count new low-stock alerts.';
  }

  @override
  String get invErrFilterKeywordMax =>
      'Invalid filter; keyword max 100 characters.';

  @override
  String get invErrKeywordMax => 'Keyword max 100 characters.';

  @override
  String get invErrConcurrentBalance =>
      'Stock or reserved quantity just changed. Reload to verify before editing threshold.';

  @override
  String get invErrBalanceChanged => 'Stock data has changed. Reload to check.';

  @override
  String get invErrFilterDateRangeInvalid => 'Invalid filter or time range.';

  @override
  String get invErrFilterDaysInvalid => 'Invalid filter or date range.';

  @override
  String get invErrWarehouseInactiveOrInvalid =>
      'Warehouse is inactive or no longer valid.';

  @override
  String get invErrAuditCountRequired =>
      'Enter count; blank does not clear saved count.';

  @override
  String get invErrAuditCountFormat =>
      'Non-negative number, up to 11 integer and 3 decimal digits.';

  @override
  String get invErrLineNoteMax => 'Line note max 1000 characters.';

  @override
  String get invErrAuditConcurrent =>
      'Session changed on server. Draft kept; reconcile before saving.';

  @override
  String get invErrAuditItemFilterInvalid => 'Invalid audit line filter.';

  @override
  String get invErrAuditNoteInvalid =>
      'Cannot edit or note exceeds 2000 characters.';

  @override
  String invAuditPartialSaved(int saved, int remaining) {
    return 'Saved $saved lines; $remaining lines not yet confirmed.';
  }

  @override
  String invAuditSavedCounts(int count) {
    return 'Saved $count counted lines.';
  }

  @override
  String get invAuditVerifyConfirmed =>
      'Reconciled and confirmed server result.';

  @override
  String get invAuditVerifyLoaded =>
      'Loaded latest data. Reconcile your draft before continuing.';

  @override
  String get invAuditVerifyUnconfirmed =>
      'Could not confirm if request was applied. Draft and original request kept for reconciliation.';

  @override
  String get invErrItemMismatch =>
      'Item is not valid for the current document/warehouse.';

  @override
  String get invErrLineNotFound => 'Line no longer exists.';

  @override
  String get invErrItemAlreadyInDoc => 'Item is already in the document.';

  @override
  String get invErrCreateMaxLines => 'Maximum 100 lines on creation.';

  @override
  String get invErrDocManagedByAudit =>
      'Document is managed by stock audit and is read-only.';

  @override
  String get invErrDocChanged => 'Document has changed. Reload to reconcile.';

  @override
  String get invErrNoteMax => 'Note max 2000 characters.';

  @override
  String get invErrCannotChangeLineItem =>
      'Cannot change item of a saved line.';

  @override
  String get invErrDocNeedsLineToConfirm =>
      'Document needs at least one line to confirm.';

  @override
  String get invErrWarehouseInactiveConfirm =>
      'Warehouse is inactive and cannot be confirmed. You can still edit or cancel the draft.';

  @override
  String get invErrEditDataChanged => 'The data being edited has changed.';

  @override
  String get invErrWarehouseActionInvalid =>
      'Action is not available for the current warehouse status.';

  @override
  String get invErrTxFilterInvalid => 'Invalid transaction filter.';

  @override
  String get invReload => 'Reload';

  @override
  String get invReloadToReconcile => 'Reload to reconcile';

  @override
  String invResultsCount(int count) {
    return '$count results';
  }

  @override
  String get invPrevPage => 'Previous page';

  @override
  String get invNextPage => 'Next page';

  @override
  String invPageOf(int current, int total) {
    return 'Page $current/$total';
  }

  @override
  String get invSearchWarehouse => 'Search warehouse';

  @override
  String get invSearchItem => 'Search items';

  @override
  String get invSearchWarehouseHint => 'Warehouse code or name';

  @override
  String get invSearchItemHint => 'Name or SKU';

  @override
  String get invFilterWarehouse => 'Warehouse filters';

  @override
  String get invFilterStock => 'Stock filters';

  @override
  String get invStatus => 'Status';

  @override
  String get invStatusEnabled => 'Enabled';

  @override
  String get invStatusDisabled => 'Disabled';

  @override
  String get invSort => 'Sort';

  @override
  String get invDraftReloadTitle => 'Replace current draft?';

  @override
  String get invDraftReloadMessage =>
      'Your current input will be replaced with the latest data. Please review before saving.';

  @override
  String get invKeepDraft => 'Keep draft';

  @override
  String get invLoadLatest => 'Load latest';

  @override
  String get invNoAccessInventory =>
      'You need inventory view permission and inventory management feature to open this screen.';

  @override
  String get invNoAccessSection =>
      'You do not have permission or feature access for this inventory section.';

  @override
  String get invNoAccessFeature =>
      'You do not have permission to open this feature.';

  @override
  String get invSectionBalancesDesc =>
      'Track item quantities across each warehouse.';

  @override
  String get invSectionWarehousesDesc =>
      'Manage warehouses and the default warehouse.';

  @override
  String get invSectionDocumentsDesc =>
      'Track stock-in, stock-out, and adjustment documents.';

  @override
  String get invSectionTransactionsDesc =>
      'Review all stock-in, stock-out, adjustment, and consumption movements.';

  @override
  String get invSectionAlertsDesc =>
      'Monitor and handle low-stock alert episodes.';

  @override
  String get invSectionAuditsDesc =>
      'Reconcile physical counts and finalize stock audits.';

  @override
  String get invReloadInventoryTooltip => 'Reload inventory';

  @override
  String get invLowStockOnlyChip => 'Low stock only';

  @override
  String get invAllWarehouses => 'All warehouses';

  @override
  String get invLowStockUnavailable =>
      'Low-stock alert feature is not available.';

  @override
  String get invLoadingWarehouses => 'Loading warehouses…';

  @override
  String get invNoWarehousesGuide =>
      'No warehouses yet. Tap “Manage warehouses” above to create the first one.';

  @override
  String get invSelectWarehousePrompt =>
      'Tap “Select warehouse” to view stock.';

  @override
  String get invAddWarehouse => 'Add warehouse';

  @override
  String get invWarehouseCreated => 'Warehouse created.';

  @override
  String get invMoreActions => 'More actions';

  @override
  String get invStockMovements => 'Stock movements';

  @override
  String get invManageWarehouses => 'Manage warehouses';

  @override
  String get invSelectWarehouse => 'Select warehouse';

  @override
  String invViewingWarehouseSemantics(String name) {
    return 'Viewing warehouse: $name. Change warehouse';
  }

  @override
  String get invDefaultBadge => 'Default';

  @override
  String get invWarehouseNotFound => 'No matching warehouses found.';

  @override
  String invWarehouseCodePrefix(String code) {
    return 'Code $code';
  }

  @override
  String get invInactiveBadge => 'Inactive';

  @override
  String get invActiveBadge => 'Active';

  @override
  String get invWarehouseEnable => 'Enable warehouse';

  @override
  String get invWarehouseDisable => 'Disable warehouse';

  @override
  String get invWarehouseMakeDefault => 'Set as default';

  @override
  String get invWarehouseDelete => 'Delete warehouse';

  @override
  String get invWarehouseDetailTitle => 'Warehouse details';

  @override
  String invConfirmAction(String action) {
    return 'Confirm $action';
  }

  @override
  String invWarehouseCodeLabel(String code) {
    return 'Warehouse code: $code';
  }

  @override
  String invCreatedDateLabel(String date) {
    return 'Created: $date';
  }

  @override
  String invUpdatedDateLabel(String date) {
    return 'Updated: $date';
  }

  @override
  String get invWarehouseDeletePrompt =>
      'Soft-delete this warehouse? Its code is retained and cannot be reused.';

  @override
  String get invWarehouseDisablePrompt =>
      'Deactivate this warehouse? It can only be disabled when all stock balances are 0.';

  @override
  String get invWarehouseEnablePrompt => 'Re-enable this warehouse?';

  @override
  String get invWarehouseMakeDefaultPrompt =>
      'Set this warehouse as default? The current default warehouse will be replaced.';

  @override
  String get invReloadBeforeCloseOrRetry =>
      'Reload to verify the result before closing or retrying.';

  @override
  String get invEditWarehouse => 'Edit warehouse';

  @override
  String get invCreateWarehouse => 'Create warehouse';

  @override
  String get invSaveChanges => 'Save changes';

  @override
  String get invWarehouseCodeField => 'Warehouse code';

  @override
  String get invWarehouseCodeHint => 'e.g. MAIN-WH';

  @override
  String get invWarehouseNameField => 'Warehouse name';

  @override
  String get invWarehouseNameHint => 'e.g. Main warehouse';

  @override
  String get invFirstWarehouseDefaultHint =>
      'The first warehouse will automatically be set as default.';

  @override
  String get invWarehouseCreateUncertain =>
      'Unclear if the warehouse was saved. Reload the warehouse list before retrying.';

  @override
  String get invCheckWarehouseByCode => 'Check warehouse by code';

  @override
  String get invWarehouseCodeNotFoundOnServer =>
      'No warehouse with this exact code found. Review before submitting again.';

  @override
  String get invWarehouseCodeExistsOnServer =>
      'A warehouse with this code already exists on the server. Reconcile instead of creating a duplicate.';

  @override
  String get invDataReconciled => 'Data reconciled';

  @override
  String get invWarehouseUpdated => 'Warehouse updated.';

  @override
  String invWarehouseActionsTooltip(String name) {
    return 'Actions for warehouse $name';
  }

  @override
  String get invViewDetails => 'View details';

  @override
  String get invEditInfo => 'Edit info';

  @override
  String get invSortCreatedAt => 'Created date';

  @override
  String get invSortUpdatedAt => 'Updated';

  @override
  String get invKeepingPreviousDataReconcile =>
      'Showing previous data. Reload to reconcile.';

  @override
  String get invNoMatchingWarehouses =>
      'No matching warehouses. Change filters or add a new warehouse if permitted.';

  @override
  String get invActionsCol => 'Actions';

  @override
  String invEndWarehouses(int count) {
    return 'Showing all $count warehouses';
  }

  @override
  String get invThresholdUpdated => 'Stock threshold updated.';

  @override
  String get invBadgeLowStock => 'Low stock';

  @override
  String get invBadgeAlertDisabled => 'Alert disabled';

  @override
  String get invBadgeInThreshold => 'In stock';

  @override
  String get invBadgeNotConfigured => 'Not configured';

  @override
  String get invBadgeItemInactive => 'Item inactive';

  @override
  String get invDetail => 'Details';

  @override
  String get invEditThreshold => 'Edit threshold';

  @override
  String get invWarehouseInactiveReadOnly =>
      'Warehouse is inactive. You can still view stock balances.';

  @override
  String get invSortItemName => 'Item name';

  @override
  String get invSku => 'SKU';

  @override
  String get invQuantity => 'Quantity';

  @override
  String get invThreshold => 'Threshold';

  @override
  String get invKeepingPreviousBalance =>
      'Showing previous data. Reload to check latest balances.';

  @override
  String get invEmptyLowStock => 'No matching low-stock items.';

  @override
  String get invEmptyBalances => 'No matching tracked items in this warehouse.';

  @override
  String get invItemCol => 'Item';

  @override
  String get invWarehouseCol => 'Warehouse';

  @override
  String get invInStockCol => 'In stock';

  @override
  String get invReservedCol => 'Reserved';

  @override
  String get invAvailableCol => 'Available';

  @override
  String invEndItems(int count) {
    return 'Showing all $count items';
  }

  @override
  String invWarehousePrefix(String name) {
    return 'Warehouse: $name';
  }

  @override
  String invBalanceSummaryWithThreshold(
    String inStock,
    String reserved,
    String threshold,
  ) {
    return 'In stock $inStock · Reserved $reserved · Alert below $threshold';
  }

  @override
  String invBalanceSummaryNoThreshold(String inStock, String reserved) {
    return 'In stock $inStock · Reserved $reserved · No alert threshold set';
  }

  @override
  String get invThresholdDialogEditTitle => 'Update stock threshold';

  @override
  String get invThresholdDialogViewTitle => 'Stock details';

  @override
  String get invViewMovements => 'View movements';

  @override
  String get invSaveThreshold => 'Save threshold';

  @override
  String get invCurrentThreshold => 'Current threshold';

  @override
  String get invWarehouseInactiveBalanceOnly =>
      'Warehouse is inactive; balances are read-only.';

  @override
  String get invMinThresholdLabel => 'Minimum threshold';

  @override
  String get invMinThresholdHint => 'e.g. 10.5';

  @override
  String get invMinThresholdHelper =>
      'Enter 0 to disable alerts. Alerts trigger when stock is at or below the threshold. Use a dot for decimals, up to 3 digits.';

  @override
  String get invKeepDraftReloadReconcile =>
      'Your draft is preserved. Reload and reconcile data before saving again.';

  @override
  String get invDateRangeCreated => 'Created date range';

  @override
  String invDateTo(String date) {
    return 'To $date';
  }

  @override
  String invDateFrom(String date) {
    return 'From $date';
  }

  @override
  String get invPickCreatedDateRange => 'Select created date range';

  @override
  String get invClearDateFilter => 'Clear date filter';

  @override
  String get invNoViewInventoryPerm =>
      'You do not have permission to view inventory.';

  @override
  String get invDocSavedTitle => 'Document saved';

  @override
  String get invOpenDocDetail => 'Open document details';

  @override
  String get invCreateDocTitle => 'Create document';

  @override
  String get invNeedDocCreatePerm =>
      'You need stock-in, stock-out, or adjustment permission to create documents.';

  @override
  String get invDocSavedSnackbar => 'Document saved.';

  @override
  String get invDocUncertainNotice =>
      'Unclear if the document was saved. Content is preserved; retrying will not create a duplicate.';

  @override
  String get invReconcileDocList => 'Check document list';

  @override
  String get invDocConflictTitle => 'Document reconciled?';

  @override
  String get invDocConflictMessage =>
      'Only start a new request after checking the list and confirming the document. Do not use this to retry a timed-out request.';

  @override
  String get invCheckedServerData => 'Checked server data';

  @override
  String get invDocTypeLabel => 'Document type';

  @override
  String get invChangeDocTypeTitle => 'Change document type?';

  @override
  String get invChangeDocTypeMessage =>
      'Current lines will be cleared to match the new document type.';

  @override
  String get invChangeDocTypeConfirm => 'Change type';

  @override
  String get invWarehouseInactiveNoCreate =>
      'Warehouse is inactive; cannot create a new document.';

  @override
  String get invChangeWarehouseTitle => 'Change document warehouse?';

  @override
  String get invChangeWarehouseMessage =>
      'Current lines will be cleared. Please re-select items and balances for the new warehouse.';

  @override
  String get invChangeWarehouseConfirm => 'Change warehouse';

  @override
  String get invDocNoteField => 'Document note';

  @override
  String invItemLinesCount(int count) {
    return '$count item lines';
  }

  @override
  String get invAddItem => 'Add item';

  @override
  String get invDraftNoStockChangeHint =>
      'Saving a draft does not change stock. You will review and confirm it on the document detail page.';

  @override
  String get invEmptyDraftLinesHint =>
      'No item lines yet. You can save an empty draft and add lines later.';

  @override
  String get invSavingDraft => 'Saving draft…';

  @override
  String get invRetryOriginalRequest => 'Retry original request';

  @override
  String get invSaveDraft => 'Save draft';

  @override
  String invLinesCount(int count) {
    return '$count lines';
  }

  @override
  String invLinesCountProvisional(int count) {
    return '$count lines · subtotal';
  }

  @override
  String invEditOrRemoveLineTooltip(String name) {
    return 'Edit or remove $name';
  }

  @override
  String get invEditLine => 'Edit line';

  @override
  String get invRemoveLine => 'Remove line';

  @override
  String get invCloseDocDetailBarrier => 'Close document details';

  @override
  String get invDocDetailTitle => 'Document details';

  @override
  String get invNoViewDocPerm =>
      'You do not have permission to view documents.';

  @override
  String get invReloadDetailTooltip => 'Reload details';

  @override
  String get invNoteSavedSnackbar => 'Note saved.';

  @override
  String get invLineSavedSnackbar => 'Item line saved.';

  @override
  String get invDeleteLineTitle => 'Delete item line?';

  @override
  String invDeleteLineMessage(String name, String code) {
    return 'Delete $name from document $code? The document remains a draft and stock is unchanged.';
  }

  @override
  String get invDeleteLine => 'Delete line';

  @override
  String get invLineDeletedNeedReload =>
      'Line deleted. Reload to check version.';

  @override
  String get invLineDeleted => 'Line deleted.';

  @override
  String get invConfirmDocTitle => 'Confirm document?';

  @override
  String get invCancelDraftTitle => 'Cancel draft?';

  @override
  String get invEffectAdjustment => 'stock increases/decreases per line';

  @override
  String get invEffectReceipt => 'stock increase';

  @override
  String get invEffectIssue => 'stock decrease';

  @override
  String invConfirmDocMessage(
    String code,
    String type,
    String warehouseName,
    String warehouseCode,
    int lineCount,
    String totalCost,
    String effect,
  ) {
    return '$code\n$type · $warehouseName ($warehouseCode)\n$lineCount lines · Total: $totalCost\n\nConfirming will record $effect. Any invalid line cancels the entire posting. Confirmed documents cannot be edited or cancelled.';
  }

  @override
  String invCancelDraftMessage(String code, String warehouseName) {
    return 'Cancel document $code at $warehouseName? Cancelling a draft does not change stock.';
  }

  @override
  String get invConfirmPostStock => 'Confirm & post stock';

  @override
  String get invCancelDocAction => 'Cancel document';

  @override
  String get invDocConfirmedSnackbar => 'Document confirmed.';

  @override
  String get invDraftCancelledSnackbar => 'Draft cancelled.';

  @override
  String get invDocRequiresReviewNotice =>
      'Could not load the latest document data. Reload before editing or confirming.';

  @override
  String get invGeneratedByAuditBadge => 'Generated by audit — read-only';

  @override
  String get invViewAuditSession => 'View audit session';

  @override
  String get invEditNote => 'Edit note';

  @override
  String get invConfirmDoc => 'Confirm document';

  @override
  String get invCancelDraft => 'Cancel draft';

  @override
  String invItemsHeaderCount(int count) {
    return 'Items ($count)';
  }

  @override
  String get invEmptyDocItemsHint =>
      'No items in this document yet. Add at least one line before confirming.';

  @override
  String get invQtyUnitCol => 'Quantity / Unit';

  @override
  String get invDirectionCol => 'Direction';

  @override
  String get invUnitCostCol => 'Unit cost';

  @override
  String get invLineTotalCol => 'Subtotal';

  @override
  String get invNoteCol => 'Note';

  @override
  String get invByYouSuffix => ' · by you';

  @override
  String get invCreatedAtLabel => 'Created';

  @override
  String get invConfirmedAtLabel => 'Confirmed';

  @override
  String get invCancelledAtLabel => 'Cancelled';

  @override
  String get invUpdatedAtLabel => 'Updated';

  @override
  String get invTotalValue => 'Total value';

  @override
  String get invLineDeletedKeepDraft =>
      'Line was deleted. Your draft is kept for comparison.';

  @override
  String get invAddLineTitle => 'Add item line';

  @override
  String get invEditLineTitle => 'Edit item line';

  @override
  String get invSaveLine => 'Save line';

  @override
  String invUnitPrefix(String unit) {
    return 'Unit: $unit';
  }

  @override
  String get invUnitCostField => 'Unit cost';

  @override
  String get invReceiptUnitCostRequiredField => 'Receipt unit cost *';

  @override
  String get invUnitCostAutoHint => 'Auto-filled from current unit cost';

  @override
  String get invAllowZeroCostConfirmLabel =>
      'Confirm 0 unit cost — this will lower the weighted average cost';

  @override
  String get invDocMaxLinesTooltip =>
      'Manual stock documents can have at most 100 lines';

  @override
  String get invPromptRecordExpenseTitle => 'Record expense in Cashbook?';

  @override
  String invPromptRecordExpenseMessage(String code, String amount) {
    return 'Receipt $code ($amount) has been added to stock. Do you want to record this expense in the Cashbook now?';
  }

  @override
  String get invPromptRecordExpenseLater => 'Later';

  @override
  String get invPromptRecordExpenseNow => 'Record expense now';

  @override
  String invProvisionalTotal(String amount) {
    return 'Estimated subtotal: $amount';
  }

  @override
  String invUnitConversionHint(String unit) {
    return 'Enter in $unit. The system does not auto-convert units (e.g. cases to cans).';
  }

  @override
  String get invDecimalInputHint =>
      'Use a decimal dot. Up to 3 decimal places for quantity, 2 for unit cost.';

  @override
  String get invAdjDirectionLabel => 'Adjustment direction';

  @override
  String get invLineNoteField => 'Line note';

  @override
  String get invDraftKeptReconcileHint =>
      'Draft preserved. Reload and reconcile before saving again.';

  @override
  String get invEditDocNoteTitle => 'Edit document note';

  @override
  String get invSaveNote => 'Save note';

  @override
  String get invFilterDocuments => 'Document filters';

  @override
  String get invSearchCodeOrNote => 'Search code or note';

  @override
  String get invDocTypeFilter => 'Document type';

  @override
  String get invAllTypes => 'All types';

  @override
  String get invDocStatusFilter => 'Document status';

  @override
  String get invAllStatuses => 'All statuses';

  @override
  String get invSortDocCode => 'Document code';

  @override
  String get invSortNewestLargest => 'Newest / highest';

  @override
  String get invSortOldestSmallest => 'Oldest / lowest';

  @override
  String get invClearWarehouseFilter => 'Clear warehouse filter';

  @override
  String get invKeepingPreviousResults => 'Showing results from previous load.';

  @override
  String get invShowingPreviousResults => 'Showing results from previous load.';

  @override
  String get invEmptyDocuments => 'No matching documents.';

  @override
  String get invDocCol => 'Document';

  @override
  String get invLineCountCol => 'Lines';

  @override
  String invEndDocuments(int count) {
    return 'Showing all $count documents';
  }

  @override
  String get invRecoverUnverifiedRequest => 'Recover unverified request';

  @override
  String invCreateDocTypeOption(String type) {
    return 'Create $type';
  }

  @override
  String get invStartOtherDocTitle => 'Start another document?';

  @override
  String get invStartOtherDocMessage =>
      'Your unsaved draft will be discarded. You can go back to continue the current document.';

  @override
  String get invStartOtherDocConfirm => 'Create another';

  @override
  String get invContinueDraftDoc => 'Continue draft document';

  @override
  String invDocRowSummary(String warehouse, int count, String date) {
    return '$warehouse · $count lines · Created $date';
  }

  @override
  String invNotePrefix(String note) {
    return 'Note: $note';
  }

  @override
  String get invPickItemTitle => 'Select item';

  @override
  String get invSearchNameOrSku => 'Search name or SKU';

  @override
  String get invAvailableFormulaHint =>
      'Available = In stock − Reserved for orders. Figures are for reference; re-checked upon confirmation.';

  @override
  String get invNoMatchingItems => 'No matching items.';

  @override
  String get invStockLabel => 'In stock';

  @override
  String get invAvailableShort => 'Available';

  @override
  String get invAlreadyInDocBadge => 'Already in document';

  @override
  String get invRunningLowBadge => 'Running low';

  @override
  String get invTxInvalidRoute =>
      'Invalid transaction filter. Please reopen stock history.';

  @override
  String get invTxHistoryTitle => 'Stock movement history';

  @override
  String get invUnpriced => 'Unpriced';

  @override
  String invOrderOrigin(String order, String item) {
    return 'Order: $order\nItem: $item';
  }

  @override
  String get invViewOrder => 'View order';

  @override
  String get invFilterTransactions => 'Movement filters';

  @override
  String get invSelectedFallback => 'selected';

  @override
  String get invSelectWarehouseFirstTooltip =>
      'Select a warehouse first to filter by item';

  @override
  String get invAllItems => 'All items';

  @override
  String invItemPrefix(String name) {
    return 'Item: $name';
  }

  @override
  String get invTxSourceLabel => 'Transaction source';

  @override
  String get invAllSources => 'All sources';

  @override
  String get invTxTypeLabel => 'Movement type';

  @override
  String get invAllTxTypes => 'All movements';

  @override
  String get invSortNewestFirstShort => 'Newest first';

  @override
  String get invSortOldestFirstShort => 'Oldest first';

  @override
  String get invReloadTransactionsTooltip => 'Reload movements';

  @override
  String invDocPrefix(String name) {
    return 'Document: $name';
  }

  @override
  String invOrderPrefix(String id) {
    return 'Order: $id';
  }

  @override
  String invOrderItemPrefix(String id) {
    return 'Order item: $id';
  }

  @override
  String get invEmptyTxFiltered =>
      'No movements match the filter. Try removing filters or changing the date range.';

  @override
  String get invEmptyTxAll =>
      'No stock movements yet. History appears after stock documents are confirmed or items are prepared.';

  @override
  String get invTimeWarehouseCol => 'Time / Warehouse';

  @override
  String get invTypeCol => 'Type';

  @override
  String get invDiffCol => 'Change';

  @override
  String get invBeforeAfterCol => 'Before → after';

  @override
  String invTxDetailLine(String warehouse, String cost, String source) {
    return 'Warehouse: $warehouse · Unit cost: $cost · Source: $source';
  }

  @override
  String invRecordedBy(String actor) {
    return 'Recorded by: $actor';
  }

  @override
  String invEndTransactions(int count) {
    return 'Showing all $count movements';
  }

  @override
  String get invCollapse => 'Collapse';

  @override
  String get invNoAlertAccessScreen =>
      'You need inventory view permission and low-stock alerts feature to open this screen.';

  @override
  String get invNoAlertAccess =>
      'You need inventory view permission and low-stock alerts feature.';

  @override
  String get invReloadAlertTooltip => 'Reload alert';

  @override
  String get invAlertRequiresReview =>
      'Result needs verification. Reload the alert before acknowledging again.';

  @override
  String get invAlertEpisodeHint =>
      'This is a recorded alert episode. Acknowledging does not change stock balances or documents.';

  @override
  String get invAlertAcknowledgedSnackbar => 'Alert acknowledged.';

  @override
  String get invAcknowledgeAlert => 'Acknowledge';

  @override
  String get invAtTriggerTime => 'At alert trigger time';

  @override
  String invTriggeredSnapshotHint(String time) {
    return 'Triggered at $time. Name, SKU, unit, and threshold below are historical snapshots.';
  }

  @override
  String get invPhysicalAtTrigger => 'Physical stock at trigger';

  @override
  String get invThresholdAtTrigger => 'Threshold at trigger';

  @override
  String get invCurrentBalanceTitle => 'Current balance';

  @override
  String get invCurrentBalanceHint =>
      'Balance from last load. Alerts are based on physical stock; reserved items reduce available stock.';

  @override
  String get invNoComparisonData => 'Comparison data no longer available';

  @override
  String get invPhysicalStock => 'Physical stock';

  @override
  String get invAlertHistoryTitle => 'Alert episode history';

  @override
  String invTriggeredLabel(String time) {
    return 'Triggered: $time';
  }

  @override
  String invAcknowledgedLabel(String time) {
    return 'Acknowledged: $time';
  }

  @override
  String invAcknowledgedBy(String actor) {
    return 'Acknowledged by: $actor';
  }

  @override
  String invResolvedLabel(String time) {
    return 'Resolved: $time';
  }

  @override
  String invResolutionReason(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get invNotAcknowledgedYet => 'Not acknowledged yet.';

  @override
  String get invTransactionHistory => 'Transaction history';

  @override
  String get invAlertListSubtitle =>
      'Each row is an instance of an item hitting its low-stock threshold. “Acknowledged” does not restock items.';

  @override
  String get invFilterAlerts => 'Alert filters';

  @override
  String get invSearchAlerts => 'Search alerts';

  @override
  String get invSearchAlertsHint => 'Name or SKU at trigger time';

  @override
  String get invAlertStatusFilter => 'Alert status';

  @override
  String get invSortTriggeredAt => 'Trigger time';

  @override
  String get invSortLastUpdated => 'Last updated';

  @override
  String get invSortNewestFirst => 'Newest first';

  @override
  String get invSortOldestFirst => 'Oldest first';

  @override
  String get invEmptyAlertsAll => 'No alerts match the filter.';

  @override
  String invEmptyAlertsStatus(String status) {
    return 'No $status alerts.';
  }

  @override
  String get invViewAll => 'View all';

  @override
  String get invItemSkuCol => 'Item / SKU';

  @override
  String get invAtTriggerThresholdCol => 'At trigger / Threshold';

  @override
  String invAlertThresholdCell(String qty, String threshold) {
    return '$qty\nThreshold $threshold';
  }

  @override
  String invAlertCardSummary(String qty, String threshold, String time) {
    return 'Left $qty · threshold $threshold · $time';
  }

  @override
  String invEndAlerts(int count) {
    return 'Showing all $count alerts';
  }

  @override
  String get invView => 'View';

  @override
  String get invSyncLoadingPref => 'Loading preference...';

  @override
  String get invSyncDisabled =>
      'Off. You can manually reload alerts when needed.';

  @override
  String invSyncPollingActive(int seconds) {
    return 'Checking alerts every $seconds seconds.';
  }

  @override
  String get invSyncPollingError =>
      'Could not check alerts. You can still reload manually.';

  @override
  String get invSyncLoadingAlerts => 'Loading alerts...';

  @override
  String get invSyncRealtimeActive => 'Automatically updating alerts.';

  @override
  String get invSyncRealtimeDisconnected =>
      'Auto-update disconnected. You can still reload alerts.';

  @override
  String get invAlertDateRange => 'Alert date';

  @override
  String get invPickAlertDateRange => 'Select alert date range';

  @override
  String get invClearAlertDateFilter => 'Clear alert date filter';

  @override
  String get invNoAuditManagePerm =>
      'You do not have permission to manage stock audits.';

  @override
  String get invNoAuditViewPerm =>
      'You do not have permission or feature access to view stock audits.';

  @override
  String get invNoAuditAccess =>
      'You do not have permission or feature access for stock audits.';

  @override
  String get invAuditCreatedTitle => 'Audit session created';

  @override
  String get invOpenAuditSession => 'Open audit session';

  @override
  String get invCreateAuditTitle => 'Create audit';

  @override
  String get invCreateDraftSession => 'Create draft';

  @override
  String get invAuditCreateHint =>
      'Creating a draft does not snapshot data or change stock. The selected warehouse cannot be changed later. Best started during quiet hours.';

  @override
  String get invAuditCreateUncertain =>
      'Unclear if the audit session was created. Content is preserved; retrying will not create a duplicate.';

  @override
  String get invReconcileAuditList => 'Check audit list';

  @override
  String get invAuditConflictTitle => 'Creation request reconciled?';

  @override
  String get invAuditConflictMessage =>
      'Only start a new request after confirming the session in the list. Do not use this to replace an unverified timed-out request.';

  @override
  String get invReconciledConfirm => 'Reconciled';

  @override
  String get invReconciledKeyConflict => 'Key conflict reconciled';

  @override
  String get invSelectActiveWarehouseSnackbar =>
      'Please select an active warehouse.';

  @override
  String get invSelectActiveWarehouse => 'Select active warehouse';

  @override
  String get invAuditNoteField => 'Audit note';

  @override
  String get invStartAuditTitle => 'Start stock audit?';

  @override
  String invStartAuditMessage(String code, String warehouse) {
    return '$code · $warehouse\n\nThe system will snapshot all tracked items, including inactive ones. Stock movements can still occur; receipts, issues, or prep may require cancelling and recounting. Best done during quiet hours.';
  }

  @override
  String get invStartAuditAction => 'Start audit';

  @override
  String get invConfirmAuditTitle => 'Finalize stock audit?';

  @override
  String invConfirmAuditMessage(
    String code,
    String warehouseName,
    String warehouseCode,
    int counted,
    int total,
    int changed,
  ) {
    return '$code\n$warehouseName · $warehouseCode\nCounted $counted/$total · $changed discrepant lines\n\nThis may adjust physical stock via an automatic document. The server will check reserved stock and movements since start. Confirmed sessions are read-only.';
  }

  @override
  String get invConfirmAuditAction => 'Finalize audit';

  @override
  String get invAuditDetailTitle => 'Audit details';

  @override
  String get invReloadAuditKeepDraftTooltip => 'Reload audit, keep drafts';

  @override
  String get invAuditSessionActionsTooltip => 'Session actions';

  @override
  String get invCancelAuditSession => 'Cancel session';

  @override
  String get invCancelAuditSubtitle =>
      'Does not change stock; keeps saved counts';

  @override
  String invChangedLinesBadge(int count) {
    return '$count discrepant lines';
  }

  @override
  String get invAuditEventCreated => 'Created';

  @override
  String get invAuditEventStarted => 'Started';

  @override
  String get invAuditEventConfirmed => 'Confirmed';

  @override
  String get invAuditEventCancelled => 'Cancelled';

  @override
  String invViewAdjustmentDoc(String code) {
    return 'View adjustment document $code';
  }

  @override
  String get invAuditNoAdjustmentNeeded =>
      'Counts match system stock; no adjustment document generated.';

  @override
  String get invAuditDraftNoSheetHint =>
      'Draft session has no count sheet yet. Tap “Start audit” to snapshot scope and system stock.';

  @override
  String get invAuditStockMovedHint =>
      'Orders or stock documents occurred while counting. Continue counting; the system will re-check on confirmation.';

  @override
  String invCountedProgress(int counted, int total) {
    return 'Counted $counted/$total';
  }

  @override
  String invCountedProgressSemantics(int counted, int total) {
    return 'Counted $counted of $total lines';
  }

  @override
  String get invAuditSessionCancelled => 'Session cancelled';

  @override
  String get invAuditSessionConfirmed => 'Session confirmed';

  @override
  String invAtTimeSuffix(String time) {
    return ' at $time';
  }

  @override
  String get invAuditCancelledReadOnly => 'Stock unchanged. View only.';

  @override
  String get invAuditConfirmedReadOnly => 'View only.';

  @override
  String get invAuditSaveDraftsBeforeConfirm =>
      'Save all drafts before finalizing the audit.';

  @override
  String get invAuditUncountedRemaining =>
      'Uncounted lines remain. Use the “Uncounted” filter to find them.';

  @override
  String get invAuditCannotConfirmBusy =>
      'Cannot finalize while loading, busy, or awaiting reconciliation.';

  @override
  String invUnsavedLinesCount(int count) {
    return '$count unsaved lines';
  }

  @override
  String get invUnsavedNoteSuffix => ' · Unsaved note';

  @override
  String get invSaveDrafts => 'Save drafts';

  @override
  String get invAuditReviewTitle => 'Reconciliation required';

  @override
  String get invAuditReviewMessage =>
      'Your entered counts are preserved. Reload to view the latest data before continuing.';

  @override
  String get invLoadAndReconcile => 'Load & reconcile';

  @override
  String get invReconciledContinue => 'Reconciled, continue';

  @override
  String get invRetryExactOriginal => 'Retry original request';

  @override
  String get invReconcileDraftTitle => 'Draft reconciled?';

  @override
  String get invReconcileDraftMessage =>
      'Could not confirm whether the last save was applied. Continue only after comparing lines and notes with server data. This keeps your draft without auto-resubmitting.';

  @override
  String get invReconciledKeepDraft => 'Reconciled, keep draft';

  @override
  String get invContinueEditingAfterReconcile =>
      'Continue editing after review';

  @override
  String get invCancelAuditDialogTitle => 'Cancel audit session?';

  @override
  String get invEditAuditNoteTitle => 'Edit audit note';

  @override
  String get invDoNotCancel => 'Keep session';

  @override
  String get invConfirmCancelAudit => 'Confirm cancel';

  @override
  String invCancelAuditDialogBody(String dirtyPart) {
    return 'Cancelling does not change stock and preserves saved counts.$dirtyPart Leaving the note blank keeps the existing note.';
  }

  @override
  String invCancelAuditDirtyPart(int count) {
    return ' $count unsaved lines will be discarded once cancelled.';
  }

  @override
  String get invCancelReasonOptionalField => 'Reason / note (optional)';

  @override
  String get invNoteBlankToClearField => 'Note (leave blank to clear)';

  @override
  String get invCloseDialogToReconcileNote =>
      'Close this dialog to reconcile data. Your draft note is preserved so you can reopen and continue.';

  @override
  String get invCountSheetTitle => 'Count sheet';

  @override
  String get invCountSheetSubtitle =>
      'Enter exact physical quantity on hand, including stock reserved for orders. Name, unit, system stock, and cost are snapshotted at audit start.';

  @override
  String get invFilterAuditItems => 'Audit line filters';

  @override
  String get invSearchAuditItems => 'Search item or SKU in session';

  @override
  String get invCountFilterLabel => 'Count';

  @override
  String get invCounted => 'Counted';

  @override
  String get invUncounted => 'Uncounted';

  @override
  String get invAllLines => 'All lines';

  @override
  String get invOnlyDifferences => 'Discrepancies only';

  @override
  String get invHasDifferences => 'Discrepancies';

  @override
  String get invSystemQtyAtStart => 'Starting stock';

  @override
  String get invSavedCount => 'Saved count';

  @override
  String get invSavedDifference => 'Saved difference';

  @override
  String get invPerPage => 'Per page';

  @override
  String invUnsavedAcrossPages(int count) {
    return '$count unsaved lines · across all pages';
  }

  @override
  String get invAuditNoItems => 'This session has no items';

  @override
  String get invAuditEmptySheetHint => 'Count sheet is empty (0 lines).';

  @override
  String get invAuditNoMatchingItems => 'No items match the filter.';

  @override
  String get invItemUnitCol => 'Item / Unit';

  @override
  String get invActualCountCol => 'Actual count';

  @override
  String get invRefCostAtStartCol => 'Ref. cost\nat start';

  @override
  String get invUnsavedDraftInSession =>
      'Unsaved draft remains in this session.';

  @override
  String get invEnterNumberHint => 'Enter number';

  @override
  String get invEnteredUnsaved => 'Entered · unsaved';

  @override
  String get invSaved => 'Saved';

  @override
  String invSavedOnServer(String value) {
    return 'Saved on server: $value';
  }

  @override
  String get invRestoreSavedCount => 'Restore saved count';

  @override
  String get invNoNote => 'No note';

  @override
  String get invMatchesSystem => 'Matches system';

  @override
  String invShortage(String amount, String unit) {
    return 'Short $amount $unit';
  }

  @override
  String invSurplus(String amount, String unit) {
    return 'Over +$amount $unit';
  }

  @override
  String get invProjectedDifference => 'Projected difference · unsaved';

  @override
  String invAuditRowMeta(String systemQty, String refCost, String unit) {
    return 'Starting stock $systemQty · Ref. cost $refCost / $unit';
  }

  @override
  String get invExitUncertainTitle => 'Request awaiting reconciliation';

  @override
  String get invExitUnsavedTitle => 'Unsaved draft remaining';

  @override
  String get invLeaveAndKeepDraft => 'Leave & keep draft';

  @override
  String get invSaveAndLeave => 'Save & leave';

  @override
  String get invDiscardAndLeave => 'Discard & leave';

  @override
  String get invExitUncertainBody =>
      'Operation result is unverified. If you leave, the original request and draft will be kept in this session for reconciliation.';

  @override
  String get invExitUnsavedBody =>
      'Drafts are kept when navigating within the same session. Logging out or changing account/permissions will clear unsaved drafts.';

  @override
  String get invAuditListInfoBanner =>
      'Audits all tracked items at start time. Best performed at shift end or during quiet hours.';

  @override
  String get invFilterAudits => 'Audit filters';

  @override
  String get invSearchAuditCodeOrNote => 'Search audit code or note';

  @override
  String get invAuditStatusFilter => 'Audit status';

  @override
  String get invAuditCode => 'Audit code';

  @override
  String get invEmptyAudits => 'No matching audit sessions.';

  @override
  String get invAuditSessionCol => 'Audit session';

  @override
  String get invProgressCol => 'Progress';

  @override
  String invAuditProgressCell(int counted, int total, int changed) {
    return '$counted/$total counted\n$changed discrepant';
  }

  @override
  String invEndAudits(int count) {
    return 'Showing all $count stock audits';
  }

  @override
  String invAuditCardMeta(String warehouse, int changed, String date) {
    return '$warehouse · $changed discrepant · Created $date';
  }

  @override
  String get invReconcileCreateTooltip => 'Reconcile creation request';

  @override
  String get invContinueDraftAuditTooltip => 'Continue draft session';

  @override
  String get invStaleDialogTitle => 'Cannot finalize stock audit';

  @override
  String get invStaleDialogBody =>
      'Stock receipts, issues, or kitchen usage occurred while counting. Counted figures no longer match the starting snapshot, so the audit was not finalized to prevent discrepancies.';

  @override
  String get invStaleFactStockUnchanged => 'Stock balances have not changed.';

  @override
  String get invStaleFactCountsKept => 'Saved counts are preserved for review.';

  @override
  String get invStaleCanCancelHint =>
      'Cancel this session and recount in a new one, ideally during quiet hours.';

  @override
  String get invStaleManagerCancelHint =>
      'An audit manager needs to cancel this session to recount in a new one.';

  @override
  String get invLater => 'Later';

  @override
  String get invCancelAndRecount => 'Cancel & recount';

  @override
  String get invGotIt => 'Got it';

  @override
  String get invStaleNoticeText =>
      'This session cannot be finalized because stock changed while counting.';

  @override
  String get invResolveAction => 'Handle';

  @override
  String get invAutoUpdateTitle => 'Auto-update';

  @override
  String invSkuPrefix(String sku) {
    return 'SKU: $sku';
  }

  @override
  String invSkuSpacePrefix(String sku) {
    return 'SKU $sku';
  }

  @override
  String get errPasswordConfirmationMismatch =>
      'Password confirmation does not match.';

  @override
  String get errPasswordUnchanged =>
      'New password must be different from the current password.';

  @override
  String get settingsAccountChangePasswordSubtitle =>
      'Update the sign-in password for this account';

  @override
  String get authChangePasswordTitle => 'Change password';

  @override
  String get authChangePasswordNotice =>
      'After changing your password, your account will be signed out on all devices and you will need to sign in again.';

  @override
  String get authChangePasswordCurrentLabel => 'Current password';

  @override
  String get authChangePasswordCurrentHint => 'Enter current password';

  @override
  String get authChangePasswordCurrentRequired =>
      'Please enter your current password.';

  @override
  String get authChangePasswordCurrentTooLong =>
      'Current password must not exceed 200 characters.';

  @override
  String get authChangePasswordCurrentIncorrect =>
      'Current password is incorrect.';

  @override
  String get authChangePasswordNewLabel => 'New password';

  @override
  String get authChangePasswordNewHint =>
      'Enter new password (8–100 characters)';

  @override
  String get authChangePasswordNewHelper =>
      '8 to 100 characters, different from your current password.';

  @override
  String get authChangePasswordNewRequired => 'Please enter a new password.';

  @override
  String get authChangePasswordNewLength =>
      'New password must be 8 to 100 characters.';

  @override
  String get authChangePasswordConfirmLabel => 'Confirm new password';

  @override
  String get authChangePasswordConfirmHint => 'Re-enter new password';

  @override
  String get authChangePasswordConfirmRequired =>
      'Please confirm your new password.';

  @override
  String get authChangePasswordConfirmLength =>
      'Password confirmation must be 8 to 100 characters.';

  @override
  String get authChangePasswordSubmit => 'Change password';

  @override
  String get authChangePasswordSubmitting => 'Changing password…';

  @override
  String get authChangePasswordSuccess =>
      'Password changed successfully. Please sign in again.';

  @override
  String get kitchenRejectItemAction => 'Reject / Out of stock';

  @override
  String get kitchenRejectDialogTitle => 'Reject / Mark unavailable';

  @override
  String get kitchenRejectReasonOutOfIngredients => 'Out of ingredients';

  @override
  String get kitchenRejectReasonOutOfDish => 'Dish sold out';

  @override
  String get kitchenRejectReasonCookingIssue => 'Cooking issue';

  @override
  String get kitchenRejectReasonLabel => 'Rejection reason';

  @override
  String get kitchenRejectReasonHint => 'Enter rejection reason…';

  @override
  String get kitchenRejectReasonRequired =>
      'Please enter a valid rejection reason.';

  @override
  String get kitchenRejectReasonTooLong =>
      'Rejection reason must not exceed 1000 characters.';

  @override
  String get kitchenRejectMarkOutOfStock =>
      'Mark item out of stock on the menu';

  @override
  String get kitchenRejectCookingWarning =>
      'If this item tracks inventory, issued ingredients will be recorded as shrinkage (not returned to stock).';

  @override
  String get kitchenRejectConfirmAction => 'Confirm rejection';

  @override
  String kitchenToastItemRejected(String itemName) {
    return 'Rejected $itemName.';
  }

  @override
  String kitchenToastItemRejectedOutOfStock(String itemName) {
    return 'Rejected $itemName. Marked as out of stock on the menu.';
  }

  @override
  String get kitchenErrRejectTrackedCookingForbidden =>
      'This dish is cooking and has already consumed inventory. Please ask a Manager or Owner to confirm cancellation.';

  @override
  String get kitchenErrRejectNoMenuAvailabilityPermission =>
      'You do not have permission to change menu item availability.';

  @override
  String get kitchenErrRejectFeatureNotEntitled =>
      'Your plan does not include Kitchen Display or Menu Management.';

  @override
  String get kitchenErrRejectPaidOrder =>
      'Cannot reject an item on a paid order. Please contact the cashier or manager.';

  @override
  String get kitchenErrRejectItemNotEditable =>
      'This item is already ready or served and can no longer be rejected. Refreshing queue.';

  @override
  String get kitchenErrRejectInvalidTransition =>
      'This order is not in kitchen or has already ended. Refreshing queue.';

  @override
  String get orderCancelCookingWarning =>
      'Dish is cooking — if inventory is tracked, consumed ingredients will be recorded as shrinkage and not restored.';

  @override
  String get orderLineCookingCancelNoPermission =>
      'Cancelling a cooking item requires order cancellation permission (Manager / Owner).';

  @override
  String realtimeOrderItemRejected(
    String itemName,
    String target,
    String reason,
  ) {
    return 'Kitchen rejected $itemName — $target (Reason: $reason)';
  }

  @override
  String realtimeOrderItemRejectedNoReason(String itemName, String target) {
    return 'Kitchen rejected $itemName — $target';
  }

  @override
  String get realtimeOrderItemRejectedFallback =>
      'Kitchen rejected an item in an order. Tap View order to check.';

  @override
  String get realtimeOrderViewAction => 'View order';

  @override
  String get errItemOutOfStock =>
      'This item is temporarily out of stock. Refreshing the menu.';

  @override
  String get routePaymentGroupNew => 'Group payment';

  @override
  String get paymentGroupActionButton => 'Group payment';

  @override
  String get paymentGroupHistoryButton => 'Group bills';

  @override
  String get paymentGroupHistoryTitle => 'Group payment history';

  @override
  String get paymentGroupHistoryEmpty => 'No group payments recorded yet.';

  @override
  String get paymentGroupSelectTitle => 'Select orders to pay together';

  @override
  String get paymentGroupSelectHint =>
      'Select 2 to 20 unpaid confirmed orders with the same currency.';

  @override
  String paymentGroupSelectedCount(int count) {
    return 'Selected $count/20 orders';
  }

  @override
  String get paymentGroupNoCandidates =>
      'No eligible unpaid orders available for group payment.';

  @override
  String get paymentGroupPreviewButton => 'Preview combined bill';

  @override
  String get paymentGroupBackToSelection => 'Change orders';

  @override
  String paymentGroupOrdersCount(int count) {
    return '$count orders';
  }

  @override
  String get paymentGroupSubtotalLabel => 'Subtotal';

  @override
  String get paymentGroupDiscountLabel => 'Discount';

  @override
  String get paymentGroupTaxLabel => 'Tax';

  @override
  String get paymentGroupServiceChargeLabel => 'Service charge';

  @override
  String get paymentGroupTotalLabel => 'Total';

  @override
  String get paymentGroupMethodLabel => 'Payment method';

  @override
  String get paymentGroupReferenceLabel => 'Bank transfer reference *';

  @override
  String get paymentGroupReferenceHint =>
      'Enter bank reference or keep transfer content';

  @override
  String get paymentGroupNoteLabel => 'Note (optional)';

  @override
  String get paymentGroupConfirmButton => 'Confirm payment';

  @override
  String get paymentGroupRetryButton => 'Retry previous confirmation';

  @override
  String get paymentGroupRefreshPreviewButton => 'Refresh preview';

  @override
  String get paymentGroupRefreshPreviewHint =>
      'Orders or totals changed. Refresh preview before confirming payment.';

  @override
  String get paymentGroupUncertainNotice =>
      'Payment outcome is uncertain due to a connection error. Tap Retry to safely reuse the same request.';

  @override
  String get paymentGroupPaidBanner => 'Group payment recorded';

  @override
  String get paymentGroupPaidReplayedNote =>
      'Previous request was already recorded.';

  @override
  String get paymentGroupCompleteOrdersButton =>
      'Complete all orders & close tables';

  @override
  String paymentGroupCompletedBanner(int count) {
    return 'Completed $count orders and closed all associated tables.';
  }

  @override
  String get paymentGroupCompletePartialHint =>
      'All items across all orders must be served before completing.';

  @override
  String get paymentGroupDetailTitle => 'Group payment receipt';

  @override
  String get paymentGroupBadge => 'Group payment';

  @override
  String get paymentGroupViewGroupBill => 'View group bill';

  @override
  String get paymentGroupReprintButton => 'Copy receipt';

  @override
  String get paymentGroupCopiedReceipt => 'Group receipt copied to clipboard.';

  @override
  String get paymentGroupStartAnother => 'New group payment';

  @override
  String get paymentGroupQrTitle => 'VietQR for combined bill';

  @override
  String get paymentGroupQrReload => 'Reload QR';

  @override
  String paymentGroupCurrencyLockedHint(String currency) {
    return 'Only orders in $currency can be combined.';
  }

  @override
  String get navPromotions => 'Promotions';

  @override
  String get errInvalidPromotionDateRange =>
      'End date cannot be earlier than start date.';

  @override
  String get errInvalidPromotionDiscountConfig =>
      'Invalid discount configuration. Percentage must be between 0 and 100, and fixed-amount discounts cannot specify a maximum cap.';

  @override
  String get errPromotionNotFound => 'Promotion not found.';

  @override
  String get errPromotionCodeAlreadyExists =>
      'Promotion code already exists in this restaurant.';

  @override
  String get errPromotionUsageLimitBelowUsed =>
      'New usage limit cannot be lower than the number of times already used.';

  @override
  String get errPromotionArchived =>
      'Archived promotions cannot be edited or reactivated.';

  @override
  String get errPromotionNotActive => 'This promotion is paused or archived.';

  @override
  String get errPromotionNotStarted => 'This promotion has not started yet.';

  @override
  String get errPromotionExpired => 'This promotion has expired.';

  @override
  String get errPromotionQuotaExhausted =>
      'This promotion has reached its usage limit.';

  @override
  String get errPromotionMinOrderNotMet =>
      'Order subtotal has not met the minimum amount for this promotion.';

  @override
  String get errPromotionDiscountExceedsOrderTotal =>
      'Discount equals or exceeds the order total (payable total must remain above 0).';

  @override
  String get errOrderAlreadyHasPromotion =>
      'This order already has a promotion applied. Remove it before applying another.';

  @override
  String get errOrderHasNoPromotion =>
      'This order has no applied promotion to remove.';

  @override
  String get errOrderNotPromotable =>
      'Paid, completed, or cancelled orders cannot change promotions.';

  @override
  String get errConcurrentPromotionUpdate =>
      'This promotion was updated elsewhere. Reload to get the latest version.';

  @override
  String get promotionErrInvalidResponse =>
      'Invalid promotion data returned by server. Please reload.';

  @override
  String get promotionErrAccessChanged =>
      'Promotion access permissions just changed.';

  @override
  String get promotionNoViewPermission =>
      'You do not have permission to view promotions.';

  @override
  String get promotionSearchHint => 'Search by promotion code or name…';

  @override
  String get promotionFilterTitle => 'Filter promotions';

  @override
  String get promotionFilterStatus => 'Configured status';

  @override
  String get promotionFilterDiscountType => 'Discount type';

  @override
  String get promotionFilterActiveOnDate => 'Active on date';

  @override
  String get promotionFilterPickDate => 'Choose effective date';

  @override
  String get promotionFilterAnyDate => 'Any date';

  @override
  String get promotionFilterSortBy => 'Sort by';

  @override
  String get promotionFilterDirection => 'Order';

  @override
  String get promotionSortStartDate => 'Start date';

  @override
  String get promotionSortEndDate => 'End date';

  @override
  String get promotionSortCreatedAt => 'Created date';

  @override
  String get promotionSortUpdatedAt => 'Updated date';

  @override
  String get promotionSortCode => 'Promotion code';

  @override
  String get promotionSortName => 'Promotion name';

  @override
  String get promotionSortDesc => 'Descending';

  @override
  String get promotionSortAsc => 'Ascending';

  @override
  String get promotionFilterAll => 'All';

  @override
  String get promotionStatusActive => 'Active';

  @override
  String get promotionStatusPaused => 'Paused';

  @override
  String get promotionStatusArchived => 'Archived';

  @override
  String get promotionEffectiveScheduled => 'Scheduled';

  @override
  String get promotionEffectiveRunning => 'Running';

  @override
  String get promotionEffectiveExhausted => 'Exhausted';

  @override
  String get promotionEffectiveExpired => 'Expired';

  @override
  String get promotionEffectivePaused => 'Paused';

  @override
  String get promotionEffectiveArchived => 'Archived';

  @override
  String get promotionDiscountTypePercentage => 'Percentage';

  @override
  String get promotionDiscountTypeFixedAmount => 'Fixed amount';

  @override
  String get promotionCreateTitle => 'Create promotion';

  @override
  String get promotionEditTitle => 'Edit promotion';

  @override
  String get promotionDetailTitle => 'Promotion details';

  @override
  String get promotionCreateTooltip => 'Create promotion';

  @override
  String get promotionSaveSuccess => 'Promotion saved.';

  @override
  String get promotionCreateSuccess => 'Promotion created.';

  @override
  String get promotionStatusUpdateSuccess => 'Promotion status updated.';

  @override
  String get promotionEmptyTitle => 'No promotions yet';

  @override
  String get promotionEmptyHint =>
      'Create your first promotion to offer discounts on POS orders.';

  @override
  String get promotionEmptyFilteredTitle => 'No matching promotions';

  @override
  String get promotionEmptyFilteredHint =>
      'Try a different keyword or clear some filters.';

  @override
  String promotionEndOfList(int count) {
    return 'Showing $count promotions';
  }

  @override
  String get promotionFieldCode => 'Promotion code *';

  @override
  String get promotionFieldCodeHint => 'e.g. SALE15, GRAND_OPENING';

  @override
  String get promotionFieldCodeHelper =>
      '2–50 characters: A-Z, 0-9, _ or - (auto-uppercased).';

  @override
  String get promotionFieldCodeLockedHelper =>
      'Promotion code cannot be changed after creation.';

  @override
  String get promotionFieldName => 'Promotion name *';

  @override
  String get promotionFieldNameHint => 'e.g. 15% off up to 50k';

  @override
  String get promotionFieldDescription => 'Description';

  @override
  String get promotionFieldDescriptionHint =>
      'Eligibility terms or internal notes';

  @override
  String get promotionFieldDiscountType => 'Discount type';

  @override
  String get promotionFieldDiscountPercent => 'Discount percentage (%) *';

  @override
  String get promotionFieldDiscountAmount => 'Discount amount *';

  @override
  String get promotionFieldMaxDiscount => 'Max discount (optional)';

  @override
  String get promotionFieldMaxDiscountHelper =>
      'Leave blank for no maximum cap.';

  @override
  String get promotionFieldMinOrder => 'Minimum order amount';

  @override
  String get promotionFieldMinOrderHelper =>
      'Leave blank or 0 to apply to any order.';

  @override
  String get promotionFieldStartDate => 'Start date *';

  @override
  String get promotionFieldEndDate => 'End date *';

  @override
  String get promotionFieldUsageLimit => 'Usage limit (optional)';

  @override
  String get promotionFieldUsageLimitHelper =>
      'Leave blank for unlimited uses.';

  @override
  String promotionFieldUsageLimitUsedHelper(int used) {
    return '$used used so far. Limit must be at least $used.';
  }

  @override
  String get promotionValCodeRequired => 'Please enter a promotion code.';

  @override
  String get promotionValCodeFormat =>
      'Code must be 2–50 characters using only A-Z, 0-9, _ and -.';

  @override
  String get promotionValNameRequired => 'Please enter a promotion name.';

  @override
  String get promotionValNameTooLong =>
      'Promotion name must be at most 150 characters.';

  @override
  String get promotionValDescriptionTooLong =>
      'Description must be at most 500 characters.';

  @override
  String get promotionValPercentRange =>
      'Percentage must be greater than 0 and less than 100.';

  @override
  String get promotionValAmountPositive =>
      'Discount amount must be greater than 0.';

  @override
  String get promotionValMaxDiscountPositive =>
      'Maximum discount must be greater than 0.';

  @override
  String get promotionValMaxDiscountForbidden =>
      'Fixed-amount discounts cannot have a maximum discount cap.';

  @override
  String get promotionValMinOrderNonNegative =>
      'Minimum order amount cannot be negative.';

  @override
  String get promotionValDateRange =>
      'End date must be on or after start date.';

  @override
  String get promotionValUsageLimitMin =>
      'Usage limit must be an integer of at least 1.';

  @override
  String promotionValUsageLimitBelowUsed(int used) {
    return 'Limit cannot be less than $used already used.';
  }

  @override
  String promotionSummaryPercent(String percent) {
    return '$percent% off';
  }

  @override
  String promotionSummaryPercentCapped(String percent, String cap) {
    return '$percent% off (max $cap)';
  }

  @override
  String promotionSummaryFixed(String amount) {
    return '$amount off';
  }

  @override
  String promotionMinOrderTag(String amount) {
    return 'Min. order $amount';
  }

  @override
  String get promotionNoMinOrder => 'No minimum order';

  @override
  String promotionUsageLimited(int used, int limit, int remaining) {
    return 'Used $used/$limit · $remaining left';
  }

  @override
  String promotionUsageUnlimited(int used) {
    return 'Used $used · Unlimited';
  }

  @override
  String promotionRemainingCount(int remaining) {
    return '$remaining left';
  }

  @override
  String get promotionUnlimitedShort => 'Unlimited';

  @override
  String promotionDateRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get promotionActionViewDetail => 'View details';

  @override
  String get promotionActionEdit => 'Edit';

  @override
  String get promotionActionPause => 'Pause';

  @override
  String get promotionActionActivate => 'Reactivate';

  @override
  String get promotionActionArchive => 'Archive';

  @override
  String get promotionConfirmPauseTitle => 'Pause promotion?';

  @override
  String promotionConfirmPauseMessage(String name, String code) {
    return '\"$name\" ($code) will stop applying to new orders until reactivated.';
  }

  @override
  String get promotionConfirmActivateTitle => 'Reactivate promotion?';

  @override
  String promotionConfirmActivateMessage(String name, String code) {
    return '\"$name\" ($code) will become active again within its date range and remaining quota.';
  }

  @override
  String get promotionConfirmArchiveTitle => 'Archive promotion?';

  @override
  String promotionConfirmArchiveMessage(String name, String code) {
    return '\"$name\" ($code) will be archived. Once archived, it cannot be edited or reactivated.';
  }

  @override
  String get promotionDetailSectionRules => 'Discount rules';

  @override
  String get promotionDetailSectionSchedule => 'Schedule & Quota';

  @override
  String get promotionDetailSectionAudit => 'Audit trail';

  @override
  String get promotionDetailCurrencyLabel => 'Currency';

  @override
  String get promotionDetailCreatedAt => 'Created at';

  @override
  String get promotionDetailUpdatedAt => 'Updated at';

  @override
  String get promotionDetailVersion => 'Version';

  @override
  String get promotionReloadLatest => 'Reload latest';

  @override
  String get orderPromotionApplyBtn => 'Apply promotion';

  @override
  String get orderPromotionRemoveBtn => 'Remove promotion';

  @override
  String orderPromotionDiscountLabel(String code) {
    return 'Discount ($code)';
  }

  @override
  String get orderPromotionDialogTitle => 'Apply promotion';

  @override
  String get orderPromotionManualCodeLabel => 'Enter promotion code';

  @override
  String get orderPromotionManualCodeHint => 'e.g. SALE15';

  @override
  String get orderPromotionApplyCodeBtn => 'Apply';

  @override
  String get orderPromotionEligibleSection => 'Eligible promotions';

  @override
  String get orderPromotionEligibleEmpty =>
      'No eligible promotions for this order. You can still enter a code manually above.';

  @override
  String orderPromotionEstimatedSavings(String amount) {
    return 'Est. savings $amount';
  }

  @override
  String orderPromotionApplySuccess(String code) {
    return 'Applied promotion $code.';
  }

  @override
  String get orderPromotionRemoveTitle => 'Remove promotion from order?';

  @override
  String orderPromotionRemoveMessage(String name, String code) {
    return 'Promotion \"$name\" ($code) will be removed and the order total will be recalculated.';
  }

  @override
  String get orderPromotionRemoveSuccess => 'Removed promotion from order.';

  @override
  String get orderPromotionOrderChangedNote =>
      'The order was just updated. Close and reopen to see current eligible promotions.';

  @override
  String orderPaymentDiscountSummary(String subtotal, String discount) {
    return 'Subtotal $subtotal · Discount $discount';
  }

  @override
  String orderPaymentPromotionSummary(
    String subtotal,
    String code,
    String discount,
  ) {
    return 'Subtotal $subtotal · Code $code (-$discount)';
  }
}

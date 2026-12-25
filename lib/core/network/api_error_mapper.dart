import 'package:dio/dio.dart';

import '../errors/failure.dart';
import '../l10n/app_l10n.dart';
import 'api_error_dto.dart';
import 'retry_after.dart';

abstract final class ApiErrorMapper {
  static Failure fromException(Object error) {
    final l10n = currentL10n;
    if (error is! DioException) {
      return Failure(type: FailureType.internal, message: l10n.errGeneric);
    }

    if (_isNetworkError(error)) {
      return Failure(type: FailureType.network, message: l10n.errNetwork);
    }

    final data = error.response?.data;
    final apiError = data is Map<String, dynamic>
        ? ApiErrorDto.fromJson(data)
        : ApiErrorDto(code: 'INTERNAL_ERROR', message: l10n.errGenericShort);

    if (apiError.stockShortage != null) {
      return Failure(
        type: FailureType.conflict,
        code: apiError.code,
        message: l10n.errInsufficientAvailableStockShortage,
        fieldErrors: apiError.fieldErrors,
        stockShortage: apiError.stockShortage,
      );
    }

    final configurationMessage = switch (apiError.code) {
      'COST_PRICE_REQUIRED' => l10n.errCostPriceRequired,
      'INVALID_COST_CONFIGURATION' => l10n.errInvalidCostConfiguration,
      'ACTIVE_RECIPE_REQUIRED' => l10n.errActiveRecipeRequired,
      'RECIPE_APPLICATION_ENABLED' => l10n.errRecipeApplicationEnabled,
      'INGREDIENT_COST_NOT_CONFIGURED' => l10n.errIngredientCostNotConfigured,
      _ => null,
    };
    if (configurationMessage != null) {
      return Failure(
        type:
            const {
              'COST_PRICE_REQUIRED',
              'INVALID_COST_CONFIGURATION',
            }.contains(apiError.code)
            ? FailureType.validation
            : FailureType.conflict,
        code: apiError.code,
        message: configurationMessage,
        fieldErrors: apiError.fieldErrors,
      );
    }

    final imageMessage = switch (apiError.code) {
      'INVALID_IMAGE' => l10n.errInvalidImage,
      'IMAGE_TOO_LARGE' => l10n.errImageTooLarge,
      'IMAGE_UPLOAD_FAILED' => l10n.errImageUploadFailed,
      'IMAGE_STORAGE_NOT_CONFIGURED' => l10n.errImageStorageNotConfigured,
      _ => null,
    };
    if (imageMessage != null) {
      return Failure(
        type: FailureType.validation,
        code: apiError.code,
        message: imageMessage,
      );
    }

    final inventoryExtensionMessage = switch (apiError.code) {
      'LOW_STOCK_ALERT_NOT_FOUND' => l10n.errLowStockAlertNotFound,
      'INVALID_LOW_STOCK_ALERT_TRANSITION' =>
        l10n.errInvalidLowStockAlertTransition,
      'CONCURRENT_LOW_STOCK_ALERT_UPDATE' =>
        l10n.errConcurrentLowStockAlertUpdate,
      'STOCK_AUDIT_NOT_FOUND' => l10n.errStockAuditNotFound,
      'STOCK_AUDIT_ITEM_NOT_FOUND' => l10n.errStockAuditItemNotFound,
      'INVALID_STOCK_AUDIT_TRANSITION' => l10n.errInvalidStockAuditTransition,
      'CONCURRENT_STOCK_AUDIT_UPDATE' => l10n.errConcurrentStockAuditUpdate,
      'WAREHOUSE_STOCK_AUDIT_IN_PROGRESS' =>
        l10n.errWarehouseStockAuditInProgress,
      'STOCK_AUDIT_EMPTY' => l10n.errStockAuditEmpty,
      'STOCK_AUDIT_INCOMPLETE' => l10n.errStockAuditIncomplete,
      'STOCK_AUDIT_SNAPSHOT_STALE' => l10n.errStockAuditSnapshotStale,
      'STOCK_DOCUMENT_MANAGED_BY_AUDIT' => l10n.errStockDocumentManagedByAudit,
      'STOCK_AUDIT_ADJUSTMENT_OUT_OF_RANGE' =>
        l10n.errStockAuditAdjustmentOutOfRange,
      'INVALID_INVENTORY_COST_DATA' => l10n.errInvalidInventoryCostData,
      'IDEMPOTENCY_KEY_REQUIRED' => l10n.errIdempotencyKeyRequired,
      'RESERVED_IDEMPOTENCY_NAMESPACE' => l10n.errReservedIdempotencyNamespace,
      'RECEIPT_UNIT_COST_REQUIRED' => l10n.errReceiptUnitCostRequired,
      'RECEIPT_ZERO_COST_CONFIRMATION_REQUIRED' =>
        l10n.errReceiptZeroCostConfirmationRequired,
      'STOCK_DOCUMENT_AMOUNT_OUT_OF_RANGE' =>
        l10n.errStockDocumentAmountOutOfRange,
      'STOCK_DOCUMENT_LINE_LIMIT_EXCEEDED' =>
        l10n.errStockDocumentLineLimitExceeded,
      'WAREHOUSE_HAS_DRAFT_DOCUMENTS' => l10n.errWarehouseHasDraftDocuments,
      'WAREHOUSE_HAS_ACTIVE_STOCK_AUDIT' =>
        l10n.errWarehouseHasActiveStockAudit,
      'STOCK_RECEIPT_ZERO_TOTAL' => l10n.errStockReceiptZeroTotal,
      'CASHBOOK_EXPENSE_EXCEEDS_RECEIPT_TOTAL' =>
        l10n.errCashbookExpenseExceedsReceiptTotal,
      _ => null,
    };
    if (inventoryExtensionMessage != null) {
      return Failure(
        type:
            const {
              'LOW_STOCK_ALERT_NOT_FOUND',
              'STOCK_AUDIT_NOT_FOUND',
              'STOCK_AUDIT_ITEM_NOT_FOUND',
            }.contains(apiError.code)
            ? FailureType.notFound
            : const {
                'IDEMPOTENCY_KEY_REQUIRED',
                'RESERVED_IDEMPOTENCY_NAMESPACE',
                'RECEIPT_UNIT_COST_REQUIRED',
                'RECEIPT_ZERO_COST_CONFIRMATION_REQUIRED',
                'STOCK_DOCUMENT_AMOUNT_OUT_OF_RANGE',
                'STOCK_DOCUMENT_LINE_LIMIT_EXCEEDED',
              }.contains(apiError.code)
            ? FailureType.validation
            : FailureType.conflict,
        code: apiError.code,
        message: inventoryExtensionMessage,
        fieldErrors: apiError.fieldErrors,
      );
    }

    final orderError = switch (apiError.code) {
      'ORDER_NOT_FOUND' ||
      'ORDER_ITEM_NOT_FOUND' => (FailureType.notFound, l10n.errOrderNotFound),
      'CONCURRENT_ORDER_UPDATE' => (
        FailureType.conflict,
        l10n.errConcurrentOrderUpdate,
      ),
      'PAYMENT_NOT_FOUND' => (FailureType.notFound, l10n.errPaymentNotFound),
      'ORDER_ALREADY_PAID' => (FailureType.conflict, l10n.errOrderAlreadyPaid),
      'ORDER_NOT_PAYABLE' => (FailureType.conflict, l10n.errOrderNotPayable),
      'TRANSFER_ACCOUNT_NOT_CONFIGURED' => (
        FailureType.conflict,
        l10n.errTransferAccountNotConfigured,
      ),
      'TRANSFER_QR_CURRENCY_UNSUPPORTED' => (
        FailureType.validation,
        l10n.errTransferQrCurrencyUnsupported,
      ),
      'INVALID_TRANSFER_ACCOUNT' => (
        FailureType.validation,
        l10n.errInvalidTransferAccount,
      ),
      'PAYMENT_AMOUNT_MISMATCH' => (
        FailureType.conflict,
        l10n.errPaymentAmountMismatch,
      ),
      'CONCURRENT_PAYMENT_UPDATE' => (
        FailureType.conflict,
        l10n.errConcurrentPaymentUpdate,
      ),
      'PAYMENT_IDEMPOTENCY_KEY_REUSED' => (
        FailureType.conflict,
        l10n.errPaymentIdempotencyKeyReused,
      ),
      'INVALID_PAYMENT_GROUP_ORDERS' => (
        FailureType.validation,
        l10n.errInvalidPaymentGroupOrders,
      ),
      'DUPLICATE_ORDER_IN_GROUP' => (
        FailureType.validation,
        l10n.errDuplicateOrderInGroup,
      ),
      'TRANSFER_REFERENCE_REQUIRED' => (
        FailureType.validation,
        l10n.errTransferReferenceRequired,
      ),
      'MIXED_CURRENCY_PAYMENT_GROUP' => (
        FailureType.conflict,
        l10n.errMixedCurrencyPaymentGroup,
      ),
      'ORDER_NOT_PAID' => (FailureType.conflict, l10n.errOrderNotPaid),
      'ORDER_NOT_READY_FOR_COMPLETION' => (
        FailureType.conflict,
        l10n.errOrderNotReadyForCompletion,
      ),
      'TABLE_SESSION_NOT_READY_TO_CLOSE' => (
        FailureType.conflict,
        l10n.errTableSessionNotReadyToClose,
      ),
      'IDEMPOTENCY_KEY_REUSED' => (
        FailureType.conflict,
        l10n.errIdempotencyKeyReused,
      ),
      'ORDER_CODE_CONFLICT' => (
        FailureType.conflict,
        l10n.errOrderCodeConflict,
      ),
      'ORDER_NOT_EDITABLE' || 'ORDER_ITEM_NOT_EDITABLE' => (
        FailureType.conflict,
        l10n.errOrderNotEditable,
      ),
      'INVALID_ORDER_TRANSITION' => (
        FailureType.conflict,
        l10n.errInvalidOrderTransition,
      ),
      'INVALID_ORDER_ITEM_TRANSITION' => (
        FailureType.conflict,
        l10n.errInvalidOrderItemTransition,
      ),
      'EMPTY_ORDER' => (
        error.response?.statusCode == 409
            ? FailureType.conflict
            : FailureType.validation,
        l10n.errEmptyOrder,
      ),
      'TABLE_SESSION_NOT_OPEN' => (
        FailureType.conflict,
        l10n.errTableSessionNotOpen,
      ),
      'TABLE_SESSION_HAS_SERVING_ORDER' => (
        FailureType.conflict,
        l10n.errTableSessionHasServingOrder,
      ),
      'INCONSISTENT_SERVING_ORDER_STATE' ||
      'INCONSISTENT_TABLE_SESSION_STATE' => (
        FailureType.conflict,
        l10n.errInconsistentOrderOrSessionState,
      ),
      'TABLE_SESSION_IN_USE' => (
        FailureType.conflict,
        l10n.errTableSessionInUse,
      ),
      'ITEM_OUT_OF_STOCK' => (
        FailureType.conflict,
        l10n.errItemOutOfStock,
      ),
      'ITEM_NOT_SELLABLE' => (
        FailureType.conflict,
        l10n.errItemNotSellable,
      ),
      'ORDER_CURRENCY_MISMATCH' => (
        FailureType.conflict,
        l10n.errOrderCurrencyMismatch,
      ),
      'ORDER_HAS_FINANCIAL_OBLIGATIONS' => (
        FailureType.conflict,
        l10n.errOrderHasFinancialObligations,
      ),
      'INVALID_IDEMPOTENCY_KEY' => (
        FailureType.validation,
        l10n.errInvalidIdempotencyKey,
      ),
      'DINE_IN_SESSION_REQUIRED' => (
        FailureType.validation,
        l10n.errDineInSessionRequired,
      ),
      'AMBIGUOUS_ORDER_SEATING' => (
        FailureType.validation,
        l10n.errAmbiguousOrderSeating,
      ),
      'TABLE_ORDER_REQUIRES_SUBMIT' => (
        FailureType.validation,
        l10n.errTableOrderRequiresSubmit,
      ),
      'TAKEAWAY_TABLE_NOT_ALLOWED' => (
        FailureType.validation,
        l10n.errTakeawayTableNotAllowed,
      ),
      'TAKEAWAY_SESSION_NOT_ALLOWED' => (
        FailureType.validation,
        l10n.errTakeawaySessionNotAllowed,
      ),
      'UNSUPPORTED_ORDER_SOURCE' => (
        FailureType.validation,
        l10n.errUnsupportedOrderSource,
      ),
      'ORDER_AMOUNT_LIMIT_EXCEEDED' => (
        FailureType.validation,
        l10n.errOrderAmountLimitExceeded,
      ),
      _ => null,
    };
    if (orderError != null) {
      return Failure(
        type: orderError.$1,
        message: orderError.$2,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
      );
    }

    final promotionError = switch (apiError.code) {
      'INVALID_PROMOTION_DATE_RANGE' => (
        FailureType.validation,
        l10n.errInvalidPromotionDateRange,
        'endDate',
      ),
      'INVALID_PROMOTION_DISCOUNT_CONFIG' => (
        FailureType.validation,
        l10n.errInvalidPromotionDiscountConfig,
        null,
      ),
      'PROMOTION_NOT_FOUND' => (
        FailureType.notFound,
        l10n.errPromotionNotFound,
        null,
      ),
      'PROMOTION_CODE_ALREADY_EXISTS' => (
        FailureType.conflict,
        l10n.errPromotionCodeAlreadyExists,
        'code',
      ),
      'PROMOTION_USAGE_LIMIT_BELOW_USED' => (
        FailureType.conflict,
        l10n.errPromotionUsageLimitBelowUsed,
        'usageLimit',
      ),
      'PROMOTION_ARCHIVED' => (
        FailureType.conflict,
        l10n.errPromotionArchived,
        null,
      ),
      'PROMOTION_NOT_ACTIVE' => (
        FailureType.conflict,
        l10n.errPromotionNotActive,
        null,
      ),
      'PROMOTION_NOT_STARTED' => (
        FailureType.conflict,
        l10n.errPromotionNotStarted,
        null,
      ),
      'PROMOTION_EXPIRED' => (
        FailureType.conflict,
        l10n.errPromotionExpired,
        null,
      ),
      'PROMOTION_QUOTA_EXHAUSTED' => (
        FailureType.conflict,
        l10n.errPromotionQuotaExhausted,
        null,
      ),
      'PROMOTION_MIN_ORDER_NOT_MET' => (
        FailureType.conflict,
        l10n.errPromotionMinOrderNotMet,
        null,
      ),
      'PROMOTION_DISCOUNT_EXCEEDS_ORDER_TOTAL' => (
        FailureType.conflict,
        l10n.errPromotionDiscountExceedsOrderTotal,
        null,
      ),
      'ORDER_ALREADY_HAS_PROMOTION' => (
        FailureType.conflict,
        l10n.errOrderAlreadyHasPromotion,
        null,
      ),
      'ORDER_HAS_NO_PROMOTION' => (
        FailureType.conflict,
        l10n.errOrderHasNoPromotion,
        null,
      ),
      'ORDER_NOT_PROMOTABLE' => (
        FailureType.conflict,
        l10n.errOrderNotPromotable,
        null,
      ),
      'CONCURRENT_PROMOTION_UPDATE' => (
        FailureType.conflict,
        l10n.errConcurrentPromotionUpdate,
        null,
      ),
      _ => null,
    };
    if (promotionError != null) {
      return Failure(
        type: promotionError.$1,
        message: promotionError.$2,
        code: apiError.code,
        fieldErrors: {
          ...apiError.fieldErrors,
          if (promotionError.$3 != null &&
              !apiError.fieldErrors.containsKey(promotionError.$3))
            promotionError.$3!: promotionError.$2,
        },
      );
    }

    final menuError = switch (apiError.code) {
      'TABLE_AREA_NAME_EXISTS' => (
        FailureType.conflict,
        l10n.errTableAreaNameExists,
      ),
      'TABLE_CODE_EXISTS' => (FailureType.conflict, l10n.errTableCodeExists),
      'TABLE_AREA_INACTIVE' => (
        FailureType.conflict,
        l10n.errTableAreaInactive,
      ),
      'TABLE_AREA_NOT_EMPTY' => (
        FailureType.conflict,
        l10n.errTableAreaNotEmpty,
      ),
      'TABLE_AREA_HAS_OPEN_SESSIONS' => (
        FailureType.conflict,
        l10n.errTableAreaHasOpenSessions,
      ),
      'TABLE_INACTIVE' => (FailureType.conflict, l10n.errTableInactive),
      'TABLE_ALREADY_OCCUPIED' => (
        FailureType.conflict,
        l10n.errTableAlreadyOccupied,
      ),
      'SAME_TABLE_TRANSFER_NOT_ALLOWED' => (
        FailureType.conflict,
        l10n.errSameTableTransferNotAllowed,
      ),
      'TABLE_SESSION_MAX_TABLES_EXCEEDED' => (
        FailureType.conflict,
        l10n.errTableSessionMaxTablesExceeded,
      ),
      'TABLE_SESSION_LAST_TABLE_CANNOT_DETACH' => (
        FailureType.conflict,
        l10n.errTableSessionLastTableCannotDetach,
      ),
      'INCONSISTENT_TABLE_SESSION_STATE' => (
        FailureType.conflict,
        l10n.errInconsistentTableSessionState,
      ),
      'TABLE_HAS_OPEN_SESSION' => (
        FailureType.conflict,
        l10n.errTableHasOpenSession,
      ),
      'INVALID_TABLE_SESSION_TRANSITION' => (
        FailureType.conflict,
        l10n.errInvalidTableSessionTransition,
      ),
      'CONCURRENT_TABLE_UPDATE' => (
        FailureType.conflict,
        l10n.errConcurrentUpdate,
      ),
      'TABLE_AREA_NOT_FOUND' ||
      'TABLE_NOT_FOUND' ||
      'TABLE_SESSION_NOT_FOUND' => (
        FailureType.notFound,
        l10n.errResourceNotFound,
      ),
      'QR_TOKEN_CONFLICT' => (FailureType.conflict, l10n.errQrTokenConflict),
      'PUBLIC_MENU_LINK_NOT_INITIALIZED' => (
        FailureType.notFound,
        l10n.errPublicMenuLinkNotInitialized,
      ),
      'RESTAURANT_NOT_FOUND' => (
        FailureType.notFound,
        l10n.errRestaurantNotFound,
      ),
      'EMPTY_UPDATE_REQUEST' => (
        FailureType.validation,
        l10n.errEmptyUpdateRequest,
      ),
      'INVALID_REQUEST_BODY' => (
        FailureType.validation,
        l10n.errInvalidRequestBody,
      ),
      'MENU_GROUP_NAME_EXISTS' => (
        FailureType.conflict,
        l10n.errMenuGroupNameExists,
      ),
      'SKU_EXISTS' => (FailureType.conflict, l10n.errSkuExists),
      'MENU_GROUP_INACTIVE' => (
        FailureType.conflict,
        l10n.errMenuGroupInactive,
      ),
      'MENU_GROUP_NOT_EMPTY' => (
        FailureType.conflict,
        l10n.errMenuGroupNotEmpty,
      ),
      'MENU_ITEM_NOT_FOUND' => (FailureType.notFound, l10n.errMenuItemNotFound),
      'INGREDIENT_NOT_FOUND' => (
        FailureType.notFound,
        l10n.errIngredientNotFound,
      ),
      'MENU_GROUP_NOT_FOUND' => (
        FailureType.notFound,
        l10n.errMenuGroupNotFound,
      ),
      'INVALID_MENU_ITEM_TRANSITION' => (
        FailureType.conflict,
        l10n.errInvalidMenuItemTransition,
      ),
      'INVALID_INGREDIENT_TRANSITION' => (
        FailureType.conflict,
        l10n.errInvalidIngredientTransition,
      ),
      'CONCURRENT_MENU_UPDATE' => (
        FailureType.conflict,
        l10n.errConcurrentUpdate,
      ),
      'CONCURRENT_INGREDIENT_UPDATE' => (
        FailureType.conflict,
        l10n.errConcurrentUpdate,
      ),
      'RECIPE_NOT_FOUND' => (FailureType.notFound, l10n.errRecipeNotFound),
      'ORDER_ITEM_RECIPE_SNAPSHOT_CONFLICT' => (
        FailureType.conflict,
        l10n.errOrderItemRecipeSnapshotConflict,
      ),
      'INVALID_RECIPE_SNAPSHOT_DATA' => (
        FailureType.conflict,
        l10n.errInvalidRecipeSnapshotData,
      ),
      'RECIPE_YIELD_UNIT_MISMATCH' => (
        FailureType.conflict,
        l10n.errRecipeYieldUnitMismatch,
      ),
      'RECIPE_INGREDIENT_UNIT_MISMATCH' => (
        FailureType.conflict,
        l10n.errRecipeIngredientUnitMismatch,
      ),
      'RECIPE_INGREDIENT_UNAVAILABLE' => (
        FailureType.conflict,
        l10n.errRecipeIngredientUnavailable,
      ),
      'RECIPE_USAGE_QUANTITY_OUT_OF_RANGE' ||
      'INVENTORY_QUANTITY_OUT_OF_RANGE' => (
        FailureType.conflict,
        l10n.errQuantityOutOfRange,
      ),
      'INVENTORY_DEFAULT_WAREHOUSE_REQUIRED' => (
        FailureType.conflict,
        l10n.errInventoryDefaultWarehouseRequired,
      ),
      'INSUFFICIENT_AVAILABLE_STOCK' => (
        FailureType.conflict,
        l10n.errInsufficientAvailableStock,
      ),
      'INVENTORY_TRACKING_MODE_CONFLICT' => (
        FailureType.conflict,
        l10n.errInventoryTrackingModeConflict,
      ),
      'STOCK_TRACKING_CHANGE_NOT_ALLOWED' => (
        FailureType.conflict,
        l10n.errStockTrackingChangeNotAllowed,
      ),
      'STOCK_ITEM_UNIT_CHANGE_NOT_ALLOWED' => (
        FailureType.conflict,
        l10n.errStockItemUnitChangeNotAllowed,
      ),
      'STOCK_ITEM_DELETE_NOT_ALLOWED' => (
        FailureType.conflict,
        l10n.errStockItemDeleteNotAllowed,
      ),
      'INVALID_STOCK_ITEM_REFERENCE' => (
        FailureType.validation,
        l10n.errInvalidStockItemReference,
      ),
      'INVENTORY_ALLOCATION_NOT_FOUND' => (
        FailureType.conflict,
        l10n.errInventoryAllocationNotFound,
      ),
      'INVALID_INVENTORY_ALLOCATION_TRANSITION' ||
      'INVENTORY_ALLOCATION_CONFLICT' => (
        FailureType.conflict,
        l10n.errInventoryAllocationConflict,
      ),
      'INVENTORY_RESERVATION_INVARIANT_VIOLATION' => (
        FailureType.conflict,
        l10n.errInventoryReservationInvariantViolation,
      ),
      'WAREHOUSE_HAS_RESERVATIONS' => (
        FailureType.conflict,
        l10n.errWarehouseHasReservations,
      ),
      'INGREDIENT_HAS_RESERVATIONS' => (
        FailureType.conflict,
        l10n.errIngredientHasReservations,
      ),
      'INGREDIENT_HAS_DRAFT_DOCUMENTS' => (
        FailureType.conflict,
        l10n.errIngredientHasDraftDocuments,
      ),
      'INGREDIENT_IN_ACTIVE_STOCK_AUDIT' => (
        FailureType.conflict,
        l10n.errIngredientInActiveStockAudit,
      ),
      'CONCURRENT_INVENTORY_UPDATE' => (
        FailureType.conflict,
        l10n.errConcurrentInventoryUpdate,
      ),
      'INGREDIENT_COST_UNIT_MISMATCH' => (
        FailureType.conflict,
        l10n.errIngredientCostUnitMismatch,
      ),
      'INGREDIENT_COST_UNAVAILABLE' => (
        FailureType.conflict,
        l10n.errIngredientCostUnavailable,
      ),
      'INVALID_INGREDIENT_REFERENCE_COST' => (
        FailureType.conflict,
        l10n.errInvalidIngredientReferenceCost,
      ),
      'INVALID_RECIPE_COST_DATA' => (
        FailureType.conflict,
        l10n.errInvalidRecipeCostData,
      ),
      'ACTIVE_RECIPE_NOT_FOUND' => (
        FailureType.notFound,
        l10n.errActiveRecipeNotFound,
      ),
      'ACTIVE_RECIPE_ALREADY_EXISTS' => (
        FailureType.conflict,
        l10n.errActiveRecipeAlreadyExists,
      ),
      'RECIPE_NOT_ACTIVE' => (FailureType.conflict, l10n.errRecipeNotActive),
      'DUPLICATE_RECIPE_INGREDIENT' => (
        FailureType.conflict,
        l10n.errDuplicateRecipeIngredient,
      ),
      'INGREDIENT_INACTIVE' => (
        FailureType.conflict,
        l10n.errIngredientInactive,
      ),
      'SAME_RECIPE_VERSION_NOT_ALLOWED' => (
        FailureType.conflict,
        l10n.errSameRecipeVersionNotAllowed,
      ),
      'CONCURRENT_RECIPE_UPDATE' => (
        FailureType.conflict,
        l10n.errConcurrentRecipeUpdate,
      ),
      'MENU_ITEM_UNIT_IN_USE' => (
        FailureType.conflict,
        l10n.errMenuItemUnitInUse,
      ),
      'MENU_ITEM_HAS_ACTIVE_RECIPE' => (
        FailureType.conflict,
        l10n.errMenuItemHasActiveRecipe,
      ),
      'INGREDIENT_USED_BY_ACTIVE_RECIPE' => (
        FailureType.conflict,
        l10n.errIngredientUsedByActiveRecipe,
      ),
      'INGREDIENT_UNIT_IN_USE' => (
        FailureType.conflict,
        l10n.errIngredientUnitInUse,
      ),
      'INTERNAL_ERROR' => (FailureType.internal, l10n.errServerInternal),
      _ => null,
    };
    if (menuError != null) {
      return Failure(
        type: menuError.$1,
        message: menuError.$2,
        code: apiError.code,
        fieldErrors: {
          ...apiError.fieldErrors,
          if (const {
                'MENU_ITEM_UNIT_IN_USE',
                'INGREDIENT_UNIT_IN_USE',
              }.contains(apiError.code) &&
              !apiError.fieldErrors.containsKey('baseUnit'))
            'baseUnit': menuError.$2,
        },
      );
    }

    final reportError = switch (apiError.code) {
      'INVALID_REPORT_DATE_RANGE' => (
        FailureType.validation,
        l10n.errInvalidReportDateRange,
      ),
      'REPORT_RANGE_TOO_LARGE' => (
        FailureType.validation,
        l10n.errReportRangeTooLarge,
      ),
      'INVALID_REPORT_CURRENCY' => (
        FailureType.validation,
        l10n.errInvalidReportCurrency,
      ),
      'INVALID_REPORT_SORT' => (
        FailureType.validation,
        l10n.errInvalidReportSort,
      ),
      'INVALID_REPORT_TIMEZONE' => (
        FailureType.conflict,
        l10n.errInvalidReportTimezone,
      ),
      _ => null,
    };
    if (reportError != null) {
      return Failure(
        type: reportError.$1,
        message: reportError.$2,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
      );
    }

    final mapped = switch (apiError.code) {
      'UNAUTHORIZED' || 'ACCOUNT_INACTIVE' => FailureType.unauthorized,
      'TENANT_ACCESS_DENIED' => FailureType.forbidden,
      'ROLE_NOT_FOUND' => FailureType.notFound,
      'INVALID_STAFF_LIMIT_CONFIG' ||
      'CONCURRENT_STAFF_UPDATE' => FailureType.conflict,
      'EMPTY_UPDATE_REQUEST' ||
      'PERMISSION_NOT_FOUND' ||
      'PERMISSION_NOT_ASSIGNABLE' => FailureType.validation,
      _ => null,
    };
    if (mapped != null) {
      return Failure(
        type: mapped,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: apiError.message.isNotEmpty
            ? apiError.message
            : l10n.errOperationFailed(apiError.code),
      );
    }

    return switch (apiError.code) {
      'INVALID_CREDENTIALS' => Failure(
        type: FailureType.invalidCredentials,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: l10n.errInvalidCredentials,
      ),
      'PASSWORD_CONFIRMATION_MISMATCH' => Failure(
        type: FailureType.validation,
        code: apiError.code,
        fieldErrors: {
          ...apiError.fieldErrors,
          if (!apiError.fieldErrors.containsKey('confirmNewPassword'))
            'confirmNewPassword': l10n.errPasswordConfirmationMismatch,
        },
        message: l10n.errPasswordConfirmationMismatch,
      ),
      'PASSWORD_UNCHANGED' => Failure(
        type: FailureType.validation,
        code: apiError.code,
        fieldErrors: {
          ...apiError.fieldErrors,
          if (!apiError.fieldErrors.containsKey('newPassword'))
            'newPassword': l10n.errPasswordUnchanged,
        },
        message: l10n.errPasswordUnchanged,
      ),
      // Kept as internal, like before they were mapped, so callers that treat
      // internal failures as transient keep doing so; only the text changes.
      'LOGIN_TEMPORARILY_LOCKED' || 'TOO_MANY_REQUESTS' => Failure(
        type: FailureType.internal,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: _retryLater(
          l10n,
          apiError.code == 'LOGIN_TEMPORARILY_LOCKED'
              ? l10n.errLoginTemporarilyLockedReason
              : l10n.errTooManyRequestsReason,
          retryAfterDelay(error.response),
        ),
      ),
      'RESTAURANT_INACTIVE' => Failure(
        type: FailureType.restaurantInactive,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: l10n.errRestaurantInactive,
      ),
      'INVALID_REFRESH_TOKEN' => Failure(
        type: FailureType.invalidRefreshToken,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: l10n.errInvalidRefreshToken,
      ),
      'SUBSCRIPTION_NOT_ACTIVE' => Failure(
        type: FailureType.subscriptionNotActive,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        subscriptionExpired: apiError.subscriptionExpired,
        message: apiError.subscriptionExpired
            ? l10n.errSubscriptionExpired
            : l10n.errSubscriptionMissing,
      ),
      'FEATURE_NOT_ENTITLED' => Failure(
        type: FailureType.featureNotEntitled,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: l10n.errFeatureNotEntitled,
      ),
      'FORBIDDEN' => Failure(
        type: FailureType.forbidden,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: l10n.errForbidden,
      ),
      'EMAIL_EXISTS' => Failure(
        type: FailureType.conflict,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: apiError.message.isNotEmpty
            ? apiError.message
            : l10n.errEmailExists,
      ),
      'ACCOUNT_DELETION_PENDING' =>
        error.response?.statusCode == 409
            ? Failure(
                type: FailureType.conflict,
                code: apiError.code,
                fieldErrors: apiError.fieldErrors,
                message: l10n.errStaffAccountDeletionPending,
              )
            : Failure(
                type: FailureType.forbidden,
                code: apiError.code,
                fieldErrors: apiError.fieldErrors,
                accountDeletionPending: apiError.accountDeletionPending,
                message: l10n.errAccountDeletionPending,
              ),
      'SUPER_ADMIN_DELETION_NOT_ALLOWED' => Failure(
        type: FailureType.forbidden,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: l10n.errSuperAdminDeletionNotAllowed,
      ),
      'RESTAURANT_DELETION_CONFIRMATION_REQUIRED' => Failure(
        type: FailureType.validation,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: l10n.errRestaurantDeletionConfirmationRequired,
      ),
      'ACCOUNT_DELETION_ALREADY_PENDING' => Failure(
        type: FailureType.conflict,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: l10n.errAccountDeletionAlreadyPending,
      ),
      'ACCOUNT_DELETION_NOT_FOUND' => Failure(
        type: FailureType.notFound,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: l10n.errAccountDeletionNotFound,
      ),
      'ACCOUNT_DELETION_GRACE_EXPIRED' => Failure(
        type: FailureType.conflict,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: l10n.errAccountDeletionGraceExpired,
      ),
      'RESTAURANT_UNAVAILABLE' => Failure(
        type: FailureType.conflict,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: l10n.errRestaurantUnavailable,
      ),
      'STAFF_LIMIT_EXCEEDED' => Failure(
        type: FailureType.conflict,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: l10n.errStaffLimitExceededRestore,
      ),
      'STAFF_LIMIT_REACHED' => Failure(
        type: FailureType.conflict,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: apiError.message.isNotEmpty
            ? apiError.message
            : l10n.errStaffLimitReached,
      ),
      'OWNER_ACCOUNT_PROTECTED' => Failure(
        type: FailureType.forbidden,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: apiError.message.isNotEmpty
            ? apiError.message
            : l10n.errOwnerAccountProtected,
      ),
      'STAFF_SELF_MANAGEMENT_NOT_ALLOWED' => Failure(
        type: FailureType.forbidden,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: l10n.errStaffSelfManagementNotAllowed,
      ),
      'STAFF_TARGET_FORBIDDEN' => Failure(
        type: FailureType.forbidden,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: l10n.errStaffTargetForbidden,
      ),
      'PERMISSION_ESCALATION_NOT_ALLOWED' => Failure(
        type: FailureType.forbidden,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: apiError.message.isNotEmpty
            ? apiError.message
            : l10n.errPermissionEscalationNotAllowed,
      ),
      'STAFF_ROLE_NOT_ALLOWED' => Failure(
        type: FailureType.validation,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: apiError.message.isNotEmpty
            ? apiError.message
            : l10n.errStaffRoleNotAllowed,
      ),
      'PERMISSION_EFFECT_CONFLICT' => Failure(
        type: FailureType.validation,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: apiError.message.isNotEmpty
            ? apiError.message
            : l10n.errPermissionEffectConflict,
      ),
      'USER_NOT_FOUND' => Failure(
        type: FailureType.notFound,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: apiError.message.isNotEmpty
            ? apiError.message
            : l10n.errUserNotFound,
      ),
      'VALIDATION_ERROR' => Failure(
        type: FailureType.validation,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: apiError.message.isNotEmpty
            ? apiError.message
            : l10n.errValidationError,
      ),
      _ => Failure(
        type: FailureType.internal,
        code: apiError.code,
        fieldErrors: apiError.fieldErrors,
        message: apiError.message.isNotEmpty
            ? apiError.message
            : l10n.errGeneric,
      ),
    };
  }

  /// Rounds up to whole minutes so the user never retries too early.
  static String _retryLater(
    AppLocalizations l10n,
    String reason,
    Duration? delay,
  ) {
    if (delay == null) return l10n.errRetryAfterFewMinutes(reason);
    final minutes = (delay.inSeconds / 60).ceil();
    return l10n.errRetryAfterMinutes(reason, minutes < 1 ? 1 : minutes);
  }

  static bool _isNetworkError(DioException error) {
    return error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout;
  }
}

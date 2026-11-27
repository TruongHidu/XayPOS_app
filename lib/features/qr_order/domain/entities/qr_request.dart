import '../../../menu/domain/entities/menu_price.dart';
import '../../../order/domain/entities/order_entities.dart';
import '../../../order/domain/entities/order_quantity.dart';

enum QrEntryType { table, restaurant }

enum QrRequestStatus {
  pending('Chờ duyệt'),
  approved('Đã duyệt'),
  rejected('Đã từ chối'),
  cancelled('Đã hủy');

  const QrRequestStatus(this.label);
  final String label;
}

class QrRequestLine {
  const QrRequestLine({
    required this.id,
    required this.itemId,
    required this.name,
    required this.unit,
    required this.quantity,
    required this.unitPrice,
    required this.total,
    this.note,
    this.approvedOrderItemId,
    this.rejectedAt,
    this.rejectionReason,
  });
  final String id, itemId, name, unit;
  final OrderQuantity quantity;
  final MenuPrice unitPrice, total;
  final String? note, approvedOrderItemId;

  /// Set on a line staff left out of a partial approval; the guest reads
  /// [rejectionReason] as written.
  final DateTime? rejectedAt;
  final String? rejectionReason;

  bool get excluded => rejectionReason != null;
}

class QrRequest {
  const QrRequest({
    required this.id,
    required this.entryType,
    required this.status,
    required this.version,
    required this.expired,
    required this.currency,
    required this.estimatedAmount,
    required this.createdAt,
    required this.expiresAt,
    required this.items,
    this.tableId,
    this.observedSessionId,
    this.customerName,
    this.customerPhone,
    this.note,
    this.approvedOrderId,
    this.approvedSessionId,
    this.approvedAmount,
    this.rejectionReason,
    this.cancellationReason,
  });
  final String id, currency;
  final QrEntryType entryType;
  final QrRequestStatus status;
  final int version;
  final bool expired;
  final MenuPrice estimatedAmount;
  final MenuPrice? approvedAmount;
  final DateTime createdAt, expiresAt;
  final List<QrRequestLine> items;
  final String? tableId,
      observedSessionId,
      customerName,
      customerPhone,
      note,
      approvedOrderId,
      approvedSessionId,
      rejectionReason,
      cancellationReason;
  bool pendingAt(DateTime now) =>
      status == QrRequestStatus.pending && !expired && expiresAt.isAfter(now);
}

class QrRequestPage {
  const QrRequestPage(this.rows, this.page, this.totalPages);
  final List<QrRequest> rows;
  final int page, totalPages;
}

/// A request line priced at review time. A line that can no longer be sold
/// has no price and must be left out of the approval.
class QrQuoteLine {
  const QrQuoteLine({
    required this.requestItemId,
    required this.itemId,
    required this.name,
    required this.unit,
    required this.quantity,
    required this.available,
    this.unitPrice,
    this.total,
    this.note,
    this.unavailableReason,
  });
  final String requestItemId, itemId, name, unit;
  final OrderQuantity quantity;

  /// Null exactly when the line is not [available].
  final MenuPrice? unitPrice, total;
  final String? note;
  final bool available;

  /// `ITEM_OUT_OF_STOCK`, `ITEM_NOT_SELLABLE` or `MENU_ITEM_NOT_FOUND`.
  final String? unavailableReason;
}

class QrQuote {
  const QrQuote(this.currency, this.amount, this.lines);
  final String currency;

  /// Sum of the lines still for sale.
  final MenuPrice amount;
  final List<QrQuoteLine> lines;
}

class QrServingOrder {
  const QrServingOrder(
    this.id,
    this.version,
    this.status,
    this.paymentStatus,
    this.currency,
    this.total,
    this.paid,
  );
  final String id, currency;
  final int version;
  final OrderStatus status;
  final OrderPaymentStatus paymentStatus;
  final MenuPrice total, paid;
}

class QrReviewContext {
  const QrReviewContext(
    this.sessionId,
    this.sessionVersion,
    this.guestCount,
    this.order,
  );
  final String? sessionId;
  final int? sessionVersion, guestCount;
  final QrServingOrder? order;
}

class QrRequestReview {
  const QrRequestReview({
    required this.request,
    required this.canApprove,
    this.quote,
    this.hash,
    this.reasonCode,
    this.context,
  });
  final QrRequest request;
  final bool canApprove;
  final QrQuote? quote;
  final String? hash, reasonCode;
  final QrReviewContext? context;

  /// Whether a line still for sale costs something else than when the guest
  /// sent it. Lines no longer for sale are flagged on their own.
  bool get quoteChanged {
    final current = quote;
    if (current == null) return false;
    if (current.currency != request.currency ||
        current.lines.length != request.items.length) {
      return true;
    }
    for (final after in current.lines) {
      if (!after.available) continue;
      final before = submitted(after.requestItemId);
      if (before == null ||
          before.unitPrice != after.unitPrice ||
          before.total != after.total ||
          before.name != after.name ||
          before.unit != after.unit) {
        return true;
      }
    }
    return false;
  }

  /// The line as the guest sent it.
  QrRequestLine? submitted(String requestItemId) {
    for (final line in request.items) {
      if (line.id == requestItemId) return line;
    }
    return null;
  }
}

/// A request line staff leave out of the approval, with the reason the guest
/// will read.
class QrExcludedItem {
  const QrExcludedItem(this.requestItemId, this.reason);
  final String requestItemId, reason;
}

class ApproveQrRequestInput {
  const ApproveQrRequestInput(
    this.requestVersion,
    this.reviewHash,
    this.targetSessionId, {
    this.excludedItems = const [],
  });
  final int requestVersion;
  final String reviewHash;
  final String? targetSessionId;

  /// Empty approves every line.
  final List<QrExcludedItem> excludedItems;
}

class QrApproval {
  const QrApproval(
    this.requestId,
    this.version,
    this.order,
    this.sessionId,
    this.itemIds,
    this.replay,
  );
  final String requestId;
  final int version;
  final OrderDetail order;
  final String? sessionId;
  final List<String> itemIds;
  final bool replay;
}

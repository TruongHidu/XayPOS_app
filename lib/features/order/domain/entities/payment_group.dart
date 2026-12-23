import 'dart:typed_data';

import '../../../menu/domain/entities/menu_price.dart';
import 'order_entities.dart';
import 'order_payment.dart';
import 'order_quantity.dart';

class PaymentGroupItemSnapshot {
  const PaymentGroupItemSnapshot({
    required this.orderItemId,
    required this.itemName,
    required this.unit,
    required this.quantity,
    required this.unitPrice,
    required this.discountAmount,
    required this.lineTotal,
    this.note,
  });

  final String orderItemId;
  final String itemName;
  final String unit;
  final OrderQuantity quantity;
  final MenuPrice unitPrice;
  final MenuPrice discountAmount;
  final MenuPrice lineTotal;
  final String? note;
}

class PaymentGroupOrderSnapshot {
  const PaymentGroupOrderSnapshot({
    required this.orderId,
    required this.orderCode,
    required this.serviceType,
    this.tableSessionId,
    this.tableLabel,
    required this.status,
    required this.paymentStatus,
    required this.version,
    required this.subtotalAmount,
    required this.discountAmount,
    required this.taxAmount,
    required this.serviceChargeAmount,
    required this.totalAmount,
    required this.items,
  });

  final String orderId;
  final String orderCode;
  final ServiceType serviceType;
  final String? tableSessionId;
  final String? tableLabel;
  final OrderStatus status;
  final OrderPaymentStatus paymentStatus;
  final int version;
  final MenuPrice subtotalAmount;
  final MenuPrice discountAmount;
  final MenuPrice taxAmount;
  final MenuPrice serviceChargeAmount;
  final MenuPrice totalAmount;
  final List<PaymentGroupItemSnapshot> items;
}

class PaymentGroupPreview {
  const PaymentGroupPreview({
    required this.orderCount,
    required this.currencyCode,
    required this.subtotalAmount,
    required this.discountAmount,
    required this.taxAmount,
    required this.serviceChargeAmount,
    required this.totalAmount,
    required this.orders,
  });

  final int orderCount;
  final String currencyCode;
  final MenuPrice subtotalAmount;
  final MenuPrice discountAmount;
  final MenuPrice taxAmount;
  final MenuPrice serviceChargeAmount;
  final MenuPrice totalAmount;
  final List<PaymentGroupOrderSnapshot> orders;
}

class PaymentGroupTransferQrOrder {
  const PaymentGroupTransferQrOrder({
    required this.orderId,
    required this.orderCode,
    required this.version,
    required this.amount,
    this.tableLabel,
  });

  final String orderId;
  final String orderCode;
  final int version;
  final MenuPrice amount;
  final String? tableLabel;
}

class PaymentGroupTransferQr {
  const PaymentGroupTransferQr({
    required this.orderCount,
    required this.totalAmount,
    required this.currencyCode,
    required this.bankBin,
    required this.accountNumber,
    required this.accountName,
    required this.transferContent,
    required this.qrPayload,
    required this.orders,
  });

  final int orderCount;
  final MenuPrice totalAmount;
  final String currencyCode;
  final String bankBin;
  final String accountNumber;
  final String accountName;
  final String transferContent;
  final String qrPayload;
  final List<PaymentGroupTransferQrOrder> orders;
}

class PaymentGroupTransferQrCode {
  const PaymentGroupTransferQrCode({required this.details, required this.png});

  final PaymentGroupTransferQr details;
  final Uint8List png;
}

class CreatePaymentGroupOrderVersion {
  const CreatePaymentGroupOrderVersion({
    required this.orderId,
    required this.expectedOrderVersion,
  });

  final String orderId;
  final int expectedOrderVersion;
}

class CreatePaymentGroupInput {
  const CreatePaymentGroupInput({
    required this.orders,
    required this.paymentMethod,
    required this.totalAmount,
    this.referenceNo,
    this.note,
  });

  final List<CreatePaymentGroupOrderVersion> orders;
  final OrderPaymentMethod paymentMethod;
  final MenuPrice totalAmount;
  final String? referenceNo;
  final String? note;

  String? get normalizedReferenceNo {
    final v = referenceNo?.trim();
    return v == null || v.isEmpty ? null : v;
  }

  String? get normalizedNote {
    final v = note?.trim();
    return v == null || v.isEmpty ? null : v;
  }

  Map<String, String> get validationErrors {
    final errors = <String, String>{};
    if (orders.length < 2 || orders.length > 20) {
      errors['orders'] = 'Chọn từ 2 đến 20 đơn hàng để thanh toán gộp.';
    } else if (orders.map((o) => o.orderId).toSet().length != orders.length) {
      errors['orders'] = 'Danh sách đơn thanh toán gộp bị trùng.';
    } else if (orders.any((o) => o.expectedOrderVersion < 0)) {
      errors['orders'] = 'Phiên bản đơn không hợp lệ. Hãy xem trước lại.';
    }
    if (totalAmount.minorUnits <= 0) {
      errors['totalAmount'] = 'Tổng tiền thanh toán phải lớn hơn 0.';
    }
    if ((normalizedReferenceNo?.length ?? 0) > 100) {
      errors['referenceNo'] = 'Mã tham chiếu tối đa 100 ký tự.';
    }
    if (paymentMethod == OrderPaymentMethod.transfer &&
        normalizedReferenceNo == null) {
      errors['referenceNo'] = 'Vui lòng nhập mã giao dịch chuyển khoản.';
    }
    if ((normalizedNote?.length ?? 0) > 1000) {
      errors['note'] = 'Ghi chú tối đa 1000 ký tự.';
    }
    return errors;
  }
}

class PaymentGroupSummary {
  const PaymentGroupSummary({
    required this.id,
    required this.groupCode,
    required this.status,
    required this.paymentMethod,
    required this.orderCount,
    required this.totalAmount,
    required this.currencyCode,
    this.referenceNo,
    this.note,
    required this.paidAt,
    this.createdBy,
  });

  final String id;
  final String groupCode;
  final String status;
  final OrderPaymentMethod paymentMethod;
  final int orderCount;
  final MenuPrice totalAmount;
  final String currencyCode;
  final String? referenceNo;
  final String? note;
  final DateTime paidAt;
  final String? createdBy;
}

class PaymentGroupDetail {
  const PaymentGroupDetail({
    required this.id,
    required this.groupCode,
    required this.status,
    required this.paymentMethod,
    required this.orderCount,
    required this.totalAmount,
    required this.currencyCode,
    this.referenceNo,
    this.note,
    required this.paidAt,
    this.createdBy,
    required this.payments,
    required this.orders,
  });

  final String id;
  final String groupCode;
  final String status;
  final OrderPaymentMethod paymentMethod;
  final int orderCount;
  final MenuPrice totalAmount;
  final String currencyCode;
  final String? referenceNo;
  final String? note;
  final DateTime paidAt;
  final String? createdBy;
  final List<OrderPayment> payments;
  final List<PaymentGroupOrderSnapshot> orders;

  bool get hasUncompletedOrders =>
      orders.any((o) => o.status != OrderStatus.completed && o.status != OrderStatus.cancelled);
}

class PaymentGroupSubmission {
  const PaymentGroupSubmission(this.detail, {this.replayed});

  final PaymentGroupDetail detail;
  final bool? replayed;
}

class PaymentGroupPage {
  const PaymentGroupPage({
    required this.content,
    required this.page,
    required this.size,
    required this.totalElements,
    required this.totalPages,
  });

  final List<PaymentGroupSummary> content;
  final int page;
  final int size;
  final int totalElements;
  final int totalPages;
}

class CompletePaymentGroupOrderResult {
  const CompletePaymentGroupOrderResult({
    required this.orderId,
    required this.orderCode,
    this.tableSessionId,
    required this.version,
  });

  final String orderId;
  final String orderCode;
  final String? tableSessionId;
  final int version;
}

class CompletePaymentGroupResult {
  const CompletePaymentGroupResult({
    required this.paymentGroupId,
    required this.groupCode,
    required this.completedOrderCount,
    required this.orders,
  });

  final String paymentGroupId;
  final String groupCode;
  final int completedOrderCount;
  final List<CompletePaymentGroupOrderResult> orders;
}

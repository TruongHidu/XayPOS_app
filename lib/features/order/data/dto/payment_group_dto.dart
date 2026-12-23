import '../../domain/entities/order_entities.dart';
import '../../domain/entities/order_payment.dart';
import '../../domain/entities/order_quantity.dart';
import '../../domain/entities/payment_group.dart';
import 'order_dto.dart';
import 'order_payment_dto.dart';

abstract final class PaymentGroupDto {
  static String? _optString(Map<String, dynamic> j, String key) =>
      j.containsKey(key) ? OrderDto.nullableString(j, key) : null;

  static PaymentGroupItemSnapshot itemSnapshot(Object? value) {
    final j = OrderDto.object(value);
    final qty = j['quantity'];
    if (qty is! num) throw const FormatException('Invalid quantity');
    return PaymentGroupItemSnapshot(
      orderItemId: OrderDto.string(j, 'orderItemId'),
      itemName: OrderDto.string(j, 'itemName'),
      unit: OrderDto.string(j, 'unit'),
      quantity: OrderQuantity.fromNumber(qty),
      unitPrice: OrderDto.money(j, 'unitPrice'),
      discountAmount: OrderDto.money(j, 'discountAmount'),
      lineTotal: OrderDto.money(j, 'lineTotal'),
      note: _optString(j, 'note'),
    );
  }

  static PaymentGroupOrderSnapshot orderSnapshot(Object? value) {
    final j = OrderDto.object(value);
    final rawItems = j['items'];
    if (rawItems is! List) throw const FormatException('Invalid items');
    return PaymentGroupOrderSnapshot(
      orderId: OrderDto.string(j, 'orderId'),
      orderCode: OrderDto.string(j, 'orderCode'),
      serviceType: OrderDto.parseEnum(
        ServiceType.values,
        OrderDto.string(j, 'serviceType'),
        (v) => v.code,
      ),
      tableSessionId: _optString(j, 'tableSessionId'),
      tableLabel: _optString(j, 'tableLabel'),
      status: OrderDto.parseEnum(
        OrderStatus.values,
        OrderDto.string(j, 'status'),
        (v) => v.code,
      ),
      paymentStatus: OrderDto.parseEnum(
        OrderPaymentStatus.values,
        OrderDto.string(j, 'paymentStatus'),
        (v) => v.code,
      ),
      version: OrderDto.integer(j, 'version'),
      subtotalAmount: OrderDto.money(j, 'subtotalAmount'),
      discountAmount: OrderDto.money(j, 'discountAmount'),
      taxAmount: OrderDto.money(j, 'taxAmount'),
      serviceChargeAmount: OrderDto.money(j, 'serviceChargeAmount'),
      totalAmount: OrderDto.money(j, 'totalAmount'),
      items: <PaymentGroupItemSnapshot>[
        for (final item in rawItems) itemSnapshot(item),
      ],
    );
  }

  static PaymentGroupPreview preview(Object? value) {
    final j = OrderDto.object(value);
    final rawOrders = j['orders'];
    if (rawOrders is! List) throw const FormatException('Invalid orders');
    final currency = OrderDto.string(j, 'currencyCode');
    if (!RegExp(r'^[A-Z]{3}$').hasMatch(currency)) {
      throw const FormatException('Invalid currency');
    }
    return PaymentGroupPreview(
      orderCount: OrderDto.integer(j, 'orderCount'),
      currencyCode: currency,
      subtotalAmount: OrderDto.money(j, 'subtotalAmount'),
      discountAmount: OrderDto.money(j, 'discountAmount'),
      taxAmount: OrderDto.money(j, 'taxAmount'),
      serviceChargeAmount: OrderDto.money(j, 'serviceChargeAmount'),
      totalAmount: OrderDto.money(j, 'totalAmount'),
      orders: <PaymentGroupOrderSnapshot>[
        for (final o in rawOrders) orderSnapshot(o),
      ],
    );
  }

  static PaymentGroupTransferQrOrder transferQrOrder(Object? value) {
    final j = OrderDto.object(value);
    return PaymentGroupTransferQrOrder(
      orderId: OrderDto.string(j, 'orderId'),
      orderCode: OrderDto.string(j, 'orderCode'),
      version: OrderDto.integer(j, 'version'),
      amount: OrderDto.money(j, 'amount'),
      tableLabel: _optString(j, 'tableLabel'),
    );
  }

  static PaymentGroupTransferQr transferQr(Object? value) {
    final j = OrderDto.object(value);
    final rawOrders = j['orders'];
    if (rawOrders is! List) throw const FormatException('Invalid orders');
    final currency = OrderDto.string(j, 'currencyCode');
    if (!RegExp(r'^[A-Z]{3}$').hasMatch(currency)) {
      throw const FormatException('Invalid currency');
    }
    return PaymentGroupTransferQr(
      orderCount: OrderDto.integer(j, 'orderCount'),
      totalAmount: OrderDto.money(j, 'totalAmount'),
      currencyCode: currency,
      bankBin: OrderDto.string(j, 'bankBin'),
      accountNumber: OrderDto.string(j, 'accountNumber'),
      accountName: OrderDto.string(j, 'accountName'),
      transferContent: OrderDto.string(j, 'transferContent'),
      qrPayload: OrderDto.string(j, 'qrPayload'),
      orders: <PaymentGroupTransferQrOrder>[
        for (final o in rawOrders) transferQrOrder(o),
      ],
    );
  }

  static PaymentGroupSummary summary(Object? value) {
    final j = OrderDto.object(value);
    final currency = OrderDto.string(j, 'currencyCode');
    if (!RegExp(r'^[A-Z]{3}$').hasMatch(currency)) {
      throw const FormatException('Invalid currency');
    }
    return PaymentGroupSummary(
      id: OrderDto.string(j, 'id'),
      groupCode: OrderDto.string(j, 'groupCode'),
      status: OrderDto.string(j, 'status'),
      paymentMethod: OrderDto.parseEnum(
        OrderPaymentMethod.values,
        OrderDto.string(j, 'paymentMethod'),
        (v) => v.code,
      ),
      orderCount: OrderDto.integer(j, 'orderCount'),
      totalAmount: OrderDto.money(j, 'totalAmount'),
      currencyCode: currency,
      referenceNo: _optString(j, 'referenceNo'),
      note: _optString(j, 'note'),
      paidAt: OrderDto.date(j, 'paidAt')!,
      createdBy: _optString(j, 'createdBy'),
    );
  }

  static PaymentGroupDetail detail(Object? value) {
    final j = OrderDto.object(value);
    final rawPayments = j['payments'];
    final rawOrders = j['orders'];
    if (rawPayments is! List || rawOrders is! List) {
      throw const FormatException('Invalid payment group detail');
    }
    final s = summary(j);
    return PaymentGroupDetail(
      id: s.id,
      groupCode: s.groupCode,
      status: s.status,
      paymentMethod: s.paymentMethod,
      orderCount: s.orderCount,
      totalAmount: s.totalAmount,
      currencyCode: s.currencyCode,
      referenceNo: s.referenceNo,
      note: s.note,
      paidAt: s.paidAt,
      createdBy: s.createdBy,
      payments: <OrderPayment>[
        for (final p in rawPayments) OrderPaymentDto.parse(p),
      ],
      orders: <PaymentGroupOrderSnapshot>[
        for (final o in rawOrders) orderSnapshot(o),
      ],
    );
  }

  static PaymentGroupPage page(Object? value) {
    final j = OrderDto.object(value);
    final rawContent = j['content'];
    final size = OrderDto.integer(j, 'size');
    if (rawContent is! List || size < 1 || size > 100) {
      throw const FormatException('Invalid payment group page');
    }
    return PaymentGroupPage(
      content: <PaymentGroupSummary>[
        for (final item in rawContent) summary(item),
      ],
      page: OrderDto.integer(j, 'page'),
      size: size,
      totalElements: OrderDto.integer(j, 'totalElements'),
      totalPages: OrderDto.integer(j, 'totalPages'),
    );
  }

  static CompletePaymentGroupOrderResult completedOrder(Object? value) {
    final j = OrderDto.object(value);
    return CompletePaymentGroupOrderResult(
      orderId: OrderDto.string(j, 'orderId'),
      orderCode: OrderDto.string(j, 'orderCode'),
      tableSessionId: _optString(j, 'tableSessionId'),
      version: OrderDto.integer(j, 'version'),
    );
  }

  static CompletePaymentGroupResult completeResult(Object? value) {
    final j = OrderDto.object(value);
    final rawOrders = j['orders'];
    if (rawOrders is! List) throw const FormatException('Invalid orders');
    return CompletePaymentGroupResult(
      paymentGroupId: OrderDto.string(j, 'paymentGroupId'),
      groupCode: OrderDto.string(j, 'groupCode'),
      completedOrderCount: OrderDto.integer(j, 'completedOrderCount'),
      orders: <CompletePaymentGroupOrderResult>[
        for (final o in rawOrders) completedOrder(o),
      ],
    );
  }
}

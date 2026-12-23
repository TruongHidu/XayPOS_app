import '../../domain/entities/payment_group.dart';

abstract final class PaymentGroupRequests {
  static Map<String, dynamic> orderIds(List<String> ids) => {
    'orderIds': ids.toList(growable: false),
  };

  static Map<String, dynamic> create(CreatePaymentGroupInput input) => {
    'orders': [
      for (final o in input.orders)
        {
          'orderId': o.orderId,
          'expectedOrderVersion': o.expectedOrderVersion,
        },
    ],
    'paymentMethod': input.paymentMethod.code,
    'totalAmount': input.totalAmount.toNumber(),
    if (input.normalizedReferenceNo != null)
      'referenceNo': input.normalizedReferenceNo,
    if (input.normalizedNote != null) 'note': input.normalizedNote,
  };
}

import '../../../../core/result/result.dart';
import '../entities/order_entities.dart';
import '../entities/order_item_action.dart';
import '../entities/order_inputs.dart';
import '../entities/order_payment.dart';
import '../entities/order_promotion.dart';
import '../entities/order_submission.dart';
import '../entities/order_transfer_qr.dart';
import '../repositories/order_repository.dart';
import '../repositories/order_transfer_qr_repository.dart';

class GetOrders {
  const GetOrders(this.repository);
  final OrderRepository repository;
  Future<Result<OrderPage>> call(OrderQuery query) => repository.list(query);
}

class GetOrderDetail {
  const GetOrderDetail(this.repository);
  final OrderRepository repository;
  Future<Result<OrderDetail>> call(String id) => repository.detail(id);
}

class GetActiveOrderForSession {
  const GetActiveOrderForSession(this.repository);
  final OrderRepository repository;
  Future<Result<OrderDetail?>> call(String sessionId) =>
      repository.activeForSession(sessionId);
}

class CreateOrder {
  const CreateOrder(this.repository);
  final OrderRepository repository;
  Future<Result<OrderSubmission>> call(CreateOrderInput input, String key) =>
      repository.create(input, key);
}

class SubmitOrderItems {
  const SubmitOrderItems(this.repository);
  final OrderRepository repository;
  Future<Result<OrderSubmission>> call(
    String id,
    AddOrderItemsInput input,
    String key,
  ) => repository.submitItems(id, input, key);
}

class UpdateOrder {
  const UpdateOrder(this.repository);
  final OrderRepository repository;
  Future<Result<OrderDetail>> call(String id, UpdateOrderInput input) =>
      repository.update(id, input);
}

class AddOrderItems {
  const AddOrderItems(this.repository);
  final OrderRepository repository;
  Future<Result<OrderDetail>> call(
    String id,
    int version,
    List<CreateOrderLine> items,
  ) => repository.addItems(id, version, items);
}

class UpdateOrderItem {
  const UpdateOrderItem(this.repository);
  final OrderRepository repository;
  Future<Result<OrderDetail>> call(
    String id,
    String lineId,
    UpdateOrderLineInput input,
  ) => repository.updateItem(id, lineId, input);
}

class ConfirmOrder {
  const ConfirmOrder(this.repository);
  final OrderRepository repository;
  Future<Result<OrderDetail>> call(String id, int version) =>
      repository.confirm(id, version);
}

class CancelOrderItem {
  const CancelOrderItem(this.repository);
  final OrderRepository repository;
  Future<Result<OrderDetail>> call(
    String id,
    String lineId,
    int version,
    String reason,
  ) => repository.cancelItem(id, lineId, version, reason);
}

class CancelOrder {
  const CancelOrder(this.repository);
  final OrderRepository repository;
  Future<Result<OrderDetail>> call(String id, int version, String reason) =>
      repository.cancel(id, version, reason);
}

class RecordOrderPayment {
  const RecordOrderPayment(this.repository);
  final OrderRepository repository;
  Future<Result<OrderPayment>> call(
    String id,
    RecordOrderPaymentInput input,
    String idempotencyKey,
  ) => repository.recordPayment(id, input, idempotencyKey);
}

/// Reads the VietQR for paying [orderId] by transfer, picture included.
/// Null when the restaurant has no receiving account; the picture is only
/// requested once the details say there is one.
class GetOrderTransferQr {
  const GetOrderTransferQr(this.repository);
  final OrderTransferQrRepository repository;
  Future<Result<OrderTransferQrCode?>> call(String orderId) async {
    final details = await repository.details(orderId);
    switch (details) {
      case Error(:final failure):
        return Error(failure);
      case Success(value: null):
        return const Success(null);
      case Success(value: final OrderTransferQr qr):
        return switch (await repository.image(orderId)) {
          Success(:final value) => Success(
            OrderTransferQrCode(details: qr, png: value.bytes),
          ),
          Error(:final failure) => Error(failure),
        };
    }
  }
}

class CompleteOrder {
  const CompleteOrder(this.repository);
  final OrderRepository repository;
  Future<Result<OrderDetail>> call(String id, int expectedVersion) =>
      repository.complete(id, expectedVersion);
}

class TransitionOrderItem {
  const TransitionOrderItem(this.repository);
  final OrderRepository repository;
  Future<Result<OrderDetail>> call(
    String id,
    String lineId,
    int version,
    OrderItemAction action,
  ) => repository.transitionItem(id, lineId, version, action);
}

class MarkAllOrderItemsServed {
  const MarkAllOrderItemsServed(this.repository);
  final OrderRepository repository;
  Future<Result<OrderDetail>> call(String id, int version) =>
      repository.markAllServed(id, version);
}

class GetEligibleOrderPromotions {
  const GetEligibleOrderPromotions(this.repository);
  final OrderRepository repository;
  Future<Result<List<EligibleOrderPromotion>>> call(String id) =>
      repository.listEligiblePromotions(id);
}

class ApplyOrderPromotion {
  const ApplyOrderPromotion(this.repository);
  final OrderRepository repository;
  Future<Result<OrderDetail>> call(
    String id,
    ApplyOrderPromotionInput input,
  ) => repository.applyPromotion(id, input);
}

class RemoveOrderPromotion {
  const RemoveOrderPromotion(this.repository);
  final OrderRepository repository;
  Future<Result<OrderDetail>> call(String id, int expectedVersion) =>
      repository.removePromotion(id, expectedVersion);
}

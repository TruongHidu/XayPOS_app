import '../../../../core/network/binary_download.dart';
import '../../../../core/result/result.dart';
import '../entities/order_payment.dart';
import '../entities/payment_group.dart';

abstract interface class PaymentGroupRepository {
  Future<Result<PaymentGroupPreview>> preview(List<String> orderIds);
  Future<Result<PaymentGroupTransferQr?>> transferQr(List<String> orderIds);
  Future<Result<DownloadedFile>> transferQrImage(
    List<String> orderIds, {
    int size = 320,
  });
  Future<Result<PaymentGroupSubmission>> create(
    CreatePaymentGroupInput input,
    String idempotencyKey,
  );
  Future<Result<PaymentGroupPage>> list({int page = 0, int size = 20});
  Future<Result<PaymentGroupDetail>> detail(String groupId);
  Future<Result<CompletePaymentGroupResult>> completeOrders(String groupId);
  Future<Result<List<OrderPayment>>> orderPayments(String orderId);
}

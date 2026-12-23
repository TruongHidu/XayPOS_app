import '../../../../core/errors/failure.dart';
import '../../../../core/network/api_error_mapper.dart';
import '../../../../core/network/binary_download.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/order_payment.dart';
import '../../domain/entities/payment_group.dart';
import '../../domain/repositories/payment_group_repository.dart';
import '../data_sources/payment_group_remote_data_source.dart';

class PaymentGroupRepositoryImpl implements PaymentGroupRepository {
  const PaymentGroupRepositoryImpl(this.remote);

  final PaymentGroupRemoteDataSource remote;

  static const _transferNotConfigured = 'TRANSFER_ACCOUNT_NOT_CONFIGURED';

  Future<Result<T>> _wrap<T>(
    Future<T> Function() operation, {
    bool payment = false,
  }) async {
    try {
      return Success(await operation());
    } on FormatException {
      return Error(
        Failure(
          type: FailureType.internal,
          code: payment
              ? 'INVALID_PAYMENT_RESPONSE'
              : 'INVALID_PAYMENT_GROUP_RESPONSE',
          message: payment
              ? 'Kết quả thanh toán chưa xác minh được. Vui lòng kiểm tra lại trước khi thanh toán tiếp.'
              : 'Dữ liệu thanh toán gộp trả về không hợp lệ. Vui lòng tải lại.',
        ),
      );
    } on Object catch (error) {
      return Error(ApiErrorMapper.fromException(error));
    }
  }

  @override
  Future<Result<PaymentGroupPreview>> preview(List<String> orderIds) =>
      _wrap(() => remote.preview(orderIds));

  @override
  Future<Result<PaymentGroupTransferQr?>> transferQr(
    List<String> orderIds,
  ) async {
    try {
      return Success(await remote.transferQr(orderIds));
    } on Object catch (error) {
      final failure = ApiErrorMapper.fromException(error);
      return failure.code == _transferNotConfigured
          ? const Success(null)
          : Error(failure);
    }
  }

  @override
  Future<Result<DownloadedFile>> transferQrImage(
    List<String> orderIds, {
    int size = 320,
  }) => remote.transferQrImage(orderIds, size: size);

  @override
  Future<Result<PaymentGroupSubmission>> create(
    CreatePaymentGroupInput input,
    String idempotencyKey,
  ) => _wrap(() => remote.create(input, idempotencyKey), payment: true);

  @override
  Future<Result<PaymentGroupPage>> list({int page = 0, int size = 20}) =>
      _wrap(() => remote.list(page: page, size: size));

  @override
  Future<Result<PaymentGroupDetail>> detail(String groupId) =>
      _wrap(() => remote.detail(groupId));

  @override
  Future<Result<CompletePaymentGroupResult>> completeOrders(String groupId) =>
      _wrap(() => remote.completeOrders(groupId));

  @override
  Future<Result<List<OrderPayment>>> orderPayments(String orderId) =>
      _wrap(() => remote.orderPayments(orderId));
}

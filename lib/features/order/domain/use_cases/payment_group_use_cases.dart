import '../../../../core/result/result.dart';
import '../entities/payment_group.dart';
import '../repositories/payment_group_repository.dart';

class PreviewPaymentGroup {
  const PreviewPaymentGroup(this.repository);
  final PaymentGroupRepository repository;
  Future<Result<PaymentGroupPreview>> call(List<String> orderIds) =>
      repository.preview(orderIds);
}

class GetPaymentGroupTransferQr {
  const GetPaymentGroupTransferQr(this.repository);
  final PaymentGroupRepository repository;

  /// Loads both QR metadata and rendered PNG. Returns `Success(null)` when
  /// the restaurant has not configured a receiving transfer account.
  Future<Result<PaymentGroupTransferQrCode?>> call(
    List<String> orderIds, {
    int size = 320,
  }) async {
    final detailsResult = await repository.transferQr(orderIds);
    switch (detailsResult) {
      case Error(:final failure):
        return Error(failure);
      case Success(value: null):
        return const Success(null);
      case Success(value: final details?):
        final imageResult = await repository.transferQrImage(
          orderIds,
          size: size,
        );
        return switch (imageResult) {
          Success(:final value) => Success(
            PaymentGroupTransferQrCode(details: details, png: value.bytes),
          ),
          Error(:final failure) => Error(failure),
        };
    }
  }
}

class CreatePaymentGroup {
  const CreatePaymentGroup(this.repository);
  final PaymentGroupRepository repository;
  Future<Result<PaymentGroupSubmission>> call(
    CreatePaymentGroupInput input,
    String idempotencyKey,
  ) => repository.create(input, idempotencyKey);
}

class ListPaymentGroups {
  const ListPaymentGroups(this.repository);
  final PaymentGroupRepository repository;
  Future<Result<PaymentGroupPage>> call({int page = 0, int size = 20}) =>
      repository.list(page: page, size: size);
}

class GetPaymentGroupDetail {
  const GetPaymentGroupDetail(this.repository);
  final PaymentGroupRepository repository;
  Future<Result<PaymentGroupDetail>> call(String groupId) =>
      repository.detail(groupId);
}

class CompletePaymentGroupOrders {
  const CompletePaymentGroupOrders(this.repository);
  final PaymentGroupRepository repository;
  Future<Result<CompletePaymentGroupResult>> call(String groupId) =>
      repository.completeOrders(groupId);
}

import 'package:dio/dio.dart';

import '../../../../core/network/binary_download.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/order_payment.dart';
import '../../domain/entities/payment_group.dart';
import '../dto/order_payment_dto.dart';
import '../dto/payment_group_dto.dart';
import '../dto/payment_group_requests.dart';

class PaymentGroupRemoteDataSource {
  const PaymentGroupRemoteDataSource(this.dio);

  final Dio dio;
  static const path = '/api/v1/payment-groups';

  Options get _jsonOptions => Options(
    contentType: Headers.jsonContentType,
    headers: {'Accept': 'application/json'},
  );

  Future<PaymentGroupPreview> preview(List<String> orderIds) async {
    final response = await dio.post<Object?>(
      '$path/preview',
      data: PaymentGroupRequests.orderIds(orderIds),
      options: _jsonOptions,
    );
    if (response.statusCode != 200) {
      throw const FormatException('Invalid payment group preview status');
    }
    return PaymentGroupDto.preview(response.data);
  }

  Future<PaymentGroupTransferQr> transferQr(List<String> orderIds) async {
    final response = await dio.post<Object?>(
      '$path/transfer-qr',
      data: PaymentGroupRequests.orderIds(orderIds),
      options: _jsonOptions,
    );
    if (response.statusCode != 200) {
      throw const FormatException('Invalid payment group QR status');
    }
    return PaymentGroupDto.transferQr(response.data);
  }

  Future<Result<DownloadedFile>> transferQrImage(
    List<String> orderIds, {
    int size = 320,
  }) => postBinary(
    dio,
    '$path/transfer-qr/image',
    data: PaymentGroupRequests.orderIds(orderIds),
    query: {'format': 'png', 'size': size},
    fallbackName: 'vietqr-group.png',
  );

  Future<PaymentGroupSubmission> create(
    CreatePaymentGroupInput input,
    String idempotencyKey,
  ) async {
    final response = await dio.post<Object?>(
      path,
      data: PaymentGroupRequests.create(input),
      options: Options(
        contentType: Headers.jsonContentType,
        headers: {
          'Accept': 'application/json',
          'Idempotency-Key': idempotencyKey,
        },
      ),
    );
    if (response.statusCode != 200 && response.statusCode != 201) {
      throw const FormatException('Invalid payment group create status');
    }
    final header = response.headers.value('Idempotency-Replayed');
    if (header != null && header != 'true' && header != 'false') {
      throw const FormatException('Invalid replay header');
    }
    final detail = PaymentGroupDto.detail(response.data);
    return PaymentGroupSubmission(
      detail,
      replayed: header == null ? null : header == 'true',
    );
  }

  Future<PaymentGroupPage> list({int page = 0, int size = 20}) async {
    final response = await dio.get<Object?>(
      path,
      queryParameters: {'page': page, 'size': size},
      options: Options(headers: {'Accept': 'application/json'}),
    );
    if (response.statusCode != 200) {
      throw const FormatException('Invalid payment group list status');
    }
    return PaymentGroupDto.page(response.data);
  }

  Future<PaymentGroupDetail> detail(String groupId) async {
    final response = await dio.get<Object?>(
      '$path/${Uri.encodeComponent(groupId)}',
      options: Options(headers: {'Accept': 'application/json'}),
    );
    if (response.statusCode != 200) {
      throw const FormatException('Invalid payment group detail status');
    }
    return PaymentGroupDto.detail(response.data);
  }

  Future<CompletePaymentGroupResult> completeOrders(String groupId) async {
    final response = await dio.post<Object?>(
      '$path/${Uri.encodeComponent(groupId)}/complete-orders',
      options: Options(headers: {'Accept': 'application/json'}),
    );
    if (response.statusCode != 200) {
      throw const FormatException('Invalid complete payment group status');
    }
    return PaymentGroupDto.completeResult(response.data);
  }

  Future<List<OrderPayment>> orderPayments(String orderId) async {
    final response = await dio.get<Object?>(
      '/api/v1/orders/${Uri.encodeComponent(orderId)}/payments',
      options: Options(headers: {'Accept': 'application/json'}),
    );
    if (response.statusCode != 200) {
      throw const FormatException('Invalid order payments status');
    }
    final raw = response.data;
    final List<dynamic> list;
    if (raw is List) {
      list = raw;
    } else if (raw is Map<String, dynamic> && raw['content'] is List) {
      list = raw['content'] as List<dynamic>;
    } else {
      throw const FormatException('Invalid order payments list');
    }
    return <OrderPayment>[for (final item in list) OrderPaymentDto.parse(item)];
  }
}

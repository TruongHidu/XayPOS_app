import 'package:dio/dio.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/network/api_error_mapper.dart';
import '../../../../core/network/retry_after.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/qr_request.dart';
import '../../domain/entities/qr_request_messages.dart';
import '../../domain/repositories/qr_request_repository.dart';
import '../../domain/use_cases/qr_request_use_cases.dart';
import '../data_sources/qr_request_remote_data_source.dart';

class QrRequestRepositoryImpl implements QrRequestRepository {
  const QrRequestRepositoryImpl(this.remote);
  final QrRequestRemoteDataSource remote;
  Future<Result<T>> _result<T>(Future<T> Function() call) async {
    try {
      return Success(await call());
    } on FormatException {
      return const Error(
        Failure(
          type: FailureType.internal,
          code: 'INVALID_QR_RESPONSE',
          message:
              'Dữ liệu yêu cầu QR chưa xác minh được. Hãy tải lại để kiểm tra.',
        ),
      );
    } on Object catch (e) {
      if (e is DioException && e.response?.statusCode == 429) {
        final seconds = retryAfterDelay(e.response)?.inSeconds ?? 30;
        return Error(
          QrCooldownFailure(Duration(seconds: seconds < 1 ? 1 : seconds)),
        );
      }
      final failure = ApiErrorMapper.fromException(e);
      final message = qrRequestMessage(failure.code);
      return Error(
        message == null
            ? failure
            : Failure(
                type: failure.type,
                code: failure.code,
                message: message,
                fieldErrors: failure.fieldErrors,
                stockShortage: failure.stockShortage,
              ),
      );
    }
  }

  @override
  Future<Result<QrRequestPage>> pendingRequests(QrEntryType type, int page) =>
      _result(() => remote.pending(type, page));
  @override
  Future<Result<QrRequestReview>> review(String id) =>
      _result(() => remote.review(id));
  @override
  Future<Result<QrApproval>> approve(String id, ApproveQrRequestInput input) =>
      _result(() => remote.approve(id, input));
  @override
  Future<Result<QrRequest>> reject(String id, int version, String reason) =>
      _result(() => remote.reject(id, version, reason));
}

import '../../../../core/result/result.dart';
import '../entities/qr_request.dart';

abstract interface class QrRequestRepository {
  /// Pending, unexpired requests that came in through [type]'s QR.
  Future<Result<QrRequestPage>> pendingRequests(QrEntryType type, int page);
  Future<Result<QrRequestReview>> review(String id);
  Future<Result<QrApproval>> approve(String id, ApproveQrRequestInput input);
  Future<Result<QrRequest>> reject(String id, int version, String reason);
}

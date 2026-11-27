import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/qr_order/domain/entities/qr_request.dart';
import 'package:pos_saas_app/features/qr_order/domain/repositories/qr_request_repository.dart';
import 'package:pos_saas_app/features/qr_order/data/dto/qr_request_dto.dart';
import '../order/order_fakes.dart';
import '../order/order_table_workspace_test.dart' show tableId;

final qrHash = List.filled(64, 'a').join();
Map<String, dynamic> qrJson({
  String id = 'qr-1',
  String status = 'PENDING',
  int version = 3,
  String? session = sessionId,
  bool expired = false,
  String? table = tableId,
  DateTime? expiresAt,
  String? cancellationReason,
  bool twoLines = false,
  String? excludedReason,
}) => {
  'requestId': id,
  'entryType': table == null ? 'RESTAURANT' : 'TABLE',
  'serviceType': table == null ? 'TAKEAWAY' : 'DINE_IN',
  'sourceChannel': table == null ? 'QR_STATIC' : 'QR_TABLE',
  'status': status,
  'version': version,
  'expired': expired,
  'tableId': table,
  'observedSessionId': session,
  'currencyCode': 'VND',
  'estimatedAmount': twoLines ? 110000 : 100000,
  'approvedAmount': status == 'APPROVED'
      ? (twoLines && excludedReason == null ? 110000 : 100000)
      : null,
  'approvedOrderId': status == 'APPROVED' ? 'o1' : null,
  'approvedSessionId': status == 'APPROVED' ? session : null,
  'customerName': 'Khách QR',
  'customerPhone': null,
  'note': 'Gọi thêm',
  'rejectionReason': status == 'REJECTED' ? 'Hết món' : null,
  'cancellationReason': cancellationReason,
  'createdAt': '2026-10-18T01:00:00Z',
  'expiresAt': (expiresAt ?? DateTime.utc(2099)).toIso8601String(),
  'items': [
    {
      'id': 'ql1',
      'itemId': itemId,
      'itemName': 'Phở bò',
      'unit': 'tô',
      'quantity': 2,
      'unitPrice': 50000,
      'lineTotal': 100000,
      'note': 'Ít cay',
      'approvedOrderItemId': status == 'APPROVED' ? 'qr-line1' : null,
      'rejectedAt': null,
      'rejectionReason': null,
    },
    if (twoLines)
      {
        'id': 'ql2',
        'itemId': secondItemId,
        'itemName': 'Trà đá',
        'unit': 'ly',
        'quantity': 1,
        'unitPrice': 10000,
        'lineTotal': 10000,
        'note': null,
        // A partial approval leaves this line out with a reason.
        'approvedOrderItemId': status == 'APPROVED' && excludedReason == null
            ? 'qr-line2'
            : null,
        'rejectedAt': excludedReason == null ? null : '2026-10-18T01:05:00Z',
        'rejectionReason': excludedReason,
      },
  ],
};

const secondItemId = 'item-tra-da';
Map<String, dynamic> qrReviewJson({
  Map<String, dynamic>? request,
  bool allowed = true,
  String? reason,
  String? currentSession = sessionId,
  bool hasOrder = true,
  String hash = '',
  Map<String, String> unavailable = const {},
}) {
  final row = request ?? qrJson();
  // Current quote mirrors the request lines; [unavailable] maps a request
  // item id to why it can no longer be sold.
  final lines = [
    for (final item in (row['items'] as List).cast<Map<String, dynamic>>())
      {
        'requestItemId': item['id'],
        'itemId': item['itemId'],
        'itemName': item['itemName'],
        'unit': item['unit'],
        'quantity': item['quantity'],
        'note': item['note'],
        'available': !unavailable.containsKey(item['id']),
        'unavailableReason': unavailable[item['id']],
        'unitPrice': unavailable.containsKey(item['id'])
            ? null
            : item['unitPrice'],
        'lineTotal': unavailable.containsKey(item['id'])
            ? null
            : item['lineTotal'],
      },
  ];
  return {
    'request': row,
    'canApprove': allowed,
    'reasonCode': reason,
    'reviewContextHash': hash.isEmpty ? qrHash : hash,
    'currentQuote': {
      'currencyCode': 'VND',
      'amount': lines.fold<num>(
        0,
        (sum, line) => sum + ((line['lineTotal'] as num?) ?? 0),
      ),
      'lines': lines,
    },
    'reviewContext': {
      'currentSessionId': currentSession,
      'sessionVersion': 7,
      'guestCount': 2,
      'currentOrder': hasOrder
          ? {
              'id': 'o1',
              'version': 5,
              'status': 'CONFIRMED',
              'paymentStatus': 'UNPAID',
              'currencyCode': 'VND',
              'totalAmount': 100000,
              'paidAmount': 0,
            }
          : null,
    },
  };
}

/// A guest request from the takeaway menu QR: no table, no seating.
Map<String, dynamic> takeawayQrJson({
  String id = 'qr-1',
  String status = 'PENDING',
  int version = 3,
  bool twoLines = false,
  String? customer = 'Anh Nam',
  String? phone = '0909000111',
}) =>
    qrJson(
        id: id,
        status: status,
        version: version,
        table: null,
        session: null,
        twoLines: twoLines,
      )
      ..['customerName'] = customer
      ..['customerPhone'] = phone;

/// The review of a takeaway request: no table context.
Map<String, dynamic> takeawayReviewJson({
  Map<String, dynamic>? request,
  Map<String, String> unavailable = const {},
}) =>
    qrReviewJson(request: request ?? takeawayQrJson(), unavailable: unavailable)
      ..['reviewContext'] = null;

Map<String, dynamic> qrApprovalJson({
  String id = 'qr-1',
  int taken = 1,
  bool takeaway = false,
}) {
  final order = orderJson(version: 6, status: 'CONFIRMED', confirmed: true);
  final oldLine = (order['items'] as List).single as Map<String, dynamic>;
  // orderJson is a takeaway order; a table approval lands on a dine-in one.
  if (!takeaway) {
    order
      ..['serviceType'] = 'DINE_IN'
      ..['tableSessionId'] = sessionId;
  }
  order
    ..['subtotalAmount'] = 200000
    ..['totalAmount'] = 200000
    ..['items'] = [
      oldLine,
      for (var i = 1; i <= taken; i++) {...oldLine, 'id': 'qr-line$i'},
    ];
  return {
    'requestId': id,
    'status': 'APPROVED',
    'version': 4,
    'approvedOrderId': 'o1',
    'approvedSessionId': takeaway ? null : sessionId,
    // Only the lines taken become order items.
    'approvedOrderItemIds': [for (var i = 1; i <= taken; i++) 'qr-line$i'],
    'replay': false,
    'order': order,
  };
}

class FakeQrRequests implements QrRequestRepository {
  List<QrRequest> rows = [];
  QrRequestReview? reviewData;
  final pages = <int>[];
  final reviews = <String>[];
  final approvals = <(String, ApproveQrRequestInput)>[];
  final rejections = <(String, int, String)>[];
  Future<Result<QrRequestPage>> Function(int)? onList;
  Future<Result<QrRequestReview>> Function(String)? onReview;
  Future<Result<QrApproval>> Function()? onApprove;
  Future<Result<QrRequest>> Function()? onReject;

  /// Entry type of each list read, in order.
  final types = <QrEntryType>[];
  @override
  Future<Result<QrRequestPage>> pendingRequests(
    QrEntryType type,
    int page,
  ) async {
    pages.add(page);
    types.add(type);
    return onList != null
        ? onList!(page)
        : Success(
            QrRequestPage(
              List.unmodifiable(rows.where((r) => r.entryType == type)),
              page,
              1,
            ),
          );
  }

  @override
  Future<Result<QrRequestReview>> review(String id) async {
    reviews.add(id);
    return onReview != null
        ? onReview!(id)
        : Success(reviewData ?? QrRequestDto.review(qrReviewJson()));
  }

  @override
  Future<Result<QrApproval>> approve(
    String id,
    ApproveQrRequestInput input,
  ) async {
    approvals.add((id, input));
    if (onApprove != null) return onApprove!();
    rows = rows.where((r) => r.id != id).toList();
    final taken =
        (reviewData?.quote?.lines.length ?? 1) - input.excludedItems.length;
    return Success(
      QrRequestDto.approval(
        qrApprovalJson(
          id: id,
          taken: taken < 1 ? 1 : taken,
          takeaway: reviewData?.request.entryType == QrEntryType.restaurant,
        ),
      ),
    );
  }

  @override
  Future<Result<QrRequest>> reject(
    String id,
    int version,
    String reason,
  ) async {
    rejections.add((id, version, reason));
    if (onReject != null) return onReject!();
    rows = rows.where((r) => r.id != id).toList();
    return Success(
      QrRequestDto.request(
        qrJson(id: id, status: 'REJECTED', version: version + 1),
      ),
    );
  }
}

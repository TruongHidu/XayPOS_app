import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/core/auth/app_session.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/network/api_error_mapper.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/order/presentation/controllers/order_events.dart';
import 'package:pos_saas_app/features/tables/presentation/controllers/table_events.dart';
import 'package:pos_saas_app/features/qr_order/data/data_sources/qr_request_remote_data_source.dart';
import 'package:pos_saas_app/features/qr_order/data/dto/qr_request_dto.dart';
import 'package:pos_saas_app/features/qr_order/data/repositories/qr_request_repository_impl.dart';
import 'package:pos_saas_app/features/qr_order/domain/entities/qr_request.dart';
import 'package:pos_saas_app/features/qr_order/domain/use_cases/qr_request_use_cases.dart';
import 'package:pos_saas_app/features/qr_order/presentation/controllers/qr_inbox_controller.dart';
import 'package:pos_saas_app/features/qr_order/presentation/controllers/qr_review_controller.dart';
import '../order/order_fakes.dart';
import '../order/order_table_workspace_test.dart' show tableId;
import '../../helpers/auth_fakes.dart' show networkFailure;
import 'qr_fakes.dart';

const qrFeatures = {...orderFeatures, 'QR_MENU_VIEW', 'QR_TABLE_ORDER'};

class _Harness {
  _Harness({
    Set<String> permissions = orderPermissions,
    Set<String> features = qrFeatures,
  }) {
    session = orderSession(permissions: permissions, features: features);
    inbox = QrInboxController(
      session: () => session,
      events: events,
      getPending: GetPendingQrRequests(repo, QrEntryType.table),
    );
    review = QrReviewController(
      id: 'qr-1',
      session: () => session,
      events: events,
      tableEvents: tables,
      getReview: GetQrRequestReview(repo),
      approveRequest: ApproveQrRequest(repo),
      rejectRequest: RejectQrRequest(repo),
      onResolved: resolved.add,
      onApproved: applied.add,
    );
    addTearDown(
      () => {
        review.dispose(),
        inbox.dispose(),
        events.dispose(),
        tables.dispose(),
      },
    );
  }
  final repo = FakeQrRequests();
  final events = OrderEvents();
  final tables = TableEvents();
  final resolved = <QrRequest>[];
  final applied = <QrApproval>[];
  AppSession? session;
  late final QrInboxController inbox;
  late final QrReviewController review;
}

void main() {
  test(
    'insufficient available stock keeps QR pending and requires a fresh review',
    () async {
      final h = _Harness();
      await h.review.load();
      final old = h.review.review!;
      final options = RequestOptions(path: '/approve');
      final failure = ApiErrorMapper.fromException(
        DioException(
          requestOptions: options,
          response: Response(
            requestOptions: options,
            statusCode: 409,
            data: {
              'success': false,
              'code': 'INSUFFICIENT_AVAILABLE_STOCK',
              'message': 'Internal detail must not leak',
              'fieldErrors': <String, String>{},
            },
          ),
        ),
      );
      expect(failure.type, FailureType.conflict);
      expect(failure.message, isNot(contains('Internal detail')));
      h.repo.onApprove = () async => Error(failure);
      expect(await h.review.approve(old, confirmed: true), false);
      expect(h.review.needsReload, true);
      expect(h.review.uncertain, false);
      expect(h.applied, isEmpty);
      expect(h.resolved, isEmpty);
      expect(h.repo.rejections, isEmpty);
      expect(h.review.review!.request.status, QrRequestStatus.pending);
      expect(await h.review.approve(old, confirmed: true), false);
      expect(h.repo.approvals, hasLength(1));
      await h.review.load();
      expect(h.review.canApprove, true);
      expect(h.repo.approvals, hasLength(1));
    },
  );
  test(
    'TABLE queue contract and explicit null session use only authenticated private endpoints',
    () async {
      final requests = <RequestOptions>[];
      final dio = Dio()
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (r, h) {
              requests.add(r);
              h.resolve(
                Response(
                  requestOptions: r,
                  statusCode: 200,
                  data: r.method == 'GET'
                      ? r.path == '/api/v1/qr-order-requests'
                            ? {
                                'content': [qrJson()],
                                'page': 2,
                                'size': 100,
                                'totalPages': 3,
                              }
                            : qrReviewJson()
                      : r.path.endsWith('/approve')
                      ? qrApprovalJson()
                      : qrJson(status: 'REJECTED', version: 4),
                ),
              );
            },
          ),
        );
      addTearDown(() => dio.close(force: true));
      final repo = QrRequestRepositoryImpl(QrRequestRemoteDataSource(dio));
      expect(
        await repo.pendingRequests(QrEntryType.table, 2),
        isA<Success<QrRequestPage>>(),
      );
      expect(requests.single.path, '/api/v1/qr-order-requests');
      expect(requests.single.queryParameters, {
        'entryType': 'TABLE',
        'status': 'PENDING',
        'includeExpired': false,
        'page': 2,
        'size': 100,
      });
      expect(await repo.review('qr-1'), isA<Success<QrRequestReview>>());
      expect(requests.last.path, '/api/v1/qr-order-requests/qr-1');
      expect(
        await repo.approve('qr-1', ApproveQrRequestInput(3, qrHash, null)),
        isA<Success<QrApproval>>(),
      );
      expect(requests.last.data, {
        'expectedRequestVersion': 3,
        'expectedReviewContextHash': qrHash,
        'targetSessionId': null,
      });
      expect(requests.last.headers['Cache-Control'], 'no-store');
      expect(
        await repo.reject('qr-1', 3, ' Hết món '),
        isA<Success<QrRequest>>(),
      );
      expect(requests.last.data, {
        'expectedRequestVersion': 3,
        'reason': 'Hết món',
      });
    },
  );
  test(
    'malformed approval context and wrong linked items never become success',
    () async {
      expect(
        () => QrRequestDto.review(qrReviewJson(hash: 'bad')),
        throwsFormatException,
      );
      expect(
        () => QrRequestDto.approval(
          qrApprovalJson()..['approvedOrderItemIds'] = ['foreign'],
        ),
        throwsFormatException,
      );
      final terminal = QrRequestDto.review(
        qrReviewJson(
            request: qrJson(status: 'APPROVED', expired: true),
            allowed: false,
          )
          ..['currentQuote'] = null
          ..['reviewContextHash'] = null
          ..['reviewContext'] = null,
      );
      expect(terminal.request.status, QrRequestStatus.approved);
      expect(
        () => QrRequestDto.request(
          qrJson(status: 'APPROVED')..['approvedOrderId'] = null,
        ),
        throwsFormatException,
      );
      expect(
        () => QrRequestDto.review(
          qrReviewJson(request: qrJson(session: 'old-session')),
        ),
        throwsFormatException,
      );
      final renamed = qrReviewJson();
      (((renamed['currentQuote'] as Map)['lines'] as List).first
              as Map)['itemName'] =
          'Phở bò đặc biệt';
      expect(QrRequestDto.review(renamed).quoteChanged, true);
      expect(QrRequestDto.review(qrReviewJson()).quoteChanged, false);
    },
  );
  test(
    'HTTP429 returns retry delay rather than authorizing a blind retry',
    () async {
      final dio = Dio()
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (r, h) => h.reject(
              DioException(
                requestOptions: r,
                type: DioExceptionType.badResponse,
                response: Response(
                  requestOptions: r,
                  statusCode: 429,
                  headers: Headers.fromMap({
                    'retry-after': ['45'],
                  }),
                ),
              ),
            ),
          ),
        );
      addTearDown(() => dio.close(force: true));
      final result = await QrRequestRepositoryImpl(
        QrRequestRemoteDataSource(dio),
      ).pendingRequests(QrEntryType.table, 0);
      final failure = (result as Error).failure;
      expect(failure, isA<QrCooldownFailure>());
      expect(
        (failure as QrCooldownFailure).retryAfter,
        const Duration(seconds: 45),
      );
    },
  );
  test(
    'pagination completes atomically, deduplicates by version and aborts on stale scope',
    () async {
      final h = _Harness();
      h.repo.onList = (p) async => Success(
        QrRequestPage(
          [
            QrRequestDto.request(qrJson(version: p + 3)),
            if (p == 1) QrRequestDto.request(qrJson(id: 'qr-2')),
          ],
          p,
          2,
        ),
      );
      await h.inbox.refresh();
      expect(h.repo.pages, [0, 1]);
      expect(h.inbox.pending, hasLength(2));
      expect(h.inbox.pending.first.version, 4);
      h.repo.onList = (p) async => p == 0
          ? Success(
              QrRequestPage([QrRequestDto.request(qrJson(id: 'new'))], p, 2),
            )
          : const Error(networkFailure);
      await h.inbox.refresh();
      expect(h.inbox.pending.map((r) => r.id), ['qr-1', 'qr-2']);
      expect(h.inbox.failure, networkFailure);
      h.repo.pages.clear();
      h.repo.onList = (p) async {
        h.session = null;
        return Success(QrRequestPage([], p, 2));
      };
      await h.inbox.refresh();
      expect(h.repo.pages, [0]);
      expect(h.inbox.pending, isEmpty);
    },
  );
  test(
    'badge counts requests, ignores expiry and wrong seating; new request detected once',
    () async {
      final h = _Harness();
      h.repo.rows = [QrRequestDto.request(qrJson())];
      await h.inbox.refresh();
      expect(h.inbox.arrivals, 0);
      h.repo.rows = [
        ...h.repo.rows,
        QrRequestDto.request(qrJson(id: 'new')),
        QrRequestDto.request(qrJson(id: 'old-seat', session: 'other')),
        QrRequestDto.request(qrJson(id: 'expired', expired: true)),
        QrRequestDto.request(
          qrJson(id: 'deadline', expiresAt: DateTime.utc(2000))
            ..['createdAt'] = '1999-12-31T00:00:00Z',
        ),
        QrRequestDto.request(
          qrJson(id: 'approved', status: 'APPROVED', expired: true),
        ),
      ];
      await h.inbox.refresh();
      expect(h.inbox.forTable(tableId, sessionId), hasLength(2));
      expect(h.inbox.arrivals, 2);
      await h.inbox.refresh();
      expect(h.inbox.arrivals, 0);
    },
  );
  testWidgets(
    'polling pauses on covered route/background and resumes without overlapping reads',
    (tester) async {
      final h = _Harness();
      final owner = Object();
      h.inbox.setVisible(owner, true);
      await tester.pump();
      expect(h.repo.pages, hasLength(1));
      await tester.pump(const Duration(seconds: 12));
      expect(h.repo.pages, hasLength(2));
      h.inbox.setVisible(owner, false);
      await tester.pump(const Duration(minutes: 1));
      expect(h.repo.pages, hasLength(2));
      h.inbox.setVisible(owner, true);
      await tester.pump();
      expect(h.repo.pages, hasLength(3));
      h.inbox.setForeground(false);
      await tester.pump(const Duration(minutes: 1));
      expect(h.repo.pages, hasLength(3));
      h.inbox.setForeground(true);
      await tester.pump();
      expect(h.repo.pages, hasLength(4));
      h.inbox.setVisible(owner, false);
    },
  );
  test(
    'read and reject backlog survive QR feature removal; approval requires actual grants',
    () async {
      final h = _Harness(features: orderFeatures);
      await h.review.load();
      expect(h.review.review, isNotNull);
      expect(h.review.canApprove, false);
      expect(h.review.canReject, true);
      expect(await h.review.approve(h.review.review!, confirmed: true), false);
      expect(h.repo.approvals, isEmpty);
      expect(await h.review.reject(h.review.review!, ' Hết món '), true);
      expect(h.repo.rejections.single.$3, 'Hết món');
    },
  );
  test(
    'approval uses reviewed QR version/hash and explicit chosen current session after confirmation',
    () async {
      final h = _Harness();
      await h.review.load();
      final baseline = h.review.review!;
      expect(await h.review.approve(baseline, confirmed: false), false);
      expect(h.repo.approvals, isEmpty);
      expect(await h.review.approve(baseline, confirmed: true), true);
      final input = h.repo.approvals.single.$2;
      expect(input.requestVersion, 3);
      expect(input.reviewHash, qrHash);
      expect(input.targetSessionId, sessionId);
      expect(h.applied.single.order.summary.sourceChannel, 'WAITER');
      expect(h.events.changedId, 'o1');
      expect(h.tables.change?.kind, TableChangeKind.refresh);
      expect(h.events.pending('o1'), false);
    },
  );
  test(
    'opening seating additionally requires TABLE_OPEN, existing seating does not',
    () async {
      final h = _Harness(
        permissions: orderPermissions.difference({'TABLE_OPEN'}),
      );
      await h.review.load();
      expect(h.review.canApprove, true);
      h.repo.reviewData = QrRequestDto.review(
        qrReviewJson(
          currentSession: null,
          hasOrder: false,
          request: qrJson(session: null),
        ),
      );
      await h.review.load();
      expect(h.review.canApprove, false);
      expect(await h.review.approve(h.review.review!, confirmed: true), false);
      expect(h.repo.approvals, isEmpty);
    },
  );
  test(
    'double tap, other order mutation and transfer conflict prevent a second approval',
    () async {
      final h = _Harness();
      await h.review.load();
      h.events.lock('o1');
      expect(h.review.canApprove, false);
      h.events.unlock('o1');
      h.tables.lockTransfer(sessionId);
      expect(h.review.canApprove, false);
      h.tables.unlockTransfer(sessionId);
      final response = Completer<Result<QrApproval>>();
      h.repo.onApprove = () => response.future;
      final first = h.review.approve(h.review.review!, confirmed: true);
      expect(h.events.pending('o1'), true);
      expect(h.tables.externalSessionBlocked(sessionId), true);
      expect(await h.review.approve(h.review.review!, confirmed: true), false);
      expect(h.repo.approvals, hasLength(1));
      response.complete(Success(QrRequestDto.approval(qrApprovalJson())));
      expect(await first, true);
      expect(h.tables.externalSessionBlocked(sessionId), false);
    },
  );
  test(
    'context conflict requires fresh review and never auto approves with a replacement hash',
    () async {
      final h = _Harness();
      await h.review.load();
      final old = h.review.review!;
      h.repo.onApprove = () async => const Error(
        Failure(
          type: FailureType.conflict,
          code: 'QR_REVIEW_CONTEXT_CHANGED',
          message: 'Changed',
        ),
      );
      expect(await h.review.approve(old, confirmed: true), false);
      expect(h.review.needsReload, true);
      expect(h.review.canApprove, false);
      h.repo.reviewData = QrRequestDto.review(
        qrReviewJson(hash: List.filled(64, 'b').join()),
      );
      await h.review.load();
      expect(h.repo.approvals, hasLength(1));
      expect(await h.review.approve(old, confirmed: true), false);
      expect(h.repo.approvals, hasLength(1));
    },
  );
  test(
    'timeout holds order/transfer verification until GET resolves exact QR request',
    () async {
      final h = _Harness();
      await h.review.load();
      h.repo.onApprove = () async => const Error(networkFailure);
      expect(await h.review.approve(h.review.review!, confirmed: true), false);
      expect(h.review.uncertain, true);
      expect(h.events.unresolved('o1'), true);
      expect(h.tables.externalSessionBlocked(sessionId), true);
      h.repo.reviewData = QrRequestDto.review(
        qrReviewJson(
          request: qrJson(status: 'APPROVED', version: 4),
          allowed: false,
        ),
      );
      await h.review.load();
      expect(h.review.uncertain, false);
      expect(h.repo.approvals, hasLength(1));
      expect(h.events.unresolved('o1'), false);
      expect(h.tables.externalSessionBlocked(sessionId), false);
      expect(h.resolved.single.approvedOrderId, 'o1');
    },
  );
  test(
    'rejection validates trimmed reason and uses QR request version rather than root version',
    () async {
      final h = _Harness();
      await h.review.load();
      final baseline = h.review.review!;
      expect(await h.review.reject(baseline, '  '), false);
      expect(h.repo.rejections, isEmpty);
      expect(
        await h.review.reject(baseline, List.filled(1001, 'a').join()),
        false,
      );
      expect(await h.review.reject(baseline, ' Hết món '), true);
      expect(h.repo.rejections.single, ('qr-1', 3, 'Hết món'));
    },
  );
  test(
    'late approval after identity/tenant/authority change cannot apply to new scope',
    () async {
      final h = _Harness();
      await h.review.load();
      final response = Completer<Result<QrApproval>>();
      h.repo.onApprove = () => response.future;
      final pending = h.review.approve(h.review.review!, confirmed: true);
      h.session = null;
      response.complete(Success(QrRequestDto.approval(qrApprovalJson())));
      expect(await pending, false);
      expect(h.applied, isEmpty);
      expect(h.events.changedId, isNull);
    },
  );
  group('partial approval', () {
    QrRequestReview twoLineReview({
      Map<String, String> unavailable = const {},
    }) => QrRequestDto.review(
      qrReviewJson(request: qrJson(twoLines: true), unavailable: unavailable),
    );

    test('a dish no longer for sale has no price and lines match by id', () {
      final review = twoLineReview(unavailable: {'ql2': 'ITEM_OUT_OF_STOCK'});
      final gone = review.quote!.lines.last;
      expect(gone.available, false);
      expect(gone.unitPrice, isNull);
      expect(gone.total, isNull);
      expect(gone.unavailableReason, 'ITEM_OUT_OF_STOCK');
      expect(review.quote!.amount.minorUnits, 10000000);
      expect(review.canApprove, true);
      expect(review.quoteChanged, false);

      // Quote lines are matched by request item, never by position.
      final swapped = qrReviewJson(request: qrJson(twoLines: true));
      final quote = swapped['currentQuote'] as Map<String, dynamic>;
      quote['lines'] = (quote['lines'] as List).reversed.toList();
      expect(QrRequestDto.review(swapped).quoteChanged, false);

      // An approvable review needs at least one dish still for sale.
      const allGone = {'ql1': 'ITEM_OUT_OF_STOCK', 'ql2': 'ITEM_NOT_SELLABLE'};
      expect(() => twoLineReview(unavailable: allGone), throwsFormatException);
      final rejectOnly = QrRequestDto.review(
        qrReviewJson(
          request: qrJson(twoLines: true),
          unavailable: allGone,
          allowed: false,
          reason: 'ITEM_OUT_OF_STOCK',
        ),
      );
      expect(rejectOnly.canApprove, false);

      // A priced line marked unavailable is malformed.
      final priced = qrReviewJson(
        request: qrJson(twoLines: true),
        unavailable: {'ql2': 'ITEM_OUT_OF_STOCK'},
      );
      ((priced['currentQuote'] as Map)['lines'] as List).last['unitPrice'] =
          10000;
      expect(() => QrRequestDto.review(priced), throwsFormatException);
    });

    test('a partly approved request keeps the dishes left out', () {
      final row = QrRequestDto.request(
        qrJson(status: 'APPROVED', twoLines: true, excludedReason: 'Hết đá'),
      );
      expect(row.items.first.approvedOrderItemId, 'qr-line1');
      expect(row.items.last.excluded, true);
      expect(row.items.last.rejectionReason, 'Hết đá');
      expect(row.items.last.rejectedAt, isNotNull);
      // Only an approval leaves dishes out.
      expect(
        () => QrRequestDto.request(
          qrJson(twoLines: true, excludedReason: 'Hết đá'),
        ),
        throwsFormatException,
      );
    });

    test('approve sends excludedItems only when dishes are left out', () async {
      final requests = <RequestOptions>[];
      final dio = Dio()
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (r, h) {
              requests.add(r);
              h.resolve(
                Response(
                  requestOptions: r,
                  statusCode: 200,
                  data: qrApprovalJson(),
                ),
              );
            },
          ),
        );
      addTearDown(() => dio.close(force: true));
      final repo = QrRequestRepositoryImpl(QrRequestRemoteDataSource(dio));
      await repo.approve(
        'qr-1',
        ApproveQrRequestInput(
          3,
          qrHash,
          sessionId,
          excludedItems: const [QrExcludedItem('ql2', 'Hết đá')],
        ),
      );
      expect(requests.last.data, {
        'expectedRequestVersion': 3,
        'expectedReviewContextHash': qrHash,
        'targetSessionId': sessionId,
        'excludedItems': [
          {'requestItemId': 'ql2', 'reason': 'Hết đá'},
        ],
      });
      await repo.approve('qr-1', ApproveQrRequestInput(3, qrHash, sessionId));
      expect((requests.last.data as Map).containsKey('excludedItems'), false);
    });

    test(
      'the controller sends what staff left out and accepts fewer items',
      () async {
        final h = _Harness();
        h.repo.reviewData = twoLineReview();
        await h.review.load();
        expect(h.review.selection!.acceptedCount, 2);

        // Nothing taken or a blank reason never reaches the server.
        h.review.setLineAccepted('ql1', false);
        h.review.setLineAccepted('ql2', false);
        expect(h.review.selectionReady, false);
        expect(
          await h.review.approve(h.review.review!, confirmed: true),
          false,
        );
        h.review.setLineAccepted('ql1', true);
        h.review.setLineReason('ql2', '  ');
        expect(
          await h.review.approve(h.review.review!, confirmed: true),
          false,
        );
        expect(h.repo.approvals, isEmpty);

        h.review.setLineReason('ql2', ' Hết đá ');
        expect(await h.review.approve(h.review.review!, confirmed: true), true);
        final input = h.repo.approvals.single.$2;
        expect(input.excludedItems.single.requestItemId, 'ql2');
        expect(input.excludedItems.single.reason, 'Hết đá');
        expect(h.applied.single.itemIds, ['qr-line1']);
      },
    );

    test('a dish running out after review reloads and leaves it out', () async {
      final h = _Harness();
      h.repo.reviewData = twoLineReview();
      await h.review.load();
      final baseline = h.review.review!;
      h.repo.onApprove = () async => const Error(
        Failure(
          type: FailureType.conflict,
          code: 'QR_LINE_UNAVAILABLE',
          message: 'Có món vừa hết.',
        ),
      );
      h.repo.reviewData = twoLineReview(
        unavailable: {'ql2': 'ITEM_OUT_OF_STOCK'},
      );
      expect(await h.review.approve(baseline, confirmed: true), false);
      await pumpEventQueue();
      expect(h.repo.reviews, hasLength(2));
      expect(h.review.selection!.isAccepted('ql2'), false);
      expect(h.review.selection!.isLocked('ql2'), true);
      expect(h.review.canApprove, true);
      expect(h.review.selectionReady, true);
    });

    test(
      'a stock refusal leaves out the dishes it named and reviews again',
      () async {
        final h = _Harness();
        h.repo.reviewData = twoLineReview();
        await h.review.load();
        final baseline = h.review.review!;
        final options = RequestOptions(path: '/approve');
        final failure = ApiErrorMapper.fromException(
          DioException(
            requestOptions: options,
            response: Response(
              requestOptions: options,
              statusCode: 409,
              data: {
                'success': false,
                'code': 'INSUFFICIENT_AVAILABLE_STOCK',
                'message': 'Insufficient',
                'fieldErrors': <String, String>{},
                'details': {
                  'lines': [
                    {
                      'orderItemId': 'x',
                      'menuItemId': secondItemId,
                      'itemName': 'Trà đá',
                      'requestedQuantity': 1,
                      'maxAvailableQuantity': 0,
                      'unit': 'ly',
                      'sharesIngredientWithOtherLines': false,
                    },
                  ],
                },
              },
            ),
          ),
        );
        expect(failure.stockShortage, isNotNull);
        h.repo.onApprove = () async => Error(failure);
        expect(await h.review.approve(baseline, confirmed: true), false);
        await pumpEventQueue();
        expect(h.repo.reviews, hasLength(2));
        expect(h.review.selection!.isAccepted('ql2'), false);
        expect(h.review.selection!.isAccepted('ql1'), true);
        expect(h.review.selection!.isLocked('ql2'), false);
      },
    );

    test('nothing for sale suggests a reject reason', () async {
      final h = _Harness();
      h.repo.reviewData = QrRequestDto.review(
        qrReviewJson(
          request: qrJson(twoLines: true),
          unavailable: {'ql1': 'ITEM_OUT_OF_STOCK', 'ql2': 'ITEM_OUT_OF_STOCK'},
          allowed: false,
          reason: 'ITEM_OUT_OF_STOCK',
        ),
      );
      await h.review.load();
      expect(h.review.canApprove, false);
      expect(h.review.selection!.noneAccepted, true);
      expect(h.review.suggestedRejectReason, 'Món đã hết');
      expect(h.review.canReject, true);
    });
  });
  group('takeaway QR', () {
    const takeawayFeatures = {...qrFeatures, 'QR_STATIC_ORDER'};

    test('the takeaway inbox asks for RESTAURANT requests only', () async {
      final requests = <RequestOptions>[];
      final dio = Dio()
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (r, h) {
              requests.add(r);
              h.resolve(
                Response(
                  requestOptions: r,
                  statusCode: 200,
                  data: {
                    'content': [takeawayQrJson()],
                    'page': 0,
                    'size': 100,
                    'totalPages': 1,
                  },
                ),
              );
            },
          ),
        );
      addTearDown(() => dio.close(force: true));
      final repo = QrRequestRepositoryImpl(QrRequestRemoteDataSource(dio));
      final page = await repo.pendingRequests(QrEntryType.restaurant, 0);
      expect(
        (page as Success<QrRequestPage>).value.rows.single.entryType,
        QrEntryType.restaurant,
      );
      expect(requests.single.queryParameters['entryType'], 'RESTAURANT');

      // A row of the other type never lands in the wrong inbox.
      final fake = FakeQrRequests()
        ..onList = (page) async => Success(
          QrRequestPage(
            [
              QrRequestDto.request(qrJson(id: 'qr-table')),
              QrRequestDto.request(takeawayQrJson(id: 'qr-takeaway')),
            ],
            page,
            1,
          ),
        );
      final rows = await GetPendingQrRequests(fake, QrEntryType.restaurant)(
        isCurrent: () => true,
      );
      expect((rows as Success<List<QrRequest>>).value.map((r) => r.id), [
        'qr-takeaway',
      ]);
      expect(fake.types, [QrEntryType.restaurant]);
    });

    test('approving takeaway sends no seating and makes a new order', () async {
      final h = _Harness(features: takeawayFeatures);
      h.repo.reviewData = QrRequestDto.review(takeawayReviewJson());
      await h.review.load();
      expect(h.review.canApprove, true);
      expect(await h.review.approve(h.review.review!, confirmed: true), true);
      final input = h.repo.approvals.single.$2;
      expect(input.targetSessionId, isNull);
      expect(input.excludedItems, isEmpty);
      expect(h.applied.single.sessionId, isNull);
      expect(h.review.approval?.order.id, 'o1');
    });

    test('takeaway approval needs QR_STATIC_ORDER, not table grants', () async {
      final h = _Harness();
      h.repo.reviewData = QrRequestDto.review(takeawayReviewJson());
      await h.review.load();
      expect(h.review.canApprove, false);
      expect(h.review.canReject, true);
    });

    test('a takeaway request can be approved in part', () async {
      final h = _Harness(features: takeawayFeatures);
      h.repo.reviewData = QrRequestDto.review(
        takeawayReviewJson(
          request: takeawayQrJson(twoLines: true),
          unavailable: {'ql2': 'ITEM_OUT_OF_STOCK'},
        ),
      );
      await h.review.load();
      expect(h.review.selection!.acceptedCount, 1);
      expect(await h.review.approve(h.review.review!, confirmed: true), true);
      expect(
        h.repo.approvals.single.$2.excludedItems.single.requestItemId,
        'ql2',
      );
      expect(h.applied.single.itemIds, ['qr-line1']);
    });
  });
}

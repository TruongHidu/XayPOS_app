import '../../../../core/auth/access_policy.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../../../tables/domain/entities/table_entities.dart';
import '../../../tables/domain/entities/table_query.dart';
import '../../../tables/domain/use_cases/restaurant_table_use_cases.dart';
import '../../domain/entities/order_entities.dart';
import '../../domain/entities/order_inputs.dart';
import '../../domain/entities/order_payment.dart';
import '../../domain/entities/payment_group.dart';
import '../../domain/policies/order_table_policy.dart';
import '../../domain/use_cases/order_use_cases.dart';
import '../../domain/use_cases/payment_group_use_cases.dart';
import 'order_controller.dart';

/// Multi-step cashier controller for Payment Group checkout:
/// 1) Select 2..20 unpaid payable orders (same currency),
/// 2) Preview consolidated bill + optional VietQR + atomic confirm with Idempotency-Key,
/// 3) View receipt `PG-...` + optional atomic complete-orders & close tables.
class PaymentGroupCheckoutController extends OrderController {
  PaymentGroupCheckoutController({
    required super.session,
    required super.events,
    super.onAccessDenied,
    required this.getOrders,
    this.listTables,
    required this.previewGroup,
    required this.getTransferQr,
    required this.createGroup,
    required this.completeGroupOrders,
    required this.keys,
    this.onTablesChanged,
    this.onCashbookChanged,
  });

  final GetOrders getOrders;
  final ListRestaurantTable? listTables;
  final PreviewPaymentGroup previewGroup;
  final GetPaymentGroupTransferQr getTransferQr;
  final CreatePaymentGroup createGroup;
  final CompletePaymentGroupOrders completeGroupOrders;
  final OrderKeyGenerator keys;
  final void Function(Set<String> sessionIds)? onTablesChanged;
  final void Function()? onCashbookChanged;

  // Step 1: candidate selection
  List<OrderSummary> candidates = const [];
  Map<String, String> sessionTableLabels = const {};
  final Set<String> _selectedIds = {};
  bool candidatesLoading = false;
  Failure? candidatesFailure;

  // Step 2: preview & checkout
  PaymentGroupPreview? preview;
  bool previewLoading = false;
  Failure? previewFailure;

  OrderPaymentMethod method = OrderPaymentMethod.cash;
  String referenceNo = '';
  String note = '';

  PaymentGroupTransferQrCode? transferQr;
  bool qrLoading = false;
  bool qrNotConfigured = false;
  Failure? qrFailure;

  String? _idempotencyKey;
  CreatePaymentGroupInput? _pendingInput;
  bool paying = false;
  bool paymentUncertain = false;
  bool keyRejected = false;
  bool needsPreviewRefresh = false;
  Failure? payFailure;

  // Step 3: paid receipt & complete orders
  PaymentGroupDetail? paidDetail;
  bool? paidReplayed;
  bool completing = false;
  Failure? completeFailure;
  CompletePaymentGroupResult? completedResult;

  int _generation = 0;

  Set<String> get selectedIds => Set<String>.unmodifiable(_selectedIds);
  String? get idempotencyKey => _idempotencyKey;

  bool get authorityPreview =>
      current && AccessPolicy.canPreviewPaymentGroup(session());
  bool get authorityCreate =>
      current && AccessPolicy.canCreatePaymentGroup(session());
  bool get authorityComplete =>
      current && AccessPolicy.canCompletePaymentGroupOrders(session());

  bool get busy =>
      candidatesLoading || previewLoading || qrLoading || paying || completing;

  /// Protects PopScope while a payment write is in flight or uncertain.
  bool get lockExit => paying || paymentUncertain || completing;

  String? get selectedCurrency {
    for (final o in candidates) {
      if (_selectedIds.contains(o.id)) return o.currencyCode;
    }
    return null;
  }

  bool isOrderPayable(OrderSummary order) =>
      order.paymentStatus == OrderPaymentStatus.unpaid &&
      order.status != OrderStatus.open &&
      OrderTablePolicy.servingStatuses.contains(order.status);

  bool canToggleOrder(OrderSummary order) {
    if (paymentUncertain || paying || paidDetail != null) return false;
    if (_selectedIds.contains(order.id)) return true;
    if (_selectedIds.length >= 20) return false;
    final curr = selectedCurrency;
    if (curr != null && order.currencyCode != curr) return false;
    return true;
  }

  bool get canRequestPreview =>
      authorityPreview &&
      !busy &&
      !paymentUncertain &&
      paidDetail == null &&
      _selectedIds.length >= 2 &&
      _selectedIds.length <= 20;

  bool get canSubmitPay =>
      authorityCreate &&
      !busy &&
      !paymentUncertain &&
      !needsPreviewRefresh &&
      paidDetail == null &&
      preview != null;

  bool get canRetryPay =>
      authorityCreate &&
      !busy &&
      paymentUncertain &&
      !keyRejected &&
      paidDetail == null &&
      _pendingInput != null &&
      _idempotencyKey != null;

  bool get canCompleteOrders =>
      authorityComplete &&
      !busy &&
      paidDetail != null &&
      completedResult == null &&
      paidDetail!.hasUncompletedOrders;

  Future<void> loadCandidates({List<String>? preselectedOrderIds}) async {
    if (!current || !can('ORDER_VIEW')) return;
    final gen = ++_generation;
    candidatesLoading = true;
    candidatesFailure = null;
    changed();

    final ordersFuture = getOrders(
      const OrderQuery(size: 100, sortBy: 'createdAt', direction: 'desc'),
    );
    Future<Result<TablePage<RestaurantTable>>>? tablesFuture;
    if (listTables != null && AccessPolicy.canTables(session(), 'TABLE_VIEW')) {
      tablesFuture = listTables!(const TableQuery(occupied: true, size: 100));
    }

    final ordersRes = await ordersFuture;
    final tablesRes = tablesFuture != null ? await tablesFuture : null;
    if (!current || gen != _generation) return;

    if (tablesRes case Success(value: final page)) {
      final labels = <String, String>{};
      for (final t in page.content) {
        final s = t.currentSession;
        if (s != null) {
          labels[s.id] = (s.isMerged && s.displayTableLabel != null)
              ? s.displayTableLabel!
              : t.name;
        }
      }
      sessionTableLabels = labels;
    }

    switch (ordersRes) {
      case Success(value: final page):
        candidates = [
          for (final o in page.content)
            if (isOrderPayable(o)) o,
        ];
        final validIds = {for (final o in candidates) o.id};
        _selectedIds.removeWhere((id) => !validIds.contains(id));
        if (preselectedOrderIds != null) {
          for (final id in preselectedOrderIds) {
            final match = candidates.where((o) => o.id == id).firstOrNull;
            if (match != null && canToggleOrder(match)) {
              _selectedIds.add(id);
            }
          }
        }
      case Error(failure: final f):
        await report(f);
        if (!current || gen != _generation) return;
        candidatesFailure = f;
    }
    candidatesLoading = false;
    changed();
  }

  void toggleOrder(OrderSummary order) {
    if (!canToggleOrder(order)) return;
    if (!_selectedIds.remove(order.id)) {
      _selectedIds.add(order.id);
    }
    _resetPreviewAndIntent();
    changed();
  }

  void backToSelection() {
    if (paymentUncertain || paying || paidDetail != null) return;
    _resetPreviewAndIntent();
    changed();
  }

  void _resetPreviewAndIntent() {
    preview = null;
    previewFailure = null;
    transferQr = null;
    qrFailure = null;
    qrNotConfigured = false;
    payFailure = null;
    needsPreviewRefresh = false;
    keyRejected = false;
    _idempotencyKey = null;
    _pendingInput = null;
  }

  void _invalidateIntentOnEdit() {
    if (paymentUncertain) return;
    _idempotencyKey = null;
    _pendingInput = null;
    keyRejected = false;
    payFailure = null;
  }

  void setPaymentMethod(OrderPaymentMethod next) {
    if (paymentUncertain || paying || paidDetail != null) return;
    if (method == next) return;
    method = next;
    _invalidateIntentOnEdit();
    changed();
    if (method == OrderPaymentMethod.transfer &&
        preview != null &&
        transferQr == null &&
        !qrLoading &&
        !qrNotConfigured) {
      loadTransferQr();
    }
  }

  void setReferenceNo(String value) {
    if (paymentUncertain || paying || paidDetail != null) return;
    referenceNo = value;
    _invalidateIntentOnEdit();
    changed();
  }

  void setNote(String value) {
    if (paymentUncertain || paying || paidDetail != null) return;
    note = value;
    _invalidateIntentOnEdit();
    changed();
  }

  Future<Result<PaymentGroupPreview>> loadPreview() async {
    if (!authorityPreview) return Error(OrderController.denied);
    if (_selectedIds.length < 2 || _selectedIds.length > 20) {
      final err = OrderController.invalid({
        'orders': 'Chọn từ 2 đến 20 đơn hàng để thanh toán gộp.',
      });
      previewFailure = err;
      changed();
      return Error(err);
    }
    final gen = ++_generation;
    previewLoading = true;
    previewFailure = null;
    payFailure = null;
    needsPreviewRefresh = false;
    keyRejected = false;
    _idempotencyKey = null;
    _pendingInput = null;
    transferQr = null;
    qrFailure = null;
    qrNotConfigured = false;
    changed();

    final ids = _selectedIds.toList(growable: false);
    final result = await previewGroup(ids);
    if (!current || gen != _generation) return Error(OrderController.denied);
    switch (result) {
      case Success(value: final value):
        preview = value;
      case Error(failure: final f):
        await report(f);
        if (!current || gen != _generation) {
          return Error(OrderController.denied);
        }
        previewFailure = f;
    }
    previewLoading = false;
    changed();

    if (result is Success<PaymentGroupPreview> &&
        method == OrderPaymentMethod.transfer) {
      await loadTransferQr();
    }
    return result;
  }

  Future<Result<PaymentGroupTransferQrCode?>> loadTransferQr() async {
    if (!authorityPreview || preview == null) {
      return Error(OrderController.denied);
    }
    final gen = ++_generation;
    qrLoading = true;
    qrFailure = null;
    qrNotConfigured = false;
    changed();

    final ids = [for (final o in preview!.orders) o.orderId];
    final result = await getTransferQr(ids);
    if (!current || gen != _generation) return Error(OrderController.denied);
    switch (result) {
      case Success(value: null):
        transferQr = null;
        qrNotConfigured = true;
      case Success(value: final code?):
        transferQr = code;
        qrNotConfigured = false;
        if (referenceNo.trim().isEmpty) {
          referenceNo = code.details.transferContent;
        }
      case Error(failure: final f):
        await report(f);
        if (!current || gen != _generation) {
          return Error(OrderController.denied);
        }
        qrFailure = f;
    }
    qrLoading = false;
    changed();
    return result;
  }

  Future<Result<PaymentGroupSubmission>> submitPay() async {
    if (!canSubmitPay) return Error(OrderController.denied);
    final currentPreview = preview!;
    final input = CreatePaymentGroupInput(
      orders: [
        for (final o in currentPreview.orders)
          CreatePaymentGroupOrderVersion(
            orderId: o.orderId,
            expectedOrderVersion: o.version,
          ),
      ],
      paymentMethod: method,
      totalAmount: currentPreview.totalAmount,
      referenceNo: method == OrderPaymentMethod.transfer ? referenceNo : null,
      note: note,
    );
    final errors = input.validationErrors;
    if (errors.isNotEmpty) {
      payFailure = OrderController.invalid(errors);
      changed();
      return Error(payFailure!);
    }
    _pendingInput = input;
    _idempotencyKey = keys.next();
    keyRejected = false;
    return _sendPay();
  }

  Future<Result<PaymentGroupSubmission>> retryPay() async {
    if (!canRetryPay) return Error(OrderController.denied);
    return _sendPay();
  }

  Future<Result<PaymentGroupSubmission>> _sendPay() async {
    if (!authorityCreate || _pendingInput == null || _idempotencyKey == null) {
      return Error(OrderController.denied);
    }
    final gen = ++_generation;
    final previouslyUnknown = paymentUncertain;
    paying = true;
    payFailure = null;
    changed();

    final result = await createGroup(_pendingInput!, _idempotencyKey!);
    if (!current || gen != _generation) return Error(OrderController.denied);
    paying = false;
    switch (result) {
      case Success(value: final submission):
        paidDetail = submission.detail;
        paidReplayed = submission.replayed;
        paymentUncertain = false;
        needsPreviewRefresh = false;
        keyRejected = false;
        _pendingInput = null;
        _idempotencyKey = null;
        _notifyPaid(submission.detail);
      case Error(failure: final f):
        await report(f);
        if (!current || gen != _generation) {
          return Error(OrderController.denied);
        }
        payFailure = f;
        keyRejected =
            keyRejected ||
            const {
              'PAYMENT_IDEMPOTENCY_KEY_REUSED',
              'IDEMPOTENCY_KEY_REUSED',
            }.contains(f.code);
        paymentUncertain =
            !keyRejected &&
            (f.isNetwork ||
                f.type == FailureType.internal ||
                (previouslyUnknown &&
                    !const {
                      FailureType.validation,
                      FailureType.conflict,
                      FailureType.forbidden,
                      FailureType.unauthorized,
                      FailureType.notFound,
                    }.contains(f.type)));
        needsPreviewRefresh =
            !paymentUncertain &&
            const {
              'CONCURRENT_PAYMENT_UPDATE',
              'PAYMENT_AMOUNT_MISMATCH',
              'ORDER_ALREADY_PAID',
              'ORDER_NOT_PAYABLE',
            }.contains(f.code);
        if (!paymentUncertain) {
          _pendingInput = null;
          _idempotencyKey = null;
        }
    }
    changed();
    return result;
  }

  Future<Result<CompletePaymentGroupResult>> completeAllOrders() async {
    if (!canCompleteOrders) return Error(OrderController.denied);
    final detail = paidDetail!;
    final gen = ++_generation;
    completing = true;
    completeFailure = null;
    changed();

    final result = await completeGroupOrders(detail.id);
    if (!current || gen != _generation) return Error(OrderController.denied);
    completing = false;
    switch (result) {
      case Success(value: final value):
        completedResult = value;
        final sessions = <String>{
          for (final o in value.orders)
            if (o.tableSessionId != null) o.tableSessionId!,
        };
        for (final o in value.orders) {
          events.emit(o.orderId, o.tableSessionId, source: this);
        }
        onTablesChanged?.call(sessions);
      case Error(failure: final f):
        await report(f);
        if (!current || gen != _generation) {
          return Error(OrderController.denied);
        }
        completeFailure = f;
    }
    changed();
    return result;
  }

  void _notifyPaid(PaymentGroupDetail detail) {
    final sessions = <String>{};
    for (final o in detail.orders) {
      events.emit(o.orderId, o.tableSessionId, source: this);
      if (o.tableSessionId != null) sessions.add(o.tableSessionId!);
    }
    onTablesChanged?.call(sessions);
    onCashbookChanged?.call();
  }
}

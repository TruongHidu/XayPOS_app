import '../../../../core/auth/access_policy.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../menu/domain/entities/menu_item.dart';
import '../../domain/entities/order_entities.dart';
import '../../domain/entities/order_inputs.dart';
import '../../domain/entities/order_quantity.dart';
import '../../domain/entities/order_submission.dart';
import '../../domain/policies/order_access_policy.dart';
import '../../domain/policies/order_line_policy.dart';
import '../../domain/policies/order_submission_failure_policy.dart';
import '../../domain/policies/order_validation.dart';
import '../../domain/use_cases/order_use_cases.dart';
import 'order_cart_editor.dart';
import 'order_cart_lines.dart';
import 'order_controller.dart';
import 'order_draft_controller.dart' show OrderDraftLine;

/// New-line cart and one immutable append intent, independent of old-line edits.
class OrderAppendController extends OrderController implements OrderCartEditor {
  OrderAppendController({
    required super.session,
    required super.events,
    super.onAccessDenied,
    required this.id,
    required this.root,
    required this.beforeSend,
    required this.onApplied,
    required this.submitItems,
    required this.keys,
    this.blocked,
    this.retryBlocked,
    this.appliedSource,
    this.onMenuOutOfStock,
  });

  final String id;
  final OrderDetail? Function() root;
  final void Function() beforeSend;
  final void Function(OrderDetail) onApplied;
  final bool Function()? blocked;
  final bool Function()? retryBlocked;
  final Object? Function()? appliedSource;
  final void Function()? onMenuOutOfStock;
  final SubmitOrderItems submitItems;
  final OrderKeyGenerator keys;
  final List<OrderDraftLine> _lines = [];
  OrderDetail? _baseline;
  AddOrderItemsInput? _intent;
  String? _key;
  bool uncertain = false, needsReview = false;
  bool _mutating = false;
  bool get ownsMutationBlock => _mutating || uncertain;
  @override
  Failure? failure;
  OrderSubmission? result;

  @override
  List<OrderDraftLine> get lines => List.unmodifiable(_lines);
  bool get busy => events.pending(id);
  bool get keyConflict => failure?.code == 'IDEMPOTENCY_KEY_REUSED';
  bool get frozen => busy || uncertain || result != null;
  bool get dirty => _lines.isNotEmpty;
  int? get baselineVersion => _baseline?.version;
  bool get authority {
    final target = _baseline ?? root();
    return current &&
        target != null &&
        AccessPolicy.canAppendOrder(
          session(),
          takeaway: target.summary.serviceType == ServiceType.takeaway,
        );
  }

  bool get appendable {
    final target = root();
    return !frozen &&
        !needsReview &&
        blocked?.call() != true &&
        target != null &&
        OrderAccessPolicy.canAppend(target, authority);
  }

  bool get canPick =>
      appendable && AccessPolicy.canMenu(session(), 'MENU_VIEW');
  void rootChanged() {
    final target = root();
    if (current &&
        dirty &&
        !frozen &&
        target != null &&
        const {
          OrderStatus.completed,
          OrderStatus.cancelled,
        }.contains(target.summary.status)) {
      failure = Failure(
        type: FailureType.conflict,
        code: 'ORDER_NO_LONGER_SERVING',
        message: currentL10n.orderErrNoLongerServing,
      );
    }
    changed();
  }

  bool get canRetry =>
      uncertain &&
      !keyConflict &&
      !busy &&
      retryBlocked?.call() != true &&
      authority &&
      _intent != null;
  BigInt get previewMinor =>
      _lines.fold(BigInt.zero, (sum, line) => sum + line.previewMinor);

  // Called once when opening a selected order; later GETs never change its baseline.
  void begin(OrderDetail target) {
    if (result != null && !busy && !uncertain) {
      result = null;
      _baseline = null;
    }
    if (!current || target.id != id || _baseline != null) return;
    _baseline = target;
  }

  @override
  bool get canChangeCart => canPick;

  /// A new plain line of [item], as before the menu item sheet: quick +/−
  /// on the card already grows a single existing line instead.
  void add(MenuItem item) =>
      _addLine(item, OrderQuantity.one, note: null, merge: false);

  @override
  bool addLine(MenuItem item, OrderQuantity quantity, {String? note}) =>
      _addLine(item, quantity, note: note, merge: true);

  bool _addLine(
    MenuItem item,
    OrderQuantity quantity, {
    required String? note,
    required bool merge,
  }) {
    if (!canPick ||
        !OrderLinePolicy.orderable(item) ||
        quantity.milliUnits <= 0) {
      return false;
    }
    if (OrderValidation.text(note, OrderLinePolicy.maxNoteLength) != null) {
      failure = OrderController.invalid({'note': currentL10n.orderErrMaxNote});
      changed();
      return false;
    }
    final result = addToLines(
      _lines,
      item,
      quantity,
      note: note,
      merge: merge,
      newId: keys.next,
    );
    if (result == CartAddResult.full) {
      failure = OrderController.invalid({'items': currentL10n.orderErrMaxLines});
      changed();
      return false;
    }
    if (result == CartAddResult.added) _baseline ??= root();
    failure = null;
    changed();
    return true;
  }

  @override
  void edit(String lineId, OrderQuantity quantity, String? note) {
    if (!canPick) return;
    final index = _lines.indexWhere((line) => line.id == lineId);
    if (index < 0) return;
    if (OrderValidation.text(note, 2000) != null) {
      failure = OrderController.invalid({'note': currentL10n.orderErrMaxNote});
    } else {
      _lines[index] = OrderDraftLine(
        lineId,
        _lines[index].item,
        quantity,
        note,
      );
      failure = null;
    }
    changed();
  }

  @override
  void remove(String lineId) {
    if (!canPick) return;
    _lines.removeWhere((line) => line.id == lineId);
    changed();
  }

  /// Undo of [remove]: puts the same line back at [index]. False when the
  /// cart can no longer take it.
  @override
  bool restore(OrderDraftLine line, int index) {
    if (!canPick ||
        _lines.length >= 100 ||
        _lines.any((existing) => existing.id == line.id)) {
      return false;
    }
    _lines.insert(index.clamp(0, _lines.length), line);
    failure = null;
    changed();
    return true;
  }

  /// Explicit user acknowledgement after a definite refusal, never for unknown outcome.
  bool reviewCurrent() {
    final latest = root();
    if (!current ||
        frozen ||
        !needsReview ||
        latest == null ||
        blocked?.call() == true ||
        !OrderAccessPolicy.canAppend(latest, authority)) {
      return false;
    }
    if (failure?.code == 'CONCURRENT_ORDER_UPDATE' &&
        _baseline != null &&
        latest.version <= _baseline!.version) {
      return false;
    }
    _baseline = latest;
    needsReview = false;
    failure = null;
    changed();
    return true;
  }

  void discard() {
    if (!current || frozen) return;
    _lines.clear();
    _baseline = null;
    _intent = null;
    _key = null;
    needsReview = false;
    failure = null;
    changed();
  }

  Future<Result<OrderDetail>> send() async {
    if (!canPick || busy) return Error(OrderController.denied);
    _baseline ??= root();
    if (_baseline == null || root()?.version != _baseline!.version) {
      needsReview = true;
      failure = Failure(
        type: FailureType.conflict,
        code: 'CONCURRENT_ORDER_UPDATE',
        message: currentL10n.orderErrConcurrentAppend,
      );
      changed();
      return Error(failure!);
    }
    final input = AddOrderItemsInput(
      expectedVersion: _baseline!.version,
      submissionMode: OrderSubmissionMode.submit,
      items: _lines
          .map(
            (line) => CreateOrderLine(
              itemId: line.item.id,
              quantity: line.quantity,
              note: line.note,
            ),
          )
          .toList(),
    );
    final errors = OrderValidation.lines(input.items);
    if (previewMinor > BigInt.from(99999999999999)) {
      errors['items'] = currentL10n.orderErrTotalLimit;
    }
    if (errors.isNotEmpty) {
      failure = OrderController.invalid(errors);
      changed();
      return Error(failure!);
    }
    _intent = input;
    _key = keys.next();
    return _execute();
  }

  Future<Result<OrderDetail>> retry() async {
    // Intentionally no cached-version, mutable menu/seating or appendable checks.
    if (!canRetry) return Error(OrderController.denied);
    return _execute(retrying: true);
  }

  Future<Result<OrderDetail>> _execute({bool retrying = false}) async {
    if (!authority ||
        (retrying ? retryBlocked?.call() : blocked?.call()) == true ||
        _intent == null ||
        !events.lock(id)) {
      return Error(OrderController.busyFailure);
    }
    final previouslyUncertain = uncertain;
    _mutating = true;
    beforeSend();
    failure = null;
    changed();
    try {
      final response = await invoke(
        'ORDER_UPDATE',
        () => submitItems(id, _intent!, _key!),
      );
      if (!current) return Error(OrderController.denied);
      switch (response) {
        case Success(value: final value):
          result = value;
          uncertain = false;
          needsReview = false;
          _intent = null;
          _key = null;
          _lines.clear();
          events.markUnresolved(id, false);
          onApplied(value.order);
          events.emit(
            value.order.id,
            value.order.summary.tableSessionId,
            source: appliedSource?.call(),
          );
          return Success(value.order);
        case Error(failure: final error):
          failure = error;
          uncertain = OrderSubmissionFailurePolicy.uncertain(
            error,
            previouslyUncertain: previouslyUncertain,
          );
          needsReview = !uncertain;
          events.markUnresolved(id, uncertain);
          if (!uncertain) {
            if (error.code == 'ITEM_OUT_OF_STOCK' ||
                error.code == 'ITEM_NOT_SELLABLE') {
              onMenuOutOfStock?.call();
            }
            _intent = null;
            _key = null;
          }
          return Error(error);
      }
    } finally {
      _mutating = false;
      events.unlock(id);
      changed();
    }
  }

  @override
  void dispose() {
    _lines.clear();
    _intent = null;
    _key = null;
    _baseline = null;
    result = null;
    super.dispose();
  }
}

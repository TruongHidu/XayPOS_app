import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../order/domain/entities/order_entities.dart';
import '../../../order/presentation/controllers/order_events.dart';
import '../../domain/entities/kitchen_queue.dart';
import '../../domain/use_cases/kitchen_use_cases.dart';
import 'kitchen_controller.dart';
import 'kitchen_display_controller.dart';

class KitchenOrderActionState {
  final Object owner = Object();
  KitchenCommand? intent;
  String? sessionId;
  Failure? failure;
  OrderDetail? lastResponse;
  bool busy = false, uncertain = false, needsReview = false;
}

class KitchenOrderActionController extends KitchenController {
  KitchenOrderActionController({
    required super.session,
    super.onAccessDenied,
    required this.transition,
    required this.readyOrderCommand,
    required this.rejectItemCommand,
    required this.display,
    required this.events,
    this.externalBlocked,
    this.onSessionBlocked,
    this.onMenuAvailabilityChanged,
  });
  final TransitionKitchenItem transition;
  final ReadyKitchenOrder readyOrderCommand;
  final RejectKitchenItem rejectItemCommand;
  final KitchenDisplayController display;
  final OrderEvents events;
  final bool Function(String? sessionId, Object owner)? externalBlocked;
  final void Function(Object owner, String? sessionId, bool blocked)?
  onSessionBlocked;
  final VoidCallback? onMenuAvailabilityChanged;
  final Map<String, KitchenOrderActionState> _states = {};
  Map<String, KitchenOrderActionState> get states => Map.unmodifiable(_states);
  KitchenOrderActionState? state(String id) => _states[id];
  bool get retained => _states.values.any((s) => s.busy || s.uncertain);
  bool _blocked(KitchenQueueItem row, KitchenOrderActionState? s) =>
      events.pending(row.orderId) ||
      events.unresolved(row.orderId) ||
      s?.needsReview == true ||
      s?.uncertain == true ||
      externalBlocked?.call(row.sessionId, s?.owner ?? this) == true;

  /// The row still matches the queue and nothing holds its order.
  bool _fresh(KitchenQueueItem row) =>
      display.find(row.key)?.orderVersion == row.orderVersion &&
      !display.failures.containsKey(row.itemStatus) &&
      !display.inconsistentOrders.contains(row.orderId) &&
      !_blocked(row, state(row.orderId));
  bool canAct(KitchenQueueItem row, KitchenAction action) =>
      can('KITCHEN_VIEW') &&
      can(action.permission) &&
      row.itemStatus == action.source &&
      _fresh(row);

  bool showReject(KitchenQueueItem row) =>
      can('KITCHEN_VIEW') &&
      can('KITCHEN_REJECT_ITEM') &&
      _unfinished(row);

  bool canReject(KitchenQueueItem row) =>
      showReject(row) &&
      _fresh(row);

  static bool _unfinished(KitchenQueueItem row) =>
      row.itemStatus == OrderItemStatus.pending ||
      row.itemStatus == OrderItemStatus.cooking;

  /// Dishes nobody started count too: the server readies them directly.
  bool canReadyOrder(String id) {
    final rows = display.forOrder(id);
    return rows.any(_unfinished) &&
        display.orderComplete(id) &&
        can('KITCHEN_VIEW') &&
        can(KitchenAction.markReady.permission) &&
        rows.every(_fresh);
  }

  bool canRetry(String id) {
    final s = state(id);
    return s != null &&
        s.uncertain &&
        !s.busy &&
        s.intent != null &&
        !events.pending(id) &&
        can('KITCHEN_VIEW') &&
        can(s.intent!.action.permission) &&
        externalBlocked?.call(s.sessionId, s.owner) != true;
  }

  Future<Result<OrderDetail>> act(
    KitchenQueueItem row,
    KitchenAction action,
  ) async {
    if (!canAct(row, action)) return Error(KitchenController.busy);
    final s = _states.putIfAbsent(row.orderId, KitchenOrderActionState.new);
    s.sessionId = row.sessionId;
    final KitchenCommand intent = KitchenItemTransition(
      orderId: row.orderId,
      orderItemId: row.orderItemId,
      expectedOrderVersion: row.orderVersion,
      action: action,
    );
    return _run(s, intent);
  }

  Future<Result<OrderDetail>> retry(String id) async {
    if (!canRetry(id)) return Error(KitchenController.busy);
    final s = _states[id]!;
    // Exact retry is valid even if a fresh queue shows a later/terminal state.
    return _run(s, s.intent!);
  }

  Future<Result<OrderDetail>> _run(
    KitchenOrderActionState s,
    KitchenCommand intent,
  ) async {
    if (!events.lock(intent.orderId)) {
      return Error(KitchenController.busy);
    }
    s.busy = true;
    s.failure = null;
    s.intent = intent;
    display.invalidateReads();
    onSessionBlocked?.call(s.owner, s.sessionId, true);
    changed();
    try {
      return await _post(s, intent);
    } finally {
      _release(s, intent.orderId);
      if (current) unawaited(display.refresh(silent: true));
    }
  }

  Future<Result<OrderDetail>> _post(
    KitchenOrderActionState s,
    KitchenCommand intent,
  ) async {
    if (!can(intent.action.permission) || !can('KITCHEN_VIEW')) {
      return Error(KitchenController.denied);
    }
    final result = await switch (intent) {
      KitchenItemTransition() => transition(intent),
      KitchenOrderReady() => readyOrderCommand(intent),
      KitchenItemReject() => rejectItemCommand(intent),
    };
    if (!current) return Error(KitchenController.denied);
    switch (result) {
      case Success(value: final order):
        s.lastResponse = order;
        s.intent = null;
        s.failure = null;
        s.uncertain = false;
        s.needsReview = false;
        events.markUnresolved(intent.orderId, false);
        display.applyOrder(order);
        events.emit(order.id, order.summary.tableSessionId, source: this);
        if (intent is KitchenItemReject && intent.markOutOfStock) {
          onMenuAvailabilityChanged?.call();
        }
        changed();
        return result;
      case Error(failure: final rawFailure):
        final mapped = intent is KitchenItemReject
            ? _mapRejectFailure(intent, rawFailure)
            : (failure: rawFailure, skipReport: false, skipNeedsReview: false);
        final f = mapped.failure;
        s.failure = f;
        // Loss of authority on a retry does not prove the first POST failed.
        s.uncertain =
            s.uncertain || f.isNetwork || f.type == FailureType.internal;
        if (!s.uncertain) {
          s.intent = null;
          s.needsReview =
              !mapped.skipNeedsReview &&
              (f.type == FailureType.conflict ||
                  f.type == FailureType.notFound);
        }
        events.markUnresolved(intent.orderId, s.uncertain);
        if (!mapped.skipReport) {
          await report(f);
        }
        changed();
        return Error(f);
    }
  }

  ({Failure failure, bool skipReport, bool skipNeedsReview}) _mapRejectFailure(
    KitchenItemReject intent,
    Failure f,
  ) {
    final l10n = currentL10n;
    if (f.type == FailureType.forbidden) {
      if (intent.sourceStatus == OrderItemStatus.cooking &&
          !canCancelTrackedCooking &&
          (!intent.markOutOfStock || canMarkMenuOutOfStock)) {
        return (
          failure: Failure(
            type: FailureType.forbidden,
            code: f.code,
            message: l10n.kitchenErrRejectTrackedCookingForbidden,
          ),
          skipReport: true,
          skipNeedsReview: true,
        );
      }
      if (intent.markOutOfStock && !canMarkMenuOutOfStock) {
        return (
          failure: Failure(
            type: FailureType.forbidden,
            code: f.code,
            message: l10n.kitchenErrRejectNoMenuAvailabilityPermission,
          ),
          skipReport: true,
          skipNeedsReview: true,
        );
      }
    }
    if (f.type == FailureType.featureNotEntitled) {
      return (
        failure: Failure(
          type: FailureType.featureNotEntitled,
          code: f.code,
          message: l10n.kitchenErrRejectFeatureNotEntitled,
        ),
        skipReport: false,
        skipNeedsReview: true,
      );
    }
    if (f.code == 'ORDER_HAS_FINANCIAL_OBLIGATIONS') {
      return (
        failure: Failure(
          type: FailureType.conflict,
          code: f.code,
          message: l10n.kitchenErrRejectPaidOrder,
        ),
        skipReport: false,
        skipNeedsReview: true,
      );
    }
    if (f.code == 'ORDER_ITEM_NOT_EDITABLE') {
      return (
        failure: Failure(
          type: FailureType.conflict,
          code: f.code,
          message: l10n.kitchenErrRejectItemNotEditable,
        ),
        skipReport: false,
        skipNeedsReview: false,
      );
    }
    if (f.code == 'INVALID_ORDER_ITEM_TRANSITION') {
      return (
        failure: Failure(
          type: FailureType.conflict,
          code: f.code,
          message: l10n.kitchenErrRejectInvalidTransition,
        ),
        skipReport: false,
        skipNeedsReview: false,
      );
    }
    return (failure: f, skipReport: false, skipNeedsReview: false);
  }

  Future<Result<OrderDetail>> rejectItem(
    KitchenQueueItem row, {
    required String reason,
    bool markOutOfStock = false,
  }) async {
    if (!canReject(row)) return Error(KitchenController.busy);
    final trimmed = reason.trim();
    if (trimmed.isEmpty) {
      return Error(
        Failure(
          type: FailureType.validation,
          code: 'VALIDATION_ERROR',
          message: currentL10n.kitchenRejectReasonRequired,
          fieldErrors: {'reason': currentL10n.kitchenRejectReasonRequired},
        ),
      );
    }
    if (trimmed.length > 1000) {
      return Error(
        Failure(
          type: FailureType.validation,
          code: 'VALIDATION_ERROR',
          message: currentL10n.kitchenRejectReasonTooLong,
          fieldErrors: {'reason': currentL10n.kitchenRejectReasonTooLong},
        ),
      );
    }
    if (markOutOfStock && !canMarkMenuOutOfStock) {
      return Error(
        Failure(
          type: FailureType.forbidden,
          code: 'FORBIDDEN',
          message: currentL10n.kitchenErrRejectNoMenuAvailabilityPermission,
        ),
      );
    }
    final s = _states.putIfAbsent(row.orderId, KitchenOrderActionState.new);
    s.sessionId = row.sessionId;
    final intent = KitchenItemReject(
      orderId: row.orderId,
      orderItemId: row.orderItemId,
      expectedOrderVersion: row.orderVersion,
      reason: trimmed,
      markOutOfStock: markOutOfStock,
      sourceStatus: row.itemStatus,
    );
    return _run(s, intent);
  }

  void _release(KitchenOrderActionState s, String id) {
    s.busy = false;
    if (!current) return;
    events.unlock(id);
    onSessionBlocked?.call(
      s.owner,
      s.sessionId,
      current && (s.uncertain || s.needsReview),
    );
    changed();
  }

  /// One request for the whole order. Dishes appended since the queue was
  /// read change the version, so the server refuses instead of readying them.
  Future<Result<OrderDetail>> readyOrder(String id) async {
    if (!canReadyOrder(id)) return Error(KitchenController.busy);
    final rows = display.forOrder(id);
    final s = _states.putIfAbsent(id, KitchenOrderActionState.new);
    s.sessionId = rows.first.sessionId;
    final result = await _run(
      s,
      KitchenOrderReady(
        orderId: id,
        expectedOrderVersion: rows
            .map((r) => r.orderVersion)
            .reduce((a, b) => a > b ? a : b),
      ),
    );
    if (result case Success(value: final order)
        when order.summary.status != OrderStatus.ready &&
            order.summary.status != OrderStatus.served) {
      s.failure = Failure(
        type: FailureType.conflict,
        code: 'KITCHEN_ORDER_NOT_READY',
        message: currentL10n.kitchenErrOrderNotReady,
      );
      changed();
    }
    return result;
  }

  bool canServeOrder(String id) => display
      .forOrder(id)
      .any(
        (r) =>
            r.itemStatus == OrderItemStatus.ready &&
            canAct(r, KitchenAction.markServed),
      );

  /// Hands over every dish of the order that is ready now; dishes still
  /// cooking stay in the queue.
  Future<Result<OrderDetail>> serveOrder(String id) async {
    if (!canServeOrder(id)) return Error(KitchenController.busy);
    final rows = display
        .forOrder(id)
        .where((r) => r.itemStatus == OrderItemStatus.ready)
        .toList();
    final s = _states.putIfAbsent(id, KitchenOrderActionState.new);
    if (!events.lock(id)) return Error(KitchenController.busy);
    s.sessionId = rows.first.sessionId;
    s.busy = true;
    s.failure = null;
    display.invalidateReads();
    onSessionBlocked?.call(s.owner, s.sessionId, true);
    changed();
    var version = rows
        .map((r) => r.orderVersion)
        .reduce((a, b) => a > b ? a : b);
    OrderDetail? latest;
    try {
      for (final row in rows) {
        if (!current || !can(KitchenAction.markServed.permission)) {
          return Error(KitchenController.denied);
        }
        if (latest != null) {
          final line = latest.items
              .where((line) => line.id == row.orderItemId)
              .firstOrNull;
          if (line?.status != OrderItemStatus.ready) continue;
        }
        final intent = KitchenItemTransition(
          orderId: id,
          orderItemId: row.orderItemId,
          expectedOrderVersion: version,
          action: KitchenAction.markServed,
        );
        s.intent = intent;
        final response = await _post(s, intent);
        if (response case Error<OrderDetail>()) return response;
        latest = (response as Success<OrderDetail>).value;
        version = latest.version;
      }
      return latest == null
          ? Error(KitchenController.busy)
          : Success(latest);
    } finally {
      _release(s, id);
      if (current) unawaited(display.refresh(silent: true));
    }
  }

  void review(String id) {
    final s = state(id);
    if (!current || s == null || s.busy || s.uncertain || !display.complete) {
      return;
    }
    s.needsReview = false;
    s.failure = null;
    onSessionBlocked?.call(s.owner, s.sessionId, false);
    changed();
  }

  void signalsChanged() {
    changed();
  }

  @override
  void dispose() {
    for (final e in _states.entries) {
      if (current) {
        if (e.value.uncertain) events.markUnresolved(e.key, false);
        onSessionBlocked?.call(e.value.owner, null, false);
      }
    }
    super.dispose();
  }
}

import 'package:flutter/material.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../controllers/order_draft_controller.dart';
import '../controllers/order_append_controller.dart';
import '../controllers/order_settlement_controller.dart';
import '../../../tables/presentation/controllers/table_transfer_controller.dart';
import '../../../tables/presentation/widgets/table_dialogs.dart';
import 'order_widgets.dart';

class OrderExitGuard {
  OrderDraftController? draft;
  final Set<OrderAppendController> _appends = {};
  final Set<TableTransferController> _transfers = {};
  final Set<OrderSettlementController> _settlements = {};
  void registerSettlement(OrderSettlementController controller) =>
      _settlements.add(controller);
  void unregisterSettlement(OrderSettlementController controller) =>
      _settlements.remove(controller);
  void registerAppend(OrderAppendController controller) =>
      _appends.add(controller);
  void unregisterAppend(OrderAppendController controller) =>
      _appends.remove(controller);
  void registerTransfer(TableTransferController controller) =>
      _transfers.add(controller);
  void unregisterTransfer(TableTransferController controller) =>
      _transfers.remove(controller);
  Future<bool> allow(BuildContext context) async {
    final l10n = context.l10n;
    for (final settlement in _settlements) {
      if (settlement.current &&
          (settlement.busy ||
              settlement.uncertain ||
              settlement.paymentRecordedAwaitingRefresh)) {
        await showDialog<void>(
          context: context,
          builder: (_) => OrderScopeGuard(
            scope: settlement.scope,
            permission: 'ORDER_VIEW',
            child: AlertDialog(
              title: Text(l10n.orderExitSettlementTitle),
              content: Text(
                settlement.paymentRecordedAwaitingRefresh
                    ? l10n.orderExitSettlementAwaitingRefresh
                    : l10n.orderExitSettlementUnknown,
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.orderExitBackToCheck),
                ),
              ],
            ),
          ),
        );
        return false;
      }
    }
    for (final transfer in _transfers) {
      if (transfer.isCurrent && (transfer.busy || transfer.uncertain)) {
        await showDialog<void>(
          context: context,
          builder: (_) => TableScopeGuard(
            scope: transferScope(transfer),
            permission: 'TABLE_TRANSFER',
            child: AlertDialog(
              title: Text(l10n.orderExitTransferTitle),
              content: Text(l10n.orderExitTransferBody),
            ),
          ),
        );
        return false;
      }
    }
    for (final append in _appends) {
      if (append.current && (append.busy || append.uncertain)) {
        await showDialog<void>(
          context: context,
          builder: (_) => OrderScopeGuard(
            scope: append.scope,
            permission: 'ORDER_UPDATE',
            child: AlertDialog(
              title: Text(l10n.orderExitAppendTitle),
              content: Text(l10n.orderExitAppendBody),
            ),
          ),
        );
        return false;
      }
    }
    final d = draft;
    if (d == null || !d.current || d.result != null) return true;
    if (d.busy || d.uncertain) {
      await showDialog<void>(
        context: context,
        builder: (_) => OrderScopeGuard(
          scope: d.scope,
          permission: 'ORDER_CREATE',
          child: AlertDialog(
            title: Text(l10n.orderExitCreateTitle),
            content: Text(l10n.orderExitCreateBody),
          ),
        ),
      );
      return false;
    }
    if (!d.dirty) return true;
    return await showDialog<bool>(
          context: context,
          builder: (_) => OrderScopeGuard(
            scope: d.scope,
            permission: 'ORDER_CREATE',
            child: AlertDialog(
              title: Text(l10n.orderExitDiscardCartTitle),
              content: Text(l10n.orderExitDiscardCartBody),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(l10n.orderExitKeepCart),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text(l10n.orderExitDiscardCart),
                ),
              ],
            ),
          ),
        ) ??
        false;
  }

  Object? transferScope(TableTransferController controller) => controller.scope;
}

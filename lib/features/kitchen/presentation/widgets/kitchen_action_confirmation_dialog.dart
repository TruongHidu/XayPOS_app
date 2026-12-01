import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../app/providers.dart';
import '../../../order/domain/entities/order_entities.dart';
import '../../domain/entities/kitchen_queue.dart';
import '../providers/kitchen_providers.dart';

class KitchenActionConfirmationDialog extends ConsumerWidget {
  const KitchenActionConfirmationDialog({
    super.key,
    required this.item,
    required this.scope,
    this.wholeOrder = false,
  });
  final KitchenQueueItem item;
  final Object? scope;
  final bool wholeOrder;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actions = ref.watch(kitchenActionsProvider);
    final display = ref.watch(kitchenDisplayProvider);
    final currentScope = AccessPolicy.kitchenScope(
      ref.watch(currentSessionProvider),
    );
    if (currentScope != scope) {
      final route = ModalRoute.of(context);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted && route?.isActive == true) {
          Navigator.of(context).removeRoute(route!);
        }
      });
      return const SizedBox.shrink();
    }
    final l10n = context.l10n;
    final allowed =
        currentScope == scope &&
        (wholeOrder
            ? actions.canReadyOrder(item.orderId)
            : actions.canAct(item, KitchenAction.markReady));
    final seating = item.serviceType == ServiceType.takeaway
        ? l10n.orderLabelServiceTakeaway
        : (item.seating.isEmpty ? l10n.orderLabelServiceDineIn : item.seating);
    return AlertDialog(
      title: Text(
        wholeOrder
            ? l10n.kitchenConfirmReadyOrderTitle
            : l10n.kitchenConfirmReadyItemTitle,
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${item.orderCode} · $seating'),
            const SizedBox(height: 12),
            Text(
              wholeOrder
                  ? l10n.kitchenConfirmReadyOrderBody
                  : l10n.kitchenConfirmReadyItemBody(
                      '${item.quantity}',
                      item.unit,
                      item.itemName,
                    ),
            ),
            if (wholeOrder)
              for (final row
                  in display
                      .forOrder(item.orderId)
                      .where(
                        (row) =>
                            row.itemStatus == OrderItemStatus.pending ||
                            row.itemStatus == OrderItemStatus.cooking,
                      ))
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    '${row.quantity} ${row.unit} · ${row.itemName}'
                    '${row.itemStatus == OrderItemStatus.pending ? l10n.kitchenNotStartedSuffix : ''}',
                  ),
                ),
            if (item.note?.trim().isNotEmpty == true && !wholeOrder) ...[
              const SizedBox(height: 8),
              Text(l10n.tableNotePrefix(item.note!)),
            ],
            if (!allowed) ...[
              const SizedBox(height: 12),
              Text(l10n.kitchenConfirmChangedNotice),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.authDeletionBack),
        ),
        FilledButton(
          onPressed: allowed ? () => Navigator.of(context).pop(true) : null,
          child: Text(
            wholeOrder
                ? l10n.kitchenConfirmReadyOrderAction
                : l10n.kitchenConfirmReadyItemAction,
          ),
        ),
      ],
    );
  }
}

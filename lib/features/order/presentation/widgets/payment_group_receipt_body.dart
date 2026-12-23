import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/formatters/local_date.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../domain/entities/order_entities.dart';
import '../../domain/entities/payment_group.dart';
import 'order_labels.dart';
import 'order_widgets.dart';

/// Shared consolidated receipt view used both right after confirming a group
/// payment and inside the reprintable `PaymentGroupDetailDialog`.
class PaymentGroupReceiptBody extends StatelessWidget {
  const PaymentGroupReceiptBody({super.key, required this.detail});

  final PaymentGroupDetail detail;

  String _formatPlainReceipt(AppLocalizations l10n) {
    final buf = StringBuffer()
      ..writeln('${l10n.paymentGroupDetailTitle}: ${detail.groupCode}')
      ..writeln(l10n.orderTimePrefix(formatLocalDate(detail.paidAt)))
      ..writeln(
        '${l10n.paymentGroupMethodLabel}: '
        '${orderPaymentMethodLabel(l10n, detail.paymentMethod)}',
      );
    if (detail.referenceNo != null && detail.referenceNo!.isNotEmpty) {
      final refLabel = l10n.paymentGroupReferenceLabel.replaceAll(' *', '');
      buf.writeln('$refLabel: ${detail.referenceNo}');
    }
    if (detail.note != null && detail.note!.isNotEmpty) {
      buf.writeln(l10n.orderNotePrefix(detail.note!));
    }
    buf.writeln('--------------------------------');
    for (final order in detail.orders) {
      final header = order.tableLabel != null && order.tableLabel!.isNotEmpty
          ? '${order.tableLabel} (${order.orderCode})'
          : order.orderCode;
      buf.writeln(header);
      for (final item in order.items) {
        buf.writeln(
          '  ${item.itemName} x ${item.quantity} = '
          '${orderMoney(BigInt.from(item.lineTotal.minorUnits), currency: detail.currencyCode)}',
        );
      }
      buf.writeln(
        '  ${l10n.paymentGroupSubtotalLabel}: '
        '${orderMoney(BigInt.from(order.totalAmount.minorUnits), currency: detail.currencyCode)}',
      );
    }
    buf.writeln('--------------------------------');
    buf.writeln(
      '${l10n.paymentGroupTotalLabel}: '
      '${orderMoney(BigInt.from(detail.totalAmount.minorUnits), currency: detail.currencyCode)}',
    );
    return buf.toString();
  }

  Future<void> _copyReceipt(BuildContext context) async {
    final l10n = context.l10n;
    await Clipboard.setData(ClipboardData(text: _formatPlainReceipt(l10n)));
    if (!context.mounted) return;
    ScaffoldMessenger.maybeOf(context)
      ?..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.paymentGroupCopiedReceipt)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final methodLabel = orderPaymentMethodLabel(l10n, detail.paymentMethod);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.mdAll,
            side: BorderSide(color: colors.outlineVariant),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      detail.groupCode,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    StatusBadge(
                      label: l10n.paymentGroupOrdersCount(detail.orderCount),
                      tone: AppTone.success,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  orderMoney(
                    BigInt.from(detail.totalAmount.minorUnits),
                    currency: detail.currencyCode,
                  ),
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  '$methodLabel · ${formatLocalDate(detail.paidAt)}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                if (detail.referenceNo != null &&
                    detail.referenceNo!.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${l10n.paymentGroupReferenceLabel.replaceAll(' *', '')}: ${detail.referenceNo}',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
                if (detail.note != null && detail.note!.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    l10n.orderNotePrefix(detail.note!),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.md),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: OutlinedButton.icon(
                    key: const ValueKey('pg-copy-receipt-btn'),
                    onPressed: () => _copyReceipt(context),
                    icon: const Icon(Icons.print_outlined, size: 18),
                    label: Text(l10n.paymentGroupReprintButton),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        for (final order in detail.orders)
          Card(
            key: ValueKey('pg-receipt-order-${order.orderId}'),
            elevation: 0,
            margin: const EdgeInsets.only(bottom: AppSpacing.sm),
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.mdAll,
              side: BorderSide(color: colors.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        order.tableLabel != null && order.tableLabel!.isNotEmpty
                            ? '${order.tableLabel} · ${order.orderCode}'
                            : order.serviceType == ServiceType.takeaway
                            ? '${l10n.orderLabelServiceTakeaway} · ${order.orderCode}'
                            : order.orderCode,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      StatusBadge(
                        label: orderStatusLabel(l10n, order.status),
                        tone: order.status == OrderStatus.completed
                            ? AppTone.success
                            : AppTone.info,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  for (final item in order.items)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.xs / 2,
                      ),
                      child: Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: 2,
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            '${item.itemName} × ${item.quantity}',
                            style: theme.textTheme.bodyMedium,
                          ),
                          Text(
                            orderMoney(
                              BigInt.from(item.lineTotal.minorUnits),
                              currency: detail.currencyCode,
                            ),
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  const Divider(height: AppSpacing.lg),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: 2,
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        l10n.paymentGroupSubtotalLabel,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        orderMoney(
                          BigInt.from(order.totalAmount.minorUnits),
                          currency: detail.currencyCode,
                        ),
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../../reports/domain/entities/report_money.dart';
import '../../../reports/domain/entities/report_page.dart';
import '../../domain/entities/cashbook_records.dart';
import 'cashbook_common.dart';
import 'cashbook_format.dart';

/// A receipt's value with its unit; an UNKNOWN currency gets no unit at all.
String receiptMoney(CashbookStockReceipt receipt) => receipt.currencyUnknown
    ? receipt.totalCost.format(includeCurrency: false)
    : cashbookMoney(receipt.totalCost, receipt.currencyCode);

String receiptRecorded(CashbookStockReceipt receipt) {
  final recorded = receipt.recordedExpenseAmountAllTime;
  return recorded == null ? '—' : cashbookMoney(recorded, receipt.currencyCode);
}

String? receiptRemaining(CashbookStockReceipt receipt) {
  final remaining = receipt.remainingExpenseLimit;
  if (remaining == null) return null;
  final display = remaining.isNegative ? ReportMoney.zero : remaining;
  return cashbookMoney(display, receipt.currencyCode);
}

/// Confirmed stock receipts that can be linked to an expense voucher.
class StockReceiptPickList extends StatelessWidget {
  const StockReceiptPickList({
    super.key,
    required this.page,
    required this.timezone,
    required this.onPick,
  });

  final ReportPage<CashbookStockReceipt> page;
  final String timezone;
  final ValueChanged<CashbookStockReceipt> onPick;

  @override
  Widget build(BuildContext context) {
    if (page.isEmpty) {
      return CashbookEmptyState(
        icon: Icons.inventory_2_outlined,
        message: context.l10n.cashbookReceiptsEmpty,
      );
    }
    return Column(
      children: [
        for (final receipt in page.content)
          _ReceiptRow(
            key: ValueKey(receipt.stockDocumentId),
            receipt: receipt,
            timezone: timezone,
            onTap: receipt.isZeroTotal || receipt.isFullyExpensed
                ? null
                : () => onPick(receipt),
          ),
      ],
    );
  }
}

class _ReceiptRow extends StatelessWidget {
  const _ReceiptRow({
    super.key,
    required this.receipt,
    required this.timezone,
    required this.onTap,
  });

  final CashbookStockReceipt receipt;
  final String timezone;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    final disabled = onTap == null;
    final remaining = receiptRemaining(receipt);
    final warningTone = context.tone(AppTone.warning);
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: AppRadius.smAll,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.xs,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            receipt.documentCode,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: disabled ? colors.onSurfaceVariant : null,
                            ),
                          ),
                          if (!receipt.isZeroTotal && receipt.isFullyExpensed)
                            StatusBadge(
                              label: l10n.cashbookReceiptFullyPaidBadge,
                              tone: AppTone.success,
                            ),
                          if (receipt.currencyUnknown)
                            CashbookBadge.unknownCurrency(colors, l10n),
                        ],
                      ),
                    ),
                    if (!disabled) const Icon(Icons.chevron_right),
                  ],
                ),
                Text(
                  l10n.cashbookReceiptConfirmedLine(
                    receipt.warehouseName,
                    cashbookDate(receipt.confirmedAt, timezone),
                  ),
                  style: muted,
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 16,
                  runSpacing: 4,
                  children: [
                    Text(
                      l10n.cashbookReceiptValuePrefix(receiptMoney(receipt)),
                      style: disabled ? muted : null,
                    ),
                    Text(
                      l10n.cashbookReceiptRecordedPrefix(
                        receiptRecorded(receipt),
                        receipt.linkedPostedExpenseCount,
                      ),
                      style: disabled
                          ? muted
                          : const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    if (!receipt.isZeroTotal && remaining != null)
                      Text(
                        l10n.cashbookReceiptRemainingPrefix(remaining),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: receipt.isFullyExpensed
                              ? colors.onSurfaceVariant
                              : colors.primary,
                        ),
                      ),
                  ],
                ),
                if (receipt.isZeroTotal)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.xs),
                    child: Text(
                      l10n.cashbookReceiptZeroTotalNote,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: warningTone.foreground,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                else if (receipt.isFullyExpensed)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.xs),
                    child: Text(
                      l10n.cashbookReceiptLimitReachedNote,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: warningTone.foreground,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}

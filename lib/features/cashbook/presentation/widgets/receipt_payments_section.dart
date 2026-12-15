import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart' show currentSessionProvider;
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/app_section_card.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../domain/entities/cashbook_enums.dart';
import '../../domain/entities/cashbook_records.dart';
import '../providers/cashbook_providers.dart';
import 'cashbook_format.dart';
import 'expense_detail_dialog.dart';
import 'expense_form_dialog.dart';
import 'stock_receipts_table.dart';

/// Badge showing payment progress of a confirmed stock receipt.
class ReceiptPaymentStatusBadge extends StatelessWidget {
  const ReceiptPaymentStatusBadge({super.key, required this.status});

  final ReceiptPaymentStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return switch (status) {
      ReceiptPaymentStatus.unpaid => StatusBadge(
        label: l10n.cashbookPaymentStatusUnpaid,
        tone: AppTone.warning,
      ),
      ReceiptPaymentStatus.partial => StatusBadge(
        label: l10n.cashbookPaymentStatusPartial,
        tone: AppTone.info,
      ),
      ReceiptPaymentStatus.paid => StatusBadge(
        label: l10n.cashbookReceiptFullyPaidBadge,
        tone: AppTone.success,
      ),
    };
  }
}

/// Payment summary and expense history embedded in a confirmed receipt detail.
class ReceiptPaymentsSection extends ConsumerWidget {
  const ReceiptPaymentsSection({
    super.key,
    required this.stockDocumentId,
    required this.isZeroTotal,
  });

  final String stockDocumentId;
  final bool isZeroTotal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canReconcileCashbookReceipts(session)) {
      return const SizedBox.shrink();
    }
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    if (isZeroTotal) {
      return AppSectionCard(
        key: const ValueKey('receipt-payments-section'),
        title: l10n.cashbookReceiptPaymentsTitle,
        icon: Icons.payments_outlined,
        compact: true,
        child: Text(
          l10n.cashbookReceiptZeroTotalNote,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      );
    }

    final async = ref.watch(stockReceiptPaymentsProvider(stockDocumentId));
    return async.when(
      loading: () => AppSectionCard(
        key: const ValueKey('receipt-payments-section'),
        title: l10n.cashbookReceiptPaymentsTitle,
        icon: Icons.payments_outlined,
        compact: true,
        child: const Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: LinearProgressIndicator(),
        ),
      ),
      error: (error, _) {
        final message = error is Failure ? error.message : l10n.errGenericShort;
        return AppSectionCard(
          key: const ValueKey('receipt-payments-section'),
          title: l10n.cashbookReceiptPaymentsTitle,
          icon: Icons.payments_outlined,
          compact: true,
          child: ErrorBanner(
            message: message,
            actions: [
              RetryButton(
                onPressed: () => ref.invalidate(
                  stockReceiptPaymentsProvider(stockDocumentId),
                ),
              ),
            ],
          ),
        );
      },
      data: (data) {
        if (data == null) return const SizedBox.shrink();
        final receipt = data.receipt;
        final status = receipt.paymentStatus;
        final remaining = receiptRemaining(receipt);
        final canRecord =
            AccessPolicy.canLinkCashbookStockReceipt(session) &&
            !receipt.isZeroTotal &&
            !receipt.isFullyExpensed;
        final muted = theme.textTheme.bodySmall?.copyWith(
          color: colors.onSurfaceVariant,
        );

        return AppSectionCard(
          key: const ValueKey('receipt-payments-section'),
          title: l10n.cashbookReceiptPaymentsTitle,
          icon: Icons.payments_outlined,
          compact: true,
          trailing: status == null
              ? null
              : ReceiptPaymentStatusBadge(status: status),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ResponsiveColumns(
                minColumnWidth: 110,
                maxColumns: 3,
                spacing: AppSpacing.md,
                children: [
                  _MetricTile(
                    label: l10n.cashbookReceiptTotalLabel,
                    value: receiptMoney(receipt),
                  ),
                  _MetricTile(
                    label: l10n.cashbookReceiptPaidLabel,
                    value: receiptRecorded(receipt),
                    caption: receipt.linkedPostedExpenseCount > 0
                        ? '${receipt.linkedPostedExpenseCount}'
                        : null,
                  ),
                  _MetricTile(
                    label: l10n.cashbookReceiptRemainingLabel,
                    value: remaining ?? '—',
                    highlight:
                        receipt.remainingExpenseLimit?.isPositive == true,
                  ),
                ],
              ),
              if (receipt.currencyUnknown) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  l10n.cashbookLegacyReceiptCurrencyNote,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.tertiary,
                  ),
                ),
              ],
              if (canRecord) ...[
                const SizedBox(height: AppSpacing.md),
                Align(
                  alignment: Alignment.centerLeft,
                  child: FilledButton.tonalIcon(
                    key: const ValueKey('receipt-record-expense-btn'),
                    onPressed: () => showExpenseFormDialog(
                      context,
                      prefill: ExpenseFormPrefill(
                        categoryCode: CashbookCategoryCodes.ingredientPurchase,
                        receipt: receipt,
                        amount:
                            receipt.remainingExpenseLimit ?? receipt.totalCost,
                      ),
                    ),
                    icon: const Icon(Icons.add_card_outlined),
                    label: Text(l10n.cashbookRecordExpenseAction),
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              const Divider(height: 1),
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.cashbookReceiptHistoryLabel(data.expenses.length),
                style: theme.textTheme.labelLarge,
              ),
              const SizedBox(height: AppSpacing.sm),
              if (data.expenses.isEmpty)
                Text(l10n.cashbookReceiptPaymentsEmpty, style: muted)
              else
                Column(
                  children: [
                    for (var i = 0; i < data.expenses.length; i++) ...[
                      if (i > 0) const Divider(height: 1),
                      _ReceiptExpenseRow(
                        expense: data.expenses[i],
                        timezone: data.timezone,
                      ),
                    ],
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    this.caption,
    this.highlight = false,
  });

  final String label, value;
  final String? caption;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: highlight ? colors.primary : null,
          ),
        ),
        if (caption != null)
          Text(
            '($caption)',
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}

class _ReceiptExpenseRow extends StatelessWidget {
  const _ReceiptExpenseRow({required this.expense, required this.timezone});

  final CashbookExpense expense;
  final String timezone;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    final detailNote = expense.isVoided
        ? expense.voidReason
        : (expense.payeeName ?? expense.note);

    return InkWell(
      key: ValueKey('receipt-expense-${expense.id}'),
      onTap: () => showExpenseDetailDialog(
        context,
        expenseId: expense.id,
        initial: expense,
      ),
      borderRadius: AppRadius.smAll,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.sm,
          horizontal: AppSpacing.xs,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.xs,
                      children: [
                        Text(
                          cashbookDateTime(expense.expenseAt, timezone),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: expense.isVoided
                                ? colors.onSurfaceVariant
                                : null,
                          ),
                        ),
                        Text(
                          cashbookMoney(expense.amount, expense.currencyCode),
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: expense.isVoided
                                ? colors.onSurfaceVariant
                                : null,
                            decoration: expense.isVoided
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (expense.isVoided)
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.xs),
                      child: StatusBadge(
                        label: l10n.cashbookStatusVoided,
                        tone: AppTone.neutral,
                      ),
                    ),
                  const SizedBox(height: 2),
                  Text(
                    '${cashbookPaymentMethodLabel(expense.paymentMethod, l10n)} · '
                    '${cashbookShortCode(expense.expenseCode)}',
                    style: muted,
                  ),
                  if (detailNote != null && detailNote.trim().isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        detailNote,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: muted,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Icon(
                Icons.chevron_right,
                size: 18,
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

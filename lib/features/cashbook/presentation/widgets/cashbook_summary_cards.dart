import 'package:flutter/material.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../reports/domain/entities/report_money.dart';
import '../../domain/entities/cashbook_records.dart';
import 'cashbook_common.dart';
import 'cashbook_format.dart';
import '../../../../app/theme/app_tokens.dart';

/// Income, expense and their difference. The expense breakdown lines are
/// parts of the total, so they are drawn as sub-rows, never as extra cards.
class CashbookSummaryCards extends StatelessWidget {
  const CashbookSummaryCards({
    super.key,
    required this.summary,
    required this.currency,
  });

  final CashbookSummary summary;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final net = summary.netCashFlowAmount;
    final cards = [
      _KpiCard(
        key: const ValueKey('cashbook-kpi-income'),
        icon: Icons.south_west,
        color: CashbookColors.income(colors),
        label: l10n.cashbookSummaryIncomeTitle,
        value: cashbookMoney(summary.totalIncomeAmount, currency),
        caption: l10n.cashbookSummaryIncomeCaption(summary.incomeEntryCount),
        rows: [
          (
            l10n.cashbookSummarySaleIncome,
            cashbookMoney(summary.saleIncomeAmount, currency),
          ),
        ],
      ),
      _KpiCard(
        key: const ValueKey('cashbook-kpi-expense'),
        icon: Icons.north_east,
        color: CashbookColors.expense(colors),
        label: l10n.cashbookSummaryExpenseTitle,
        value: cashbookMoney(summary.totalExpenseAmount, currency),
        caption: l10n.cashbookSummaryExpenseCaption(summary.expenseEntryCount),
        rows: [
          (
            l10n.cashbookSummaryReceiptExpense,
            cashbookMoney(summary.receiptLinkedExpenseAmount, currency),
          ),
          (
            l10n.cashbookSummaryOtherExpense,
            cashbookMoney(summary.otherExpenseAmount, currency),
          ),
        ],
      ),
      _KpiCard(
        key: const ValueKey('cashbook-kpi-net'),
        icon: Icons.swap_vert,
        color: net.isNegative ? colors.error : colors.primary,
        label: l10n.cashbookSummaryNetTitle,
        value: _signed(net, currency),
        caption: l10n.cashbookSummaryNetCaption,
        tooltip: l10n.cashbookSummaryNetTooltip,
      ),
    ];
    // Phones read it like a ledger: income, expense, then their difference
    // under a rule, in one card.
    if (MediaQuery.sizeOf(context).width < 600) {
      return CashbookCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, card) in cards.indexed) ...[
              if (i > 0)
                Divider(
                  height: AppSpacing.xxl,
                  thickness: i == cards.length - 1 ? 1.5 : 1,
                ),
              card.copyWith(bare: true),
            ],
          ],
        ),
      );
    }
    return ResponsiveColumns(minColumnWidth: 260, children: cards);
  }

  static String _signed(ReportMoney value, String currency) => value.isPositive
      ? '+${cashbookMoney(value, currency)}'
      : cashbookMoney(value, currency);
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    super.key,
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
    required this.caption,
    this.rows = const [],
    this.tooltip,
    this.bare = false,
  });

  /// A section inside the phone's single card: no frame of its own, the
  /// amount beside the label.
  final bool bare;

  _KpiCard copyWith({required bool bare}) => _KpiCard(
    key: key,
    icon: icon,
    color: color,
    label: label,
    value: value,
    caption: caption,
    rows: rows,
    tooltip: tooltip,
    bare: bare,
  );

  final IconData icon;
  final Color color;
  final String label, value, caption;
  final List<(String, String)> rows;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    if (bare) return _bare(context);
    return CashbookCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: AppRadius.buttonAll,
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.titleSmall?.copyWith(color: muted),
                ),
              ),
              if (tooltip != null)
                Tooltip(
                  message: tooltip!,
                  triggerMode: TooltipTriggerMode.tap,
                  child: Icon(Icons.info_outline, size: 18, color: muted),
                ),
            ],
          ),
          const SizedBox(height: 12),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            caption,
            style: theme.textTheme.bodySmall?.copyWith(color: muted),
          ),
          if (rows.isNotEmpty) ...[
            const Divider(height: 20),
            for (final (name, amount) in rows)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: muted,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      amount,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _bare(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: AppRadius.buttonAll,
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Icon(icon, color: color, size: 20),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(label, style: theme.textTheme.titleSmall),
                      ),
                      if (tooltip != null) ...[
                        const SizedBox(width: AppSpacing.xs),
                        Tooltip(
                          message: tooltip!,
                          triggerMode: TooltipTriggerMode.tap,
                          child: Icon(
                            Icons.info_outline,
                            size: 18,
                            color: muted,
                          ),
                        ),
                      ],
                    ],
                  ),
                  Text(
                    caption,
                    style: theme.textTheme.bodySmall?.copyWith(color: muted),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: Text(
                  value,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: color,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
            ),
          ],
        ),
        for (final (name, amount) in rows)
          Padding(
            padding: const EdgeInsets.only(left: 44, top: AppSpacing.xs),
            child: OverflowBar(
              alignment: MainAxisAlignment.spaceBetween,
              overflowAlignment: OverflowBarAlignment.end,
              spacing: AppSpacing.sm,
              children: [
                Text(
                  name,
                  style: theme.textTheme.bodySmall?.copyWith(color: muted),
                ),
                Text(
                  amount,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

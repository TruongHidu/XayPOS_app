import 'package:flutter/material.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../reports/domain/entities/report_money.dart';
import '../../../reports/presentation/widgets/report_kpi_card.dart';
import '../../domain/entities/reference_margin_report.dart';
import 'reference_margin_common.dart';
import 'reference_margin_coverage.dart';
import 'reference_margin_format.dart';

/// Reads in order: data scope, covered result, then the whole completed cohort.
class MarginSummary extends StatelessWidget {
  const MarginSummary({
    super.key,
    required this.value,
    required this.currency,
    required this.layout,
    required this.onExcluded,
  });
  final ReferenceMarginSummary value;
  final String currency;
  final MarginLayout layout;
  final VoidCallback onExcluded;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scale = marginTextScale(context).clamp(1.0, 2.0);
    final negative = value.coveredReferenceMarginAmount.isNegative;
    final covered = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MarginSectionHeader(
          title: l10n.marginSummaryCoveredTitle,
          subtitle: l10n.marginSummaryCoveredSubtitle,
        ),
        ResponsiveColumns(
          minColumnWidth: 220 * scale,
          maxColumns: 4,
          spacing: 12,
          children: [
            ReportKpiCard(
              title: l10n.marginSummaryCoveredNetSales,
              valueText: marginMoney(
                value.coveredNetSalesAmount,
                currency,
                l10n,
              ),
              icon: Icons.sell_outlined,
              secondaryText: l10n.marginSummaryCoveredOrderCount(
                value.fullyCostedOrderCount,
              ),
              tooltip: l10n.marginSummaryCoveredNetSalesTooltip,
            ),
            ReportKpiCard(
              title: l10n.marginSortRefCost,
              valueText: marginMoney(
                value.coveredReferenceCostAmount,
                currency,
                l10n,
              ),
              icon: Icons.inventory_2_outlined,
              color: theme.colorScheme.tertiary,
              tooltip: l10n.marginSummaryRefCostTooltip,
            ),
            ReportKpiCard(
              title: l10n.marginSortRefMargin,
              valueText: marginMoney(
                value.coveredReferenceMarginAmount,
                currency,
                l10n,
              ),
              icon: negative ? Icons.trending_down : Icons.trending_up,
              color: negative ? theme.colorScheme.error : null,
              tooltip: l10n.marginSummaryRefMarginTooltip,
            ),
            ReportKpiCard(
              title: l10n.marginSummaryRefMarginRateTitle,
              valueText: marginPercent(
                value.coveredReferenceMarginPercent,
                l10n,
              ),
              icon: Icons.percent,
              color: negative ? theme.colorScheme.error : null,
              tooltip: l10n.marginSummaryRefMarginRateTooltip,
            ),
          ],
        ),
      ],
    );
    final coverage = MarginCoverageCard(value: value, onExcluded: onExcluded);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (layout == MarginLayout.expanded)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 2, child: coverage),
              const SizedBox(width: 16),
              Expanded(flex: 5, child: covered),
            ],
          )
        else ...[
          coverage,
          const SizedBox(height: 16),
          covered,
        ],
        const SizedBox(height: 20),
        MarginSectionHeader(
          title: l10n.marginSummaryAllCompletedTitle,
          subtitle: l10n.marginSummaryAllCompletedSubtitle,
        ),
        ResponsiveColumns(
          minColumnWidth: 220 * scale,
          maxColumns: 3,
          spacing: 12,
          children: [
            ReportKpiCard.count(
              title: l10n.overviewCompletedOrders,
              count: value.completedOrderCount,
              icon: Icons.receipt_long_outlined,
              color: theme.colorScheme.secondary,
              unit: l10n.overviewOrderUnit,
            ),
            ReportKpiCard(
              title: l10n.marginSortNetSales,
              valueText: marginMoney(value.netSalesAmount, currency, l10n),
              icon: Icons.payments_outlined,
              color: theme.colorScheme.secondary,
              tooltip: l10n.marginSummaryNetSalesTooltip,
            ),
            ReportKpiCard(
              title: l10n.marginSummaryGrossSalesTitle,
              valueText: marginMoney(value.salesAmount, currency, l10n),
              icon: Icons.point_of_sale_outlined,
              color: theme.colorScheme.secondary,
              tooltip: l10n.marginSummaryGrossSalesTooltip,
            ),
          ],
        ),
        const SizedBox(height: 12),
        MarginSectionCard(
          padding: EdgeInsets.zero,
          child: Theme(
            data: theme.copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              key: const PageStorageKey('margin-sales-breakdown'),
              leading: const Icon(Icons.calculate_outlined),
              title: Text(l10n.marginSummarySalesBreakdownTile),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              children: [
                MarginSalesBreakdown(
                  subtotal: value.subtotalAmount,
                  discount: value.discountAmount,
                  tax: value.taxAmount,
                  serviceCharge: value.serviceChargeAmount,
                  netSales: value.netSalesAmount,
                  sales: value.salesAmount,
                  currency: currency,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Subtotal → net sales → sales, using the server totals rather than
/// recomputing them on the client.
class MarginSalesBreakdown extends StatelessWidget {
  const MarginSalesBreakdown({
    super.key,
    required this.subtotal,
    required this.discount,
    required this.tax,
    required this.serviceCharge,
    required this.netSales,
    required this.sales,
    required this.currency,
  });
  final ReportMoney subtotal, discount, tax, serviceCharge, netSales, sales;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MarginAmountRow(
          label: l10n.marginBreakdownSubtotal,
          value: marginMoney(subtotal, currency, l10n),
        ),
        MarginAmountRow(
          label: l10n.marginBreakdownMinusDiscount,
          value: marginMoney(discount, currency, l10n),
        ),
        const Divider(height: 8),
        MarginAmountRow(
          label: l10n.marginBreakdownEqNetSales,
          value: marginMoney(netSales, currency, l10n),
          emphasis: true,
        ),
        MarginAmountRow(
          label: l10n.marginBreakdownPlusTax,
          value: marginMoney(tax, currency, l10n),
        ),
        MarginAmountRow(
          label: l10n.marginBreakdownPlusServiceCharge,
          value: marginMoney(serviceCharge, currency, l10n),
        ),
        const Divider(height: 8),
        MarginAmountRow(
          label: l10n.marginBreakdownEqGrossSales,
          value: marginMoney(sales, currency, l10n),
          emphasis: true,
        ),
      ],
    );
  }
}

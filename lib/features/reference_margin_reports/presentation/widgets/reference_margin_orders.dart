import 'package:flutter/material.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/endless_list_footer.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../reports/domain/entities/report_enums.dart';
import '../../../reports/domain/entities/report_meta.dart';
import '../../../reports/domain/entities/report_money.dart';
import '../../../reports/domain/entities/report_page.dart';
import '../../domain/entities/reference_margin_enums.dart';
import '../../domain/entities/reference_margin_filters.dart';
import '../../domain/entities/reference_margin_report.dart';
import 'reference_margin_common.dart';
import 'reference_margin_format.dart';
import 'reference_margin_order_detail.dart';

class MarginOrdersFilters extends StatelessWidget {
  const MarginOrdersFilters({
    super.key,
    required this.filter,
    required this.busy,
    required this.onCoverage,
    required this.onSort,
    required this.onDirection,
  });
  final ReferenceMarginOrdersFilter filter;
  final bool busy;
  final ValueChanged<CostCoverageFilter> onCoverage;
  final ValueChanged<ReferenceMarginOrderSort> onSort;
  final ValueChanged<ReportSortDirection> onDirection;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final desc = filter.direction == ReportSortDirection.desc;
    final scale = marginTextScale(context).clamp(1.0, 2.0);
    return MarginSectionCard(
      child: Wrap(
        spacing: 16,
        runSpacing: 12,
        crossAxisAlignment: WrapCrossAlignment.end,
        alignment: WrapAlignment.spaceBetween,
        children: [
          Column(
            key: ValueKey(('margin-coverage-filter', filter.costCoverage)),
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.marginCoverageLevelTitle,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final coverage in CostCoverageFilter.values)
                    ChoiceChip(
                      label: Text(marginCoverageFilterLabel(coverage, l10n)),
                      selected: filter.costCoverage == coverage,
                      onSelected: busy ? null : (_) => onCoverage(coverage),
                    ),
                ],
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 240 * scale),
                  child: DropdownButtonFormField<ReferenceMarginOrderSort>(
                    key: ValueKey(('margin-sort', filter.sortBy)),
                    value: filter.sortBy,
                    isExpanded: true,
                    isDense: false,
                    itemHeight: null,
                    decoration: InputDecoration(
                      labelText: l10n.commonSortBy,
                      border: const OutlineInputBorder(),
                    ),
                    items: [
                      for (final sort in ReferenceMarginOrderSort.values)
                        DropdownMenuItem(
                          value: sort,
                          child: Text(marginOrderSortLabel(sort, l10n)),
                        ),
                    ],
                    onChanged: busy
                        ? null
                        : (choice) {
                            if (choice != null) onSort(choice);
                          },
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.outlined(
                key: ValueKey(('margin-direction', filter.direction)),
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                tooltip: desc
                    ? l10n.marginDirectionDescTooltip
                    : l10n.marginDirectionAscTooltip,
                onPressed: busy
                    ? null
                    : () => onDirection(
                        desc
                            ? ReportSortDirection.asc
                            : ReportSortDirection.desc,
                      ),
                icon: Icon(desc ? Icons.arrow_downward : Icons.arrow_upward),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class MarginOrders extends StatelessWidget {
  const MarginOrders({
    super.key,
    required this.value,
    required this.onLoadMore,
    this.loadMoreFailure,
  });
  final ReportEnvelope<ReportPage<ReferenceMarginOrderRow>> value;
  final VoidCallback onLoadMore;
  final String? loadMoreFailure;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final page = value.data;
    final currency = value.meta.currencyCode;
    final scale = marginTextScale(context);
    return MarginSectionCard(
      title: l10n.marginOrdersCardTitle(currency),
      icon: Icons.fact_check_outlined,
      trailing: Text(
        l10n.marginOrdersCountRange(
          page.totalElements,
          value.meta.fromDate.formatDisplay(),
          value.meta.toDate.formatDisplay(),
        ),
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (page.content.isEmpty)
            MarginNotice(message: l10n.marginOrdersEmpty)
          else
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 1000 || scale > 1.4) {
                  return ResponsiveColumns(
                    minColumnWidth: 380 * scale.clamp(1.0, 2.0),
                    maxColumns: 2,
                    spacing: 12,
                    children: [
                      for (final row in page.content) _orderCard(context, row),
                    ],
                  );
                }
                return _table(context);
              },
            ),
          if (page.content.isNotEmpty)
            EndlessListFooter(
              hasMore: page.hasNextPage,
              failureMessage: loadMoreFailure,
              endLabel: l10n.marginOrdersShowingAll(page.totalElements),
              onLoadMore: onLoadMore,
            ),
        ],
      ),
    );
  }

  void _open(BuildContext context, ReferenceMarginOrderRow row) =>
      showMarginOrderDetail(context, row: row, meta: value.meta);

  Widget _money(
    BuildContext context,
    ReportMoney? amount, {
    bool margin = false,
  }) {
    final theme = Theme.of(context);
    return Text(
      marginMoney(amount, value.meta.currencyCode, context.l10n),
      textAlign: TextAlign.right,
      style: TextStyle(
        fontWeight: margin ? FontWeight.w600 : null,
        fontStyle: amount == null ? FontStyle.italic : null,
        color: amount == null
            ? theme.colorScheme.outline
            : margin && amount.isNegative
            ? theme.colorScheme.error
            : null,
      ),
    );
  }

  Widget _table(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final page = value.data;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        key: const ValueKey('margin-orders-table'),
        showCheckboxColumn: false,
        columnSpacing: 20,
        headingRowHeight: 56,
        dataRowMinHeight: 64,
        dataRowMaxHeight: 120,
        headingTextStyle: theme.textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.bold,
        ),
        columns: [
          DataColumn(label: Text(l10n.marginColOrderCompleted)),
          DataColumn(label: Text(l10n.marginColServiceSource)),
          DataColumn(label: Text(l10n.marginSortNetSales), numeric: true),
          DataColumn(label: Text(l10n.marginColCost), numeric: true),
          DataColumn(label: Text(l10n.marginSortRefMargin), numeric: true),
          DataColumn(label: Text(l10n.marginColMarginRate), numeric: true),
          DataColumn(label: Text(l10n.marginColCoverage)),
          const DataColumn(label: Text('')),
        ],
        rows: [
          for (final row in page.content)
            DataRow(
              onSelectChanged: (_) => _open(context, row),
              cells: [
                DataCell(
                  SizedBox(
                    width: 210,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          row.orderCode,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          marginTimestamp(row.completedAt, value.meta.timezone),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                DataCell(
                  SizedBox(
                    width: 120,
                    child: Text(
                      '${marginServiceLabel(row.serviceType, l10n)}\n${marginSourceChannelLabel(row.sourceChannel, l10n)}',
                    ),
                  ),
                ),
                DataCell(_money(context, row.netSalesAmount)),
                DataCell(_money(context, row.referenceCostAmount)),
                DataCell(
                  _money(context, row.referenceMarginAmount, margin: true),
                ),
                DataCell(Text(marginPercent(row.referenceMarginPercent, l10n))),
                DataCell(
                  SizedBox(
                    width: 220,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MarginCoverageChip(status: row.costCoverageStatus),
                        if (row.costIssues.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              row.costIssues
                                  .map((issue) => marginIssueLabel(issue, l10n))
                                  .join('; '),
                              style: theme.textTheme.bodySmall,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                DataCell(
                  TextButton(
                    style: TextButton.styleFrom(
                      minimumSize: const Size(48, 48),
                    ),
                    onPressed: () => _open(context, row),
                    child: Text(l10n.staffActionDetail),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _orderCard(BuildContext context, ReferenceMarginOrderRow row) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    Widget cell(String label, Widget child) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 2),
        child,
      ],
    );
    return MarginSectionCard(
      key: ValueKey(('margin-order', row.orderId)),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 6,
            children: [
              Text(
                row.orderCode,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              MarginCoverageChip(status: row.costCoverageStatus),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '${marginTimestamp(row.completedAt, value.meta.timezone)} · ${marginServiceLabel(row.serviceType, l10n)} · ${marginSourceChannelLabel(row.sourceChannel, l10n)}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          ResponsiveColumns(
            minColumnWidth: 130 * marginTextScale(context).clamp(1.0, 2.0),
            maxColumns: 4,
            spacing: 12,
            children: [
              cell(l10n.marginSortNetSales, _money(context, row.netSalesAmount)),
              cell(
                l10n.marginSortRefCost,
                _money(context, row.referenceCostAmount),
              ),
              cell(
                l10n.marginSortRefMargin,
                _money(context, row.referenceMarginAmount, margin: true),
              ),
              cell(
                l10n.marginColMarginRate,
                Text(
                  marginPercent(row.referenceMarginPercent, l10n),
                  style: TextStyle(
                    fontStyle: row.referenceMarginPercent == null
                        ? FontStyle.italic
                        : null,
                    color: row.referenceMarginPercent == null
                        ? theme.colorScheme.outline
                        : null,
                  ),
                ),
              ),
            ],
          ),
          if (row.costIssues.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final issue in row.costIssues)
                  Chip(
                    visualDensity: VisualDensity.compact,
                    avatar: Icon(
                      Icons.report_gmailerrorred_outlined,
                      size: 16,
                      color: theme.colorScheme.tertiary,
                    ),
                    label: Text(marginIssueLabel(issue, l10n)),
                  ),
              ],
            ),
          ],
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
              onPressed: () => _open(context, row),
              icon: const Icon(Icons.info_outline),
              label: Text(l10n.marginReconcileDetailBtn),
            ),
          ),
        ],
      ),
    );
  }
}

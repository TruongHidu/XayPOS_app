import 'package:flutter/material.dart';

import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/endless_list_footer.dart';
import '../../domain/entities/report_enums.dart';
import '../../domain/entities/report_page.dart';
import '../../domain/entities/top_item_report_row.dart';
import '../../../../app/theme/app_tokens.dart';

class TopItemsTable extends StatelessWidget {
  final ReportPage<TopItemReportRow> page;
  final String currencyCode;
  final TopItemSortBy sortBy;
  final ReportSortDirection direction;
  final ValueChanged<TopItemSortBy> onSortByChanged;
  final VoidCallback onToggleDirection;
  final VoidCallback onLoadMore;
  final String? loadMoreFailure;

  const TopItemsTable({
    super.key,
    required this.page,
    required this.currencyCode,
    required this.sortBy,
    required this.direction,
    required this.onSortByChanged,
    required this.onToggleDirection,
    required this.onLoadMore,
    this.loadMoreFailure,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isMobile = MediaQuery.sizeOf(context).width < 700;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Controls header
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 8,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.emoji_events_outlined,
                      size: 22,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      l10n.reportTopItemsTitle(currencyCode),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    // Sort By Dropdown
                    DropdownButton<TopItemSortBy>(
                      value: sortBy,
                      items: [
                        DropdownMenuItem(
                          value: TopItemSortBy.itemSalesAmount,
                          child: Text(l10n.reportTopItemsSortSales),
                        ),
                        DropdownMenuItem(
                          value: TopItemSortBy.quantity,
                          child: Text(l10n.reportTopItemsSortQty),
                        ),
                      ],
                      onChanged: (val) {
                        if (val != null) onSortByChanged(val);
                      },
                    ),
                    // Direction toggle, named in words as well as by the arrow.
                    Tooltip(
                      message: direction == ReportSortDirection.desc
                          ? l10n.reportTopItemsDescTooltip
                          : l10n.reportTopItemsAscTooltip,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 48),
                        ),
                        icon: Icon(
                          direction == ReportSortDirection.desc
                              ? Icons.arrow_downward
                              : Icons.arrow_upward,
                          size: 18,
                        ),
                        label: Text(
                          direction == ReportSortDirection.desc
                              ? l10n.commonDescending
                              : l10n.commonAscending,
                        ),
                        onPressed: onToggleDirection,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Content
            if (page.content.isEmpty)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 40),
                alignment: Alignment.center,
                child: Text(
                  l10n.reportTopItemsEmpty,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.outline,
                  ),
                ),
              )
            else if (isMobile)
              _buildMobileList(context, theme)
            else
              _buildDesktopTable(context, theme),

            if (page.content.isNotEmpty)
              EndlessListFooter(
                hasMore: page.hasNextPage,
                failureMessage: loadMoreFailure,
                endLabel: l10n.reportTopItemsShowingAll(page.totalElements),
                onLoadMore: onLoadMore,
              ),

            const SizedBox(height: 8),
            // Disclaimer
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.4,
                ),
                borderRadius: AppRadius.smAll,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 16,
                    color: theme.colorScheme.outline,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.reportTopItemsDisclaimer,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.outline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopTable(BuildContext context, ThemeData theme) {
    final l10n = context.l10n;
    const startRank = 1;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: [
          const DataColumn(label: Text('#')),
          DataColumn(label: Text(l10n.reportTopItemsColName)),
          DataColumn(label: Text(l10n.reportTopItemsColUnit)),
          DataColumn(label: Text(l10n.reportTopItemsColQty), numeric: true),
          DataColumn(label: Text(l10n.reportTopItemsColSales), numeric: true),
          DataColumn(
            label: Text(l10n.reportTopItemsColOrderCount),
            numeric: true,
          ),
        ],
        rows: page.content.asMap().entries.map((entry) {
          final index = entry.key;
          final row = entry.value;
          final rank = startRank + index;

          return DataRow(
            key: ValueKey(row.rowKey),
            cells: [
              DataCell(
                Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: rank <= 3
                        ? theme.colorScheme.primaryContainer
                        : theme.colorScheme.surfaceContainerHighest,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$rank',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: rank <= 3
                          ? theme.colorScheme.onPrimaryContainer
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
              DataCell(
                Text(
                  row.snapshotItemName,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              DataCell(Text(row.unit)),
              DataCell(Text(row.formattedQuantity)),
              DataCell(
                Text(
                  row.itemSalesAmount.formatted,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              DataCell(
                Text(l10n.reportTopItemsOrderCountVal(row.completedOrderCount)),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  /// Rank, name and amount on one line, what was sold below, then a thin
  /// bar comparing the amount with the best seller loaded (picture only).
  Widget _buildMobileList(BuildContext context, ThemeData theme) {
    final l10n = context.l10n;
    final colors = theme.colorScheme;
    final top = page.content
        .map((row) => row.itemSalesAmount.minorUnits)
        .fold(BigInt.zero, (a, b) => a > b ? a : b);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, row) in page.content.indexed) ...[
          if (index > 0) const Divider(height: AppSpacing.xl),
          Row(
            key: ValueKey(row.rowKey),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: index < 3
                    ? colors.primaryContainer
                    : colors.surfaceContainerHighest,
                child: Text(
                  '${index + 1}',
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: index < 3
                        ? colors.onPrimaryContainer
                        : colors.onSurfaceVariant,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    OverflowBar(
                      alignment: MainAxisAlignment.spaceBetween,
                      overflowAlignment: OverflowBarAlignment.end,
                      spacing: AppSpacing.sm,
                      children: [
                        Text(
                          row.snapshotItemName,
                          style: theme.textTheme.titleSmall,
                        ),
                        Text(
                          row.itemSalesAmount.formatted,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.reportTopItemsMobileSold(
                        row.formattedQuantity,
                        row.unit,
                        row.completedOrderCount,
                      ),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    ExcludeSemantics(
                      child: ClipRRect(
                        borderRadius: AppRadius.pillAll,
                        child: LinearProgressIndicator(
                          value: top == BigInt.zero
                              ? 0
                              : row.itemSalesAmount.minorUnits / top,
                          minHeight: 4,
                          color: colors.primary.withValues(alpha: 0.45),
                          backgroundColor: colors.surfaceContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

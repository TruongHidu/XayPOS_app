import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/endless_list_footer.dart';
import '../../../../app/providers.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../../core/values/item_type.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../domain/entities/inventory_entities.dart';
import '../../domain/entities/inventory_quantity.dart';
import 'inventory_widgets.dart';
import 'inventory_threshold_dialog.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../app/theme/app_status_colors.dart';

class InventoryBalanceList extends ConsumerWidget {
  const InventoryBalanceList({
    super.key,
    required this.target,
    this.warehouseActive,
  });
  final BalanceListTarget target;
  final bool? warehouseActive;
  Future<void> _open(
    BuildContext context,
    WidgetRef ref,
    InventoryBalance row,
    bool edit,
  ) async {
    final result = await showInventoryDialog<bool>(
      context,
      ref,
      permission: edit ? 'INVENTORY_THRESHOLD_UPDATE' : 'INVENTORY_VIEW',
      child: InventoryThresholdDialog(
        warehouseId: row.warehouseId,
        ingredientId: row.stockItemId,
        edit: edit,
      ),
    );
    if (context.mounted && result == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.invThresholdUpdated)),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = ref.watch(inventoryBalancesProvider(target)), q = c.query;
    Widget badges(InventoryBalance row, {bool table = false}) => Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        if (table && row.itemType == ItemType.menuItem)
          InventoryBadge(inventoryItemTypeLabel(row.itemType, l10n)),
        if (row.lowStock) InventoryBadge(l10n.invBadgeLowStock, warning: true),
        if (row.minQuantity == InventoryQuantity.zero)
          InventoryBadge(l10n.invBadgeAlertDisabled),
        if (!row.lowStock && row.minQuantity != InventoryQuantity.zero)
          InventoryBadge(l10n.invBadgeInThreshold, positive: true),
        if (!row.configured) InventoryBadge(l10n.invBadgeNotConfigured),
        if (!row.ingredientActive) InventoryBadge(l10n.invBadgeItemInactive),
      ],
    );
    Widget actions(InventoryBalance row) => Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        TextButton(
          onPressed: () => _open(context, ref, row, false),
          child: Text(l10n.invDetail),
        ),
        if (c.can('INVENTORY_THRESHOLD_UPDATE'))
          OutlinedButton(
            onPressed: warehouseActive == false
                ? null
                : () => _open(context, ref, row, true),
            child: Text(l10n.invEditThreshold),
          ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (warehouseActive == false)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(l10n.invWarehouseInactiveReadOnly),
          ),
        InventoryFilters(
          identity: c,
          listenable: c,
          search: q.q,
          onSearch: c.search,
          active: () => c.query.ingredientActive,
          onActive: (v) => c.filter(active: v),
          sortBy: () => c.query.sortBy,
          direction: () => c.query.direction,
          sorts: {
            'ingredientName': l10n.invSortItemName,
            'sku': l10n.invSku,
            'quantity': l10n.invQuantity,
            'minQuantity': l10n.invThreshold,
            'updatedAt': l10n.invSortUpdatedAt,
          },
          onSort: (v) => c.filter(active: c.query.ingredientActive, sortBy: v),
          onDirection: (v) =>
              c.filter(active: c.query.ingredientActive, direction: v),
        ),
        const SizedBox(height: 16),
        LoadingStrip(loading: c.loading),
        InventoryFailurePanel(
          failure: c.failure,
          retry: c.loading ? null : c.load,
        ),
        if (c.failure != null && c.hasLoaded)
          Text(l10n.invKeepingPreviousBalance),
        if (c.loading && !c.hasLoaded) const ListSkeleton(height: 180),
        if (c.hasLoaded && c.rows.isEmpty && c.failure == null)
          EmptyState(
            icon: Icons.inventory_2_outlined,
            message: target.lowStock
                ? l10n.invEmptyLowStock
                : l10n.invEmptyBalances,
          ),
        LayoutBuilder(
          builder: (context, constraints) {
            final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
            if (constraints.maxWidth >= 1100 && scale <= 1.3) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: constraints.maxWidth),
                  child: DataTable(
                    columnSpacing: 20,
                    dataRowMinHeight: 90,
                    dataRowMaxHeight: 112,
                    headingRowColor: WidgetStatePropertyAll(
                      Theme.of(context).colorScheme.surfaceContainerLow,
                    ),
                    columns: [
                      DataColumn(label: Text(l10n.invItemCol)),
                      if (target.lowStock)
                        DataColumn(label: Text(l10n.invWarehouseCol)),
                      DataColumn(label: Text(l10n.invInStockCol), numeric: true),
                      DataColumn(
                        label: Text(l10n.invReservedCol),
                        numeric: true,
                      ),
                      DataColumn(
                        label: Text(l10n.invAvailableCol),
                        numeric: true,
                      ),
                      DataColumn(label: Text(l10n.invThreshold), numeric: true),
                      DataColumn(label: Text(l10n.invStatus)),
                      DataColumn(label: Text(l10n.invActionsCol)),
                    ],
                    rows: [
                      for (final row in c.rows)
                        DataRow(
                          key: ValueKey('balance-${row.key}'),
                          color: row.lowStock
                              ? const WidgetStatePropertyAll(
                                  AppColors.warningTint,
                                )
                              : null,
                          cells: [
                            DataCell(
                              SizedBox(
                                width: 210,
                                child: Tooltip(
                                  message: row.ingredientName,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        row.ingredientName,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(
                                        row.ingredientSku ?? '—',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            if (target.lowStock)
                              DataCell(Text(row.warehouseCode)),
                            DataCell(
                              Text(inventoryAmount(row.quantity, row.baseUnit)),
                            ),
                            DataCell(
                              Text(
                                inventoryAmount(
                                  row.reservedQuantity,
                                  row.baseUnit,
                                ),
                              ),
                            ),
                            DataCell(
                              Text(
                                inventoryAmount(
                                  row.availableQuantity,
                                  row.baseUnit,
                                ),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            DataCell(
                              Text(
                                inventoryAmount(row.minQuantity, row.baseUnit),
                              ),
                            ),
                            DataCell(
                              SizedBox(
                                width: 220,
                                child: badges(row, table: true),
                              ),
                            ),
                            DataCell(SizedBox(width: 240, child: actions(row))),
                          ],
                        ),
                    ],
                  ),
                ),
              );
            }
            return ResponsiveColumns(
              minColumnWidth: 330 * scale.clamp(1, 1.5),
              maxColumns: 3,
              spacing: 12,
              children: [
                for (final row in c.rows)
                  _BalanceCard(
                    key: ValueKey('balance-${row.key}'),
                    row: row,
                    showWarehouse: target.lowStock,
                    badges: badges(row),
                    onOpen: () => _open(context, ref, row, false),
                    canEdit: c.can('INVENTORY_THRESHOLD_UPDATE'),
                    onEdit: warehouseActive == false
                        ? null
                        : () => _open(context, ref, row, true),
                  ),
              ],
            );
          },
        ),
        if (c.hasLoaded && c.rows.isNotEmpty)
          EndlessListFooter(
            hasMore: c.hasMore,
            failureMessage: c.endless.failure?.message,
            endLabel: l10n.invEndItems(c.totalElements),
            onLoadMore: c.loadMore,
          ),
      ],
    );
  }
}

/// What a kitchen needs at a glance: how much can still be used, and how close
/// that is to the alert threshold. Tapping the card opens the details.
class _BalanceCard extends StatelessWidget {
  const _BalanceCard({
    super.key,
    required this.row,
    required this.showWarehouse,
    required this.badges,
    required this.onOpen,
    required this.canEdit,
    this.onEdit,
  });

  final InventoryBalance row;
  final bool showWarehouse;
  final Widget badges;
  final VoidCallback onOpen;

  /// Shows "Sửa ngưỡng"; [onEdit] null keeps it disabled (a stopped
  /// warehouse).
  final bool canEdit;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    final tracked = row.minQuantity != InventoryQuantity.zero;
    final tone = context.tone(row.lowStock ? AppTone.warning : AppTone.success);
    final unit = row.baseUnit;
    final subtitle = [
      inventoryItemTypeLabel(row.itemType, l10n),
      if (showWarehouse) l10n.invWarehousePrefix(row.warehouseCode),
    ].join(' · ');
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      color: row.lowStock ? tone.background : colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mdAll,
        side: BorderSide(
          color: row.lowStock ? tone.border : colors.outlineVariant,
        ),
      ),
      child: InkWell(
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          row.ingredientName,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(subtitle, style: muted),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(l10n.invAvailableCol, style: muted),
                        Text(
                          inventoryAmount(row.availableQuantity, unit),
                          textAlign: TextAlign.end,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: tracked ? tone.foreground : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (tracked) ...[
                const SizedBox(height: AppSpacing.sm),
                ExcludeSemantics(
                  child: ClipRRect(
                    borderRadius: AppRadius.pillAll,
                    child: LinearProgressIndicator(
                      // Full at twice the threshold, half-way at the threshold.
                      value:
                          (row.availableQuantity.scaled /
                                  (row.minQuantity.scaled * 2))
                              .clamp(0.0, 1.0),
                      minHeight: 6,
                      color: tone.foreground,
                      backgroundColor: colors.surfaceContainerHighest,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.sm),
              // One line for the rest of the numbers.
              Text(
                tracked
                    ? l10n.invBalanceSummaryWithThreshold(
                        inventoryAmount(row.quantity, unit),
                        inventoryAmount(row.reservedQuantity, unit),
                        inventoryAmount(row.minQuantity, unit),
                      )
                    : l10n.invBalanceSummaryNoThreshold(
                        inventoryAmount(row.quantity, unit),
                        inventoryAmount(row.reservedQuantity, unit),
                      ),
                style: muted,
              ),
              const SizedBox(height: AppSpacing.sm),
              // Side by side when they fit; the button drops under the badges
              // on a narrow phone or with large text.
              SizedBox(
                width: double.infinity,
                child: OverflowBar(
                  alignment: MainAxisAlignment.spaceBetween,
                  overflowAlignment: OverflowBarAlignment.end,
                  spacing: AppSpacing.sm,
                  overflowSpacing: AppSpacing.sm,
                  children: [
                    badges,
                    if (canEdit)
                      OutlinedButton.icon(
                        onPressed: onEdit,
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        label: Text(l10n.invEditThreshold),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

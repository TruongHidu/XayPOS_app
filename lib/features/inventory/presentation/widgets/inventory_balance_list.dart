import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Đã cập nhật ngưỡng tồn.')));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = ref.watch(inventoryBalancesProvider(target)), q = c.query;
    Widget badges(InventoryBalance row, {bool table = false}) => Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        if (table && row.itemType == ItemType.menuItem)
          InventoryBadge(row.itemType.label),
        if (row.lowStock) const InventoryBadge('Tồn thấp', warning: true),
        if (row.minQuantity == InventoryQuantity.zero)
          const InventoryBadge('Đã tắt cảnh báo'),
        if (!row.lowStock && row.minQuantity != InventoryQuantity.zero)
          const InventoryBadge('Trong ngưỡng', positive: true),
        if (!row.configured) const InventoryBadge('Chưa cấu hình'),
        if (!row.ingredientActive)
          const InventoryBadge('Hàng hóa ngừng hoạt động'),
      ],
    );
    Widget actions(InventoryBalance row) => Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        TextButton(
          onPressed: () => _open(context, ref, row, false),
          child: const Text('Chi tiết'),
        ),
        if (c.can('INVENTORY_THRESHOLD_UPDATE'))
          OutlinedButton(
            onPressed: warehouseActive == false
                ? null
                : () => _open(context, ref, row, true),
            child: const Text('Sửa ngưỡng'),
          ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (warehouseActive == false)
          const Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: Text(
              'Kho đã ngừng hoạt động. Bạn vẫn có thể xem số dư tồn.',
            ),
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
          sorts: const {
            'ingredientName': 'Tên hàng hóa',
            'sku': 'SKU',
            'quantity': 'Số lượng',
            'minQuantity': 'Ngưỡng',
            'updatedAt': 'Cập nhật',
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
          const Text(
            'Đang giữ dữ liệu lần tải trước. Tải lại để kiểm tra số dư mới nhất.',
          ),
        if (c.loading && !c.hasLoaded) const ListSkeleton(height: 180),
        if (c.hasLoaded && c.rows.isEmpty && c.failure == null)
          EmptyState(
            icon: Icons.inventory_2_outlined,
            message: target.lowStock
                ? 'Không có dòng tồn thấp phù hợp.'
                : 'Chưa có hàng hóa phù hợp đang theo dõi tồn trong kho này.',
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
                      const DataColumn(label: Text('Hàng hóa')),
                      if (target.lowStock) const DataColumn(label: Text('Kho')),
                      const DataColumn(label: Text('Trong kho'), numeric: true),
                      const DataColumn(label: Text('Đang giữ'), numeric: true),
                      const DataColumn(
                        label: Text('Có thể dùng'),
                        numeric: true,
                      ),
                      const DataColumn(label: Text('Ngưỡng'), numeric: true),
                      const DataColumn(label: Text('Trạng thái')),
                      const DataColumn(label: Text('Thao tác')),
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
            endLabel: 'Đã hiển thị tất cả ${c.totalElements} hàng hóa',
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
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    final tracked = row.minQuantity != InventoryQuantity.zero;
    final tone = context.tone(row.lowStock ? AppTone.warning : AppTone.success);
    final unit = row.baseUnit;
    final subtitle = [
      row.itemType.label,
      if (showWarehouse) 'Kho: ${row.warehouseCode}',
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
                        Text('Có thể dùng', style: muted),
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
                'Trong kho ${inventoryAmount(row.quantity, unit)} · '
                'Đang giữ ${inventoryAmount(row.reservedQuantity, unit)} · '
                '${tracked ? 'Cảnh báo khi dưới ${inventoryAmount(row.minQuantity, unit)}' : 'Chưa đặt ngưỡng cảnh báo'}',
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
                        label: const Text('Sửa ngưỡng'),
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

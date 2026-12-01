import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/endless_list_footer.dart';
import '../../../../app/providers.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../domain/entities/inventory_entities.dart';
import '../controllers/inventory_events.dart';
import '../controllers/warehouse_list_controller.dart';
import 'inventory_widgets.dart';
import 'warehouse_form.dart';
import 'warehouse_action_dialog.dart';

class WarehouseList extends ConsumerWidget {
  const WarehouseList({super.key});
  Future<void> _open(
    BuildContext context,
    WidgetRef ref,
    Warehouse row,
    String action,
  ) async {
    final permission = action == 'edit'
        ? 'WAREHOUSE_UPDATE'
        : action == 'delete'
        ? 'WAREHOUSE_DELETE'
        : const {'enable', 'disable', 'default'}.contains(action)
        ? 'WAREHOUSE_UPDATE'
        : 'INVENTORY_VIEW';
    final result = await showInventoryDialog<Object?>(
      context,
      ref,
      permission: permission,
      child: action == 'edit'
          ? WarehouseForm(id: row.id)
          : WarehouseActionDialog(
              id: row.id,
              action: switch (action) {
                'enable' => WarehouseAction.enable,
                'disable' => WarehouseAction.disable,
                'default' => WarehouseAction.makeDefault,
                'delete' => WarehouseAction.delete,
                _ => null,
              },
            ),
    );
    if (context.mounted && result != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.invWarehouseUpdated)),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = ref.watch(warehouseListProvider), q = c.query;
    Widget actions(Warehouse row) => PopupMenuButton<String>(
      tooltip: l10n.invWarehouseActionsTooltip(row.name),
      enabled: !c.events.pending(InventoryEvents.warehouseKey(row.id)),
      onSelected: (action) => _open(context, ref, row, action),
      itemBuilder: (_) => [
        PopupMenuItem(value: 'view', child: Text(l10n.invViewDetails)),
        if (c.can('WAREHOUSE_UPDATE')) ...[
          PopupMenuItem(value: 'edit', child: Text(l10n.invEditInfo)),
          PopupMenuItem(
            value: row.active ? 'disable' : 'enable',
            enabled: !row.isDefault,
            child: Text(
              row.active ? l10n.invWarehouseDisable : l10n.invWarehouseEnable,
            ),
          ),
          PopupMenuItem(
            value: 'default',
            enabled: row.active && !row.isDefault,
            child: Text(l10n.invWarehouseMakeDefault),
          ),
        ],
        if (c.can('WAREHOUSE_DELETE'))
          PopupMenuItem(
            value: 'delete',
            enabled: !row.isDefault,
            child: Text(l10n.invWarehouseDelete),
          ),
      ],
    );
    Widget badges(Warehouse row) => Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        InventoryBadge(
          row.active ? l10n.invActiveBadge : l10n.invInactiveBadge,
          positive: row.active,
        ),
        if (row.isDefault)
          InventoryBadge(l10n.invDefaultBadge, positive: true),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InventoryFilters(
          identity: c,
          listenable: c,
          search: q.q,
          onSearch: c.search,
          active: () => c.query.active,
          warehouses: true,
          onActive: (v) => c.filter(active: v),
          sortBy: () => c.query.sortBy,
          direction: () => c.query.direction,
          sorts: {
            'createdAt': l10n.invSortCreatedAt,
            'name': l10n.invWarehouseNameField,
            'code': l10n.invWarehouseCodeField,
            'updatedAt': l10n.invSortUpdatedAt,
          },
          onSort: (v) => c.filter(active: c.query.active, sortBy: v),
          onDirection: (v) => c.filter(active: c.query.active, direction: v),
        ),
        const SizedBox(height: 16),
        LoadingStrip(loading: c.loading),
        InventoryFailurePanel(
          failure: c.failure,
          retry: c.loading ? null : c.load,
        ),
        if (c.failure != null && c.hasLoaded)
          Text(l10n.invKeepingPreviousDataReconcile),
        if (c.hasLoaded && c.rows.isEmpty && c.failure == null)
          EmptyState(
            icon: Icons.warehouse_outlined,
            message: l10n.invNoMatchingWarehouses,
          ),
        LayoutBuilder(
          builder: (context, constraints) {
            final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
            if (constraints.maxWidth >= 1000 && scale <= 1.3) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: constraints.maxWidth),
                  child: DataTable(
                    headingRowColor: WidgetStatePropertyAll(
                      Theme.of(context).colorScheme.surfaceContainerLow,
                    ),
                    columns: [
                      DataColumn(label: Text(l10n.invWarehouseCodeField)),
                      DataColumn(label: Text(l10n.invWarehouseNameField)),
                      DataColumn(label: Text(l10n.invStatus)),
                      DataColumn(label: Text(l10n.invActionsCol)),
                    ],
                    dataRowMinHeight: 76,
                    dataRowMaxHeight: 110,
                    rows: [
                      for (final row in c.rows)
                        DataRow(
                          key: ValueKey('warehouse-${row.id}'),
                          cells: [
                            DataCell(Text(row.code)),
                            DataCell(
                              SizedBox(
                                width: 280,
                                child: Tooltip(
                                  message: row.name,
                                  child: Text(
                                    row.name,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ),
                            DataCell(badges(row)),
                            DataCell(actions(row)),
                          ],
                        ),
                    ],
                  ),
                ),
              );
            }
            return ResponsiveColumns(
              minColumnWidth: 300 * scale.clamp(1, 1.5),
              maxColumns: 3,
              spacing: 12,
              children: [
                for (final row in c.rows)
                  Card(
                    key: ValueKey('warehouse-${row.id}'),
                    margin: EdgeInsets.zero,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      row.name,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleMedium,
                                    ),
                                    Text(row.code),
                                  ],
                                ),
                              ),
                              actions(row),
                            ],
                          ),
                          const SizedBox(height: 12),
                          badges(row),
                          const SizedBox(height: 12),
                          TextButton.icon(
                            onPressed: () => _open(context, ref, row, 'view'),
                            icon: const Icon(Icons.info_outline),
                            label: Text(l10n.invViewDetails),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        if (c.hasLoaded && c.rows.isNotEmpty)
          EndlessListFooter(
            hasMore: c.hasMore,
            failureMessage: c.endless.failure?.message,
            endLabel: l10n.invEndWarehouses(c.totalElements),
            onLoadMore: c.loadMore,
          ),
      ],
    );
  }
}

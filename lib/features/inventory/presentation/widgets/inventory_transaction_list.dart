import 'package:flutter/material.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../../core/ui/formatters/local_date.dart';
import '../../../../core/ui/widgets/endless_list_footer.dart';
import '../../../../core/ui/widgets/filter_panel_button.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../domain/entities/stock_document.dart';
import '../../domain/entities/stock_queries.dart';
import 'inventory_widgets.dart';
import 'stock_widgets.dart';
import 'stock_ingredient_picker.dart';
import 'warehouse_picker.dart';

class InventoryTransactionList extends ConsumerWidget {
  const InventoryTransactionList({
    super.key,
    this.target = const StockHistoryTarget(),
  });
  final StockHistoryTarget target;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = ref.watch(inventoryTransactionsProvider(target)), q = c.query;
    final canOpenOrder = AccessPolicy.canOrders(
      ref.watch(currentSessionProvider),
      'ORDER_VIEW',
    );
    String price(InventoryTransaction row) =>
        row.unitCost == null ? l10n.invUnpriced : stockDisplay(row.unitCost!);
    String shortId(String id) => id.length > 16
        ? '${id.substring(0, 8)}…${id.substring(id.length - 6)}'
        : id;
    Widget origin(InventoryTransaction row) =>
        row.source == InventoryTransactionSource.stockDocument
        ? TextButton(
            onPressed: () => context.push(stockDetailLocation(row.documentId!)),
            child: Text(row.documentCode!),
          )
        : SizedBox(
            width: 240,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Tooltip(
                  message: l10n.invOrderOrigin(row.orderId!, row.orderItemId!),
                  child: Text(
                    l10n.invOrderOrigin(
                      shortId(row.orderId!),
                      shortId(row.orderItemId!),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (canOpenOrder)
                  TextButton(
                    onPressed: () => context.push(
                      '/app/orders/${Uri.encodeComponent(row.orderId!)}',
                    ),
                    child: Text(l10n.invViewOrder),
                  ),
              ],
            ),
          );
    Widget change(InventoryTransaction row) => InventoryBadge(
      '${row.change.negative ? '' : '+'}${stockDisplay(row.change)} ${row.unit}',
      warning: row.change.negative,
      positive: !row.change.negative,
    );
    String name(String id, String fallback) => c.names[id] ?? fallback;
    int activeFilters() {
      final q = c.query;
      return [
        q.warehouseId != null,
        q.ingredientId != null,
        q.dates != null,
        q.source != null,
        q.type != null,
        q.direction != 'desc',
      ].where((active) => active).length;
    }

    final filtered =
        activeFilters() > 0 ||
        q.documentId != null ||
        q.orderId != null ||
        q.orderItemId != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            FilterPanelButton(
              listenable: c,
              title: l10n.invFilterTransactions,
              onRefresh: c.load,
              activeCount: activeFilters,
              onClear: () => c.filter(const InventoryTransactionQuery()),
              filters: () {
                final q = c.query;
                return [
                  OutlinedButton.icon(
                    onPressed: () async {
                      final row = await chooseInventoryWarehouse(context, ref);
                      if (context.mounted && row != null && c.current) {
                        c.names[row.id] = '${row.name} · ${row.code}';
                        c.filter(
                          c.query.copyWith(
                            warehouseId: () => row.id,
                            ingredientId: () => null,
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.warehouse_outlined),
                    label: Text(
                      q.warehouseId == null
                          ? l10n.invAllWarehouses
                          : l10n.invWarehousePrefix(
                              name(q.warehouseId!, l10n.invSelectedFallback),
                            ),
                    ),
                  ),
                  Tooltip(
                    message: q.warehouseId == null
                        ? l10n.invSelectWarehouseFirstTooltip
                        : '',
                    child: OutlinedButton.icon(
                      onPressed: q.warehouseId == null
                          ? null
                          : () async {
                              // Viewing the ledger must not require a mutation or ingredient permission.
                              final row = await showInventoryDialog(
                                context,
                                ref,
                                child: StockIngredientPicker(
                                  warehouseId: q.warehouseId!,
                                  type: StockDocumentType.issue,
                                  excluded: const {},
                                ),
                              );
                              if (context.mounted && row != null && c.current) {
                                c.names[row.stockItemId] = row.ingredientName;
                                c.filter(
                                  c.query.copyWith(
                                    ingredientId: () => row.stockItemId,
                                  ),
                                );
                              }
                            },
                      icon: const Icon(Icons.inventory_2_outlined),
                      label: Text(
                        q.ingredientId == null
                            ? l10n.invAllItems
                            : l10n.invItemPrefix(
                                name(q.ingredientId!, l10n.invSelectedFallback),
                              ),
                      ),
                    ),
                  ),
                  StockDateFilter(
                    range: q.dates,
                    changed: (v) => c.filter(c.query.copyWith(dates: () => v)),
                  ),
                  StockSelect(
                    label: l10n.invTxSourceLabel,
                    value: q.source?.code ?? 'all',
                    items: {
                      'all': l10n.invAllSources,
                      for (final source in InventoryTransactionSource.values)
                        source.code: inventoryTransactionSourceLabel(
                          source,
                          l10n,
                        ),
                    },
                    changed: (value) => c.filter(
                      q.copyWith(
                        source: () => InventoryTransactionSource.values
                            .where((e) => e.code == value)
                            .firstOrNull,
                      ),
                    ),
                  ),
                  StockSelect(
                    label: l10n.invTxTypeLabel,
                    value: q.type?.code ?? 'all',
                    items: {
                      'all': l10n.invAllTxTypes,
                      for (final v in InventoryTransactionType.values)
                        v.code: inventoryTransactionTypeLabel(v, l10n),
                    },
                    changed: (v) => c.filter(
                      q.copyWith(
                        type: () => InventoryTransactionType.values
                            .where((t) => t.code == v)
                            .firstOrNull,
                      ),
                    ),
                  ),
                  StockSelect(
                    label: l10n.commonOrder,
                    value: q.direction,
                    items: {
                      'desc': l10n.invSortNewestFirstShort,
                      'asc': l10n.invSortOldestFirstShort,
                    },
                    changed: (v) => c.filter(q.copyWith(direction: v)),
                  ),
                ];
              },
            ),
            IconButton(
              tooltip: l10n.invReloadTransactionsTooltip,
              onPressed: c.loading ? null : c.load,
              icon: const Icon(Icons.refresh),
            ),
            if (q.warehouseId != null)
              InputChip(
                avatar: const Icon(Icons.warehouse_outlined, size: 18),
                label: Text(
                  l10n.invWarehousePrefix(
                    name(q.warehouseId!, l10n.invSelectedFallback),
                  ),
                ),
                onDeleted: () => c.filter(
                  q.copyWith(warehouseId: () => null, ingredientId: () => null),
                ),
              ),
            if (q.ingredientId != null)
              InputChip(
                avatar: const Icon(Icons.inventory_2_outlined, size: 18),
                label: Text(
                  l10n.invItemPrefix(
                    name(q.ingredientId!, l10n.invSelectedFallback),
                  ),
                ),
                onDeleted: () => c.filter(q.copyWith(ingredientId: () => null)),
              ),
            if (q.documentId != null)
              InputChip(
                avatar: const Icon(Icons.receipt_long_outlined, size: 18),
                label: Text(
                  l10n.invDocPrefix(
                    name(q.documentId!, l10n.invSelectedFallback),
                  ),
                ),
                onDeleted: () => c.filter(q.copyWith(documentId: () => null)),
              ),
            if (q.orderId != null)
              Tooltip(
                message: q.orderId!,
                child: InputChip(
                  avatar: const Icon(Icons.receipt_outlined, size: 18),
                  label: Text(l10n.invOrderPrefix(shortId(q.orderId!))),
                  onDeleted: () => c.filter(
                    q.copyWith(orderId: () => null, orderItemId: () => null),
                  ),
                ),
              ),
            if (q.orderItemId != null)
              Tooltip(
                message: q.orderItemId!,
                child: InputChip(
                  label: Text(l10n.invOrderItemPrefix(shortId(q.orderItemId!))),
                  onDeleted: () =>
                      c.filter(q.copyWith(orderItemId: () => null)),
                ),
              ),
            if (filtered)
              TextButton(
                onPressed: () => c.filter(const InventoryTransactionQuery()),
                child: Text(l10n.commonClearFilter),
              ),
          ],
        ),
        const SizedBox(height: 8),
        LoadingStrip(loading: c.loading),
        InventoryFailurePanel(
          failure: c.failure,
          retry: c.loading ? null : c.load,
        ),
        if (c.failure != null && c.hasLoaded)
          Text(l10n.invShowingPreviousResults),
        if (c.hasLoaded && c.rows.isEmpty && c.failure == null)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Text(
              filtered ? l10n.invEmptyTxFiltered : l10n.invEmptyTxAll,
            ),
          ),
        LayoutBuilder(
          builder: (context, box) {
            final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
            if (box.maxWidth >= 1100 && scale <= 1.3) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: box.maxWidth),
                  child: DataTable(
                    headingRowColor: WidgetStatePropertyAll(
                      Theme.of(context).colorScheme.surfaceContainerLow,
                    ),
                    dataRowMinHeight: 80,
                    dataRowMaxHeight: 112,
                    columns: [
                      DataColumn(label: Text(l10n.invTimeWarehouseCol)),
                      DataColumn(label: Text(l10n.invItemCol)),
                      DataColumn(label: Text(l10n.invTypeCol)),
                      DataColumn(label: Text(l10n.invDiffCol)),
                      DataColumn(label: Text(l10n.invBeforeAfterCol)),
                      DataColumn(label: Text(l10n.invUnitCostCol)),
                      DataColumn(label: Text(l10n.invTxSourceLabel)),
                    ],
                    rows: [
                      for (final row in c.rows)
                        DataRow(
                          key: ValueKey('stock-transaction-${row.id}'),
                          cells: [
                            DataCell(
                              Text(
                                '${formatLocalDate(row.createdAt)}\n${row.warehouseCode}',
                              ),
                            ),
                            DataCell(
                              SizedBox(
                                width: 220,
                                child: Text(
                                  '${row.ingredientName}\n${row.ingredientSku ?? ''}',
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                            DataCell(
                              Text(
                                inventoryTransactionTypeLabel(row.type, l10n),
                              ),
                            ),
                            DataCell(change(row)),
                            DataCell(
                              Text(
                                '${inventoryAmount(row.before, row.unit)} → ${inventoryAmount(row.after, row.unit)}',
                              ),
                            ),
                            DataCell(Text(price(row))),
                            DataCell(origin(row)),
                          ],
                        ),
                    ],
                  ),
                ),
              );
            }
            return ResponsiveColumns(
              minColumnWidth: 340 * scale.clamp(1, 1.5),
              maxColumns: 3,
              spacing: 12,
              children: [
                for (final row in c.rows)
                  _TransactionTile(
                    key: ValueKey('stock-transaction-${row.id}'),
                    row: row,
                    details: [
                      l10n.invTxDetailLine(
                        row.warehouseCode,
                        price(row),
                        inventoryTransactionSourceLabel(row.source, l10n),
                      ),
                      l10n.invRecordedBy(shortId(row.createdBy)),
                    ],
                    origin: origin(row),
                  ),
              ],
            );
          },
        ),
        if (c.hasLoaded && c.rows.isNotEmpty)
          EndlessListFooter(
            hasMore: c.hasMore,
            failureMessage: c.endless.failure?.message,
            endLabel: l10n.invEndTransactions(c.totalElements),
            onLoadMore: c.loadMore,
          ),
      ],
    );
  }
}

/// One movement in a line: what, when, before → after and the signed change;
/// tapping it shows where it came from.
class _TransactionTile extends StatefulWidget {
  const _TransactionTile({
    super.key,
    required this.row,
    required this.details,
    required this.origin,
  });
  final InventoryTransaction row;
  final List<String> details;
  final Widget origin;

  @override
  State<_TransactionTile> createState() => _TransactionTileState();
}

class _TransactionTileState extends State<_TransactionTile> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final row = widget.row;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    // A sign as well as a colour: + green, − amber.
    final changeColor = context
        .tone(row.change.negative ? AppTone.warning : AppTone.success)
        .foreground;
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mdAll,
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () => setState(() => _open = !_open),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
              child: Row(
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
                        Text(
                          '${inventoryTransactionTypeLabel(row.type, l10n)} · ${formatLocalDate(row.createdAt)}',
                          style: muted,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${row.change.negative ? '−${stockDisplay(row.change).replaceFirst('-', '')}' : '+${stockDisplay(row.change)}'} ${row.unit}',
                          textAlign: TextAlign.end,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: changeColor,
                          ),
                        ),
                        Text(
                          '${stockDisplay(row.before)} → ${inventoryAmount(row.after, row.unit)}',
                          textAlign: TextAlign.end,
                          style: muted,
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    _open ? Icons.expand_less : Icons.expand_more,
                    semanticLabel: _open
                        ? l10n.invCollapse
                        : l10n.invViewDetails,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
          if (_open) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final line in widget.details) Text(line, style: muted),
                  widget.origin,
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

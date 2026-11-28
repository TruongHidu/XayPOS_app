import 'package:flutter/material.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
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
    final c = ref.watch(inventoryTransactionsProvider(target)), q = c.query;
    final canOpenOrder = AccessPolicy.canOrders(
      ref.watch(currentSessionProvider),
      'ORDER_VIEW',
    );
    String price(InventoryTransaction row) =>
        row.unitCost == null ? 'Chưa định giá' : stockDisplay(row.unitCost!);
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
                  message: 'Đơn: ${row.orderId}\nDòng món: ${row.orderItemId}',
                  child: Text(
                    'Đơn: ${shortId(row.orderId!)}\nDòng món: ${shortId(row.orderItemId!)}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (canOpenOrder)
                  TextButton(
                    onPressed: () => context.push(
                      '/app/orders/${Uri.encodeComponent(row.orderId!)}',
                    ),
                    child: const Text('Xem đơn'),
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
              title: 'Bộ lọc biến động',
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
                          ? 'Tất cả kho'
                          : 'Kho: ${name(q.warehouseId!, 'đã chọn')}',
                    ),
                  ),
                  Tooltip(
                    message: q.warehouseId == null
                        ? 'Chọn kho trước để lọc theo hàng hóa'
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
                            ? 'Tất cả hàng hóa'
                            : 'Hàng hóa: ${name(q.ingredientId!, 'đã chọn')}',
                      ),
                    ),
                  ),
                  StockDateFilter(
                    range: q.dates,
                    changed: (v) => c.filter(c.query.copyWith(dates: () => v)),
                  ),
                  StockSelect(
                    label: 'Nguồn giao dịch',
                    value: q.source?.code ?? 'all',
                    items: {
                      'all': 'Tất cả nguồn',
                      for (final source in InventoryTransactionSource.values)
                        source.code: source.label,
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
                    label: 'Loại biến động',
                    value: q.type?.code ?? 'all',
                    items: {
                      'all': 'Tất cả biến động',
                      for (final v in InventoryTransactionType.values)
                        v.code: v.label,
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
                    label: 'Thứ tự',
                    value: q.direction,
                    items: const {'desc': 'Mới trước', 'asc': 'Cũ trước'},
                    changed: (v) => c.filter(q.copyWith(direction: v)),
                  ),
                ];
              },
            ),
            IconButton(
              tooltip: 'Tải lại biến động',
              onPressed: c.loading ? null : c.load,
              icon: const Icon(Icons.refresh),
            ),
            if (q.warehouseId != null)
              InputChip(
                avatar: const Icon(Icons.warehouse_outlined, size: 18),
                label: Text('Kho: ${name(q.warehouseId!, 'đã chọn')}'),
                onDeleted: () => c.filter(
                  q.copyWith(warehouseId: () => null, ingredientId: () => null),
                ),
              ),
            if (q.ingredientId != null)
              InputChip(
                avatar: const Icon(Icons.inventory_2_outlined, size: 18),
                label: Text('Hàng hóa: ${name(q.ingredientId!, 'đã chọn')}'),
                onDeleted: () => c.filter(q.copyWith(ingredientId: () => null)),
              ),
            if (q.documentId != null)
              InputChip(
                avatar: const Icon(Icons.receipt_long_outlined, size: 18),
                label: Text('Phiếu: ${name(q.documentId!, 'đã chọn')}'),
                onDeleted: () => c.filter(q.copyWith(documentId: () => null)),
              ),
            if (q.orderId != null)
              Tooltip(
                message: q.orderId!,
                child: InputChip(
                  avatar: const Icon(Icons.receipt_outlined, size: 18),
                  label: Text('Đơn: ${shortId(q.orderId!)}'),
                  onDeleted: () => c.filter(
                    q.copyWith(orderId: () => null, orderItemId: () => null),
                  ),
                ),
              ),
            if (q.orderItemId != null)
              Tooltip(
                message: q.orderItemId!,
                child: InputChip(
                  label: Text('Dòng món: ${shortId(q.orderItemId!)}'),
                  onDeleted: () =>
                      c.filter(q.copyWith(orderItemId: () => null)),
                ),
              ),
            if (filtered)
              TextButton(
                onPressed: () => c.filter(const InventoryTransactionQuery()),
                child: const Text('Xóa bộ lọc'),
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
          const Text('Đang hiển thị kết quả lần tải trước.'),
        if (c.hasLoaded && c.rows.isEmpty && c.failure == null)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Text(
              filtered
                  ? 'Không có biến động nào khớp bộ lọc. Thử bỏ bớt bộ lọc hoặc đổi khoảng ngày.'
                  : 'Chưa có biến động kho. Lịch sử sẽ xuất hiện sau khi xác nhận phiếu nhập/xuất hoặc khi món được chế biến.',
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
                    columns: const [
                      DataColumn(label: Text('Thời gian / Kho')),
                      DataColumn(label: Text('Hàng hóa')),
                      DataColumn(label: Text('Loại')),
                      DataColumn(label: Text('Chênh lệch')),
                      DataColumn(label: Text('Tồn trước → sau')),
                      DataColumn(label: Text('Đơn giá')),
                      DataColumn(label: Text('Nguồn giao dịch')),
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
                            DataCell(Text(row.type.label)),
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
                      'Kho: ${row.warehouseCode} · Đơn giá: ${price(row)} · '
                          'Nguồn: ${row.source.label}',
                      'Người ghi nhận: ${shortId(row.createdBy)}',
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
            endLabel: 'Đã hiển thị tất cả ${c.totalElements} biến động',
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
                          '${row.type.label} · ${formatLocalDate(row.createdAt)}',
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
                    semanticLabel: _open ? 'Thu gọn' : 'Xem chi tiết',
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

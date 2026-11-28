import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/ui/formatters/local_date.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../core/ui/widgets/endless_list_footer.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../domain/entities/stock_audit.dart';
import '../../domain/entities/stock_audit_queries.dart';
import 'inventory_widgets.dart';
import 'stock_audit_widgets.dart';
import 'stock_widgets.dart';

class StockAuditList extends ConsumerWidget {
  const StockAuditList({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canViewStockAudits(session)) {
      return const Text('Bạn chưa có quyền hoặc tính năng kiểm kê kho.');
    }
    final c = ref.watch(stockAuditListProvider), q = c.query;
    final info = context.tone(AppTone.info);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Creating moved to the corner button, reloading to the page header.
        DecoratedBox(
          decoration: BoxDecoration(
            color: info.background,
            border: Border.all(color: info.border),
            borderRadius: AppRadius.smAll,
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, size: 18, color: info.foreground),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Kiểm kê toàn bộ hàng hóa được theo dõi tại thời điểm bắt đầu. Nên thực hiện cuối ca hoặc lúc ít giao dịch.',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: info.foreground),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        StockFilterLayout(
          listenable: c,
          title: 'Bộ lọc kiểm kê',
          onRefresh: c.load,
          activeCount: () => [
            c.query.status,
            c.query.warehouseId,
            c.query.dates,
          ].where((value) => value != null).length,
          onClear: () => c.filter(StockAuditQuery(q: c.query.q)),
          search: TextFormField(
            key: ValueKey(('audit-search', c)),
            initialValue: q.q,
            maxLength: 100,
            decoration: inventoryField(
              'Tìm mã hoặc ghi chú kiểm kê',
            ).copyWith(prefixIcon: const Icon(Icons.search), counterText: ''),
            onChanged: c.search,
          ),
          filters: () {
            final q = c.query;
            return [
              StockSelect(
                label: 'Trạng thái kiểm kê',
                value: q.status?.code ?? 'all',
                items: {
                  'all': 'Tất cả trạng thái',
                  for (final s in StockAuditStatus.values) s.code: s.label,
                },
                changed: (v) => c.filter(
                  q.copyWith(
                    status: () => StockAuditStatus.values
                        .where((s) => s.code == v)
                        .firstOrNull,
                  ),
                ),
              ),
              StockSelect(
                label: 'Sắp xếp',
                value: q.sortBy,
                items: const {
                  'createdAt': 'Ngày tạo',
                  'startedAt': 'Bắt đầu',
                  'updatedAt': 'Cập nhật',
                  'auditCode': 'Mã kiểm kê',
                },
                changed: (v) => c.filter(q.copyWith(sortBy: v)),
              ),
              StockSelect(
                label: 'Thứ tự',
                value: q.direction,
                items: const {'desc': 'Mới/lớn trước', 'asc': 'Cũ/nhỏ trước'},
                changed: (v) => c.filter(q.copyWith(direction: v)),
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  OutlinedButton.icon(
                    onPressed: () async {
                      final value = await chooseStockAuditWarehouse(
                        context,
                        ref,
                      );
                      if (context.mounted && value != null && c.canView) {
                        c.filter(q.copyWith(warehouseId: () => value.id));
                      }
                    },
                    icon: const Icon(Icons.warehouse_outlined),
                    label: Text(
                      q.warehouseId == null
                          ? 'Tất cả kho'
                          : 'Kho: ${q.warehouseId}',
                    ),
                  ),
                  if (q.warehouseId != null)
                    IconButton(
                      tooltip: 'Bỏ lọc kho',
                      onPressed: () =>
                          c.filter(q.copyWith(warehouseId: () => null)),
                      icon: const Icon(Icons.close),
                    ),
                  InventoryInstantDateFilter(
                    range: q.dates,
                    changed: (v) => c.filter(q.copyWith(dates: () => v)),
                  ),
                ],
              ),
            ];
          },
        ),
        const SizedBox(height: 16),
        LoadingStrip(loading: c.loading),
        InventoryFailurePanel(
          failure: c.failure,
          retry: c.loading ? null : c.load,
        ),
        if (c.failure != null && c.hasLoaded)
          const Text('Đang giữ kết quả lần tải trước.'),
        if (c.hasLoaded && c.rows.isEmpty && c.failure == null)
          const EmptyState(
            icon: Icons.fact_check_outlined,
            message: 'Chưa có phiên kiểm kê phù hợp.',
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
                    dataRowMinHeight: 88,
                    dataRowMaxHeight: 120,
                    columns: const [
                      DataColumn(label: Text('Phiên kiểm kê')),
                      DataColumn(label: Text('Kho')),
                      DataColumn(label: Text('Trạng thái')),
                      DataColumn(label: Text('Tiến độ')),
                      DataColumn(label: Text('Ngày tạo')),
                      DataColumn(label: Text('Thao tác')),
                    ],
                    rows: [
                      for (final row in c.rows)
                        DataRow(
                          cells: [
                            DataCell(
                              SizedBox(
                                width: 230,
                                child: Tooltip(
                                  message:
                                      '${row.auditCode}\n${row.note ?? ''}',
                                  child: Text(
                                    '${row.auditCode}\n${row.note ?? ''}',
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ),
                            DataCell(
                              SizedBox(
                                width: 180,
                                child: Tooltip(
                                  message: row.warehouseName,
                                  child: Text(
                                    '${row.warehouseName}\n${row.warehouseCode}',
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ),
                            DataCell(StockAuditStatusBadge(row.status)),
                            DataCell(
                              Text(
                                '${row.countedItemCount}/${row.itemCount} đã đếm\n${row.changedItemCount} dòng chênh lệch',
                              ),
                            ),
                            DataCell(Text(formatLocalDate(row.createdAt))),
                            DataCell(
                              TextButton(
                                onPressed: () =>
                                    context.push(stockAuditLocation(row.id)),
                                child: const Text('Chi tiết'),
                              ),
                            ),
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
                  _AuditRow(
                    key: ValueKey('stock-audit-${row.id}'),
                    row: row,
                    onOpen: () => context.push(stockAuditLocation(row.id)),
                  ),
              ],
            );
          },
        ),
        if (c.hasLoaded && c.rows.isNotEmpty)
          EndlessListFooter(
            hasMore: c.hasMore,
            failureMessage: c.endless.failure?.message,
            endLabel: 'Đã hiển thị tất cả ${c.totalElements} phiếu kiểm kê',
            onLoadMore: c.loadMore,
          ),
      ],
    );
  }
}

/// One session: its state as an icon and a badge, progress, and where.
class _AuditRow extends StatelessWidget {
  const _AuditRow({super.key, required this.row, required this.onOpen});
  final StockAuditSummary row;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final (tone, icon) = switch (row.status) {
      StockAuditStatus.counting => (AppTone.warning, Icons.fact_check_outlined),
      StockAuditStatus.confirmed => (
        AppTone.success,
        Icons.check_circle_outline,
      ),
      StockAuditStatus.cancelled => (AppTone.neutral, Icons.cancel_outlined),
      _ => (AppTone.info, Icons.edit_note),
    };
    final t = context.tone(tone);
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mdAll,
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: InkWell(
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExcludeSemantics(
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: t.background,
                  foregroundColor: t.foreground,
                  child: Icon(icon, size: 22),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      row.auditCode,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        StockAuditStatusBadge(row.status),
                        InventoryBadge(
                          'Đã đếm ${row.countedItemCount}/${row.itemCount}',
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${row.warehouseName} · ${row.changedItemCount} dòng chênh lệch · '
                      'Tạo ${formatLocalDate(row.createdAt)}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    if (row.note != null)
                      Text(
                        row.note!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall,
                      ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

/// The corner "+" of Kiểm kê; its tooltip says what it will do.
class StockAuditCreateFab extends ConsumerWidget {
  const StockAuditCreateFab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = ref.watch(stockAuditListProvider);
    if (!c.canManage) return const SizedBox.shrink();
    final create = ref.watch(stockAuditCreateProvider);
    final resume = create.uncertain || create.dirty && create.result == null;
    return FloatingActionButton(
      tooltip: create.uncertain
          ? 'Đối chiếu yêu cầu tạo'
          : resume
          ? 'Tiếp tục phiên đang soạn'
          : 'Tạo kiểm kê',
      onPressed: create.busy
          ? null
          : () {
              if (create.result != null) create.begin();
              context.push(stockAuditCreateLocation);
            },
      child: Icon(resume ? Icons.edit_note : Icons.add),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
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
    final l10n = context.l10n;
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canViewStockAudits(session)) {
      return Text(l10n.invNoAuditAccess);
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
                    l10n.invAuditListInfoBanner,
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
          title: l10n.invFilterAudits,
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
              l10n.invSearchAuditCodeOrNote,
            ).copyWith(prefixIcon: const Icon(Icons.search), counterText: ''),
            onChanged: c.search,
          ),
          filters: () {
            final q = c.query;
            return [
              StockSelect(
                label: l10n.invAuditStatusFilter,
                value: q.status?.code ?? 'all',
                items: {
                  'all': l10n.invAllStatuses,
                  for (final s in StockAuditStatus.values)
                    s.code: stockAuditStatusLabel(s, l10n),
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
                label: l10n.invSort,
                value: q.sortBy,
                items: {
                  'createdAt': l10n.invSortCreatedAt,
                  'startedAt': l10n.invAuditEventStarted,
                  'updatedAt': l10n.invSortUpdatedAt,
                  'auditCode': l10n.invAuditCode,
                },
                changed: (v) => c.filter(q.copyWith(sortBy: v)),
              ),
              StockSelect(
                label: l10n.commonOrder,
                value: q.direction,
                items: {
                  'desc': l10n.invSortNewestLargest,
                  'asc': l10n.invSortOldestSmallest,
                },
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
                          ? l10n.invAllWarehouses
                          : l10n.invWarehousePrefix(q.warehouseId!),
                    ),
                  ),
                  if (q.warehouseId != null)
                    IconButton(
                      tooltip: l10n.invClearWarehouseFilter,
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
          Text(l10n.invKeepingPreviousResults),
        if (c.hasLoaded && c.rows.isEmpty && c.failure == null)
          EmptyState(
            icon: Icons.fact_check_outlined,
            message: l10n.invEmptyAudits,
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
                    columns: [
                      DataColumn(label: Text(l10n.invAuditSessionCol)),
                      DataColumn(label: Text(l10n.invWarehouseCol)),
                      DataColumn(label: Text(l10n.invStatus)),
                      DataColumn(label: Text(l10n.invProgressCol)),
                      DataColumn(label: Text(l10n.invSortCreatedAt)),
                      DataColumn(label: Text(l10n.invActionsCol)),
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
                                l10n.invAuditProgressCell(
                                  row.countedItemCount,
                                  row.itemCount,
                                  row.changedItemCount,
                                ),
                              ),
                            ),
                            DataCell(Text(formatLocalDate(row.createdAt))),
                            DataCell(
                              TextButton(
                                onPressed: () =>
                                    context.push(stockAuditLocation(row.id)),
                                child: Text(l10n.invDetail),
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
            endLabel: l10n.invEndAudits(c.totalElements),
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
    final l10n = context.l10n;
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
                          l10n.invCountedProgress(
                            row.countedItemCount,
                            row.itemCount,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.invAuditCardMeta(
                        row.warehouseName,
                        row.changedItemCount,
                        formatLocalDate(row.createdAt),
                      ),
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
    final l10n = context.l10n;
    final c = ref.watch(stockAuditListProvider);
    if (!c.canManage) return const SizedBox.shrink();
    final create = ref.watch(stockAuditCreateProvider);
    final resume = create.uncertain || create.dirty && create.result == null;
    return FloatingActionButton(
      tooltip: create.uncertain
          ? l10n.invReconcileCreateTooltip
          : resume
          ? l10n.invContinueDraftAuditTooltip
          : l10n.invCreateAuditTitle,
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

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../../core/ui/widgets/endless_list_footer.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../domain/entities/inventory_alert.dart';
import '../../domain/entities/inventory_entities.dart';
import 'inventory_alert_widgets.dart';
import 'inventory_widgets.dart';
import 'stock_widgets.dart';
import 'warehouse_picker.dart';
import 'inventory_alert_sync_status.dart';
import '../../../../app/theme/app_tokens.dart';

/// Embedded in the inventory workspace. Its provider is created only while the
/// tab is mounted; alert rows already contain all metadata, without detail GETs.
class InventoryAlertList extends ConsumerStatefulWidget {
  const InventoryAlertList({super.key});
  @override
  ConsumerState<InventoryAlertList> createState() => _InventoryAlertListState();
}

class _InventoryAlertListState extends ConsumerState<InventoryAlertList> {
  Warehouse? _warehouse;
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canViewInventoryAlerts(session)) {
      return Text(l10n.invNoAlertAccess);
    }
    final c = ref.watch(inventoryAlertListProvider), q = c.query;
    Widget open(InventoryAlert row) => TextButton.icon(
      style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
      onPressed: () => context.push(inventoryAlertLocation(row.id)),
      icon: const Icon(Icons.visibility_outlined),
      label: Text(l10n.invDetail),
    );
    final muted = Theme.of(context).textTheme.bodySmall?.copyWith(
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const InventoryAlertSyncStatus(),
        // One line instead of a paragraph above the list.
        Text(
          l10n.invAlertListSubtitle,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        StockFilterLayout(
          listenable: c,
          title: l10n.invFilterAlerts,
          onRefresh: c.load,
          activeCount: () => [
            c.query.warehouseId,
            c.query.dates,
          ].where((value) => value != null).length,
          search: TextFormField(
            key: ValueKey(('alert-search', c)),
            initialValue: q.q,
            maxLength: 100,
            onChanged: c.search,
            decoration: inventoryField(
              l10n.invSearchAlerts,
              hint: l10n.invSearchAlertsHint,
            ).copyWith(prefixIcon: const Icon(Icons.search), counterText: ''),
          ),
          filters: () {
            final q = c.query;
            return [
              StockSelect(
                label: l10n.invAlertStatusFilter,
                value: q.status?.code ?? 'all',
                items: {
                  'all': l10n.commonAll,
                  for (final s in InventoryAlertStatus.values)
                    s.code: inventoryAlertStatusLabel(s, l10n),
                },
                changed: (v) => c.filter(
                  q.copyWith(
                    status: () => InventoryAlertStatus.values
                        .where((s) => s.code == v)
                        .firstOrNull,
                  ),
                ),
              ),
              StockSelect(
                label: l10n.invSort,
                value: q.sortBy,
                items: {
                  'triggeredAt': l10n.invSortTriggeredAt,
                  'updatedAt': l10n.invSortLastUpdated,
                },
                changed: (v) => c.filter(q.copyWith(sortBy: v)),
              ),
              StockSelect(
                label: l10n.commonOrder,
                value: q.direction,
                items: {
                  'desc': l10n.invSortNewestFirst,
                  'asc': l10n.invSortOldestFirst,
                },
                changed: (v) => c.filter(q.copyWith(direction: v)),
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  OutlinedButton.icon(
                    icon: const Icon(Icons.warehouse_outlined),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(48, 48),
                    ),
                    label: Text(
                      q.warehouseId == null
                          ? l10n.invAllWarehouses
                          : _warehouse?.name ?? q.warehouseId!,
                    ),
                    onPressed: () async {
                      final scope = ref.read(inventoryScopeProvider);
                      final result = await showDialog<Warehouse>(
                        context: context,
                        builder: (_) => InventoryAlertScopeGuard(
                          scope: scope,
                          child: const WarehousePickerDialog(),
                        ),
                      );
                      if (mounted && c.allowed && result != null) {
                        setState(() => _warehouse = result);
                        c.filter(
                          c.query.copyWith(warehouseId: () => result.id),
                        );
                      }
                    },
                  ),
                  if (q.warehouseId != null)
                    IconButton(
                      tooltip: l10n.invClearWarehouseFilter,
                      onPressed: () {
                        setState(() => _warehouse = null);
                        c.filter(q.copyWith(warehouseId: () => null));
                      },
                      icon: const Icon(Icons.close),
                    ),
                  InventoryAlertDateFilter(
                    range: q.dates,
                    changed: (v) => c.filter(q.copyWith(dates: () => v)),
                  ),
                ],
              ),
            ];
          },
        ),
        const SizedBox(height: 12),
        // The common status filters, one tap away; the panel keeps the rest.
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SegmentedButton<String>(
            key: const ValueKey('alert-status-segments'),
            showSelectedIcon: false,
            emptySelectionAllowed: true,
            segments: [
              for (final s in const [
                InventoryAlertStatus.open,
                InventoryAlertStatus.acknowledged,
              ])
                ButtonSegment(
                  value: s.code,
                  label: Text(inventoryAlertStatusLabel(s, l10n)),
                ),
              ButtonSegment(value: 'all', label: Text(l10n.commonAll)),
            ],
            selected: {
              if (q.status == null)
                'all'
              else if (q.status != InventoryAlertStatus.resolved)
                q.status!.code,
            },
            onSelectionChanged: (picked) {
              if (picked.isEmpty) return;
              c.filter(
                q.copyWith(
                  status: () => InventoryAlertStatus.values
                      .where((s) => s.code == picked.first)
                      .firstOrNull,
                ),
              );
            },
          ),
        ),
        if (c.loading)
          const Padding(
            padding: EdgeInsets.only(top: 8),
            child: LinearProgressIndicator(),
          ),
        InventoryFailurePanel(
          failure: c.failure,
          retry: c.loading ? null : c.load,
        ),
        if (c.failure != null && c.hasLoaded)
          Text(l10n.invShowingPreviousResults),
        if (c.hasLoaded && c.rows.isEmpty && c.failure == null)
          EmptyState(
            icon: Icons.notifications_none,
            message: q.status == null
                ? l10n.invEmptyAlertsAll
                : l10n.invEmptyAlertsStatus(
                    inventoryAlertStatusLabel(q.status!, l10n).toLowerCase(),
                  ),
            hint: q.status == null ? null : l10n.invEmptyAlertsAll,
            action: q.status == null
                ? null
                : OutlinedButton(
                    onPressed: () => c.filter(q.copyWith(status: () => null)),
                    child: Text(l10n.invViewAll),
                  ),
          ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, box) {
            final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
            if (box.maxWidth >= 1100 && scale <= 1.3) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: box.maxWidth),
                  child: DataTable(
                    columnSpacing: 20,
                    dataRowMinHeight: 100,
                    dataRowMaxHeight: 120,
                    columns: [
                      DataColumn(label: Text(l10n.invItemSkuCol)),
                      DataColumn(label: Text(l10n.invWarehouseCol)),
                      DataColumn(label: Text(l10n.invStatus)),
                      DataColumn(label: Text(l10n.invAtTriggerThresholdCol)),
                      DataColumn(label: Text(l10n.invSortTriggeredAt)),
                      DataColumn(label: Text(l10n.invActionsCol)),
                    ],
                    rows: [
                      for (final row in c.rows)
                        DataRow(
                          key: ValueKey('alert-${row.id}'),
                          cells: [
                            DataCell(
                              SizedBox(
                                width: 200,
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
                                          fontWeight: FontWeight.w700,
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
                            DataCell(
                              SizedBox(
                                width: 160,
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
                            DataCell(InventoryAlertBadge(row.status)),
                            DataCell(
                              Text(
                                l10n.invAlertThresholdCell(
                                  inventoryAmount(
                                    row.quantityAtTrigger,
                                    row.unit,
                                  ),
                                  inventoryAmount(
                                    row.thresholdQuantity,
                                    row.unit,
                                  ),
                                ),
                              ),
                            ),
                            DataCell(Text(alertMoment(row.triggeredAt))),
                            DataCell(open(row)),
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
                  Card(
                    key: ValueKey('alert-${row.id}'),
                    margin: EdgeInsets.zero,
                    elevation: 0,
                    clipBehavior: Clip.antiAlias,
                    color: Theme.of(context).colorScheme.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: AppRadius.mdAll,
                      side: BorderSide(
                        color: Theme.of(context).colorScheme.outlineVariant,
                      ),
                    ),
                    child: InkWell(
                      onTap: () => context.push(inventoryAlertLocation(row.id)),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 12, 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    row.ingredientName,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                InventoryAlertBadge(row.status),
                              ],
                            ),
                            const SizedBox(height: 4),
                            // What happened, in one line.
                            Text(
                              l10n.invAlertCardSummary(
                                inventoryAmount(
                                  row.quantityAtTrigger,
                                  row.unit,
                                ),
                                inventoryAmount(
                                  row.thresholdQuantity,
                                  row.unit,
                                ),
                                alertMoment(row.triggeredAt),
                              ),
                              style: muted,
                            ),
                            Text(
                              '${l10n.invWarehousePrefix('${row.warehouseName} · ${row.warehouseCode}')}'
                              '${row.resolutionReason == null ? '' : ' · ${inventoryAlertResolutionLabel(row.resolutionReason!, l10n)}'}',
                              style: muted,
                            ),
                            Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: open(row),
                            ),
                          ],
                        ),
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
            endLabel: l10n.invEndAlerts(c.totalElements),
            onLoadMore: c.loadMore,
          ),
      ],
    );
  }
}

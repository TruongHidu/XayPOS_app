import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../domain/entities/inventory_quantity.dart';
import '../widgets/inventory_alert_widgets.dart';
import '../widgets/inventory_alert_sync_status.dart';
import '../widgets/inventory_widgets.dart';
import '../widgets/stock_widgets.dart';

class InventoryAlertDetailScreen extends ConsumerWidget {
  const InventoryAlertDetailScreen({super.key, required this.id});
  final String id;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canViewInventoryAlerts(session)) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(l10n.invNoAlertAccessScreen),
        ),
      );
    }
    final c = ref.watch(inventoryAlertDetailProvider(id)), row = c.value;
    Widget metric(String label, InventoryQuantity value, String unit) => Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label),
            const SizedBox(height: 6),
            Text(
              inventoryAmount(value, unit),
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
    return RefreshIndicator(
      onRefresh: c.load,
      child: CustomScrollView(
        key: PageStorageKey((
          'alert-detail-scroll',
          ref.watch(inventoryScopeProvider),
          id,
        )),
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const InventoryAlertSyncStatus(),
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      tooltip: l10n.invReloadAlertTooltip,
                      onPressed: c.loading || c.busy ? null : c.load,
                      icon: const Icon(Icons.refresh),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (c.loading || c.busy) const LinearProgressIndicator(),
                  InventoryFailurePanel(
                    failure: c.failure,
                    retry: c.loading || c.busy ? null : c.load,
                  ),
                  if (c.requiresReview)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(l10n.invAlertRequiresReview),
                    ),
                  if (row != null) ...[
                    Text(
                      row.ingredientName,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (row.ingredientSku != null) Text(row.ingredientSku!),
                    Text(
                      l10n.invWarehousePrefix(
                        '${row.warehouseName} · ${row.warehouseCode}',
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(children: [InventoryAlertBadge(row.status)]),
                    const SizedBox(height: 12),
                    Text(l10n.invAlertEpisodeHint),
                    if (AccessPolicy.canAcknowledgeInventoryAlert(session) &&
                        row.status.code == 'OPEN')
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: FilledButton.icon(
                            key: const ValueKey('acknowledge-inventory-alert'),
                            style: FilledButton.styleFrom(
                              minimumSize: const Size(48, 48),
                            ),
                            onPressed: c.canAcknowledge
                                ? () async {
                                    final result = await c.acknowledge();
                                    if (context.mounted &&
                                        c.allowed &&
                                        result is Success) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            l10n.invAlertAcknowledgedSnackbar,
                                          ),
                                        ),
                                      );
                                    }
                                  }
                                : null,
                            icon: const Icon(Icons.done_all),
                            label: Text(l10n.invAcknowledgeAlert),
                          ),
                        ),
                      ),
                    const SizedBox(height: 24),
                    Text(
                      l10n.invAtTriggerTime,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      l10n.invTriggeredSnapshotHint(
                        alertMoment(row.triggeredAt),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ResponsiveColumns(
                      minColumnWidth: 260,
                      maxColumns: 2,
                      children: [
                        metric(
                          l10n.invPhysicalAtTrigger,
                          row.quantityAtTrigger,
                          row.unit,
                        ),
                        metric(
                          l10n.invThresholdAtTrigger,
                          row.thresholdQuantity,
                          row.unit,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      l10n.invCurrentBalanceTitle,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(l10n.invCurrentBalanceHint),
                    const SizedBox(height: 12),
                    if (row.currentQuantity == null)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(l10n.invNoComparisonData),
                        ),
                      )
                    else
                      ResponsiveColumns(
                        minColumnWidth: 240,
                        maxColumns: 4,
                        children: [
                          metric(
                            l10n.invPhysicalStock,
                            row.currentQuantity!,
                            row.unit,
                          ),
                          metric(
                            l10n.invReservedCol,
                            row.reservedQuantity!,
                            row.unit,
                          ),
                          metric(
                            l10n.invAvailableShort,
                            row.availableQuantity!,
                            row.unit,
                          ),
                          metric(
                            l10n.invCurrentThreshold,
                            row.currentMinQuantity!,
                            row.unit,
                          ),
                        ],
                      ),
                    const SizedBox(height: 24),
                    Text(
                      l10n.invAlertHistoryTitle,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(l10n.invTriggeredLabel(alertMoment(row.triggeredAt))),
                    if (row.acknowledgedAt != null) ...[
                      Text(
                        l10n.invAcknowledgedLabel(
                          alertMoment(row.acknowledgedAt!),
                        ),
                      ),
                      SelectableText(
                        l10n.invAcknowledgedBy(row.acknowledgedBy ?? ''),
                      ),
                    ],
                    if (row.resolvedAt != null) ...[
                      Text(l10n.invResolvedLabel(alertMoment(row.resolvedAt!))),
                      Text(
                        l10n.invResolutionReason(
                          inventoryAlertResolutionLabel(
                            row.resolutionReason!,
                            l10n,
                          ),
                        ),
                      ),
                    ],
                    if (row.acknowledgedAt == null)
                      Text(l10n.invNotAcknowledgedYet),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () => context.push(
                            stockHistoryLocation(
                              warehouseId: row.warehouseId,
                              ingredientId: row.stockItemId,
                            ),
                          ),
                          icon: const Icon(Icons.history),
                          label: Text(l10n.invTransactionHistory),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

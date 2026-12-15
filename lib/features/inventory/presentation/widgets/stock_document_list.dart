import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../screens/stock_document_detail_screen.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/create_speed_dial_fab.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../../core/ui/formatters/local_date.dart';
import '../../../../core/ui/widgets/endless_list_footer.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../cashbook/domain/entities/cashbook_enums.dart';
import '../../../cashbook/domain/entities/cashbook_records.dart';
import '../../../cashbook/presentation/widgets/receipt_payments_section.dart';
import '../../../cashbook/presentation/widgets/stock_receipts_table.dart';
import '../../domain/entities/stock_document.dart';
import '../../domain/entities/stock_queries.dart';
import 'inventory_widgets.dart';
import 'stock_widgets.dart';
import 'warehouse_picker.dart';
import '../../../../app/theme/app_tokens.dart';

class StockDocumentList extends ConsumerWidget {
  const StockDocumentList({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = ref.watch(stockDocumentListProvider), q = c.query;
    final session = ref.watch(currentSessionProvider);
    final canReconcile = AccessPolicy.canReconcileCashbookReceipts(session);
    final confirmedReceiptIds = canReconcile
        ? ([
            for (final row in c.rows)
              if (row.type == StockDocumentType.receipt &&
                  row.status == StockDocumentStatus.confirmed &&
                  row.totalCost.cents > BigInt.zero)
                row.id,
          ]..sort())
        : const <String>[];
    final paymentSummaries = confirmedReceiptIds.isEmpty
        ? const <String, CashbookStockReceipt>{}
        : ref
                  .watch(
                    stockReceiptPaymentSummariesProvider(
                      confirmedReceiptIds.join(','),
                    ),
                  )
                  .value ??
              const <String, CashbookStockReceipt>{};
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StockFilterLayout(
          listenable: c,
          title: l10n.invFilterDocuments,
          onRefresh: c.load,
          activeCount: () => [
            c.query.type,
            c.query.status,
            c.query.warehouseId,
            c.query.dates,
          ].where((value) => value != null).length,
          onClear: () => c.filter(StockDocumentQuery(q: c.query.q)),
          search: TextFormField(
            key: ValueKey(('document-search', c)),
            initialValue: q.q,
            maxLength: 100,
            decoration: inventoryField(
              l10n.invSearchCodeOrNote,
            ).copyWith(prefixIcon: const Icon(Icons.search), counterText: ''),
            onChanged: c.search,
          ),
          filters: () {
            final q = c.query;
            return [
              StockSelect(
                label: l10n.invDocTypeFilter,
                value: q.type?.code ?? 'all',
                items: {
                  'all': l10n.invAllTypes,
                  for (final v in StockDocumentType.values)
                    v.code: stockDocumentTypeLabel(v, l10n),
                },
                changed: (v) => c.filter(
                  q.copyWith(
                    type: () => StockDocumentType.values
                        .where((t) => t.code == v)
                        .firstOrNull,
                  ),
                ),
              ),
              StockSelect(
                label: l10n.invDocStatusFilter,
                value: q.status?.code ?? 'all',
                items: {
                  'all': l10n.invAllStatuses,
                  for (final v in StockDocumentStatus.values)
                    v.code: stockDocumentStatusLabel(v, l10n),
                },
                changed: (v) => c.filter(
                  q.copyWith(
                    status: () => StockDocumentStatus.values
                        .where((t) => t.code == v)
                        .firstOrNull,
                  ),
                ),
              ),
              StockSelect(
                label: l10n.invSort,
                value: q.sortBy,
                items: {
                  'createdAt': l10n.invSortCreatedAt,
                  'updatedAt': l10n.invSortUpdatedAt,
                  'documentCode': l10n.invSortDocCode,
                  'documentType': l10n.invDocTypeFilter,
                  'status': l10n.invStatus,
                  'totalCost': l10n.invTotalValue,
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
                      final value = await chooseInventoryWarehouse(
                        context,
                        ref,
                      );
                      if (context.mounted && value != null && c.current) {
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
                  StockDateFilter(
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
            icon: Icons.receipt_long_outlined,
            message: l10n.invEmptyDocuments,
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
                      DataColumn(label: Text(l10n.invDocCol)),
                      DataColumn(label: Text(l10n.invWarehouseCol)),
                      DataColumn(label: Text(l10n.invStatus)),
                      DataColumn(label: Text(l10n.invLineCountCol)),
                      DataColumn(label: Text(l10n.invTotalValue)),
                      DataColumn(label: Text(l10n.invSortCreatedAt)),
                      DataColumn(label: Text(l10n.invActionsCol)),
                    ],
                    rows: [
                      for (final row in c.rows)
                        DataRow(
                          key: ValueKey('stock-document-${row.id}'),
                          cells: [
                            DataCell(
                              SizedBox(
                                width: 220,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      row.documentCode,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(stockDocumentTypeLabel(row.type, l10n)),
                                  ],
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
                            DataCell(
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Wrap(
                                    spacing: 6,
                                    runSpacing: 6,
                                    children: [
                                      StockStatusBadge(row.status),
                                      if (paymentSummaries[row.id]
                                          case final summary?
                                          when summary.paymentStatus != null)
                                        ReceiptPaymentStatusBadge(
                                          status: summary.paymentStatus!,
                                        ),
                                    ],
                                  ),
                                  if (paymentSummaries[row.id]
                                      case final summary?
                                      when summary.paymentStatus ==
                                          ReceiptPaymentStatus.partial)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4),
                                      child: Text(
                                        l10n.cashbookPaidOfTotal(
                                          receiptRecorded(summary),
                                          receiptMoney(summary),
                                        ),
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.onSurfaceVariant,
                                            ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            DataCell(Text('${row.lineCount}')),
                            DataCell(Text(stockDisplay(row.totalCost))),
                            DataCell(Text(stockDay(row.createdAt))),
                            DataCell(
                              TextButton(
                                onPressed: () => showStockDocumentDetailOverlay(
                                  context,
                                  ref,
                                  documentId: row.id,
                                ),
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
                  _DocumentRow(
                    key: ValueKey('stock-document-${row.id}'),
                    row: row,
                    paymentSummary: paymentSummaries[row.id],
                    onOpen: () => showStockDocumentDetailOverlay(
                      context,
                      ref,
                      documentId: row.id,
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
            endLabel: l10n.invEndDocuments(c.totalElements),
            onLoadMore: c.loadMore,
          ),
      ],
    );
  }
}

/// Floating add button of Chứng từ kho: create a receipt, issue or adjustment,
/// or return to the draft / unverified request kept by the create form.
class StockDocumentCreateFab extends ConsumerWidget {
  const StockDocumentCreateFab({super.key});

  static const _newDocument = '/app/inventory/stock-documents/new';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final create = ref.watch(stockDocumentCreateProvider);
    if (create.busy) return const SizedBox.shrink();
    final List<SpeedDialOption> options;
    if (create.uncertain) {
      // A pending request must be verified before any other document starts.
      options = [
        SpeedDialOption(
          label: l10n.invRecoverUnverifiedRequest,
          icon: Icons.pending_actions,
          onSelected: (context) async {
            await context.push(_newDocument);
          },
        ),
      ];
    } else {
      options = [
        for (final type in create.allowedTypes)
          SpeedDialOption(
            label: l10n.invCreateDocTypeOption(
              stockDocumentTypeLabel(type, l10n).toLowerCase(),
            ),
            icon: switch (type) {
              StockDocumentType.receipt => Icons.move_to_inbox_outlined,
              StockDocumentType.issue => Icons.outbox_outlined,
              _ => Icons.tune,
            },
            onSelected: (context) async {
              if (create.dirty &&
                  create.result == null &&
                  !await confirmStockAction(
                    context,
                    ref,
                    permission: type.permission,
                    title: l10n.invStartOtherDocTitle,
                    message: l10n.invStartOtherDocMessage,
                    confirm: l10n.invStartOtherDocConfirm,
                  )) {
                return;
              }
              if (!context.mounted || !create.current) return;
              create.begin(type);
              await context.push(_newDocument);
            },
          ),
        if (create.dirty && create.result == null)
          SpeedDialOption(
            label: l10n.invContinueDraftDoc,
            icon: Icons.edit_note,
            onSelected: (context) async {
              await context.push(_newDocument);
            },
          ),
      ];
    }
    return CreateSpeedDialFab(
      tooltip: l10n.invCreateDocTitle,
      directWhenSingle: false,
      options: options,
    );
  }
}

/// One document: its type as an icon, the full code, the amount on the right.
/// Tapping it opens the details.
class _DocumentRow extends StatelessWidget {
  const _DocumentRow({
    super.key,
    required this.row,
    required this.onOpen,
    this.paymentSummary,
  });
  final StockDocumentSummary row;
  final VoidCallback onOpen;
  final CashbookStockReceipt? paymentSummary;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    final icon = switch (row.type) {
      StockDocumentType.receipt => Icons.move_to_inbox_outlined,
      StockDocumentType.issue => Icons.outbox_outlined,
      _ => Icons.tune,
    };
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
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExcludeSemantics(
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.onPrimaryContainer,
                  child: Icon(icon, size: 20),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // The whole code, never cut: it is what people search.
                    SizedBox(
                      width: double.infinity,
                      child: Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.xs,
                        children: [
                          Text(
                            row.documentCode,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            stockDisplay(row.totalCost),
                            textAlign: TextAlign.end,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        InventoryBadge(stockDocumentTypeLabel(row.type, l10n)),
                        StockStatusBadge(row.status),
                        if (paymentSummary?.paymentStatus case final payStatus?)
                          ReceiptPaymentStatusBadge(status: payStatus),
                      ],
                    ),
                    if (paymentSummary?.paymentStatus ==
                        ReceiptPaymentStatus.partial) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        l10n.cashbookPaidOfTotal(
                          receiptRecorded(paymentSummary!),
                          receiptMoney(paymentSummary!),
                        ),
                        style: muted,
                      ),
                    ],
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      l10n.invDocRowSummary(
                        row.warehouseName,
                        row.lineCount,
                        formatLocalDate(row.createdAt),
                      ),
                      style: muted,
                    ),
                    if (row.note != null)
                      Text(
                        l10n.invNotePrefix(row.note!),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: muted,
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

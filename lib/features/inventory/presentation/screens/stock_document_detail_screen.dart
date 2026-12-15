import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/confirm_dialog.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../../core/ui/formatters/local_date.dart';
import '../../../cashbook/domain/entities/cashbook_enums.dart';
import '../../../cashbook/domain/entities/cashbook_records.dart';
import '../../../cashbook/presentation/widgets/expense_form_dialog.dart';
import '../../../cashbook/presentation/widgets/receipt_payments_section.dart';
import '../../../reports/domain/entities/report_money.dart';
import '../../domain/entities/stock_document.dart';
import '../../domain/entities/stock_inputs.dart';
import '../../domain/policies/stock_document_validation.dart';
import '../widgets/inventory_widgets.dart';
import '../widgets/stock_widgets.dart';
import '../widgets/stock_document_forms.dart';
import '../widgets/stock_ingredient_picker.dart';
import '../../../../app/theme/app_tokens.dart';

/// Shows the stock document detail as a slide-up overlay covering 80% of the screen.
Future<void> showStockDocumentDetailOverlay(
  BuildContext context,
  WidgetRef ref, {
  required String documentId,
}) {
  final session = ref.read(authControllerProvider).state.session;
  if (!AccessPolicy.canInventory(session, 'INVENTORY_VIEW')) {
    return Future.value();
  }
  final scope = ref.read(inventoryScopeProvider);
  return showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: context.l10n.invCloseDocDetailBarrier,
    barrierColor: Colors.black54,
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, animation, secondaryAnimation) {
      final size = MediaQuery.sizeOf(context);
      final isWide = size.width > 1200;
      return Align(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          width: isWide ? 1160 : double.infinity,
          height: size.height * 0.8,
          child: _StockDetailOverlay(
            key: ValueKey(('stock-detail-overlay', scope, documentId)),
            id: documentId,
          ),
        ),
      );
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      final curvedAnimation = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 1),
          end: Offset.zero,
        ).animate(curvedAnimation),
        child: child,
      );
    },
  );
}

class _StockDetailOverlay extends ConsumerStatefulWidget {
  const _StockDetailOverlay({super.key, required this.id});
  final String id;
  @override
  ConsumerState<_StockDetailOverlay> createState() =>
      _StockDetailOverlayState();
}

class _StockDetailOverlayState extends ConsumerState<_StockDetailOverlay> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(stockDocumentDetailProvider(widget.id)).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final detailState = ref.watch(stockDocumentDetailProvider(widget.id));
    final doc = detailState.document;

    return Material(
      color: theme.colorScheme.surface,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header with drag handle and swipe-down to dismiss
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onVerticalDragEnd: (details) {
              if ((details.primaryVelocity ?? 0) > 200) {
                Navigator.of(context).pop();
              }
            },
            child: Container(
              color: theme.colorScheme.surface,
              padding: const EdgeInsets.only(top: 10, bottom: 6),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 44,
                    height: 5,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.outlineVariant.withValues(
                        alpha: 0.8,
                      ),
                      borderRadius: AppRadius.xsAll,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      doc?.documentCode ??
                                          l10n.invDocDetailTitle,
                                      style: theme.textTheme.titleLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  if (doc?.status != null) ...[
                                    const SizedBox(width: 8),
                                    StockStatusBadge(doc!.status),
                                  ],
                                ],
                              ),
                              if (doc != null)
                                Padding(
                                  padding: const EdgeInsets.only(top: 2),
                                  child: Text(
                                    '${doc.warehouseName} · ${formatLocalDate(doc.createdAt)}',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: l10n.invReload,
                          onPressed: detailState.loading || detailState.busy
                              ? null
                              : () {
                                  ref
                                      .read(
                                        stockDocumentDetailProvider(widget.id),
                                      )
                                      .load();
                                  ref.invalidate(
                                    stockReceiptPaymentsProvider(widget.id),
                                  );
                                },
                          icon: const Icon(Icons.refresh),
                        ),
                        IconButton(
                          tooltip: l10n.commonClose,
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Divider(height: 1),
          // Scrollable body taking the remaining 80% height
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: _StockDetailBody(id: widget.id, showStatus: false),
            ),
          ),
        ],
      ),
    );
  }
}

class StockDocumentDetailScreen extends ConsumerWidget {
  const StockDocumentDetailScreen({super.key, required this.id});
  final String id;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scope = ref.watch(inventoryScopeProvider);
    if (!AccessPolicy.canInventory(
      ref.watch(currentSessionProvider),
      'INVENTORY_VIEW',
    )) {
      return Center(child: Text(context.l10n.invNoViewDocPerm));
    }
    return _StockDetailWorkspace(key: ValueKey((scope, id)), id: id);
  }
}

class _StockDetailWorkspace extends ConsumerWidget {
  const _StockDetailWorkspace({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = ref.watch(stockDocumentDetailProvider(id));
    return StockPageFrame(
      title: c.document?.documentCode ?? l10n.invDocDetailTitle,
      onRefresh: () async {
        await c.load();
        ref.invalidate(stockReceiptPaymentsProvider(id));
      },
      actions: [
        IconButton(
          tooltip: l10n.invReloadDetailTooltip,
          onPressed: c.loading || c.busy
              ? null
              : () {
                  c.load();
                  ref.invalidate(stockReceiptPaymentsProvider(id));
                },
          icon: const Icon(Icons.refresh),
        ),
      ],
      child: _StockDetailBody(id: id),
    );
  }
}

// ── Shared detail body used by both the full screen and overlay ──────────

Future<void> _editNote(BuildContext context, WidgetRef ref, String id) async {
  final c = ref.read(stockDocumentDetailProvider(id));
  await c.load();
  if (!context.mounted || !c.current || !c.editable) return;
  final saved = await showInventoryDialog<bool>(
    context,
    ref,
    permission: c.document!.type.permission,
    child: StockNoteEditor(baseline: c.document!),
  );
  if (context.mounted && saved == true) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.invNoteSavedSnackbar)));
  }
}

Future<void> _editLine(
  BuildContext context,
  WidgetRef ref,
  String id, {
  String? itemId,
}) async {
  final c = ref.read(stockDocumentDetailProvider(id));
  await c.load();
  if (!context.mounted || !c.current || !c.editable) return;
  final baseline = c.document!,
      row = itemId == null
          ? null
          : c.document!.items.where((r) => r.id == itemId).firstOrNull;
  if (itemId != null && row == null) return;
  if (itemId == null &&
      baseline.items.length >= StockDocumentValidation.maxLines) {
    return;
  }
  final ingredient = row != null
      ? null
      : await pickStockIngredient(
          context,
          ref,
          warehouseId: baseline.warehouseId,
          type: baseline.type,
          excluded: baseline.items.map((r) => r.stockItemId).toSet(),
        );
  if (!context.mounted || !c.current || row == null && ingredient == null) {
    return;
  }
  final saved = await showInventoryDialog<bool>(
    context,
    ref,
    permission: baseline.type.permission,
    child: StockLineEditor(
      type: baseline.type,
      stockItemId: row?.stockItemId ?? ingredient!.stockItemId,
      name: row?.ingredientName ?? ingredient!.ingredientName,
      unit: row?.unit ?? ingredient!.baseUnit,
      sku: row?.ingredientSku ?? ingredient?.ingredientSku,
      baseline: baseline,
      itemId: itemId,
      initial: row == null
          ? null
          : StockLineInput(
              stockItemId: row.stockItemId,
              quantity: row.quantity,
              unitCost: row.unitCost,
              direction: row.direction,
              note: row.note,
            ),
    ),
  );
  if (context.mounted && saved == true) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.invLineSavedSnackbar)));
  }
}

Future<void> _deleteLine(
  BuildContext context,
  WidgetRef ref,
  String id,
  String item,
) async {
  final c = ref.read(stockDocumentDetailProvider(id));
  await c.load();
  if (!context.mounted || !c.current || !c.editable) return;
  final l10n = context.l10n;
  final baseline = c.document!,
      row = c.document!.items.where((r) => r.id == item).firstOrNull;
  if (row == null) return;
  if (!await confirmStockAction(
    context,
    ref,
    permission: baseline.type.permission,
    title: l10n.invDeleteLineTitle,
    message: l10n.invDeleteLineMessage(
      row.ingredientName,
      baseline.documentCode,
    ),
    confirm: l10n.invDeleteLine,
  )) {
    return;
  }
  if (!context.mounted || !c.current) return;
  final response = await c.deleteLine(baseline, item);
  if (context.mounted && response is Success) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          c.needsRead ? l10n.invLineDeletedNeedReload : l10n.invLineDeleted,
        ),
      ),
    );
  }
}

Future<void> _transition(
  BuildContext context,
  WidgetRef ref,
  String id,
  bool posting,
) async {
  final c = ref.read(stockDocumentDetailProvider(id));
  await c.load();
  if (!context.mounted || !c.current || !c.editable) return;
  final l10n = context.l10n;
  final d = c.document!;
  final effect = d.type == StockDocumentType.adjustment
      ? l10n.invEffectAdjustment
      : d.type == StockDocumentType.receipt
      ? l10n.invEffectReceipt
      : l10n.invEffectIssue;
  if (!await confirmStockAction(
    context,
    ref,
    permission: d.type.permission,
    title: posting ? l10n.invConfirmDocTitle : l10n.invCancelDraftTitle,
    message: posting
        ? l10n.invConfirmDocMessage(
            d.documentCode,
            stockDocumentTypeLabel(d.type, l10n),
            d.warehouseName,
            d.warehouseCode,
            d.lineCount,
            stockDisplay(d.totalCost),
            effect,
          )
        : l10n.invCancelDraftMessage(d.documentCode, d.warehouseName),
    confirm: posting ? l10n.invConfirmPostStock : l10n.invCancelDocAction,
  )) {
    return;
  }
  if (!context.mounted || !c.current) return;
  final response = await c.transition(d, posting: posting);
  if (context.mounted && response is Success<StockDocumentDetail>) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          posting
              ? l10n.invDocConfirmedSnackbar
              : l10n.invDraftCancelledSnackbar,
        ),
      ),
    );
    final confirmed = response.value;
    if (posting &&
        confirmed.type == StockDocumentType.receipt &&
        confirmed.status == StockDocumentStatus.confirmed &&
        confirmed.totalCost.cents > BigInt.zero &&
        AccessPolicy.canLinkCashbookStockReceipt(
          ref.read(currentSessionProvider),
        )) {
      final recordNow =
          await showInventoryDialog<bool>(
            context,
            ref,
            permission: confirmed.type.permission,
            child: AppConfirmDialog(
              icon: Icons.request_quote_outlined,
              title: l10n.invPromptRecordExpenseTitle,
              message: l10n.invPromptRecordExpenseMessage(
                confirmed.documentCode,
                stockDisplay(confirmed.totalCost),
              ),
              cancelLabel: l10n.invPromptRecordExpenseLater,
              confirmLabel: l10n.invPromptRecordExpenseNow,
            ),
          ) ??
          false;
      if (!recordNow || !context.mounted) return;
      if (!AccessPolicy.canLinkCashbookStockReceipt(
        ref.read(currentSessionProvider),
      )) {
        return;
      }
      final currencyCode = ref.read(cashbookRangeProvider).meta?.currencyCode;
      final receipt = CashbookStockReceipt(
        stockDocumentId: confirmed.id,
        documentCode: confirmed.documentCode,
        warehouseId: confirmed.warehouseId,
        warehouseName: confirmed.warehouseName,
        confirmedAt: confirmed.confirmedAt ?? confirmed.updatedAt,
        totalCost: ReportMoney(confirmed.totalCost.cents),
        currencyCode: currencyCode,
        currencyStatus: CashbookCurrencyStatus.known,
        linkedPostedExpenseCount: 0,
        recordedExpenseAmountAllTime: ReportMoney.zero,
      );
      await showExpenseFormDialog(
        context,
        prefill: ExpenseFormPrefill(
          categoryCode: CashbookCategoryCodes.ingredientPurchase,
          receipt: receipt,
          amount: receipt.totalCost,
        ),
      );
    }
  }
}

class _StockDetailBody extends ConsumerWidget {
  const _StockDetailBody({required this.id, this.showStatus = true});
  final String id;

  /// The overlay header already shows the status badge.
  final bool showStatus;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = ref.watch(stockDocumentDetailProvider(id)), d = c.document;
    Widget actions(StockDocumentItem row) => Wrap(
      spacing: 4,
      runSpacing: 4,
      children: [
        TextButton.icon(
          onPressed: c.editable
              ? () => _editLine(context, ref, id, itemId: row.id)
              : null,
          icon: const Icon(Icons.edit_outlined),
          label: Text(l10n.invEditLine),
        ),
        TextButton.icon(
          onPressed: c.editable
              ? () => _deleteLine(context, ref, id, row.id)
              : null,
          icon: const Icon(Icons.delete_outline),
          label: Text(l10n.invDeleteLine),
        ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (c.loading || c.busy) const LinearProgressIndicator(),
        InventoryFailurePanel(
          failure: c.failure,
          retry: c.loading || c.busy ? null : c.load,
          label: l10n.invReloadToReconcile,
        ),
        if (c.requiresReview)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(l10n.invDocRequiresReviewNotice),
          ),
        if (d != null) ...[
          _DocumentSummary(
            document: d,
            showStatus: showStatus,
            selfId: ref
                .watch(authControllerProvider)
                .state
                .session
                ?.authenticatedUser
                .id,
          ),
          if (d.stockAuditId != null) ...[
            const SizedBox(height: 12),
            InventoryBadge(l10n.invGeneratedByAuditBadge),
            if (AccessPolicy.canViewStockAudits(
              ref.watch(currentSessionProvider),
            ))
              TextButton.icon(
                onPressed: () => context.push(
                  '/app/inventory/audits/${Uri.encodeComponent(d.stockAuditId!)}',
                ),
                icon: const Icon(Icons.fact_check_outlined),
                label: Text(l10n.invViewAuditSession),
              ),
          ],
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (d.stockAuditId == null &&
                  d.status == StockDocumentStatus.draft &&
                  c.can(d.type.permission)) ...[
                OutlinedButton(
                  onPressed: c.editable
                      ? () => _editNote(context, ref, id)
                      : null,
                  child: Text(l10n.invEditNote),
                ),
                Tooltip(
                  message: d.items.length >= StockDocumentValidation.maxLines
                      ? l10n.invDocMaxLinesTooltip
                      : '',
                  child: OutlinedButton.icon(
                    onPressed:
                        c.editable &&
                            d.items.length < StockDocumentValidation.maxLines
                        ? () => _editLine(context, ref, id)
                        : null,
                    icon: const Icon(Icons.add),
                    label: Text(l10n.invAddItem),
                  ),
                ),
                FilledButton.icon(
                  onPressed: c.editable && d.items.isNotEmpty
                      ? () => _transition(context, ref, id, true)
                      : null,
                  icon: const Icon(Icons.check_circle_outline),
                  label: Text(l10n.invConfirmDoc),
                ),
                TextButton(
                  onPressed: c.editable
                      ? () => _transition(context, ref, id, false)
                      : null,
                  child: Text(l10n.invCancelDraft),
                ),
              ],
              if (d.status == StockDocumentStatus.confirmed)
                OutlinedButton.icon(
                  onPressed: () => context.push(
                    stockHistoryLocation(
                      documentId: d.id,
                      warehouseId: d.warehouseId,
                    ),
                  ),
                  icon: const Icon(Icons.history),
                  label: Text(l10n.invViewMovements),
                ),
            ],
          ),
          if (d.type == StockDocumentType.receipt &&
              d.status == StockDocumentStatus.confirmed &&
              AccessPolicy.canReconcileCashbookReceipts(
                ref.watch(currentSessionProvider),
              )) ...[
            const SizedBox(height: AppSpacing.lg),
            ReceiptPaymentsSection(
              stockDocumentId: d.id,
              isZeroTotal: d.totalCost.cents == BigInt.zero,
            ),
          ],
          const SizedBox(height: 20),
          Text(
            l10n.invItemsHeaderCount(d.items.length),
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          if (d.items.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(l10n.invEmptyDocItemsHint),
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
                      dataRowMinHeight: 80,
                      dataRowMaxHeight: 120,
                      headingRowColor: WidgetStatePropertyAll(
                        Theme.of(context).colorScheme.surfaceContainerLow,
                      ),
                      columns: [
                        DataColumn(label: Text(l10n.invItemCol)),
                        DataColumn(label: Text(l10n.invQtyUnitCol)),
                        if (d.type == StockDocumentType.adjustment)
                          DataColumn(label: Text(l10n.invDirectionCol)),
                        DataColumn(label: Text(l10n.invUnitCostCol)),
                        DataColumn(label: Text(l10n.invLineTotalCol)),
                        DataColumn(label: Text(l10n.invNoteCol)),
                        if (d.stockAuditId == null &&
                            d.status == StockDocumentStatus.draft &&
                            c.can(d.type.permission))
                          DataColumn(label: Text(l10n.invActionsCol)),
                      ],
                      rows: [
                        for (final row in d.items)
                          DataRow(
                            key: ValueKey('stock-line-${row.id}'),
                            cells: [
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
                                Text(inventoryAmount(row.quantity, row.unit)),
                              ),
                              if (d.type == StockDocumentType.adjustment)
                                DataCell(
                                  InventoryBadge(
                                    adjustmentDirectionLabel(
                                      row.direction!,
                                      l10n,
                                    ),
                                    warning:
                                        row.direction ==
                                        AdjustmentDirection.decrease,
                                  ),
                                ),
                              DataCell(Text(stockDisplay(row.unitCost))),
                              DataCell(Text(stockDisplay(row.totalCost))),
                              DataCell(
                                SizedBox(
                                  width: 180,
                                  child: Tooltip(
                                    message: row.note ?? '',
                                    child: Text(
                                      row.note ?? '—',
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ),
                              if (d.stockAuditId == null &&
                                  d.status == StockDocumentStatus.draft &&
                                  c.can(d.type.permission))
                                DataCell(actions(row)),
                            ],
                          ),
                      ],
                    ),
                  ),
                );
              }
              if (d.items.isEmpty) return const SizedBox.shrink();
              final writable =
                  d.stockAuditId == null &&
                  d.status == StockDocumentStatus.draft &&
                  c.can(d.type.permission);
              return DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                  borderRadius: AppRadius.mdAll,
                ),
                child: Column(
                  children: [
                    for (var i = 0; i < d.items.length; i++) ...[
                      if (i > 0) const Divider(height: 1),
                      _LineRow(
                        key: ValueKey('stock-line-${d.items[i].id}'),
                        row: d.items[i],
                        onEdit: writable && c.editable
                            ? () => _editLine(
                                context,
                                ref,
                                id,
                                itemId: d.items[i].id,
                              )
                            : null,
                        onDelete: writable && c.editable
                            ? () => _deleteLine(context, ref, id, d.items[i].id)
                            : null,
                        showActions: writable,
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
        ],
      ],
    );
  }
}

/// Type, total and the few facts worth reading; raw user ids stay hidden
/// because the document carries no names for them.
class _DocumentSummary extends StatelessWidget {
  const _DocumentSummary({
    required this.document,
    required this.showStatus,
    required this.selfId,
  });
  final StockDocumentDetail document;
  final bool showStatus;
  final String? selfId;

  String _when(AppLocalizations l10n, DateTime at, String? by) =>
      '${formatLocalDate(at)}${by != null && by == selfId ? l10n.invByYouSuffix : ''}';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final d = document;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final facts = <(String, String)>[
      (l10n.invWarehouseCol, '${d.warehouseName} (${d.warehouseCode})'),
      (l10n.invCreatedAtLabel, _when(l10n, d.createdAt, d.createdBy)),
      if (d.confirmedAt != null)
        (l10n.invConfirmedAtLabel, _when(l10n, d.confirmedAt!, d.confirmedBy)),
      if (d.cancelledAt != null)
        (l10n.invCancelledAtLabel, _when(l10n, d.cancelledAt!, d.cancelledBy)),
      if (d.status == StockDocumentStatus.draft &&
          d.updatedAt.isAfter(d.createdAt))
        (l10n.invUpdatedAtLabel, formatLocalDate(d.updatedAt)),
    ];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: AppRadius.lgAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              InventoryBadge(stockDocumentTypeLabel(d.type, l10n)),
              if (showStatus) StockStatusBadge(d.status),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            l10n.invTotalValue,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          Text(
            stockDisplay(d.totalCost),
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: scheme.primary,
            ),
          ),
          Text(
            l10n.invItemLinesCount(d.lineCount),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          ResponsiveColumns(
            minColumnWidth: 200,
            maxColumns: 3,
            spacing: 10,
            children: [
              for (final (label, value) in facts)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      value,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          if (d.note case final note? when note.trim().isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: AppRadius.buttonAll,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.sticky_note_2_outlined,
                    size: 18,
                    color: scheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: Text(note)),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Name on the left, line total on the right, quantity × unit price below.
class _LineRow extends StatelessWidget {
  const _LineRow({
    super.key,
    required this.row,
    required this.showActions,
    this.onEdit,
    this.onDelete,
  });
  final StockDocumentItem row;
  final bool showActions;
  final VoidCallback? onEdit, onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    return Padding(
      padding: EdgeInsets.fromLTRB(14, 12, showActions ? 4 : 14, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  row.ingredientName,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (row.ingredientSku != null)
                  Text(
                    l10n.invSkuSpacePrefix(row.ingredientSku!),
                    style: muted,
                  ),
                const SizedBox(height: 2),
                Text(
                  '${inventoryAmount(row.quantity, row.unit)} × ${stockDisplay(row.unitCost)}',
                  style: theme.textTheme.bodyMedium,
                ),
                if (row.direction != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: InventoryBadge(
                      adjustmentDirectionLabel(row.direction!, l10n),
                      warning: row.direction == AdjustmentDirection.decrease,
                    ),
                  ),
                if (row.note case final note? when note.trim().isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(note, style: muted),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            flex: 2,
            child: Text(
              stockDisplay(row.totalCost),
              textAlign: TextAlign.end,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (showActions)
            Column(
              children: [
                IconButton(
                  tooltip: l10n.invEditLine,
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit_outlined, size: 20),
                ),
                IconButton(
                  tooltip: l10n.invDeleteLine,
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete_outline, size: 20),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

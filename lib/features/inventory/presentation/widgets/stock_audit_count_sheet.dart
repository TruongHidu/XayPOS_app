import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../domain/entities/stock_audit.dart';
import '../controllers/stock_audit_detail_controller.dart';
import '../providers/stock_audit_providers.dart';
import 'inventory_widgets.dart';
import 'stock_widgets.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/status_badge.dart';

class StockAuditCountSheet extends ConsumerWidget {
  const StockAuditCountSheet({super.key, required this.auditId});
  final String auditId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = ref.watch(stockAuditDetailProvider(auditId)), q = c.query;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.invCountSheetTitle,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.invCountSheetSubtitle,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        StockFilterLayout(
          listenable: c,
          title: l10n.invFilterAuditItems,
          activeCount: () =>
              (c.query.counted == null ? 0 : 1) +
              (c.query.differenceOnly ? 1 : 0),
          search: TextFormField(
            key: ValueKey(('audit-item-search', c)),
            initialValue: q.q,
            maxLength: 100,
            decoration: inventoryField(
              l10n.invSearchAuditItems,
            ).copyWith(prefixIcon: const Icon(Icons.search), counterText: ''),
            onChanged: c.search,
          ),
          filters: () {
            final q = c.query;
            return [
              StockSelect(
                label: l10n.invCountFilterLabel,
                value: q.counted?.toString() ?? 'all',
                items: {
                  'all': l10n.commonAll,
                  'true': l10n.invCounted,
                  'false': l10n.invUncounted,
                },
                changed: (v) => c.filter(
                  q.copyWith(counted: () => v == 'all' ? null : v == 'true'),
                ),
              ),
              StockSelect(
                label: l10n.invDiffCol,
                value: q.differenceOnly.toString(),
                items: {
                  'false': l10n.invAllLines,
                  'true': l10n.invOnlyDifferences,
                },
                changed: (v) =>
                    c.filter(q.copyWith(differenceOnly: v == 'true')),
              ),
              StockSelect(
                label: l10n.invSort,
                value: q.sortBy,
                items: {
                  'name': l10n.invSortItemName,
                  'sku': l10n.invSku,
                  'systemQuantity': l10n.invSystemQtyAtStart,
                  'countedQuantity': l10n.invSavedCount,
                  'differenceQuantity': l10n.invSavedDifference,
                },
                changed: (v) => c.filter(q.copyWith(sortBy: v)),
              ),
              StockSelect(
                label: l10n.commonOrder,
                value: q.direction,
                items: {
                  'asc': l10n.commonAscending,
                  'desc': l10n.commonDescending,
                },
                changed: (v) => c.filter(q.copyWith(direction: v)),
              ),
              StockSelect(
                label: l10n.invPerPage,
                value: '${q.size}',
                items: {
                  '20': l10n.invLinesCount(20),
                  '50': l10n.invLinesCount(50),
                  '100': l10n.invLinesCount(100),
                },
                changed: (v) => c.filter(q.copyWith(size: int.parse(v))),
              ),
            ];
          },
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (label, counted, difference) in [
              (l10n.commonAll, null, false),
              (l10n.invUncounted, false, false),
              (l10n.invHasDifferences, null, true),
            ])
              ChoiceChip(
                key: ValueKey('audit-quick-$label'),
                label: Text(label),
                selected:
                    q.counted == counted && q.differenceOnly == difference,
                onSelected: (_) => c.filter(
                  q.copyWith(
                    counted: () => counted,
                    differenceOnly: difference,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        if (c.hasCountDrafts)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: InventoryBadge(
                l10n.invUnsavedAcrossPages(c.dirtyCount),
                warning: true,
              ),
            ),
          ),
        if (c.itemsLoading) const LinearProgressIndicator(),
        InventoryFailurePanel(
          failure: c.itemFailure,
          retry: c.itemsLoading ? null : c.loadItems,
        ),
        if (c.itemsLoaded && c.rows.isEmpty && c.itemFailure == null)
          // An empty session is not a filter that hides rows.
          (c.audit?.itemCount ?? 0) == 0
              ? EmptyState(
                  icon: Icons.inventory_2_outlined,
                  message: l10n.invAuditNoItems,
                  hint: l10n.invAuditEmptySheetHint,
                )
              : EmptyState(
                  icon: Icons.search_off,
                  message: l10n.invAuditNoMatchingItems,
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
                    dataRowMinHeight: 190,
                    dataRowMaxHeight: 260,
                    columns: [
                      DataColumn(label: Text(l10n.invItemUnitCol)),
                      DataColumn(label: Text(l10n.invSystemQtyAtStart)),
                      DataColumn(label: Text(l10n.invActualCountCol)),
                      DataColumn(label: Text(l10n.invDiffCol)),
                      DataColumn(label: Text(l10n.invRefCostAtStartCol)),
                      DataColumn(label: Text(l10n.invNoteCol)),
                    ],
                    rows: [
                      for (final row in c.rows)
                        DataRow(
                          key: ValueKey('audit-row-${row.id}'),
                          cells: [
                            DataCell(
                              SizedBox(
                                width: 220,
                                child: Tooltip(
                                  message: '${row.name}\n${row.sku ?? ''}',
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        row.name,
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        l10n.invUnitPrefix(row.unit),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            DataCell(
                              Text(
                                inventoryAmount(row.systemQuantity, row.unit),
                              ),
                            ),
                            DataCell(
                              SizedBox(
                                width: 190,
                                child: _QuantityField(controller: c, row: row),
                              ),
                            ),
                            DataCell(
                              SizedBox(
                                width: 160,
                                child: _Difference(controller: c, row: row),
                              ),
                            ),
                            DataCell(
                              Text(
                                '${stockDisplay(row.referenceUnitCostSnapshot)} / ${row.unit}',
                              ),
                            ),
                            DataCell(
                              SizedBox(
                                width: 220,
                                child: _NoteField(controller: c, row: row),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              );
            }
            // One column on phones; tablet cards remain wide enough for touch input.
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final row in c.rows)
                  _CountRow(
                    key: ValueKey('audit-row-${row.id}'),
                    controller: c,
                    row: row,
                  ),
              ],
            );
          },
        ),
        if (c.itemsLoaded)
          InventoryPaging(
            page: q.page,
            totalPages: c.totalPages,
            totalElements: c.totalElements,
            loading: c.itemsLoading || c.busy,
            changed: c.page,
          ),
      ],
    );
  }
}

class _QuantityField extends StatelessWidget {
  const _QuantityField({required this.controller, required this.row});
  final StockAuditDetailController controller;
  final StockAuditItem row;
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final draft = controller.draft(row.id);
    if (!controller.canManage ||
        controller.audit?.status != StockAuditStatus.counting) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            row.countedQuantity == null
                ? l10n.invUncounted
                : inventoryAmount(row.countedQuantity!, row.unit),
          ),
          if (draft != null) Text(l10n.invUnsavedDraftInSession),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextFormField(
          key: ValueKey(('audit-count', row.id, controller.epoch(row.id))),
          initialValue:
              draft?.rawQuantity ??
              row.countedQuantity?.toString().replaceAll('.', ',') ??
              '',
          enabled: controller.editable,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration:
              inventoryField(
                l10n.invActualCountCol,
                hint: l10n.invEnterNumberHint,
                error: draft?.error,
              ).copyWith(
                suffixText: row.unit,
                enabledBorder: draft == null && row.countedQuantity == null
                    ? OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Theme.of(context).colorScheme.primary,
                          width: 1.5,
                        ),
                      )
                    : null,
              ),
          onChanged: (v) => controller.edit(row, rawQuantity: v),
        ),
        const SizedBox(height: 6),
        Text(
          draft != null
              ? l10n.invEnteredUnsaved
              : row.countedQuantity == null
              ? l10n.invUncounted
              : l10n.invSaved,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        if (draft != null)
          Text(
            l10n.invSavedOnServer(
              row.countedQuantity == null
                  ? l10n.invUncounted
                  : inventoryAmount(row.countedQuantity!, row.unit),
            ),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        if (draft != null)
          TextButton(
            onPressed: controller.busy
                ? null
                : () => controller.restore(row.id),
            child: Text(l10n.invRestoreSavedCount),
          ),
      ],
    );
  }
}

class _NoteField extends StatefulWidget {
  const _NoteField({required this.controller, required this.row});
  final StockAuditDetailController controller;
  final StockAuditItem row;

  @override
  State<_NoteField> createState() => _NoteFieldState();
}

class _NoteFieldState extends State<_NoteField> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final controller = widget.controller, row = widget.row;
    if (!controller.canManage ||
        controller.audit?.status != StockAuditStatus.counting) {
      return Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(
          row.note ?? l10n.invNoNote,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      );
    }
    final note = controller.draft(row.id)?.note ?? row.note ?? '';
    if (!_open && note.isEmpty) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton.icon(
          onPressed: controller.editable
              ? () => setState(() => _open = true)
              : null,
          icon: const Icon(Icons.notes, size: 18),
          label: Text(l10n.invLineNoteField),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: TextFormField(
        key: ValueKey(('audit-count-note', row.id, controller.epoch(row.id))),
        initialValue: note,
        enabled: controller.editable,
        autofocus: _open && note.isEmpty,
        minLines: 1,
        maxLines: 3,
        maxLength: 1000,
        decoration: inventoryField(
          l10n.invLineNoteField,
        ).copyWith(counterText: ''),
        onChanged: (v) => controller.edit(row, note: v),
      ),
    );
  }
}

class _Difference extends StatelessWidget {
  const _Difference({required this.controller, required this.row});
  final StockAuditDetailController controller;
  final StockAuditItem row;
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final draft = controller.draft(row.id);
    final quantity = draft == null ? row.countedQuantity : draft.quantity;
    final theme = Theme.of(context);
    final label = Text(
      l10n.invDiffCol,
      style: theme.textTheme.bodySmall?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
    if (quantity == null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          label,
          Text('—', style: theme.textTheme.titleMedium),
        ],
      );
    }
    final difference = StockAuditDifference.between(
      quantity,
      row.systemQuantity,
    );
    final text = difference.isZero
        ? l10n.invMatchesSystem
        : difference.negative
        ? l10n.invShortage(
            difference.toString().substring(1).replaceAll('.', ','),
            row.unit,
          )
        : l10n.invSurplus(
            difference.toString().replaceAll('.', ','),
            row.unit,
          );
    final color = context
        .tone(difference.isZero ? AppTone.success : AppTone.warning)
        .foreground;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label,
        Text(
          text,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        if (draft != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(l10n.invProjectedDifference),
          ),
      ],
    );
  }
}

/// One item while counting: what the system had, the count box with its unit
/// and the difference side by side, and the row note folded away.
class _CountRow extends StatelessWidget {
  const _CountRow({super.key, required this.controller, required this.row});
  final StockAuditDetailController controller;
  final StockAuditItem row;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = controller;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    final counted = row.countedQuantity != null || c.draft(row.id) != null;
    final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mdAll,
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    row.name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                StatusBadge(
                  label: counted ? l10n.invCounted : l10n.invUncounted,
                  tone: counted ? AppTone.success : AppTone.neutral,
                  icon: counted
                      ? Icons.check_circle_outline
                      : Icons.radio_button_unchecked,
                ),
              ],
            ),
            Text(
              l10n.invAuditRowMeta(
                inventoryAmount(row.systemQuantity, row.unit),
                stockDisplay(row.referenceUnitCostSnapshot),
                row.unit,
              ),
              style: muted,
            ),
            const SizedBox(height: 10),
            LayoutBuilder(
              builder: (context, box) {
                final field = _QuantityField(controller: c, row: row);
                final difference = _Difference(controller: c, row: row);
                // Side by side while there is room; stacked on a narrow
                // phone or with large text.
                if (box.maxWidth >= 300 * scale) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: field),
                      const SizedBox(width: 12),
                      Expanded(flex: 2, child: difference),
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [field, const SizedBox(height: 8), difference],
                );
              },
            ),
            _NoteField(controller: c, row: row),
          ],
        ),
      ),
    );
  }
}

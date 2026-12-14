import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../domain/entities/stock_numbers.dart';
import '../../domain/policies/stock_document_validation.dart';
import '../controllers/stock_document_create_controller.dart';
import '../../domain/entities/stock_document.dart';
import '../widgets/inventory_widgets.dart';
import '../widgets/warehouse_picker.dart';
import '../widgets/stock_widgets.dart';
import '../widgets/stock_document_forms.dart';
import '../widgets/stock_ingredient_picker.dart';

class StockDocumentCreateScreen extends ConsumerWidget {
  const StockDocumentCreateScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scope = ref.watch(inventoryScopeProvider);
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canInventory(session, 'INVENTORY_VIEW')) {
      return Center(child: Text(context.l10n.invNoViewInventoryPerm));
    }
    return _StockCreateWorkspace(key: ValueKey(scope));
  }
}

class _StockCreateWorkspace extends ConsumerStatefulWidget {
  const _StockCreateWorkspace({super.key});
  @override
  ConsumerState<_StockCreateWorkspace> createState() =>
      _StockCreateWorkspaceState();
}

class _StockCreateWorkspaceState extends ConsumerState<_StockCreateWorkspace> {
  @override
  void initState() {
    super.initState();
    // Opening the form starts on the default warehouse; a warehouse already
    // on the draft (resumed form) is kept.
    Future.microtask(() {
      if (mounted) {
        ref.read(stockDocumentCreateProvider).preselectDefaultWarehouse();
      }
    });
  }

  Future<void> _line(BuildContext context, WidgetRef ref, {int? index}) async {
    final c = ref.read(stockDocumentCreateProvider), warehouse = c.warehouse;
    if (!c.editable || warehouse == null) return;
    final existing = index == null ? null : c.lines[index];
    final ingredient =
        existing?.ingredient ??
        await pickStockIngredient(
          context,
          ref,
          warehouseId: warehouse.id,
          type: c.type,
          excluded: c.lines.map((r) => r.input.stockItemId).toSet(),
        );
    if (!context.mounted || ingredient == null || !c.current || !c.editable) {
      return;
    }
    await showInventoryDialog<bool>(
      context,
      ref,
      permission: c.type.permission,
      child: StockLineEditor(
        type: c.type,
        stockItemId: ingredient.stockItemId,
        name: ingredient.ingredientName,
        unit: ingredient.baseUnit,
        sku: ingredient.ingredientSku,
        initial: existing?.input,
        onSave: (input) async => c.put(ingredient, input, index: index),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = ref.watch(stockDocumentCreateProvider);
    if (c.result != null) {
      return StockPageFrame(
        title: l10n.invDocSavedTitle,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(c.result!.documentCode),
            StockStatusBadge(c.result!.status),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.go(stockDetailLocation(c.result!.id)),
              child: Text(l10n.invOpenDocDetail),
            ),
          ],
        ),
      );
    }
    if (c.allowedTypes.isEmpty) {
      return StockPageFrame(
        title: l10n.invCreateDocTitle,
        showTitle: false,
        child: Text(l10n.invNeedDocCreatePerm),
      );
    }
    Future<void> save() async {
      final response = await c.save();
      if (!context.mounted || !c.current) return;
      if (response case Success(value: final value)) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.invDocSavedSnackbar)));
        context.go(stockDetailLocation(value.id));
      }
    }

    final receipt = c.type == StockDocumentType.receipt;
    final form = StockPageFrame(
      title: l10n.invCreateDocTitle,
      showTitle: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (c.busy) const LinearProgressIndicator(),
          InventoryFailurePanel(failure: c.failure),
          if (c.uncertain)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.invDocUncertainNotice),
                  TextButton(
                    onPressed: () =>
                        context.go('/app/inventory/stock-documents'),
                    child: Text(l10n.invReconcileDocList),
                  ),
                  if (c.failure?.code == 'IDEMPOTENCY_KEY_REUSED')
                    OutlinedButton(
                      onPressed: c.busy
                          ? null
                          : () async {
                              if (await confirmStockAction(
                                context,
                                ref,
                                permission: c.type.permission,
                                title: l10n.invDocConflictTitle,
                                message: l10n.invDocConflictMessage,
                                confirm: l10n.invDataReconciled,
                              )) {
                                c.acknowledgeKeyConflict();
                              }
                            },
                      child: Text(l10n.invCheckedServerData),
                    ),
                ],
              ),
            ),
          Text(l10n.invDocTypeLabel, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<StockDocumentType>(
              key: const ValueKey('stock-create-type'),
              showSelectedIcon: false,
              segments: [
                for (final t in c.allowedTypes)
                  ButtonSegment(
                    value: t,
                    label: Text(stockDocumentTypeLabel(t, l10n)),
                  ),
              ],
              selected: {c.type},
              onSelectionChanged: !c.editable
                  ? null
                  : (picked) async {
                      final type = picked.first;
                      if (type == c.type) return;
                      if (c.lines.isNotEmpty &&
                          !await confirmStockAction(
                            context,
                            ref,
                            permission: c.type.permission,
                            title: l10n.invChangeDocTypeTitle,
                            message: l10n.invChangeDocTypeMessage,
                            confirm: l10n.invChangeDocTypeConfirm,
                          )) {
                        return;
                      }
                      if (context.mounted && c.current) c.setType(type);
                    },
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: !c.editable
                      ? null
                      : () async {
                          final value = await chooseInventoryWarehouse(
                            context,
                            ref,
                            selectedId: c.warehouse?.id,
                            followSelector: false,
                          );
                          if (!context.mounted || value == null || !c.current) {
                            return;
                          }
                          if (!value.active) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  l10n.invWarehouseInactiveNoCreate,
                                ),
                              ),
                            );
                            return;
                          }
                          if (c.lines.isNotEmpty &&
                              value.id != c.warehouse?.id &&
                              !await confirmStockAction(
                                context,
                                ref,
                                permission: c.type.permission,
                                title: l10n.invChangeWarehouseTitle,
                                message: l10n.invChangeWarehouseMessage,
                                confirm: l10n.invChangeWarehouseConfirm,
                              )) {
                            return;
                          }
                          if (context.mounted && c.current) {
                            c.selectWarehouse(value);
                          }
                        },
                  icon: const Icon(Icons.warehouse_outlined),
                  label: Text(
                    c.warehouse == null
                        ? l10n.invSelectWarehouse
                        : '${c.warehouse!.name} · ${c.warehouse!.code}',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextFormField(
            key: ValueKey(('stock-create-note', c)),
            initialValue: c.note,
            enabled: c.editable,
            maxLength: 2000,
            minLines: 2,
            maxLines: 6,
            decoration: inventoryField(
              l10n.invDocNoteField,
              error: c.failure?.fieldErrors['note'],
            ),
            onChanged: c.setNote,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                l10n.invItemLinesCount(c.lines.length),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Tooltip(
                message: c.lines.length >= StockDocumentValidation.maxLines
                    ? l10n.invDocMaxLinesTooltip
                    : '',
                child: OutlinedButton.icon(
                  onPressed:
                      !c.editable ||
                          c.warehouse == null ||
                          c.lines.length >= StockDocumentValidation.maxLines
                      ? null
                      : () => _line(context, ref),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.invAddItem),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(l10n.invDraftNoStockChangeHint),
          if (c.lines.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Text(l10n.invEmptyDraftLinesHint),
            ),
          for (final row in c.lines.indexed)
            _LineRow(
              line: row.$2,
              showTotal: receipt,
              editable: c.editable,
              onEdit: () => _line(context, ref, index: row.$1),
              onRemove: () => c.remove(row.$1),
            ),
        ],
      ),
    );
    return Column(
      children: [
        Expanded(child: form),
        // The main button at the bottom, under the lines it saves.
        _SaveBar(
          lines: c.lines.length,
          total: receipt ? _total(c.lines) : null,
          busy: c.busy,
          label: c.busy && !c.uncertain
              ? l10n.invSavingDraft
              : c.uncertain
              ? l10n.invRetryOriginalRequest
              : l10n.invSaveDraft,
          onSave: c.busy ? null : save,
        ),
      ],
    );
  }
}

/// Provisional sum of the lines, or null when a line cannot be priced.
String? _total(List<StockDraftLine> lines) {
  try {
    var cents = BigInt.zero;
    for (final line in lines) {
      final unitCost = line.input.unitCost;
      if (unitCost == null) return null;
      cents += stockLineCost(line.input.quantity, unitCost).cents;
    }
    return stockDisplay(
      StockMoney.parse(stockDecimal(cents, 2), integerDigits: 20),
    );
  } on FormatException {
    return null;
  }
}

class _SaveBar extends StatelessWidget {
  const _SaveBar({
    required this.lines,
    required this.total,
    required this.busy,
    required this.label,
    required this.onSave,
  });
  final int lines;
  final String? total;
  final bool busy;
  final String label;
  final VoidCallback? onSave;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Material(
      color: colors.surface,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: colors.outlineVariant)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: OverflowBar(
              alignment: MainAxisAlignment.spaceBetween,
              overflowAlignment: OverflowBarAlignment.end,
              spacing: 12,
              overflowSpacing: 8,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      total == null
                          ? l10n.invLinesCount(lines)
                          : l10n.invLinesCountProvisional(lines),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    if (total != null)
                      Text(
                        total!,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                  ],
                ),
                FilledButton.icon(
                  onPressed: onSave,
                  icon: busy
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.save_outlined),
                  label: Text(label),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LineRow extends StatelessWidget {
  const _LineRow({
    required this.line,
    required this.showTotal,
    required this.editable,
    required this.onEdit,
    required this.onRemove,
  });
  final StockDraftLine line;
  final bool showTotal, editable;
  final VoidCallback onEdit, onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final name = line.ingredient.ingredientName;
    final unit = line.ingredient.baseUnit;
    String? total;
    final unitCost = line.input.unitCost;
    if (showTotal && unitCost != null) {
      try {
        total = stockDisplay(stockLineCost(line.input.quantity, unitCost));
      } on FormatException {
        total = null;
      }
    }
    return Card(
      margin: const EdgeInsets.only(top: 8),
      elevation: 0,
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mdAll,
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 4, 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    unitCost == null
                        ? '${inventoryAmount(line.input.quantity, unit)} · '
                              '${l10n.invUnitCostAutoHint}'
                        : '${inventoryAmount(line.input.quantity, unit)} × '
                              '${stockDisplay(unitCost)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  if (line.input.direction != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: InventoryBadge(
                        adjustmentDirectionLabel(line.input.direction!, l10n),
                        warning:
                            line.input.direction ==
                            AdjustmentDirection.decrease,
                      ),
                    ),
                  if (line.input.note?.isNotEmpty == true)
                    Text(line.input.note!, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
            if (total != null)
              Padding(
                padding: const EdgeInsets.only(left: 8, top: 2),
                child: Text(
                  total,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            PopupMenuButton<String>(
              tooltip: l10n.invEditOrRemoveLineTooltip(name),
              enabled: editable,
              onSelected: (v) => v == 'edit' ? onEdit() : onRemove(),
              itemBuilder: (_) => [
                PopupMenuItem(value: 'edit', child: Text(l10n.invEditLine)),
                PopupMenuItem(
                  value: 'remove',
                  child: Text(
                    l10n.invRemoveLine,
                    style: TextStyle(color: colors.error),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

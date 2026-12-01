import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/inventory_entities.dart';
import '../../domain/entities/inventory_inputs.dart';
import '../../domain/entities/inventory_quantity.dart';
import '../controllers/inventory_controller.dart';
import 'inventory_widgets.dart';
import '../../../../app/theme/app_tokens.dart';
import 'stock_widgets.dart';

class InventoryThresholdDialog extends ConsumerStatefulWidget {
  const InventoryThresholdDialog({
    super.key,
    required this.warehouseId,
    required this.ingredientId,
    this.edit = false,
  });
  final String warehouseId, ingredientId;
  final bool edit;
  @override
  ConsumerState<InventoryThresholdDialog> createState() =>
      _InventoryThresholdDialogState();
}

class _InventoryThresholdDialogState
    extends ConsumerState<InventoryThresholdDialog> {
  final _value = TextEditingController();
  InventoryBalance? _baseline;
  String? _error;
  Failure? _failure;
  @override
  Widget build(BuildContext context) {
    final identity = (
      warehouseId: widget.warehouseId,
      ingredientId: widget.ingredientId,
    );
    final c = ref.watch(inventoryBalanceDetailProvider(identity));
    final row = c.balance;
    if (_baseline == null && row != null) {
      _baseline = row;
      _value.text = row.minQuantity.toString();
    }
    final l10n = context.l10n;
    final verification = c.events.verification(c.key);
    return InventoryDialogFrame(
      title: widget.edit
          ? l10n.invThresholdDialogEditTitle
          : l10n.invThresholdDialogViewTitle,
      busy: c.loading || c.busy,
      canClose: !InventoryController.unknown(verification),
      actions: [
        TextButton.icon(
          onPressed: c.busy || c.loading || c.requiresReview
              ? null
              : () {
                  final router = GoRouter.of(context);
                  Navigator.of(context).pop();
                  router.go(
                    stockHistoryLocation(
                      warehouseId: widget.warehouseId,
                      ingredientId: widget.ingredientId,
                    ),
                  );
                },
          icon: const Icon(Icons.history),
          label: Text(l10n.invViewMovements),
        ),
        if (widget.edit)
          FilledButton(
            onPressed: !c.canSave || _baseline == null
                ? null
                : () async {
                    InventoryQuantity quantity;
                    try {
                      quantity = InventoryQuantity.parse(_value.text);
                    } on FormatException catch (e) {
                      setState(() => _error = e.message);
                      return;
                    }
                    setState(() => _error = null);
                    final result = await c.save(
                      _baseline!,
                      UpdateInventoryThresholdInput(
                        _baseline!.version,
                        quantity,
                      ),
                    );
                    if (!context.mounted || !c.current) return;
                    if (result is Success<InventoryBalance>) {
                      Navigator.of(context).pop(true);
                    } else if (result case Error(failure: final error)) {
                      setState(() {
                        _failure = error;
                        _error = error.fieldErrors['minQuantity'];
                      });
                    }
                  },
            child: Text(l10n.invSaveThreshold),
          ),
      ],
      children: [
        if (row != null) ...[
          Text(
            row.ingredientName,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          Text(
            '${l10n.invSkuPrefix(row.ingredientSku ?? '—')} · '
            '${c.warehouse?.name ?? row.warehouseCode} · ${row.warehouseCode}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          // Four numbers side by side to compare; the usable one stands out.
          _MetricGrid(
            metrics: [
              (
                l10n.invInStockCol,
                inventoryAmount(row.quantity, row.baseUnit),
                false,
              ),
              (
                l10n.invReservedCol,
                inventoryAmount(row.reservedQuantity, row.baseUnit),
                false,
              ),
              (
                l10n.invAvailableCol,
                inventoryAmount(row.availableQuantity, row.baseUnit),
                true,
              ),
              (
                l10n.invCurrentThreshold,
                inventoryAmount(row.minQuantity, row.baseUnit),
                false,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              if (!row.configured) InventoryBadge(l10n.invBadgeNotConfigured),
              if (row.lowStock)
                InventoryBadge(l10n.invBadgeLowStock, warning: true),
              if (row.minQuantity == InventoryQuantity.zero)
                InventoryBadge(l10n.invBadgeAlertDisabled),
              if (!row.ingredientActive)
                InventoryBadge(l10n.invBadgeItemInactive),
            ],
          ),
          if (c.warehouse?.active == false)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(l10n.invWarehouseInactiveBalanceOnly),
            ),
          if (widget.edit) ...[
            const SizedBox(height: 20),
            TextField(
              controller: _value,
              enabled: c.canSave,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: inventoryField(
                l10n.invMinThresholdLabel,
                hint: l10n.invMinThresholdHint,
                error: _error,
              ).copyWith(suffixText: row.baseUnit),
            ),
            const SizedBox(height: 8),
            Text(l10n.invMinThresholdHelper),
          ],
        ],
        InventoryFailurePanel(failure: _failure ?? c.failure ?? verification),
        if (verification != null) Text(l10n.invKeepDraftReloadReconcile),
        if (c.failure != null || verification != null)
          OutlinedButton(
            onPressed: c.loading || c.busy
                ? null
                : () async {
                    if (widget.edit &&
                        !await confirmInventoryDraftReload(context, ref)) {
                      return;
                    }
                    if (!context.mounted) return;
                    await c.load();
                    if (!context.mounted || !c.current || c.failure != null) {
                      return;
                    }
                    setState(() {
                      _baseline = c.balance;
                      _value.text = c.balance?.minQuantity.toString() ?? '';
                      _error = null;
                      _failure = null;
                    });
                  },
            child: Text(l10n.invReloadToReconcile),
          ),
      ],
    );
  }

  @override
  void dispose() {
    _value.dispose();
    super.dispose();
  }
}

/// Label over value, two per row; the highlighted one gets a tinted tile.
class _MetricGrid extends StatelessWidget {
  const _MetricGrid({required this.metrics});
  final List<(String, String, bool)> metrics;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    Widget tile((String, String, bool) metric) {
      final (label, value, strong) = metric;
      return Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: strong ? colors.primaryContainer : colors.surfaceContainerLow,
          borderRadius: AppRadius.smAll,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: strong
                    ? colors.onPrimaryContainer
                    : colors.onSurfaceVariant,
              ),
            ),
            Text(
              value,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: strong ? colors.onPrimaryContainer : null,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        for (var i = 0; i < metrics.length; i += 2) ...[
          if (i > 0) const SizedBox(height: AppSpacing.sm),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: tile(metrics[i])),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: i + 1 < metrics.length
                      ? tile(metrics[i + 1])
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

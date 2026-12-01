import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/formatters/local_date.dart';
import '../../domain/entities/inventory_entities.dart';
import '../controllers/warehouse_list_controller.dart';
import '../controllers/inventory_controller.dart';
import '../controllers/inventory_events.dart';
import 'inventory_widgets.dart';

String warehouseActionLabel(WarehouseAction action, [AppLocalizations? l10n]) {
  final t = l10n ?? currentL10n;
  return switch (action) {
    WarehouseAction.enable => t.invWarehouseEnable,
    WarehouseAction.disable => t.invWarehouseDisable,
    WarehouseAction.makeDefault => t.invWarehouseMakeDefault,
    WarehouseAction.delete => t.invWarehouseDelete,
  };
}

class WarehouseActionDialog extends ConsumerStatefulWidget {
  const WarehouseActionDialog({super.key, required this.id, this.action});
  final String id;
  final WarehouseAction? action;
  @override
  ConsumerState<WarehouseActionDialog> createState() =>
      _WarehouseActionDialogState();
}

class _WarehouseActionDialogState extends ConsumerState<WarehouseActionDialog> {
  Warehouse? _baseline;
  Failure? _failure;
  bool _loading = false;
  @override
  void initState() {
    super.initState();
    Future.microtask(_load);
  }

  String get _key => InventoryEvents.warehouseKey(widget.id);
  Future<void> _load() async {
    if (!mounted) return;
    final c = ref.read(warehouseListProvider);
    setState(() => _loading = true);
    final result = await c.detail(widget.id, verify: true);
    if (!mounted || !c.current) return;
    setState(() {
      _loading = false;
      switch (result) {
        case Success(value: final value):
          _baseline = value;
          _failure = null;
        case Error(failure: final error):
          _failure = error;
          if (error.type == FailureType.notFound) {
            _baseline = null;
            c.events.resolve(_key);
          }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = ref.watch(warehouseListProvider),
        events = ref.watch(inventoryEventsProvider);
    final pending = events.pending(_key),
        verification = events.verification(_key),
        row = _baseline,
        action = widget.action;
    final valid =
        row != null &&
        !(action == WarehouseAction.delete || action == WarehouseAction.disable
            ? row.isDefault
            : action == WarehouseAction.makeDefault
            ? !row.active
            : false);
    final l10n = context.l10n;
    return InventoryDialogFrame(
      title: action == null
          ? l10n.invWarehouseDetailTitle
          : warehouseActionLabel(action, l10n),
      busy: pending || _loading,
      canClose: !InventoryController.unknown(verification),
      actions: [
        if (action != null)
          FilledButton(
            onPressed:
                !valid ||
                    pending ||
                    _loading ||
                    verification != null ||
                    !c.can(
                      action == WarehouseAction.delete
                          ? 'WAREHOUSE_DELETE'
                          : 'WAREHOUSE_UPDATE',
                    )
                ? null
                : () async {
                    final result = await c.act(row, action);
                    if (!context.mounted || !c.current) return;
                    if (result is Success<Warehouse?>) {
                      Navigator.of(context).pop(true);
                    } else if (result case Error(failure: final error)) {
                      setState(() => _failure = error);
                    }
                  },
            child: Text(
              l10n.invConfirmAction(
                warehouseActionLabel(action, l10n).toLowerCase(),
              ),
            ),
          ),
      ],
      children: [
        if (row != null) ...[
          Text(row.name, style: Theme.of(context).textTheme.titleMedium),
          Text(l10n.invWarehouseCodeLabel(row.code)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              InventoryBadge(
                row.active ? l10n.invActiveBadge : l10n.invInactiveBadge,
                positive: row.active,
              ),
              if (row.isDefault)
                InventoryBadge(l10n.invDefaultBadge, positive: true),
            ],
          ),
          const SizedBox(height: 12),
          Text(l10n.invCreatedDateLabel(formatLocalDate(row.createdAt))),
          Text(l10n.invUpdatedDateLabel(formatLocalDate(row.updatedAt))),
          if (action != null)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Text(switch (action) {
                WarehouseAction.delete => l10n.invWarehouseDeletePrompt,
                WarehouseAction.disable => l10n.invWarehouseDisablePrompt,
                WarehouseAction.enable => l10n.invWarehouseEnablePrompt,
                WarehouseAction.makeDefault =>
                  l10n.invWarehouseMakeDefaultPrompt,
              }),
            ),
          if (!valid) Text(l10n.invErrWarehouseActionInvalid),
        ],
        InventoryFailurePanel(
          failure: _failure ?? verification,
          retry: pending || _loading ? null : _load,
          label: l10n.invReloadToReconcile,
        ),
        if (InventoryController.unknown(verification))
          Text(l10n.invReloadBeforeCloseOrRetry),
      ],
    );
  }
}
